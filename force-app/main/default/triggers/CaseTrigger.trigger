trigger CaseTrigger on Case (before update) {

    if (Trigger.isBefore && Trigger.isUpdate) {
        CaseTriggerHandler.handleBeforeUpdate(
            Trigger.new,
            Trigger.oldMap
        );
    }
}