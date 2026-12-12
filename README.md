# **First tutorial Vue 3 - Weather App**

https://www.youtube.com/watch?v=gUsBaB5ViAo&list=PL4cUxeGkcC9hfoy8vFQ5tbXO3vY0xhhUZ

## Description

This app allows you to track the weather in different places around the world

## Notes and differences with respect to the tutorial
* I used Docker.
* I used MapTiler instead of Mapbox.
* I used DontEnv.
* I use the free Openweathermap service, that's why 2 calls are used instead of one and the view was modified based on this change
* I separated the view in more components

## Built with
- Docker v23.0
- Node v18.15
- Vue v3.2
- Vite v4.1
- Tailwindcss v3.2
- Font awesome icons v6.3
- MapTiler Api
- Openweathermap Api

## API Keys

This app consumes two third-party APIs (**MapTiler** for geocoding and **OpenWeatherMap**
for weather data). No real keys are stored in this repository: you must provide your own
through an `app/.env` file (see `app/.env.example` for the expected variables).

## Run With Docker

1. You have to download the repository 

    git clone https://github.com/demiancy/tutorial-vue-1.git

2. Use npm for install dependencies

    docker-compose run app npm install

3. Create and setting .env file, for this you can use env.example 

4. Run docker container, with the next command you start the app in the port **3000** (http://localhost:3000)

    docker-compose up
