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
        <p 
          class="py-2" 
          v-if="searchError"
        >
          Sorry, something went wrong, please try again.
        </p>
        <p
          class="py-2"
          v-if="!searchError && maptilerSearchResults.length === 0"
        >
          No results match your query, try a different term.
        </p>
        <template v-else>
          <li
            v-for="searchResult in maptilerSearchResults"
            :key="searchResult.id"
            class="py-2 cursor-pointer"
            @click="previewCity(searchResult)"
          >
            {{ searchResult.place_name_en }}
          </li>
        </template>
      </ul>
    </div>

    <div class="flex flex-col gap-4">
      <Suspense>
        <CityList/>
        <template #fallback>
          <CityCardSkeleton />
        </template>
      </Suspense>
    </div>
  </main>
</template>

<script setup>
  import { ref } from "vue"
  import axios from "axios"
  import { useRouter } from "vue-router"
  import CityList from "../components/CityList.vue"
  import CityCardSkeleton from "../components/CityCardSkeleton.vue"
  
  const router                = useRouter();
  const searchQuery           = ref("");
  const queryTimeout          = ref(null);
  const maptilerSearchResults = ref(null);
  const searchError           = ref(null);

  const previewCity = (searchResult) => {
    const [city, state] = searchResult.place_name.split(',');
    router.push({
      name: 'cityView',
      params: { state: state.replaceAll(' ', ''), city: city },
      query: {
        lat: searchResult.geometry.coordinates[1],
        lng: searchResult.geometry.coordinates[0],
        preview: true,
      },
    });
  };

  const getSearchResults = () => {
    clearTimeout(queryTimeout.value);

    queryTimeout.value = setTimeout(async () => {
      const maptilerAPIKey = import.meta.env.VITE_WEATHER_APP_MAPTILER_KEY;
      const maptilerAPIUrl = import.meta.env.VITE_WEATHER_APP_MAPTILER_URL;

      if (searchQuery.value !== "") {
        try {
          const result = await axios.get(
            `${maptilerAPIUrl}/geocoding/${searchQuery.value}.json?key=${maptilerAPIKey}&types=place&limit=8&language=en`
          );
          maptilerSearchResults.value = result.data.features;
        } catch {
          searchError.value = true;
        }

        return;
      }
      maptilerSearchResults.value = null;
    }, 300);
  };
</script>

<style lang="scss" scoped>

</style>
