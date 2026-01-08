package com.devops;

public class CalculatorTest {
    public static void main(String[] args) {
        Calculator calc = new Calculator();
        int passed = 0;
        int failed = 0;
        
        System.out.println("Running Tests...");

        // Test 1: Addition
        if (calc.add(5, 3) == 8) {
            System.out.println("✅ Addition passed");
            passed++;
        } else {
            System.out.println("❌ Addition failed");
            failed++;
        }

        // Test 2: Division
        try {
            calc.divide(10, 2);
            System.out.println("✅ Division passed");
            passed++;
        } catch (Exception e) {
            System.out.println("❌ Division failed");
            failed++;
        }

        System.out.println("\nSummary: Passed: " + passed + ", Failed: " + failed);
        
        // Return exit code 1 if anything failed (Tells Jenkins to stop)
        if (failed > 0) System.exit(1);
    }
}
