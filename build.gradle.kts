plugins { base }

tasks.register("test") {
    group = "verification"
    description = "Runs the backend Cucumber contract suite."
    dependsOn(":backend:test")
}

tasks.named("check") { dependsOn(":backend:check") }
