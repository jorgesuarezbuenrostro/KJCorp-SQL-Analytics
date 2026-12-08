"""Execute the SQLite review edition and export inspectable SQL results."""
from pathlib import Path
import csv
import json
import platform
import re
import sqlite3

ROOT = Path(__file__).resolve().parents[1]
EXPECTED_COUNTS = {'Company': 1, 'Suppliers': 10, 'Categories': 4, 'Products': 25,
                   'Inventory': 25, 'Customers': 78, 'Sales': 138,
                   'Sales_Details': 345, 'Payments': 138, 'Employees': 9}


def query_blocks(path):
    name = None
    buffer = []
    for line in path.read_text().splitlines(keepends=True):
        match = re.match(r'-- name: (\w+)', line)
        if match:
            name = match.group(1)
        buffer.append(line)
        text = ''.join(buffer)
        if sqlite3.complete_statement(text):
            if name is None:
                raise ValueError('Query lacks a name in ' + str(path))
            yield name, text
            buffer = []
            name = None
    if ''.join(buffer).strip() and not all(not line.strip() or line.lstrip().startswith('--') for line in buffer):
        raise ValueError('Incomplete SQL statement in ' + str(path))


def export_queries(connection, query_file, destination):
    destination.mkdir(parents=True, exist_ok=True)
    results = {}
    for name, query in query_blocks(query_file):
        cursor = connection.execute(query)
        columns = [item[0] for item in cursor.description]
        rows = cursor.fetchall()
        with (destination / f'{name}.csv').open('w', newline='', encoding='utf-8') as output:
            writer = csv.writer(output)
            writer.writerow(columns)
            writer.writerows(rows)
        results[name] = [dict(zip(columns, row)) for row in rows]
    return results


def main():
    connection = sqlite3.connect(':memory:')
    connection.execute('PRAGMA foreign_keys = ON')
    connection.create_function('YEAR', 1, lambda value: int(str(value)[:4]) if value else None)
    connection.create_function('MONTH', 1, lambda value: int(str(value)[5:7]) if value else None)
    connection.executescript((ROOT / 'sql/sqlite/00_schema.sql').read_text())
    connection.executescript((ROOT / 'sql/sqlite/01_seed.sql').read_text())
    counts = {table: connection.execute(f'SELECT COUNT(*) FROM {table}').fetchone()[0] for table in EXPECTED_COUNTS}
    assert counts == EXPECTED_COUNTS
    assert connection.execute('PRAGMA foreign_key_check').fetchall() == []

    # Verify actual constraint enforcement, not just the presence of FK declarations.
    connection.execute('SAVEPOINT orphan_check')
    try:
        connection.execute('INSERT INTO Sales_Details (sale_id,product_id,quantity,unit_price,subtotal) VALUES (999999,1,1,1,1)')
    except sqlite3.IntegrityError:
        foreign_key_rejected = True
    else:
        foreign_key_rejected = False
    finally:
        connection.execute('ROLLBACK TO orphan_check')
        connection.execute('RELEASE orphan_check')
    assert foreign_key_rejected

    original = export_queries(connection, ROOT / 'queries/02_original_queries.sql', ROOT / 'results/original')
    portfolio = export_queries(connection, ROOT / 'queries/03_portfolio_queries.sql', ROOT / 'results/portfolio')
    assert len(original) == 10 and len(portfolio) == 9
    assert len(original['customer_sales_by_name']) == 63
    assert len(portfolio['customer_invoice_summary']) == 78
    assert sum(row['units_sold'] for row in portfolio['category_demand']) == 366
    assert abs(sum(row['recorded_invoice_value'] for row in portfolio['customer_invoice_summary']) - 98250) < .005
    assert abs(sum(row['recorded_line_value'] for row in portfolio['product_demand']) - 80750) < .005
    assert abs(sum(row['paid_amount'] for row in portfolio['payment_reconciliation']) - 61950) < .005

    line_arithmetic = connection.execute('SELECT COUNT(*) FROM Sales_Details WHERE ABS(subtotal - quantity*unit_price) > .005').fetchone()[0]
    header_differences = sum(abs(row['header_line_difference']) > .005 for row in portfolio['invoice_line_reconciliation'])
    status_differences = sum(row['declared_status'] != row['derived_status'] for row in portfolio['payment_reconciliation'])
    duplicate_names = connection.execute('SELECT COUNT(*) FROM (SELECT name FROM Customers GROUP BY name HAVING COUNT(*) > 1)').fetchone()[0]
    assert line_arithmetic == 0 and header_differences == 126 and status_differences == 25 and duplicate_names == 13
    summary = {'execution_status': 'passed', 'execution_engine': 'SQLite compatibility edition',
               'sqlite_version': sqlite3.sqlite_version, 'python_version': platform.python_version(),
               'native_mysql_execution_performed': False, 'data': 'course-simulated records',
               'technical_snapshot': '2025-03-24 12:00:00', 'table_counts': counts,
               'original_queries_executed': len(original), 'portfolio_queries_executed': len(portfolio),
               'foreign_key_violations': 0, 'orphan_insert_rejected': foreign_key_rejected,
               'recorded_invoice_value': 98250, 'recorded_line_value': 80750, 'recorded_payments': 61950,
               'currency': 'not specified in the course materials',
               'data_quality_observations': {'invoice_header_line_variances': header_differences,
                    'line_arithmetic_errors': line_arithmetic, 'payment_status_variances': status_differences,
                    'duplicate_customer_name_groups': duplicate_names,
                    'customer_groups_by_name': 63, 'customer_groups_by_id': 78}}
    (ROOT / 'results/validation_summary.json').write_text(json.dumps(summary, indent=2) + '\n')
    print(json.dumps(summary, indent=2))


if __name__ == '__main__':
    main()
