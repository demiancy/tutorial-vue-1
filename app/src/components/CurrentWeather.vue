<template>
  <div class="flex flex-col items-center text-white pt-12">
    <h1 class="text-4xl mb-2">{{ city }}</h1>
    <p class="text-sm mb-12">
      {{
        new Date(weatherData.currentTime).toLocaleDateString(
          "en-us",
          {
            weekday: "short",
            day: "2-digit",
            month: "long",
          }
        )
      }}
      {{
        new Date(weatherData.currentTime).toLocaleTimeString(
          "en-us",
          {
            timeStyle: "short",
          }
        )
      }}
    </p>
    <p class="text-8xl mb-8">
      {{ Math.round(weatherData.main.temp) }}&deg;
    </p>
    <p>
      Feels like
      {{ Math.round(weatherData.main.feels_like) }} &deg;
    </p>
    <p class="capitalize">
      {{ weatherData.weather[0].description }}
    </p>
    <img
      class="w-[150px] h-auto"
      :src="
        `https://openweathermap.org/img/wn/${weatherData.weather[0].icon}@2x.png`
      "
      alt=""
    />
  </div>
</template>

<script setup>
  import axios from "axios"

  const props = defineProps({
    lat: {
      type: [String]
    },
    lng: {
      type: [String]
    },
    city: {
      type: [String]
    }
  })

  const getWeatherData = async () => {
    try {
      const openweathermapAPIKey = import.meta.env.VITE_WEATHER_APP_OPENWEATHERMAP_KEY
      const openweathermapAPIUrl = import.meta.env.VITE_WEATHER_APP_OPENWEATHERMAP_URL

      const weatherData = await axios.get(
        `${openweathermapAPIUrl}/data/2.5/weather?lat=${props.lat}&lon=${props.lng}&units=metric&appid=${openweathermapAPIKey}`
      );

      // cal current date & time
      const localOffset            = new Date().getTimezoneOffset() * 60000
      const utc                    = weatherData.data.dt * 1000 + localOffset
      weatherData.data.currentTime = utc + 1000 * weatherData.data.timezone

      return weatherData.data
    } catch (err) {
      console.log(err);
    }
  };
  
  const weatherData = await getWeatherData()
</script>

<style lang="scss" scoped>

</style>