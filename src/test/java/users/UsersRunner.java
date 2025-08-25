package users;

import com.intuit.karate.junit5.Karate;

public class UsersRunner {
    @Karate.Test
    Karate testGetUsersFeature() {
        return Karate.run("PutUsersOutline").relativeTo(getClass());
    }
}