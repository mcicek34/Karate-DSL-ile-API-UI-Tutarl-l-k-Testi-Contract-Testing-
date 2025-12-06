package runners;

import com.intuit.karate.junit5.Karate;

class RoomApiUiContractRunner {

    @Karate.Test
    Karate testE2E() {
        return Karate.run("classpath:e2e/room-api-ui-contract.feature");
    }
}
