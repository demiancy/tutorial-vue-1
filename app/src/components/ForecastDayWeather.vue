<template>
  <div class="max-w-screen-md w-full py-3">
    <div class="mx-8 text-white">
      <h2 class="mb-4">{{ title }}</h2>
      <div class="flex gap-10 overflow-x-scroll">
        <div
          v-for="weatherItem in data"
          :key="weatherItem.dt"
          class="flex flex-col gap-4 items-center"
        >
          <p class="whitespace-nowrap text-md">
            {{
              new Date(
                weatherItem.currentTime
              ).toLocaleTimeString("en-us", {
                hour: "numeric",
              })
            }}
          </p>
          <img
            class="w-auto h-[50px] object-cover"
            :src="
              `https://openweathermap.org/img/wn/${weatherItem.weather[0].icon}@2x.png`
            "
            alt=""
          />
          <p class="text-xl">
            {{ Math.round(weatherItem.main.temp) }}&deg;
          </p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
  import { ref } from "vue"

  const props = defineProps({
    data: {
      type: [Array, Object]
    },
    date: {
      type: [String]
    }
  })

  const title = ref(new Date(props.date).toLocaleDateString(
    "en-us",
    {
      weekday: "short",
      day: "2-digit",
      month: "long",
    }
  ))
</script>