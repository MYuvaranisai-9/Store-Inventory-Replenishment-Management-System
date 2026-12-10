@isTest
private class ProductStockStatusTriggerTest {

    @isTest
    static void testLowStock() {
        Product__c p = new Product__c(
            Name = 'Test Rice',
            Available_Quantity__c = 5,
            Reorder_Level__c = 10
        );

        insert p;

        p = [
            SELECT Stock_Status__c
            FROM Product__c
            WHERE Id = :p.Id
        ];

        System.assertEquals('Low Stock', p.Stock_Status__c);
    }

    @isTest
    static void testInStock() {
        Product__c p = new Product__c(
            Name = 'Test Oil',
            Available_Quantity__c = 20,
            Reorder_Level__c = 10
        );

        insert p;

        p = [
            SELECT Stock_Status__c
            FROM Product__c
            WHERE Id = :p.Id
        ];

        System.assertEquals('In Stock', p.Stock_Status__c);
    }
}
