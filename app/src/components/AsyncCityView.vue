<template>
  <div></div>
</template>
  
<script setup>
  import axios from "axios"
  import { useRoute } from "vue-router"

  const route = useRoute();

  const getWeatherData = async () => {
    try {
      const openweathermapAPIKey = import.meta.env.VITE_WEATHER_APP_OPENWEATHERMAP_KEY
      const openweathermapAPIUrl = import.meta.env.VITE_WEATHER_APP_OPENWEATHERMAP_URL

      const weatherData = await axios.get(
        `${openweathermapAPIUrl}/data/2.5/weather?lat=${route.query.lat}&lon=${route.query.lng}&appid=${openweathermapAPIKey}`
      );

      return weatherData.data;
    } catch (err) {
      console.log(err);
    }
  };
  
  const weatherData = await getWeatherData();
</script>