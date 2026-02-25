public class LeadScoreHandler {

    public static void afterSave(List<Lead_Extended__c> records){

        List<Task> tasks = new List<Task>();

        for(Lead_Extended__c rec : records){

            if(rec.Score__c >= 80){

                Task t = new Task();
                t.Subject = 'Hot Lead Followup';
                t.Priority = 'High';
                t.Status = 'Not Started';
                t.ActivityDate = Date.today().addDays(1);
                t.WhatId = rec.Id;

                tasks.add(t);
            }
        }

        if(!tasks.isEmpty())
            insert tasks;
    }
}