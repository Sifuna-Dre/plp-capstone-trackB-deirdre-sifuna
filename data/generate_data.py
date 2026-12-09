import numpy as np
import pandas as pd
from pathlib import Path

# Reproducible synthetic data generation
rng = np.random.default_rng(77)

# Save generated files in data/raw/
OUTPUT_DIR = Path(__file__).resolve().parent / "raw"
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

# Users
users = pd.DataFrame({
    "user_id": range(1, 3001),
    "signup_date": (
        pd.to_datetime("2026-01-01")
        + pd.to_timedelta(rng.integers(0, 120, 3000), unit="D")
    ).strftime("%Y-%m-%d"),
    "county": rng.choice(
        ["Nairobi", "Mombasa", "Kisumu", "Nakuru", "Eldoret"], 3000
    ),
    "acquisition_channel": rng.choice(
        ["Referral", "Social", "Agent", "Search"], 3000
    ),
})

# Transactions
m = 12000

transactions = pd.DataFrame({
    "txn_id": range(1, m + 1),
    "user_id": rng.integers(1, 3001, m),
    "txn_date": (
        pd.to_datetime("2026-01-15")
        + pd.to_timedelta(rng.integers(0, 150, m), unit="D")
    ).strftime("%Y-%m-%d"),
    "product": rng.choice(
        ["Airtime", "Bill Pay", "Send Money", "Merchant Pay"],
        m,
        p=[0.30, 0.20, 0.35, 0.15]
    ),
    "amount": rng.lognormal(6.8, 0.9, m).round(0),
})

# A/B experiment
experiment = pd.DataFrame({
    "user_id": range(1, 3001),
    "group": rng.choice(["A", "B"], 3000)
})

is_b = experiment["group"] == "B"

experiment["converted"] = np.where(
    is_b,
    rng.random(3000) < 0.14,
    rng.random(3000) < 0.11
).astype(int)

# Export datasets
users.to_csv(OUTPUT_DIR / "users.csv", index=False)
transactions.to_csv(OUTPUT_DIR / "transactions.csv", index=False)
experiment.to_csv(OUTPUT_DIR / "experiment.csv", index=False)

print("Synthetic datasets generated successfully.")
print("Users:", users.shape)
print("Transactions:", transactions.shape)
print("Experiment:", experiment.shape)
print("Output directory:", OUTPUT_DIR)
