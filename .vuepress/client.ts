import { defineClientConfig } from 'vuepress/client'

import NovoraDocsHome from './components/NovoraDocsHome.vue'

export default defineClientConfig({
  enhance({ app }) {
    app.component('NovoraDocsHome', NovoraDocsHome)
  },
})
