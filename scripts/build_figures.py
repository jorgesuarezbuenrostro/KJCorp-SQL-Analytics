"""Build an exact schema diagram and charts from the exported SQL results."""
from pathlib import Path
import csv
import json
import shutil
import sqlite3
import subprocess

import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / 'assets'


def main():
    ASSETS.mkdir(exist_ok=True)
    schema = sqlite3.connect(':memory:')
    schema.executescript((ROOT / 'sql/sqlite/00_schema.sql').read_text())
    selected = {
        'Company': ['company_id', 'name'], 'Suppliers': ['supplier_id', 'company_id', 'name'],
        'Categories': ['category_id', 'name'], 'Products': ['product_id', 'company_id', 'category_id', 'supplier_id', 'name', 'price'],
        'Inventory': ['inventory_id', 'product_id', 'stock'], 'Customers': ['customer_id', 'company_id', 'name'],
        'Sales': ['sale_id', 'company_id', 'customer_id', 'sale_date', 'total', 'payment_status'],
        'Sales_Details': ['detail_id', 'sale_id', 'product_id', 'quantity', 'unit_price', 'subtotal'],
        'Payments': ['payment_id', 'sale_id', 'amount_paid', 'payment_date'],
        'Employees': ['employee_id', 'company_id', 'name', 'position']}
    dot = ['digraph KJCorp {', 'graph [rankdir=TB, bgcolor="white", ranksep=0.65, nodesep=0.30, splines=polyline, pad=0.25, fontname="DejaVu Sans", fontsize=20, label="KJCorp relational model: selected columns", labelloc=t];',
           'node [shape=record, style="rounded,filled", fillcolor="#eef5f8", color="#6b899b", fontname="DejaVu Sans", fontsize=12, margin="0.12,0.08"];',
           'edge [color="#688392", arrowsize=0.7];']
    relationships = []
    for table, columns in selected.items():
        fields = {row[1]: row for row in schema.execute(f'PRAGMA table_info({table})')}
        foreign = {row[3] for row in schema.execute(f'PRAGMA foreign_key_list({table})')}
        lines = []
        for column in columns:
            tag = ' PK' if fields[column][5] else (' FK' if column in foreign else '')
            lines.append(column + tag + r'\l')
        label = '{' + table + '|' + ''.join(lines) + '}'
        extra = ', fillcolor="#1d5b83", fontcolor="white"' if table == 'Company' else ''
        dot.append(f'{table} [label="{label}"{extra}];')
        for row in schema.execute(f'PRAGMA foreign_key_list({table})'):
            relationships.append((row[2], table))
    dot.extend(['{rank=same; Categories; Suppliers; Customers; Employees;}', '{rank=same; Products; Sales;}', '{rank=same; Inventory; Sales_Details; Payments;}'])
    dot.extend(f'{parent} -> {child};' for parent, child in relationships)
    dot.append('Company -> Categories [style=invis];')
    dot.append('}')
    dot_file = ROOT / 'docs/relational_model.dot'
    dot_file.write_text('\n'.join(dot) + '\n')
    if shutil.which('dot'):
        subprocess.run(['dot', '-Tpng', '-Gdpi=150', str(dot_file), '-o', str(ASSETS / 'relational_model.png')], check=True)
        subprocess.run(['dot', '-Tsvg', str(dot_file), '-o', str(ASSETS / 'relational_model.svg')], check=True)
    else:
        print('Graphviz is unavailable; the existing diagram is retained.')

    with (ROOT / 'results/portfolio/category_demand.csv').open(newline='') as handle:
        categories = list(csv.DictReader(handle))
    summary = json.loads((ROOT / 'results/validation_summary.json').read_text())
    plt.rcParams.update({'font.family': 'DejaVu Sans', 'font.size': 11, 'axes.spines.top': False, 'axes.spines.right': False})
    fig, axes = plt.subplots(1, 2, figsize=(12, 4.8))
    names = [row['category'] for row in categories][::-1]
    values = [int(row['units_sold']) for row in categories][::-1]
    axes[0].barh(names, values, color='#168a86', height=.6)
    for index, value in enumerate(values):
        axes[0].text(value + 2, index, str(value), va='center', fontweight='bold')
    axes[0].set_xlim(0, max(values)*1.2)
    axes[0].set_xlabel('Units in sale-detail records')
    axes[0].set_title('Which categories lead unit sales?', loc='left', fontweight='bold')
    measures = [summary['recorded_invoice_value'], summary['recorded_line_value'], summary['recorded_payments']]
    axes[1].barh(['Invoice headers', 'Sale-line subtotals', 'Payment amounts'][::-1], measures[::-1], color=['#a4bdcc', '#168a86', '#1d5b83'], height=.6)
    for index, value in enumerate(measures[::-1]):
        axes[1].text(value + 1200, index, f'{value:,.0f}', va='center', fontweight='bold')
    axes[1].set_xlim(0, max(measures)*1.27)
    axes[1].set_xlabel('Recorded amount units; currency unspecified')
    axes[1].ticklabel_format(style='plain', axis='x')
    axes[1].set_title('Choose the measure for the question', loc='left', fontweight='bold')
    fig.suptitle('From relational records to business questions', x=.02, ha='left', fontsize=16, fontweight='bold', color='#182f46')
    fig.text(.02, .01, 'Simulated course data. Header-to-line differences are retained and reported in the validation summary.', fontsize=9, color='#586b7d')
    fig.tight_layout(rect=[0, .05, 1, .97])
    fig.savefig(ASSETS / 'sql_business_overview.png', dpi=180, bbox_inches='tight', facecolor='white')
    plt.close(fig)
    print('Schema diagram and SQL result chart generated.')


if __name__ == '__main__':
    main()
