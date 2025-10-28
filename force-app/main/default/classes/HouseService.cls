public with sharing class HouseService {
    @AuraEnabled(cacheable=true)
    public static List<House__c> getRecords() {
        try {
            // Create a list of House records from a SOQL query
            List<House__c> lstHouses = [
                SELECT
                   Id,
                   Name,
                   Address__c,
                   State__c,
                   City__c,
                   Zip__c
                   FROM House__c
                   WITH USER_MODE
                   ORDER BY CreatedDate
                   LIMIT 10
                ];

                System.debug('Ciao');
                  
                    for (integer i=0;i<lstHouses.size();i++) {
                        System.debug('Name: ' + lstHouses[i].Name + ', City: ' + lstHouses[i].City__c);
                    }
                    

                for(House__c house: lstHouses)  
                {
                    if(house.city__c == 'Boston')
                    {
                    System.debug('Name: ' + house.Name);
                    }
                }

                  return lstHouses;
        }
        // Code to handle exception
        catch (Exception e) {
           throw new AuraHandledException(e.getMessage());
        }
    }
    public static void mapsample () {
            // Populate map from SOQL query
            Map<ID, Account> m = new Map<ID, Account>([SELECT Id, Name FROM Account LIMIT 10]);
            // After populating the map, iterate through the map entries
            for (Account a : m.values()) {
                System.debug('Name: ' + a.Name);
            }
    }
    public static void newmethod () {
            List<House__c> lstHouses = [SELECT Name, Address__c, Zip__c FROM House__c];
            Map<String, House__c> maphouse = new Map<String, House__c>();

            for (House__c house : lstHouses) {
                maphouse.put(house.Name + house.Address__c+ house.Zip__c, house);
            }
            for(House__c casa: maphouse.values()) 
            {
                System.debug('Name: ' + casa.Name + ', Address: ' + casa.Address__c + ', Zip: ' + casa.Zip__c);
            }
    }
}