package fr.bounhh.springangularragllm;

import org.springframework.boot.SpringApplication;

public class TestSpringAngularRagLlmApplication {

    public static void main(String[] args) {
        SpringApplication.from(SpringAngularRagLlmApplication::main).with(TestcontainersConfiguration.class).run(args);
    }

}
