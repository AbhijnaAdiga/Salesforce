global class CustomerSoapService {

    webservice static String createCustomer(String customerName) {

        Account acc = new Account();
        acc.Name = customerName;
        insert acc;

        return acc.Id;
    }
}