public with sharing class AccountOpportunityController {
    public final Account account;
    private final List<Opportunity> opportunities;

    public AccountOpportunityController(ApexPages.StandardController controller) {
        Id accountId = controller.getId();
        account = [SELECT Id, Name FROM Account WHERE Id = :accountId];
        opportunities = [
            SELECT Id, Name, StageName, CloseDate, Amount, Probability, Type
            FROM Opportunity
            WHERE AccountId = :accountId
            ORDER BY CloseDate DESC NULLS LAST
        ];
    }

    public List<Opportunity> getOpportunities() {
        return opportunities;
    }

    public Boolean getHasOpportunities() {
        return opportunities != null && !opportunities.isEmpty();
    }
}