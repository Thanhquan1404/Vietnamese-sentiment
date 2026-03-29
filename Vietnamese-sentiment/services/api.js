import axios from 'axios';
import ENV from '../config';

const BASE_URL = "http://192.168.110.125:5001";

export const analyzeSentiment = async (text) => {
  try {
    const response = await axios.post(`${BASE_URL}/predict`, { text });
    return response.data;
  } catch (error) {
    console.error('API Error:', error.message);
    console.error('Trying to connect to:', BASE_URL);
    return { sentiment: 'error', confidence: 0 };
  }
};