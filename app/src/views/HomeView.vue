<template>
  <main class="container text-white">
    <div class="pt-4 mb-8 relative">
      <input
        type="text"
        v-model="searchQuery"
        @input="getSearchResults"
        placeholder="Search for a city or state"
        class="py-2 px-1 w-full bg-transparent border-b focus:border-weather-secondary focus:outline-none focus:shadow-[0px_1px_0_0_#004E71]"
      />
      <ul
        class="absolute bg-weather-secondary text-white w-full shadow-md py-2 px-1 top-[66px]"
        v-if="maptilerSearchResults"
      >
        <li
          v-for="searchResult in maptilerSearchResults"
          :key="searchResult.id"
          class="py-2 cursor-pointer"
          @click="previewCity(searchResult)"
        >
          {{ searchResult.place_name_en }}
        </li>
      </ul>
    </div>
  </main>
</template>

<script setup>
  import { ref } from "vue";
  import axios from "axios";

  const searchQuery           = ref("");
  const queryTimeout          = ref(null);
  const maptilerSearchResults = ref(null);

  const getSearchResults = () => {
    clearTimeout(queryTimeout.value);

    queryTimeout.value = setTimeout(async () => {
      const maptilerAPIKey = import.meta.env.VITE_WEATHER_APP_MAPTILER_KEY;
      const maptilerAPIUrl = import.meta.env.VITE_WEATHER_APP_MAPTILER_URL;

      if (searchQuery.value !== "") {
        const result = await axios.get(
          `${maptilerAPIUrl}/geocoding/${searchQuery.value}.json?key=${maptilerAPIKey}&types=place&limit=5&language=en`
        );

        maptilerSearchResults.value = result.data.features;
        return;
      }
      maptilerSearchResults.value = null;
    }, 300);
  };
</script>

<style lang="scss" scoped>

</style>
