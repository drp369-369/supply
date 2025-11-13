import pandas as pd
df = pd.read_csv('data/supply_chain_data_raw.csv')
print(df.shape)
print(df.columns.tolist())
print(df.dtypes)
print(df.describe(include='all').transpose().head(40))
df.to_csv('data/_preview_head.csv', index=False)  # optional
