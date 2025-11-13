# data/clean_with_pandas.py
import pandas as pd

df = pd.read_csv('data/supply_chain_data_raw.csv')

# Rename long header names to safe names
df = df.rename(columns=lambda c: c.strip().replace(' ', '_').replace('/', '_').replace('-', '_'))

# Drop duplicates on SKU
if 'SKU' in df.columns:
    df = df.drop_duplicates(subset=['SKU'])

# Fix negative numbers
num_cols = ['Price','Stock_levels','Number_of_products_sold','Costs','TotalCosts']  # adjust to actual names
for col in num_cols:
    if col in df.columns:
        df.loc[df[col] < 0, col] = pd.NA

# Standardize strings
for col in ['Customer_demographics','Inspection_results']:
    if col in df.columns:
        df[col] = df[col].str.upper().str.strip()

# Derived cols
if 'Price' in df.columns and 'Stock_levels' in df.columns:
    df['InventoryValue'] = df['Price'] * df['Stock_levels']
if 'Number_of_products_sold' in df.columns and 'Stock_levels' in df.columns:
    df['DaysInventoryRemaining'] = df.apply(
        lambda r: (r['Stock_levels']/(r['Number_of_products_sold']/30))
        if r['Number_of_products_sold'] and r['Number_of_products_sold'] > 0 else pd.NA, axis=1)

df.to_csv('data/supply_chain_data_cleaned.csv', index=False)
print('Saved data/supply_chain_data_cleaned.csv')
