package Runner;

import net.datafaker.Faker;

public class Datafaker {
    public static void main(String args[]){
        Faker faker = new Faker();
        System.out.println( faker.name().fullName());
        System.out.println( faker.number().digits(4));
    }
}