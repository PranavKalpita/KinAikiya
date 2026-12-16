---
name: test-conventions
description: Testing conventions for KinAikya — xUnit + FluentAssertions, naming, integration tests with WebApplicationFactory and in-memory SQLite, and the human quality threshold for "good enough to ship". Use when writing or judging tests.
---
# Testing conventions

## Naming and layout
`tests/KinAikya.UnitTests/<Area>/<Class>Tests.cs` · `tests/KinAikya.IntegrationTests/<Feature>Tests.cs`
Method names: `Method_Scenario_ExpectedResult`, e.g. `Record_ZeroAmount_ReturnsValidationError`.

## Unit test shape
```csharp
public class HealthScoreCalculatorTests
{
    [Fact] // protects against: dividing by zero when a family has no income yet
    public void Calculate_NoIncome_ReturnsZeroSavingsComponent_NotException()
    {
        var result = HealthScoreCalculator.Calculate(FamilyFinancials.Empty);
        result.Savings.Score.Should().Be(0);
        result.Total.Should().BeInRange(0, 100);
    }
}
```

## Integration tests
Use `WebApplicationFactory<Program>` with SQLite **in-memory** (open a shared connection so it lives for the test).
Seed with builders, call the real HTTP endpoints, assert on status code AND body.

## Must-cover list for this domain
Zero and negative amounts · paise rounding · exactly-on-the-boundary values (the 20% savings line, the 40% EMI line, the 6-month emergency fund line) ·
duplicate rows across overlapping statements · re-upload adds zero rows · image-only PDF rejected, nothing half-imported · password-protected PDF (password not stored) · each issuer's date and amount formats (`Dr/Cr`, commas, lakh grouping) · internal transfer between two family accounts excluded from income and expense · unknown counterparty stays null · masker removes names, account numbers, phones, VPAs before an AI call · AI returns invalid JSON · transaction at IST midnight (UTC date differs) · empty family · a child/senior role hitting an admin-only endpoint · cross-family data access (must be 404/403).

## Quality threshold (what "good enough to ship" means here)
1. Every acceptance criterion has a test. 2. Every boundary has a test on each side. 3. No test passes regardless of implementation.
4. Failure paths asserted, not just success. 5. Suite is deterministic (no real clock, no network, no shared state).
The human spot-checks a sample of the AI's tests against this list. The AI then refines. The human approves.

## Mocks
Never call the real Claude API in tests: hide it behind `IAiClient` and use a fake. Use a fixed `IClock`.
