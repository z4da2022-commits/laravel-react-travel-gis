import axios from "axios";

const Api = axios.create({
  baseURL: "https://laravel-react-travel-gis.wasmer.app",
});

export default Api;
