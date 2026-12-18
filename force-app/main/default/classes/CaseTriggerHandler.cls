public class CaseTriggerHandler {

    public static void handleBeforeUpdate(
        List<Case> newCases,
        Map<Id, Case> oldCaseMap
    ) {
        for (Case newCase : newCases) {
            Case oldCase = oldCaseMap.get(newCase.Id);

            // Prevent reopening a resolved case without a reason
            if (oldCase.Status == 'Resolved'
                && newCase.Status != 'Resolved'
                && String.isBlank(newCase.Description)) {

                newCase.addError(
                    'Please provide a description before reopening a resolved case.'
                );
            }
        }
    }
}