import Vue from 'vue'
import Router from 'vue-router'

Vue.use(Router)

export default new Router({
  routes: [
    // 登录
    {
      path: '/',
      name: 'login',
      component: () => import('@/pages/Login.vue')
    },
    // 主页
    {
      path: '/home',
      name: 'home',
      component: () => import('@/components/Home.vue'),
      children: [
        {
          // 信息
          path: '/info',
          name: 'info',
          component: () => import('@/pages/InfoPage.vue')
        },
        {
          // 用户
          path: '/consumer',
          name: 'consumer',
          component: () => import('@/components/Consumer.vue')
        },
        {
          // 歌手
          path: '/singerlist',
          name: 'singerlist',
          component: () => import('@/components/SingerList.vue')
        },
        {
          // 歌列表
          path: '/songlist',
          name: 'songlist',
          component: () => import('@/components/SongList.vue')
        },
        {
          // 歌
          path: '/song',
          name: 'song',
          component: () => import('@/pages/SongPage.vue')
        },
        {
          // 歌单
          path: '/listsong',
          name: 'listsong',
          component: () => import('@/pages/ListSongPage.vue')
        },
        {
          // 喜爱
          path: '/favorite-list',
          name: 'favorite-list',
          component: () => import('@/pages/FavoriteList.vue')
        },
        {
          // 评论
          path: '/comment-list',
          name: 'comment-list',
          component: () => import('@/pages/CommentList.vue')
        },
        {
          // 轮播图
          path: '/banner',
          name: 'banner',
          component: () => import('@/pages/Banner.vue')
        }
      ]
    }
  ]
})
