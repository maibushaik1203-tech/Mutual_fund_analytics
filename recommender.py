
import pandas as pd

def recommend_funds(risk_appetite):
    funds = pd.read_csv("data/processed/fund_scorecard.csv")
    master = pd.read_csv("data/processed/fund_master_cleaned.csv")

    funds = funds.merge(
        master[["amfi_code", "risk_category"]],
        on="amfi_code",
        how="left"
    )

    risk_map = {
        "Low": ["Low"],
        "Moderate": ["Moderate", "Moderately High"],
        "High": ["High", "Very High"]
    }

    result = funds[funds["risk_category"].isin(risk_map[risk_appetite])]
    result = result.sort_values("Sharpe_Ratio", ascending=False).head(3)

    print(result[["scheme_name", "risk_category", "Sharpe_Ratio"]])

if __name__ == "__main__":
    choice = input("Enter risk appetite (Low/Moderate/High): ")
    recommend_funds(choice)
