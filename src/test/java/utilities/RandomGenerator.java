package utilities;

import net.datafaker.Faker;

public class RandomGenerator {

    static Faker faker = new Faker();

    public static String getname(){
        return faker.name().fullName();
    }

    public static String getnum(int count){
        return faker.number().digits(count);
    }
}
