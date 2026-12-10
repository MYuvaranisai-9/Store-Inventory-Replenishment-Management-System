trigger ProductStockStatusTrigger on Product__c (before insert, before update) {
    for (Product__c p : Trigger.new) {
        if (p.Available_Quantity__c != null &&
            p.Reorder_Level__c != null &&
            p.Available_Quantity__c <= p.Reorder_Level__c) {

            p.Stock_Status__c = 'Low Stock';

        } else {
            p.Stock_Status__c = 'In Stock';
        }
    }
}
