<template>
  <div class="flex flex-col flex-1 items-center">
    <div
      v-if="route.query.preview"
      class="text-white p-4 bg-weather-secondary w-full text-center"
    >
      <p>
        You are currently previewing this city, click the "+"
        icon to start tracking this city.
      </p>
    </div>

    <CurrentWeather
      :lat="route.query.lat" 
      :lng="route.query.lng"
      :city="route.params.city"
    />

    <div class="w-full">
      <div class="mx-8 text-white">
        <div 
          v-for="(day, index) in weatherData" 
          :key="index"
          class="flex w-full flex-col flex-1 items-center mb-4"
        >
          <hr class="border-white border-opacity-10 border w-full mb-4 mt-4"/>

          <ForecastDayWeather
            :data="day"
            :date="index"
          />
        </div>
      </div>
    </div>

    <div
      class="flex items-center gap-2 py-12 text-white cursor-pointer duration-150 hover:text-red-500"
      @click="removeCity"
    >
      <i class="fa-solid fa-trash"></i>
      <p>Remove City</p>
    </div>

  </div>
</template>
  
<script setup>
  import axios from "axios"
  import { useRoute, useRouter } from "vue-router"
  import CurrentWeather from "./CurrentWeather.vue"
  import ForecastDayWeather from "./ForecastDayWeather.vue"

  const route  = useRoute()
  const router = useRouter()

  const getWeatherData = async () => {
    try {
      const openweathermapAPIKey = import.meta.env.VITE_WEATHER_APP_OPENWEATHERMAP_KEY
      const openweathermapAPIUrl = import.meta.env.VITE_WEATHER_APP_OPENWEATHERMAP_URL
      const localOffset          = new Date().getTimezoneOffset() * 60000
      let forecast               = {}

      const weatherData = await axios.get(
        `${openweathermapAPIUrl}/data/2.5/forecast?lat=${route.query.lat}&lon=${route.query.lng}&units=metric&appid=${openweathermapAPIKey}`
      );

      weatherData.data.list.forEach((item, key) => {
        const utc         = item.dt * 1000 + localOffset
        const currentTime = utc + 1000 * weatherData.data.city.timezone
        const date        = new Date(currentTime).toLocaleDateString("en-us")
        item.currentTime  = currentTime

        if ((date in forecast === false)) {
          forecast[date] = []
        }

        forecast[date].push(item)
      })

      // Flicker Delay
      await new Promise((res) => setTimeout(res, 1000))

      return forecast
    } catch (err) {
      console.log(err);
    }
  }
  
  const weatherData = await getWeatherData()

  const removeCity = () => {
    const cities = JSON.parse(localStorage.getItem("savedCities"))

    const updatedCities = cities.filter(
      (city) => city.id !== route.query.id
    )

    localStorage.setItem(
      "savedCities",
      JSON.stringify(updatedCities)
    )

    router.push({
      name: "home",
    })
  }
</script>