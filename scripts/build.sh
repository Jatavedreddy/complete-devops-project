#!/bin/bash
echo "=== DevOps Calculator Build ==="

# 1. Compile the code
echo "Compiling..."
javac src/main/java/com/devops/Calculator.java
if [ $? -ne 0 ]; then echo "Compilation failed"; exit 1; fi

# 2. Run the tests
echo "Running Tests..."
javac -cp src/main/java src/test/java/com/devops/CalculatorTest.java
java -cp src/main/java:src/test/java com.devops.CalculatorTest
if [ $? -ne 0 ]; then echo "Tests Failed!"; exit 1; fi

# 3. Package into a JAR file
echo "Packaging..."
jar cfe calculator.jar com.devops.Calculator -C src/main/java .
echo "Build Success! Artifact: calculator.jar"
