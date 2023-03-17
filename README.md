# **First tutorial Vue 3 - Weather App**

https://www.youtube.com/watch?v=gUsBaB5ViAo&list=PL4cUxeGkcC9hfoy8vFQ5tbXO3vY0xhhUZ

## Description

This app allows you to track the weather in different cities around the world

## Notes and differences with respect to the tutorial
* I used Docker.

## Built with
- Docker 23.0
- Node 18.15
- Vue 3.2
- Vite v4.1
- Tailwindcss 3.2
- Font awesome icons 6.3

## Run With Docker

1. You have to download the repository 

    git clone https://github.com/demiancy/tutorial-vue-1.git

2. Use npm for install dependencies

    docker-compose run app npm install

3. Run docker container, with the next command you start the app in the port **3000** (http://localhost:3000)

    docker-compose up