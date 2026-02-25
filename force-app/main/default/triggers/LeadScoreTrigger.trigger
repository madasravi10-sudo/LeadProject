trigger LeadScoreTrigger on Lead_Extended__c (before insert, before update) {

    Id queueId = [SELECT Id FROM Group WHERE Name = 'Hot Leads Queue' LIMIT 1].Id;

    for(Lead_Extended__c rec : Trigger.new){

        if(rec.Score__c >= 80){
            rec.OwnerId = queueId;
        }
    }
}