
import pandas as pd

def clean_pesapap_data(users, transactions, experiment):
    users = users.copy()
    transactions = transactions.copy()
    experiment = experiment.copy()
    log = []

    def record(dataset, step, before, after, reason):
        log.append({
            "Dataset": dataset,
            "Cleaning step": step,
            "Rows before": before,
            "Rows after": after,
            "Rows removed": before - after,
            "Reason": reason
        })

    before = len(users)
    users["signup_date"] = pd.to_datetime(
        users["signup_date"], errors="coerce"
    )
    users["county"] = users["county"].astype("string").str.strip()
    users["acquisition_channel"] = (
        users["acquisition_channel"].astype("string").str.strip()
    )
    users = users.drop_duplicates(subset=["user_id"])
    users = users.dropna(subset=[
        "user_id", "signup_date", "county", "acquisition_channel"
    ])
    users = users[
        (users["user_id"] > 0) &
        (users["county"] != "") &
        (users["acquisition_channel"] != "")
    ].copy()
    record("users", "Remove duplicate/invalid records",
           before, len(users), "Validate IDs, dates and categories")

    valid_ids = set(users["user_id"])

    before = len(transactions)
    transactions["txn_date"] = pd.to_datetime(
        transactions["txn_date"], errors="coerce"
    )
    transactions["amount"] = pd.to_numeric(
        transactions["amount"], errors="coerce"
    )
    transactions["product"] = (
        transactions["product"].astype("string").str.strip()
    )
    transactions = transactions.drop_duplicates(subset=["txn_id"])
    transactions = transactions.dropna(subset=[
        "txn_id", "user_id", "txn_date", "product", "amount"
    ])
    transactions = transactions[
        (transactions["txn_id"] > 0) &
        (transactions["user_id"].isin(valid_ids)) &
        (transactions["amount"] > 0) &
        (transactions["product"] != "")
    ].copy()
    record("transactions", "Remove duplicate/invalid transactions",
           before, len(transactions), "Validate IDs, amounts and fields")

    before = len(transactions)
    transactions = transactions.merge(
        users[["user_id", "signup_date"]],
        on="user_id", how="inner", validate="many_to_one"
    )
    transactions = transactions[
        transactions["txn_date"] >= transactions["signup_date"]
    ].copy()
    transactions = transactions.drop(columns=["signup_date"])
    record("transactions", "Enforce post-signup dates",
           before, len(transactions),
           "Exclude transactions before user signup")

    before = len(experiment)
    experiment["group"] = (
        experiment["group"].astype("string").str.strip().str.upper()
    )
    experiment["converted"] = pd.to_numeric(
        experiment["converted"], errors="coerce"
    )
    experiment = experiment.drop_duplicates(subset=["user_id"])
    experiment = experiment.dropna(
        subset=["user_id", "group", "converted"]
    )
    experiment = experiment[
        (experiment["user_id"].isin(valid_ids)) &
        (experiment["group"].isin(["A", "B"])) &
        (experiment["converted"].isin([0, 1]))
    ].copy()
    experiment["converted"] = experiment["converted"].astype(int)
    record("experiment", "Remove duplicate/invalid records",
           before, len(experiment), "Validate users, groups and conversion")

    clean_data = {
        "users": users.reset_index(drop=True),
        "transactions": transactions.reset_index(drop=True),
        "experiment": experiment.reset_index(drop=True)
    }
    return clean_data, pd.DataFrame(log)
