FROM 897729126217.dkr.ecr.ap-south-1.amazonaws.com/aws-demo:latest

WORKDIR /app

COPY . /app

RUN mvn clean install -DskipTests

EXPOSE 8080

CMD ["java" , "-jar" , "/app/target/aws-demo-0.0.1-SNAPSHOT.jar"]
