import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
const pagesBuild = process.env.GITHUB_PAGES === 'true';
export default defineConfig({
  base: pagesBuild ? '/medirdv/' : '/',
  plugins: [react()],
  server: { host: '0.0.0.0', allowedHosts: true, proxy: { '/api': { target: 'http://127.0.0.1:8787', changeOrigin: true, headers: { origin: 'http://127.0.0.1:8787' } } } }
});
