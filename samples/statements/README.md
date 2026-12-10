# Synthetic sample statements

All data here is **made up** (names, account numbers, merchants' amounts, balances). Narrations imitate the *style* of each issuer so parsers
and classifiers can be built and measured. Never put real statements in this repository. Period: September 2026 (plus a few October rows).

## The demo family (Menon household)
| Member | Role | Files |
|---|---|---|
| Ravi Menon | Family Admin | `sbi_savings.csv` (Sep), `sbi_savings_text.pdf` (1–15 Oct, text PDF) |
| Meera Menon | Adult member | `hdfc_savings.csv`, `overlap_hdfc_savings_part2.csv`, `hdfc_credit_card.csv` |
| Arjun Menon | Adult member | `icici_savings.csv`, `icici_credit_card.csv` |
| Lakshmi Menon | Senior | `axis_savings.xlsx` (Excel, with a header block above the table) |
| Kavya Menon | Child | `dbs_savings.csv` |
| — | — | `bad_scanned.pdf` (image-only PDF: must be rejected) |

## Layouts the parsers must handle
| Issuer / file | Header row | Dates | Amounts |
|---|---|---|---|
| SBI CSV | 6 preamble lines, then `Txn Date, Value Date, Description, Ref No./Cheque No., Debit, Credit, Balance` | `1 Sep 2026` | separate Debit/Credit, lakh commas (`1,20,000.00`) |
| SBI text PDF | table inside a PDF: `Txn Date, Description, Debit, Credit, Balance` | `1 Oct 2026` | lakh commas |
| HDFC CSV | `Date, Narration, Chq./Ref.No., Value Dt, Withdrawal Amt., Deposit Amt., Closing Balance` | `01/09/26` (2-digit year) | no commas |
| ICICI CSV | `S No., Value Date, Transaction Date, Cheque Number, Transaction Remarks, Withdrawal Amount (INR ), Deposit Amount (INR ), Balance (INR )` | `01/09/2026` | `0.0` for the unused side |
| Axis XLSX | 5 preamble rows, then `SRL NO, Tran Date, CHQNO, PARTICULARS, DR, CR, BAL, SOL` | `01-09-2026` | numeric cells |
| DBS CSV | `Date, Description, Debit, Credit, Balance` | `10 Sep 2026` | lakh commas |
| HDFC credit card CSV | `Date, Transaction Description, Amount (in Rs.)` | `02/09/2026`, one row carries a time (`01/10/2026 00:35`) | credits end with ` Cr` |
| ICICI credit card CSV | `Date, Transaction Details, Reference Number, Amount (INR)` | `03/09/2026` | credits end with ` CR` |

## What the files are built to test
- **Types** (BR-03): UPI, NEFT/IMPS (net banking), account to account, POS, online card, ATM, cheque, auto-debit, charges and interest.
- **Unknown stays unknown** (BR-04): rows to a bare mobile-number VPA, an auto-rickshaw, a temple, a cheque to an individual and `PAYU*XYZ SERVICES` have no confident counterparty; the expected counterparty is blank and review is expected.
- **Internal transfers** (BR-07): SBI→HDFC NEFT (25,000), SBI→Axis IMPS (10,000), SBI→DBS UPI (2,000), Axis→DBS UPI (1,000), and two credit-card bill payments (HDFC 14,200 and ICICI 9,800) each appear on both sides within two days. Arjun→Ravi UPI (3,000) appears on one side only, but the narration names a family member, so it must still be recognised as an internal transfer. All are flagged `internal_transfer = yes` in `labels.csv` and must be excluded from income and expense.
- **Duplicates** (BR-07): `overlap_hdfc_savings_part2.csv` repeats the last 8 rows of `hdfc_savings.csv` and adds 5 new October rows. Uploading both must add each row once. Re-uploading any file must add zero rows.
- **IST midnight**: the HDFC card row at `01/10/2026 00:35` belongs to **October** in IST (in UTC it falls on 30 September).
- **Rejection**: `bad_scanned.pdf` has no text layer; the import must reject it with a reason and import nothing.
- **Recurring** (BR-04): Netflix (Sep and Oct, plus the card), SBI home-loan EMI and rent (Sep and Oct), SIPs, LIC premium.
- **Insurance and loan context for the wizard/summary**: LIC and a health premium (HDFC ERGO) appear as auto-debits; a home-loan EMI of ₹32,400 is on Ravi's account.

## labels.csv (the answer key)
One row per statement row: `file, row, date, narration, amount_paise_signed, expected_type, expected_counterparty, expected_category, internal_transfer`.
Types: `UPI, NET_BANKING, ACCOUNT_TO_ACCOUNT, POS, ONLINE_CARD, ATM, CHEQUE, AUTO_DEBIT, CHARGES_INTEREST, OTHER`.
Categories come from the fixed list in the `indian-finance-domain` skill. Use it to compute type and category accuracy per issuer (`docs/evals/classification-and-summary.md`).
`overlap_hdfc_savings_part2.csv` rows repeat labels from `hdfc_savings.csv` by design.
Amounts are signed (credit +, debit −) in paise.

## Regenerating
These files were produced by a script; the narrations use random reference numbers, so regenerating changes the numbers but not the structure. Ask the trainer before changing the files: the answer key must stay in step with them.
