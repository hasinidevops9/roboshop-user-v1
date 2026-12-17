component = user

.PHONY: build run docker-build db-init clean

build:
	npm install

run:
	MONGO_URL=mongodb://localhost:27017/users node server.js

docker-build:
	docker build -t 241227969816.dkr.ecr.us-east-1.amazonaws.com/$(component) .
	docker push 241227969816.dkr.ecr.us-east-1.amazonaws.com/$(component):latest

db-init:
	mongosh --host $${MONGO_HOST:-localhost} < db/master-data.js

clean:
	rm -rf node_modules

helm-install:
	helm repo add roboshop s3://rdbh3-helm/ --force-update
	helm repo update
	helm upgrade -i $(component) roboshop/roboshop -f helm/$(env).yaml