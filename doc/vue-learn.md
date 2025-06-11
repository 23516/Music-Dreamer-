# VUE

[TOC]



---



## VUE2

>Vue是一套 **构建用户界面 ** 的 **渐进式** **框架**

安装

1. 直接下载并用 `<script>` 标签引入，`Vue` 会被注册为一个全局变量。
2. `cdn` : `<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>`
3. npm: `$ npm install vue@^2`

创建实例

- 引入vue.js
- 创建实例 `new Vue()`
- 指定配值 `el data`

```html
<div id="app">
    <!--用于渲染的逻辑代码-->
    <h1>{{ msg }}</h1>
    <a href="#">{{ count }} </a>
</div>

<div>
    <h1>{{ msg }}</h1><!--不会被渲染-->
</div>


<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    //一旦引入vue包,在全局环境就有了vue构造函数
    const app = new Vue({
        //通过el配置选择器
        el: '#app',
        //data提供数据
        data: {
            msg: "hello world",
            count: "56",
        }
    })
</script>
```



---



### 插值表达式 {{}}

>插值表达式是一种Vue的模板语法
>
>我们可以用插值表达式渲染出Vue提供的数据

```markdown
1.<p>{{hobby}}</p>  //如果在data中不存在 则会报错

2.支持的是表达式，而非语句，比如：if   for ...
<p>{{if}}</p>

3.不能在标签属性中使用 {{  }} 插值 (插值表达式只能标签中间使用)
<p title="{{username}}">我是P标签</p>
```



### 指令

vue 中的指令按照不同的用途可以分为如下 6 大类



#### 内容渲染（v-html、v-text）

- v-text（类似innerText）


- 使用语法：` <p v-text="uname">hello</p> `，意思是将值渲染到 p 标签中

  类似 innerText，使用该语法，会覆盖 p 标签原有内容


- v-html（类似 innerHTML）


- 使用语法：`<p v-html="intro">hello</p>`，意思是将值渲染到 p 标签中

  类似 innerHTML，使用该语法，会覆盖 p 标签原有内容,能够将HTML标签的样式呈现出来

```vue
<div id="app">
    <div v-text="msg"></div>  <!-- <b>hello html</b> -->
    <div v-html="msg"></div>  <!-- hello world -->
</div>
<script>
    const app=new Vue({
        el:"#app",
        data:{
            msg:"<b>hello html</b>",
        }
    });
</script>
```

---



####  条件渲染（v-show、v-if、v-else、v-else-if）

> 条件判断指令，用来辅助开发者按需控制 DOM 的显示与隐藏

*v-show底层原理：切换 css 的 display: none 来控制显示隐藏*

  *v-if  底层原理：根据 判断条件 控制元素的 创建 和 移除（条件渲染）*

**v-show**

1. 作用：  控制元素显示隐藏
2. 语法：  v-show = "表达式"   表达式值为 true 显示， false 隐藏
3. 原理：  切换 display:none 控制显示隐藏
4. 场景：频繁切换显示隐藏的场景

**v-if**

1. 作用：  控制元素显示隐藏（条件渲染）
2. 语法：  v-if= "表达式"          表达式值 true显示， false 隐藏
3. 原理：  基于条件判断，是否创建 或 移除元素节点
4. 场景：  要么显示，要么隐藏，不频繁切换的场景

```vue
<div id="app">
    <div v-show="flag" class="box">我是v-show控制的盒子</div>      //展示
    <div v-if="flag===false" class="box">我是v-if控制的盒子</div>  //不展示
</div>

  
<script>
    const app = new Vue({
        el: '#app',
        data: {
            flag: true
        }
    })
</script>
```

**v-else 和 v-else-if**

1. 作用：辅助v-if进行判断渲染
2. 语法：v-else  v-else-if="表达式"
3. 需要紧接着v-if使用

```vue
<div id="app">
    <p v-if="score >= 90"></p>
    <p v-else-if="score >= 70"></p>
    <p v-else></p>
</div>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            score: 120,
        }
    })
</script>
```

---



#### 事件绑定（v-on / @）

>使用Vue时，如需为DOM注册事件，及其简单

- `<button v-on:事件名="内联语句">按钮</button>`
- `<button v-on:事件名="处理函数">按钮</button>`
- `<button v-on:事件名="处理函数(实参)">按钮</button>`
- `v-on:` 简写为 **@**



 **内联**

```vue
<div id="app">
    <button v-on:click="count--">-</button>
    <span>{{count}}</span>
    <button @click="count++">+</button>
</div>

<script>
    const app = new Vue({
        el: '#app',
        data: {
            count: 100
        }
    })
</script>
```





**事件处理函数**

`v-on:事件名="methods中的function名"`

```vue
<div id="app">
    <button @click="fn">切换显示隐藏</button>
    <h1 v-show="isShow">hello world</h1>    
</div>

<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    const app = new Vue({
        el: "#app",
        data: {
            isShow: true,
        },
        methods: {
            fn() {
                //this 指向当前实例
                this.isShow = !this.isShow
            }
        }
    })
</script>
```



**给事件处理函数传参**

- 不传递任何参数，则方法无需加小括号；methods方法中可以直接使用 e 当做事件对象


- 传递了参数，则实参 `$event` 表示事件对象，固定用法

```vue
<body>
  <div id="app">
    <div>
      <button @click="buy(5)">可乐5元</button>
      <button @click="buy(10)">咖啡10元</button>
      <button @click="buy(8)">牛奶8元</button>
    </div>
    <p>银行卡余额：{{ money }}元</p>
  </div>

<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    const app=new Vue({
        el: "#app",
        data: { 
            money: 100,
        },
        methods: {
            buy(price){
                this.money -= price;
            }
        }
    })
</script>
```



##### 按键修饰符

@keyup.enter  —>当点击enter键的时候才触发

```html
<div id="app">
    <input @keyup.enter="fn" v-model="username" type="text">
</div>
```

##### 事件修饰符

- @事件名.stop —> 阻止冒泡
- @事件名.prevent  —>阻止默认行为
- @事件名.stop.prevent —>可以连用 即阻止事件冒泡也阻止默认行为

```html
<div id="app">
    <div @click="fatherFn" class="father">
        <div @click.stop="sonFn" class="son">儿子</div>	<!-- 点击儿子盒子只alert儿子,阻止冒泡 -->
    </div>
    
    
    <a @click.prevent href="https://xxx.xxx.xxx">阻止默认行为</a>
</div>


<script>
    const app = new Vue({
        el: '#app',
        methods: {
            fatherFn() {alert('父亲被点击了')},
            sonFn() {alert('儿子被点击了')}
        }
    })
</script>
```



---



#### 属性绑定 （v-bind / :）

>1. **作用：**动态设置html的标签属性 比如：src、url、title
>2. **语法**：**v-bind:**属性名=“表达式”
>3. **v-bind:**可以简写成    **\" :  \"**

```vue
<body>
    <div id="app">
        <img v-bind:src=imgUrl  v-bind:title=msg  alt="">
        <!--简写"v-bind:src" ==> ":src" -->
        <img :src=imgList[0] :title=msg  alt="">
    </div>
<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            msg: 'hello',
            imgUrl: './imgs/10-02.png',
            imgList: [
                './imgs/11-00.gif',
                './imgs/11-01.gif',
                './imgs/11-02.gif',
                './imgs/11-03.gif',
                './imgs/11-04.png',
                './imgs/11-05.png',
            ],
        }
    })
</script>
```



##### v-bind对样式控制的增强-操作class

>Vue 扩展了 v-bind 的语法，可以针对 **class 类名** 和 **style 行内样式** 进行控制

```html
<div :class = "对象/数组"></div>

绑定对象:true添加style,适用
<div class="box" :class="{ 类名1: 布尔值, 类名2: 布尔值 }"></div>

绑定数组:添加所有style
<div class="box" :class="[ 类名1, 类名2, 类名3 ]"></div>
```

```html
<div id="app">
    <ul>
        <li v-for="(item,index) in list" :key="item.id" @click="activeIndex=index">
            <a v-bind:class="{active:index===activeIndex}">{{ item.name }}</a>
        </li>
    </ul>
</div>
<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            activeIndex: 2, // 记录高亮
            list: [
                {id: 1, name: '京东秒杀'},
                {id: 2, name: '每日特价'},
                {id: 3, name: '品类秒杀'}
            ]
        }
    })
</script>
```



##### v-bind对有样式控制的增强-操作style

```vue
<div class="box" :style="{ CSS属性名1: CSS属性值, CSS属性名2: CSS属性值 }"></div>
```

```vue
<div id="app">
    <!-- 外层盒子底色 （黑色） -->
    <div class="progress">
        <!-- 内层盒子 - 进度（蓝色） -->
        <div class="inner" :style="{width:percent+'%'}">
            <span>{{ percent }}%</span>
        </div>
    </div>
    <button @click="percent=25">设置25%</button>
    <button @click="percent=50">设置50%</button>
    <button @click="percent=75">设置75%</button>
    <button @click="percent=100">设置100%</button>
</div>
<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            percent: 95
        }
    })
</script>
```



---



#### 双向绑定（v-model）

>所谓双向绑定就是：
>
>- 数据改变后，呈现的页面结果会更新
>
>- 页面结果更新后，数据也会随之而变
>
>**作用：** 给**表单元素**（input、radio、select）使用，双向绑定数据，可以快速 **获取** 或 **设置** 表单元素内容

```vue
<div id="app">
    account:<input type="text" v-model="username">
    password:<input type="password" v-model="password">
    <button @click="login">login</button>
    <button @click="reset">reset</button>
</div>

<script>
    const app = new Vue({
        el: "#app",
        data: {
            username: '',
            password: '',
        },
        methods: {
            login() {console.log(this.username, this.password)},
            reset() {this.username = '';this.password = ''}
        }
    })
</script>
```



```VUE
<div id="app">
    text
    <input type="text" v-model="username">
    
    checkbox
    <input type="checkbox" v-model="isSingle">
    
    radio
    <input v-model="gender" type="radio" name="gender" value="1">男
    <input v-model="gender" type="radio" name="gender" value="2">女
    
    select-option
    <select v-model="cityId">
        <option value="101">北京</option>
        <option value="102">上海</option>
    </select>
    
    textarea
    <textarea v-model="desc"></textarea>
</div>

<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            username: '',
            isSingle: false,
            gender: "2",
            cityId: '102',
            desc: ""
        }
    })
</script>
```

**修饰符**

- v-model.trim  —>去除首位空格
- v-model.number —>转数字

```html
<div id="app">
    account:<input type="text" v-model.trim="username">
    password:<input type="password" v-model.number="password">
</div>
```



---



#### 列表渲染（v-for）

>Vue 提供了 v-for 列表渲染指令，用来辅助开发者基于一个数组来循环渲染一个列表结构
>
>v-for 指令需要使用 `(item, index) in arr` 形式的特殊语法

```vue
<div id="app">
    <ul>
        <li v-for=" (item,idx) in list">{{ idx }} {{ item }}</li>
    </ul>
</div>
<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            list: ['item1', 'item2', 'item3', 'item4'],
        }
    })
</script>
```

case:

```html
<div id="app">
    <ul>
        <li v-for="(item) in booksList" :key="item.id">
            <span>{{ item.name }}</span>
            <span>{{ item.author }}</span>
            <button @click="del(item.id)">删除</button>
        </li>
    </ul>
</div>

<script>
    const app = new Vue({
        el: '#app',
        data: {
            booksList: [
                {id: 1, name: '《红楼梦》', author: '曹雪芹'},
                {id: 2, name: '《西游记》', author: '吴承恩'},
                {id: 3, name: '《水浒传》', author: '施耐庵'},
                {id: 4, name: '《三国演义》', author: '罗贯中'}
            ]
        },
        methods: {
            del(id) {
                this.booksList = this.booksList.filter(function (item) {
                    return item.id !== id
                })
            }
        }
    })
</script>
```

 v-for中的key

**语法：** key="唯一值"

**作用：**给列表项添加的**唯一标识**。便于Vue进行列表项的**正确排序复用**。

**为什么加key：**Vue 的默认行为会尝试原地修改元素（**就地复用**）

```js
<ul>
  <li v-for="(item, index) in booksList" :key="item.id">
    <span>{{ item.name }}</span>
    <span>{{ item.author }}</span>
    <button @click="del(item.id)">删除</button>
  </li>
</ul>
```

key 的值只能是字符串 或 数字类型

key 的值必须具有唯一性

推荐使用  id 作为 key（唯一），不推荐使用 index 作为 key（会变化，不对应）



case

```html
<body>
<!-- 主体区域 -->
<section id="app">
    <!-- 输入框 -->
    <header class="header">
        <h1>todo</h1>
        <input v-model="todoName" placeholder="请输入任务">
        <button class="add" @click="add()">添加任务</button>
    </header>
    <!-- 列表区域 -->
    <section>
        <ul>
            <li v-for="(item,idx) in list" :key="item.id">
                <div>
                    <span>{{ idx + 1 }}.</span> <label>{{ item.name }}</label>
                    <button @click="del(item.id)">删除</button>
                </div>
            </li>
        </ul>
    </section>
    <!-- 统计和清空 -->
    <footer v-show="list.length>=1">
        <!-- 统计 -->
        <span>合 计:<strong> {{ list.length }} </strong></span>
        <!-- 清空 -->
        <button @click="clear">
            清空任务
        </button>
    </footer>
</section>

<!-- 底部 -->
<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            list: [
                {id: 1, name: 'run'},
                {id: 2, name: 'swim'},
            ],
            todoName: ''
        },
        methods: {
            del(id) {
                this.list = this.list.filter(function (item) {return item.id !== id})},
            add() {
                if (this.todoName.trim() === '') {
                    alert("非空白")
                    return
                }
                this.list.unshift({
                    id: +new Date(),
                    name: this.todoName,
                })
                this.todoName = '';
            },
            clear() {this.list = [];}
        },

    });
</script>
</body>
```

---

### 	Computed

>基于**现有的数据**，计算出来的**新属性**。 **依赖**的数据变化，**自动**重新计算
>
>计算出的是属性,不是方法,属性是值具有缓存,若依赖性没有改变则不会重新计算,而methods调用一次计算一次
>
>computed中计算属性内部的**this**依然**指向的是Vue实例**

```html
<div id="app">
    <table>
        <tr>
            <th>名字</th>
            <th>数量</th>
        </tr>
        <tr v-for="item in list" :key="id">
            <td>{{ item.name }}</td>
            <td>{{ item.num }}个</td>
        </tr>
    </table>
    <p>礼物总数：{{ totalCount }} 个</p>
</div>
<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            list: [
                {id: 1, name: '篮球', num: 12},
                {id: 2, name: '玩具', num: 2},
                {id: 3, name: '铅笔', num: 5},
            ]
        },
        computed: {
            totalCount() {
                return this.list.reduce((sum, item) => sum + item.num, 0)
            }
        }
    })
</script>
```



#### 完整写法 get&set

```js
computed: {
					 	  计算属性名{
     		set (val		ue) {},
		     get ()		 {return},
		}	
}
```

```vue
<div id="app">
    姓：<input type="text" v-model="firstName"> +
    名：<input type="text" v-model="lastName"> =
    <span>{{ fullName }}</span><br><br>
    <button @click="changeName">改名卡</button>
</div>
<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            firstName: '刘',
            lastName: '备',
        },
        methods: {
            changeName() {
                this.fullName = '貂蝉'
            }
        },
        computed: {
            fullName: {
                get() {
                    return this.firstName + this.lastName
                },
                set(value) {
                    this.firstName = value.slice(0, 1);
                    this.lastName = value.slice(1);
                }
            }
        }

    })
</script>
```

---







### watch 侦听器

>**监视数据变化**，执行一些业务逻辑或异步操作

```vue
watch: {
  // 该方法会在数据变化时，触发执行
  数据属性名 (newValue, oldValue) {
    一些业务逻辑 或 异步操作。 
  },

  '对象.属性名' (newValue, oldValue) {
    一些业务逻辑 或 异步操作。 
  }
}
```

```html
<body>
<div id="app">
    <div>
        <div>
            <textarea v-model="obj.words"></textarea>
            <span>文档翻译</span>
        </div>
        <div>
            <div>{{ result }}</div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script src="https://cdn.jsdelivr.net/npm/axios/dist/axios.min.js"></script>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            result: '',
            obj: {
                words: ''
            },
        },
        watch: {
            'obj.words'(newValue) {
                //放抖
                clearTimeout(this.timeid);
                this.timeid = setTimeout(async () => {//用箭头函数,否则this指向会改变,不指向app
                    const res = await axios({
                        url: 'https://',
                        params: {
                            words: newValue,
                        }
                    })
                    this.result = res.data.data
                }, 1000)
            }
        }
    })
</script>
</body>

```

#### 完整写法

```vue
watch: {// watch 完整写法
  数据属性名: {
    deep: true, // 深度监视(针对复杂类型)
    immediate: true, // 是否立刻执行一次handler
    handler (newValue) {
      console.log(newValue)
    }
  }
}
```

```vue
<script>
	const app = new Vue({
        el: '#app',
        data: {
          obj: {
            words: '输入',
            lang: 'english'
          },
          result: '', 
        },
        watch: {
          obj: {
            deep: true, // 深度监视
            immediate: true, // 立刻执行，一进入页面handler就立刻执行一次
            handler (newValue) {
              clearTimeout(this.timer)
              this.timer = setTimeout(async () => {
                const res = await axios({
                  url: 'https://applet-base-api-t.itheima.net/api/translate',
                  params: newValue
                })
                this.result = res.data.data
              }, 300)//setTimeout
            }//handler
          }//obj
        }//watch
      })
</script>
```

---



### vue 生命周期

>Vue实例从创建 到 销毁 的整个过程
>
>生命周期四个阶段：① 创建 ② 挂载 ③ 更新 ④ 销毁
>
>​	**创建阶段**：创建响应式数据 `new Vue()`  `data:{}`
>
>​	**挂载阶段**：渲染模板 `{{}}`
>
>​	**更新阶段**：修改数据，更新视图
>
>​	**销毁阶段**：销毁Vue实例
>
>
>
>Vue生命周期过程中，会自动运行一些函数，被称为【生命周期hook】→  让开发者可以在【特定阶段】运行自己的代码
>
>**hook functions**
>
>- `beforeCreate created`
>- `beforeMount mounted`
>- `beforeUpdate updated`
>- `beforeDestroyed destroyed`
>
>常用created()操作请求 mounted()操作dom



```html
<div id="app">
    <h3>{{ title }}</h3>
    <div>
        <button @click="count--">-</button>
        <span>{{ count }}</span>
        <button @click="count++">+</button>
    </div>
</div>
<script>
    const app = new Vue({
        el: '#app',
        data: {
            count: 100,
            title: '计数器'
        },
        beforeCreate() {
            //create之前 没有实例 this为undefined
            console.log('beforeCreate 响应式数据准备好之前', this.count)
        },
        created() {
            //this 指向app
            console.log('created 响应式数据准备好之后', this.count)
        },
        
        beforeMount() {
            //可以开始操作dom
            console.log('beforeMount 模板渲染之前', document.querySelector('h3').innerHTML)
        },
        mounted() {
            console.log('mounted 模板渲染之后', document.querySelector('h3').innerHTML)
        },
        
        onBeforeUpdate() {
            console.log('beforeUpdate 数据修改了，视图还没更新', document.querySelector('span').innerHTML)
        },
        updated() {
            console.log('updated 数据修改了，视图已经更新', document.querySelector('span').innerHTML)
        },
        
        beforeDestroy() {
            console.log('beforeDestroy, 卸载前')
        },
        destroyed() {
            console.log('destroyed，卸载后')
        },

    })
</script>
```

```js
<script src="https://cdn.jsdelivr.net/npm/vue@2.7.16/dist/vue.js"></script>
<script src="https://cdn.jsdelivr.net/npm/axios/dist/axios.min.js"></script>
<script>
    // 接口地址：http://hmajax.itheima.net/api/news
    // 请求方式：get
    const app = new Vue({
        el: '#app',
        data: {
            list: []
        },
        async created(){
            const res=await axios({
                url:'http://xxx',
            })
            this.list=res.data.data;
        }
        
    })
</script>
```

---





### 工程化开发和脚手架

>vue-cli  是Vue官方提供的一个**全局命令工具**
>
>1. 全局安装（只需安装一次即可） yarn global add @vue/cli 或者 npm i @vue/cli -g
>2. 查看vue/cli版本： vue --version
>3. 创建项目架子：**vue create project-name**
>4. 启动项目：**yarn serve** 或者 **npm run serve**(命令不固定，找package.json)

<img src="./../pic/vue/image-20240206162523711.png" alt="image-20240206162523711" style="zoom: 67%;" />



- **main.js  入口文件** 导入 App.vue  基于其创建解构渲染 index.html

```js
// 1. 导入 Vue 核心包
import Vue from 'vue'

// 2. 导入 App.vue 根组件
import App from './App.vue'

// 提示：当前处于什么环境 (生产环境 / 开发环境)
Vue.config.productionTip = false

// 3. Vue实例化，提供render方法 → 基于App.vue创建结构渲染index.html
new Vue({
  // el: '#app', 作用：和$mount('选择器')作用一致，用于指定Vue所管理容器
    
  // render: h => h(App),
  // 完整写法
  render: (createElement) => {
    // 基于App创建元素结构
    return createElement(App)
  }
}).$mount('#app')

```



- **App.vue  App根组件** less 

#### less

>app为所有组件的根,包含了其他的小组件
>
>三部分构成
>
>- template：结构 （有且只能一个根元素）
>- script:   js逻辑 
>
>- style： 样式 (可支持less，需要装包)
>
>让组件支持less
>
>（1） style标签，lang="less" 开启less功能 
>
>（2） 装包: `yarn add less less-loader -D` 或者`npm i less less-loader -D`





**index.html 模板文件**





运行流程

<img src="./../pic/vue/image-20240206164730003.png" alt="image-20240206164730003" style="zoom:67%;" />





#### 普通组件的注册使用-局部注册

```js
// 导入需要注册的组件
import 组件对象 from '.vue文件路径'
import HmHeader from './components/HmHeader'

export default {  // 局部注册
  components: {
   '组件名': 组件对象,
    HmHeader:HmHeaer,
    HmHeader
  }
}
```

**App.vue**

```vue
<template>
  <div class="App">
    <Header></Header>
  </div>
</template>

<script>
import Header from "@/components/Header.vue";
import Main from "@/components/Main.vue";
import Footer from "@/components/Footer.vue";

export default {
  components: {
    Header,
    Main,
    Footer
  },
}
</script>
```

**/components/Header.vue**

```vue
<template>
  <div class="footer">
    footer
  </div>
</template>

<script>
export default {}
</script>

<style>
.footer{
  height: 100px;
  line-height: 100px;
  text-align: center;
  font-size: 30px;
  background-color: #8064a2;
  color: white;
}
</style>
```



#### 普通组件的注册使用-全局注册

>全局注册的组件，在项目的**任何组件**中都能使用
>
>1. 创建.vue组件（三个组成部分）
>2. **main.js**中进行全局注册

`main.js`

```js
import Vue from 'vue'
import App from './App.vue'
import Gbutton from './components/Gbutton.vue'

Vue.config.productionTip = false
//注册全局组件
Vue.component('Gbutton',Gbutton);

new Vue({
  render: h => h(App),
}).$mount('#app')

```

---



#### scoped解决样式冲突

>写在组件中的样式会 **全局生效** →  因此很容易造成多个组件之间的样式冲突问题。
>
>- **全局样式**: 默认组件中的样式会作用到全局，任何一个组件中都会受到此样式的影响
>
>- **局部样式**: 可以给组件加上**scoped** 属性,可以**让样式只作用于当前组件**
>
>scoped原理：
> 1.给当前组件模板的所有元素，都会添加上一个自定义属性
> data-v-hash值
> data-v-5f6a9d56  用于区分开不通的组件
> 2.css选择器后面，被自动处理，添加上了属性选择器
> div[data-v-5f6a9d56]



components/BaseOne.vue

```vue
<template>
  <div class="base-one">
    BaseOne
  </div>
</template>

<script>
export default {

}
</script>

<style>
  div{
    border: 3px solid blue;
    margin: 30px;  
  }
</style>
```

App.vue

```vue
<template>
  <div id="app">
    <BaseOne></BaseOne>
    <BaseTwo></BaseTwo>
  </div>
</template>

<script>
import BaseOne from "@/components/BaseOne.vue";
import BaseTwo from "@/components/BaseTwo.vue";
export default {
  name: 'App',
  components: {
    BaseTwo,
    BaseOne
  }
}
</script>

<style></style>

```

以上会构成样式和冲突 所有div都被影响

![image-20240206213702767](./../pic/vue/image-20240206213702767.png)

style增加 **scoped**

```js
<style scoped>
  div{
    border: 3px solid blue;
    margin: 30px;  
  }
</style>
```

![image-20240206213939396](./../pic/vue/image-20240206213939396.png)

---

#### 组件 data 函数

  >一个组件的 **data** 选项必须**是一个函数**。目的是为了：保证每个组件实例，维护**独立**的一份**数据**对象
  >
  >用于保证数据独立性

```vue
<template>
  <div class="base-count">
    <button @click="count--">-</button>
    <span>{{ count }}</span>
    <button @click="count++">+</button>
  </div>
</template>

<script>
export default {
  data: function () {
    console.log("function")
    return {
      count: 100,
    }
  }
}
</script>


<style scoped>
.base-count {
  margin: 20px;
}
</style>
```

---

#### 组件通信

>组件通信，就是指**组件与组件**之间的**数据传递**
>
>- 组件的数据是独立的，无法直接访问其他组件的数据。
>- 想使用其他组件的数据，就需要组件通信
>
>分类解决 
>
>- 父子  `props $emit`
>- 非父子 `provide & inject  eventtbus`
>- 通用 `Vuex`



##### 父子

###### 父向子

实际为给组件标签增加一个自定义属性

>1. 给子组件以添加属性的方式传值
>2. 子组件内部通过props接收
>3. 模板中直接使用 props接收的值

![image-20240206224420431](./../pic/vue/image-20240206224420431.png)

###### props

>组件上 注册的一些  自定义属性
>
>用于向子组件传递数据
>
>可以 传递 **任意数量** 的prop
>
>可以 传递 **任意类型** 的prop

![image-20240207142937910](./../pic/vue/image-20240207142937910.png)

校验:

```vue
<script>
export default {
  props: {
	//属性名:类型
    w: Number,
  },
}
</script>
```

完整写法

```vue
<script>
export default {
  props: {
    w: {				//校验属性名
      type: Number,		//type
      required: true,	//是否必填
      default: 0,		//默认值
      validator(val) {  //校验逻辑
        if (val >= 100 || val <= 0) {
          console.error('传入的范围必须是0-100之间')
          return false
        } else {
          return true
        }
      }
    }
  }
}
```

default和required一般不同时写

default后面如果是简单类型的值，可以直接写默认。如果是复杂类型的值，则需要以函数的形式return一个默认值

---


###### 子向父

>1. $emit触发事件，给父组件发送消息通知
>2. 父组件监听$emit触发的事件
>3. 提供处理函数，在函数的性参中获取传过来的参数

###### ![image-20240206225029668](./../pic/vue/image-20240206225029668.png)

---



##### 非父子通信-event bus

1. 创建一个都能访问的事件总线  EventBus

   ```js
   import Vue from 'vue'
   const Bus = new Vue()
   export default Bus
   ```

2. A组件（接受方），监听Bus的 $on事件

   ```js
   created () {
     Bus.$on('sendMsg', (msg) => {
       this.msg = msg
     })
   }
   ```

3. B组件（发送方），触发Bus的$emit事件

   ```js
   Bus.$emit('sendMsg', '这是一个消息')
   ```

   <img src="./../pic/vue/image-20240207161607321.png" alt="image-20240207161607321" />

<img src="./../pic/vue/image-20240207163506739.png" alt="image-20240207163506739" style="zoom:100%;" />

---

##### 非父子通信-provide&inject

>跨层

1. 父组件 provide提供数据

```js
export default {
  provide () {
    return {
       // 普通类型【非响应式】
       color: this.color, 
       // 复杂类型【响应式】
       userInfo: this.userInfo, 
    }
  }
}
```

2.子/孙组件 inject获取数据

```js
export default {
  inject: ['color','userInfo'],
  created () {
    console.log(this.color, this.userInfo)
  }
}
```

- provide提供的简单类型的数据不是响应式的，复杂类型数据是响应式。（推荐提供复杂类型数据）
- 子/孙组件通过inject获取的数据，不能在自身组件内修改



---





### V-model原理

>v-model本质上是一个语法糖 例如应用在输入框上，就是
>
>- 数据变，视图跟着变 :value
>- 视图变，数据跟着变 @input

```vue
<template>
  <div id="app" >
    <input v-model="msg" type="text">

    <input :value="msg" @input="msg = $event.target.value" type="text">
  </div>
</template>
```



表单组件分装

>1. 父传子:数据是父组件props传过来,v-model绑定拆解数据
>2. 子传父:监听输入,子传父传递给父组件

![image-20240207173549754](./../pic/vue/image-20240207173549754.png)

简化代码

v-model 为 value属性 和 input事件 的合写

```html
<input v-model="msg" type="text">
<input :value="msg" @input="msg = $event.target.value" type="text">
```

![image-20240207190303761](./../pic/vue/image-20240207190303761.png)

 

### .Sync

>可以实现 **子组件** 与 **父组件数据** 的 **双向绑定**，简化代码
>
>简单理解：**子组件可以修改父组件传过来的props值**

.sync修饰符 就是 **:属性名** 和 **@update:属性名** 合写

父组件

```vue
//.sync写法
<BaseDialog :visible.sync="isShow" />
--------------------------------------
//完整写法
<BaseDialog :visible="isShow" @update:visible="isShow = $event" />
```

子组件

```js
props: {
  visible: Boolean
},

this.$emit('update:visible', false)
```

![image-20240207192655766](./../pic/vue/image-20240207192655766.png)



### ref和$refs

>利用ref 和 $refs 可以用于 获取 dom 元素 或 组件实例
>
>查找范围 →  当前组件内(更精确稳定)



给要获取的盒子添加ref属性

```html
<div ref="chartRef">我是渲染图表的容器</div>
```

获取时通过 $refs获取  this.\$refs.chartRef 获取

```html
mounted () {
  console.log(this.$refs.chartRef)
}
```

可以通过`this.$refs.xxx.func()`调用组件的方法

![image-20240207202445452](./../pic/vue/image-20240207202445452.png)



获取dom

注意之前只用document.querySelect('.box') 获取的是整个页面中的盒子

```vue
<template>
  <div class="base-chart-box" ref="baseChartBox">子组件</div>
</template>

<script>
export default {
  mounted() {
    // 基于准备好的dom，初始化echarts实例
    // document.querySelector 会查找项目中所有的元素
    // $refs只会在当前组件查找盒子
    // var myChart = document.querySelector('.base-chart-box')
    var myChart = this.$refs.baseChartBox
  },
}
</script>

<style scoped></style>
```



### 异步更新 & $nextTick

```vue
<template>
  <div class="app">
    <div v-if="isShowEdit">
      <input type="text" v-model="editValue" ref="inp">
      <button>确认</button>
    </div>


    <div v-else>
      <span>{{ title }}</span>
      <button @click="editFn">编辑</button>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      title: '大标题',
      isShowEdit: false,
      editValue: '',
    }
  },
  methods: {
    editFn() {
      this.isShowEdit = true
      console.log(this.$refs.inp)//undefined
      //dom没被渲染出来,Vue 是异步更新DOM

      this.$nextTick(() => {
        console.log(this.$refs.inp)//<input type="text">
        this.$refs.inp.focus();
      })

    }
  },
}
</script> 
```

**注意：**$nextTick 内的函数体 一定是**箭头函数**，这样才能让函数内部的this指向Vue实例

```vue
<template>
  <div class="app">
    <div v-if="isShowEdit">
      <input type="text" v-model="editValue" ref="inp">
      <button>确认</button>
    </div>


    <div v-else>
      <span>{{ title }}</span>
      <button @click="editFn">编辑</button>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      title: '大标题',
      isShowEdit: false,
      editValue: '',
    }
  },
  mounted() {
    // 监听 isShowEdit 的变化
    this.$watch('isShowEdit', (newValue) => {
      if (newValue) {
        this.editFn(); // 在 isShowEdit 变为 true 时执行 editFn 方法
      }
    });
  },
  methods: {
    editFn() {
      this.isShowEdit = true
      // 获取到输入框的焦点
      this.$refs.inp.focus();
      console.log(this.$refs.inp)
    }
  },
}

</script> 
```



---





### 自定义指令

#### 全局注册

el是所绑定的元素

main.js

```js
//全局注册指令
Vue.directive('focus', {
    //inserted会在指令所在的元素被插入到页面时触发
    inserted(el) {
        el.focus()
    }
})
```

App.vue

```vue
<template>
  <div>
    <input v-focus type="text">
  </div>
</template>
```

#### 局部注册

```js
directives: {
  "指令名": {
    inserted () {
      // 可以对 el 标签，扩展额外功能
      el.focus()
    }
  }
}
```

```vue
<template>
  <div>
    <h1>自定义指令</h1>
    <input v-focus ref="inp" type="text">
  </div>
</template>

<script>
export default {
  directives:{
    focus:{
      inserted(el){
        el.focus()
      }
    } 
  }
}
</script>
```

#### 指令的值

绑定指令时，可以通过“等号”的形式为指令 绑定 具体的参数值

```html
<div v-color="color">我是内容</div>
```

binding.value 可以拿到指令值 , 指令值修改会触发 update 函数

```js
directives: {
  color: {
    inserted (el, binding) {
      el.style.color = binding.value
    },
    update (el, binding) {
      el.style.color = binding.value
    }
  }
}
```

```vue
<template>
  <div>
    <h2 v-color="color1">指令的值1测试</h2>
    <button @click="changeColor">改变h1的颜色</button>
  </div>
</template>

<script>
export default {
  data() {return {color1: 'red',}},
    
  methods: {changeColor() {this.color1 = 'pink'}},
    
  directives: {
    color: {
      inserted(el, binding) {el.style.color = binding.value},
      update(el, binding) {el.style.color = binding.value},
    }
  }
}
</script>
```



### 插槽

>让组件内部的一些 **结构** 支持 **自定义**
>
>1. 组件内需要定制的结构部分，改用**<slot>default </slot>**占位
>2. 使用组件时, **<MyTag></MyTag>**标签内部, 传入结构替换slot,默认值为组件**<slot>default </slot>**中的default
>3. 给插槽传入内容时，可以传入**纯文本、html标签、组件**

![image-20240208144103174](C:\Users\yu\pic\vue\image-20240208144103174.png)

多处插值

>多个slot使用name属性区分名字 
>
>template配合v-slot:名字来分发对应标签

![image-20240208145112155](C:\Users\yu\pic\vue\image-20240208145112155.png)

简化

`#` 代替 `v-slot`

```vue
<template>
  <div>
    <MyDialog>
      <template #header>header</template>
      <template #content>content</template>
      <template #footer>footer</template>
    </MyDialog>
  </div>
</template>
```

---

#### 作用域插槽

1. 给 slot 标签, 以 添加属性的方式传值

   ```vue
   <slot :id="item.id" msg="测试文本"></slot>
   ```

2. 所有添加的属性, 都会被收集到一个对象中

   ```json
   { id: 3, msg: '测试文本' }
   ```

3. 在template中, 通过  ` #插槽名= "obj"` 接收，默认插槽名为 default

   ```vue
   <MyTable :list="list">
     <template #default="obj">
       <button @click="del(obj.id)">删除</button>
     </template>
   </MyTable>
   ```

![image-20240208152701954](C:\Users\yu\pic\vue\image-20240208152701954.png)



---



### Router

>1. 下载 VueRouter 模块到当前工程，版本3.6.5
>
>```bash
>npm i vue-router@3.6.5
>```
>
>2. main.js中引入VueRouter
>
>```js
>import VueRouter from 'vue-router'
>```
>
>3. 安装注册
>
>```js
>Vue.use(VueRouter)
>```
>
>4. 创建路由对象
>
>```js
>const router = new VueRouter()
>```
>
>5. 注入，将路由对象注入到new Vue实例中，建立关联
>
>```js
>new Vue({
>  render: h => h(App),
>  router:router
>}).$mount('#app')
>
>```
>
>当我们配置完以上5步之后 就可以看到浏览器地址栏中的路由 变成了 /#/的形式表示项目的路由已经被Vue-Router管理
>
>
>
>6. 创建需要的组件 (views目录)
>
>@views/Find.vue
>
>```vue
><template>
><div>
><p>find</p>
><p>find</p>
></div>
></template>
>
><script>export default {name: 'FindMusic'}</script>
>```
>
>7. 配置路由规则
>
>@main.js
>
>```js
>import Vue from 'vue'
>import App from './App.vue'
>
>import VueRouter from 'vue-router'
>import Find from '@/views/Find'
>
>Vue.use(VueRouter)
>// route  一条路由规则 { path: 路径, component: 组件 }
>const router = new VueRouter({routes: [{path: '/find', component: Find}})
>
>Vue.config.productionTip = false
>new Vue({
>render: h => h(App),
>router: router,
>}).$mount('#app')
>```
>
>二级路由
>
>```js
>	const router = new VueRouter({
>  routes: [
>      {
>          path: '/',
>          component: Layout,
>          children: [
>              {path: '/article', component: Article},
>              {path: '/collect', component: Collect},
>              {path: '/like', component: Like},
>              {path: '/user', component: User},
>          ]
>      },
>  ]
>})
>```
>
>
>
>8. 引入<router-view></router-view>
>
>@App.vue
>
>```vue
><template>
><div>
>
><div><a href="#/find">find</a> </div>
>
><!-- 路由出口 → 匹配的组件所展示的位置 -->
><div><router-view></router-view> </div>
>
></div>
></template>
>
><script>
>export default {};
></script>
>```

####  router-link

> vue-router 提供了一个全局组件 router-link (取代 a 标签)
>
> - **能跳转**，配置 to 属性指定路径(**必须**) 。本质还是 a 标签 ，**to 无需 #**
> - **能高亮**，默认就会提供**高亮类名**，可以直接设置高亮样式

```html
<div class="footer_wrap">
	<router-link to="/my">my</router-link>
</div>
```

```css
.footer_wrap a.router-link-active {
  background-color: purple;
}
```

浏览器会渲染成如下`<a></a>`

```html
<a href="#/my" class="router-link-exact-active router-link-active" aria-current="page">my</a>
```

**router-link-exact-active**  精确匹配 `to='/my'` 仅匹配`/my`

**router-link-active** 模糊匹配 `to="/my"`  可以匹配 `/my  `  `/my/a `

修改类名

创建路由对象时，额外配置两个配置项即可。 `linkActiveClass`和`linkExactActiveClass`

@router/index.js

```js
import Vue from 'vue'
import My from '@/views/My'


Vue.use(VueRouter)
const router = new VueRouter({
    routes: [{path: '/my', component: My}],
    
    linkActiveClass: 'linkActive',
    linkExactActiveClass: 'linkExactActive',
})

export default router
```

---

​	

#### 查询参数传参

>在跳转路由时，进行传参
>
>- 查询参数传参
>- 动态路由传参
>
>查询参数传参  (比较适合传**多个参数**) 
>
>1. 跳转：`to="/path?query1=value1&query2=value2 "`
>2. 获取：`$route.query.query1`
>
>```url
>http://localhost:8080/#/search?search=search01
>```
>
>动态路由传参 (**优雅简洁**，传单个参数比较方便)
>
>1. 配置动态路由：`path: "/path/:参数名" `
>2. 跳转：`to="/path/参数值"`
>3. 获取：`$route.params.参数名 `
>4. /search/:参数名表示，**必须要传参数**。如果不传参数，也希望匹配，可以加个可选符"？"
>
>`{path: '/search/:search01?', component: Search}`
>
>```url
>http://localhost:8080/#/search/search01
>```
>
>注意：动态路由也可以传多个参数，但一般只传一个



##### 查询参数传参

如何传参？

<router-link to="/path?参数名=值"></router-link>

如何接受参数

固定用法：`$router.query.参数名`

![image-20240209160049772](C:\Users\yu\pic\vue\image-20240209160049772.png)

---



##### 动态路由传参

- 配置动态路由

  > 动态路由后面的参数可以随便起名，但要有语义

  ```js
  const router = new VueRouter({
    routes: [
      ...,
      { 
        path: '/search/:words', 
        component: Search 
      }
    ]
  })
  ```

- 配置导航链接

  `to="/path/参数值"`

- 对应页面组件**接受参数**

  `$route.params.参数名`

![image-20240209162732790](C:\Users\yu\pic\vue\image-20240209162732790.png)



#### 重定向

>`{ path: 匹配路径, redirect: 重定向到的路径 }`

@/router/index.js

```js
import Home from '@/views/Home'
import Search from '@/views/Search'
import Vue from 'vue'
import VueRouter from 'vue-router'

Vue.use(VueRouter)
const router = new VueRouter({
    routes: [	
        //重定向
        {path: '/', redirect:'/home'},
        {path: '/home', component: Home},
        {path: '/search/:words?', component: Search}
    ]
})

export default router
```



**Vue路由-404**

@router/index.js

```js
import NotFound from "@/views/NotFound.vue";

const router = new VueRouter({
    routes: [
        {path: '/', redirect: '/home'},
        {path: '/home', component: Home},
        {path: '/search/:words?', component: Search},
        {path: '*', component: NotFound}
    ]
})
```

@view/NotFound.vue

```vue
<template>
  <div> 
    <H1>404 NOT FOUND</H1>
  </div>
</template>
 
<script>
export default {}
</script>
 
<style></style>

```



**url #设置**

>- hash路由(默认)        例如:  http://localhost:8080/#/home
>- history路由(常用)     例如: http://localhost:8080/home   (以后上线需要服务器端支持，开发环境webpack给规避掉了history模式的问题)

```js
const router = new VueRouter({
    mode:'histroy', //默认是hash
    routes:[]
})
```

---



#### 转跳

>```js
>通过路径的方式跳转
>(1)
>this.$router.push('/search')
>this.$router.push({
>path: '/search'
>})
>
>通过命名路由的方式跳转 (需要给路由起名字) 适合长路径
>this.$router.push({
>	name: '路由名'
>})
>```

#### 转跳传参

```js
//简单写法
this.$router.push('/路径?参数名1=参数值1&参数2=参数值2')
//完整写法
this.$router.push({
  path: '/路径',
  query: {
    参数名1: '参数值1',
    参数名2: '参数值2'
  }
})

this.$router.push({
  name: '路由名字',
  query: {
    参数名1: '参数值1',
    参数名2: '参数值2'
  }
})
```

```js
//简单写法
this.$router.push('/路径/参数值')
//完整写法
this.$router.push({
  path: '/路径/参数值'
})

this.$router.push({
  name: '路由名字',
  params: {
    //参数名为index.js 动态路由所表示的值
    // eg. {path: '/search/:words?}
    //参数名:words
    参数名: '参数值',
  }
})
```

#### 点击回跳

>@click="$router.back()"

```html
<template>
  <div class="article-detail-page">
  < &lt 是 '<' -->
  <span class="back" @click="$router.back()"> &lt;</span> 
  </div>
</template>
```

#### 缓存组件

>当路由被**跳转**后，原来所看到的组件就**被销毁**了（会执行组件内的beforeDestroy和destroyed生命周期钩子），**重新返回**后组件又被**重新创建**了（会执行组件内的beforeCreate,created,beforeMount,Mounted生命周期钩子），**所以数据被加载了**

利用**keep-alive**把原来的组件给缓存下来

keep-alive的使用会触发两个生命周期函数

activated 当组件被激活（使用）的时候触发 →  进入这个页面的时候触发

deactivated 当组件不被使用的时候触发      →  离开这个页面的时候触发

```vue
<template>
  <div class="h5-wrapper">
    <keep-alive>
      <router-view></router-view>
    </keep-alive>
  </div>
</template>
```

① include  ： 组件名数组，只有匹配的组件**会被缓存**

② exclude ： 组件名数组，任何匹配的组件都**不会被缓存**

③ max       ： 最多可以**缓存多少**组件实例



---



### VueCli 自定义创建项目

```bash
选择:
Babel //es6 转 es3
Router
Css Pre-processors //less/scss
Linter / Formatter //Eslint + Standard config
Vuex
```



---



###  vuex

>Vuex 是一个 Vue 的 状态管理工具，状态就是数据。
>
>Vuex 是一个插件，可以帮我们管理 Vue 通用的数据 (多组件共享的数据)

```bash
npm i vuex@3
```

@store/index.js

```js
// 导入
import Vue from 'vue'
import Vuex from 'vuex'
// 安装
Vue.use(Vuex)
// 创建仓库
const store = new Vuex.Store()
// 导入main.js
export default store
```

@main.js

```js
import Vue from 'vue'
import App from './App.vue'
import store from '@/store'

Vue.config.productionTip = false

new Vue({
  render: h => h(App),
  store
}).$mount('#app')
```

创建仓库成功 测试打印

```js
created(){
  console.log(this.$store)
}
```

值

```js
const store = new Vuex.Store({
  state: {
    xxx: 101
  }
}
)
```

```vue
导入store：
 1.Vue模板中获取 this.$store
 2.js文件中获取 import 导入 store

template：     {{ $store.state.xxx}}
script：  this.$store.state.xxx
javascript：   store.state.xxx

计算属性
<template>
<label>{{ xxx }}</label>
</template>
<script>
export default {
  computed: {
    count () {
      return this.$store.state.xxx
    }
  }
}
</script>
```



#### mapState

>mapState是辅助函数，把store中的数据映射到组件的计算属性中

```vue
<template>
  <div id="app">
 	{{ title }}-{{ count }}
  </div>
</template>

<script>
// 导入 mapState
import { mapState } from 'vuex'
export default {
  name: 'app',
  computed: {
     // 采用数组形式引入state属性
     // 利用展开运算符将导出的状态映射给计算属性
    ...mapState(['count', 'title'])
  }
}
</script>
```



---



#### mutations



**<font color='red'>不要直接修改</font>**

```js
methods:{
	 handleAdd (n) {
      // 错误代码(vue默认不会监测，监测需要成本)
       this.$store.state.count++
      // console.log(this.$store.state.count) 
    },
}
```

**<font color='green'>使用 mutations</font>**

##### 定义mutations

```js
const store = new Vuex.Store({
  strict: true,
  state: {
    count: 101, title: 'vuex'
  },
  // mutations是一个对象，对象中存放修改state的方法  
  mutations: {
    addCount (state) {
      state.count += 1
    }
  }
})
```

```vue
<template>
  <button @click="handleAdd">值 + 1</button>
</template>

<script>
export default {
  methods: {
    handleAdd () {
      // 本质调用仓库里的函数
      this.$store.commit('addCount')
    }
  }
}
</script>
```

##### 传参

```js
const store = new Vuex.Store({
  strict: true,
  state: {
    count: 101, title: 'vuex'
  },
  mutations: {
    // 第一个参数是当前store的state属性,第二个为参数
    //提交的参数只能是一个, 如果有多个参数要传, 可以传递一个对象
    subCount (state, cnt) {
      state.count -= cnt
    },
  }
})
```

```vue
<template>
  <div>
    <button @click="$store.commit('subCount',1)">值 - 1</button>
    <button @click="$store.commit('subCount',3)">值 - 3</button>
    <button @click="$store.commit('subCount',5)">值 - 5</button>
  </div>
</template>
```



##### Vuex中的值和组件中的input双向绑定

>:value 输入框渲染 => @input 监听内容 => mutations传参 => commit调用
>
><font color='pink'>v-model 双向数据流 不能应用于vuex单向数据<br>使用:value + @input</font>

```vue
<template>
    <input type="text" :value="count" @input="handleInput">
</template>

<script>
import { mapState } from 'vuex'

export default {
  computed: {
    ...mapState(['count', 'title'])
  },
  methods: {
    handleInput (e) {
      // +e.target.value 把 string 转化成 number
      this.$store.commit('changeCnt', +e.target.value)
    }
  }

}
</script>
```



#### mapMutations

>mapMutations和mapState很像，它把位于mutations中的方法提取了出来，我们可以将它导入
>
>Vuex中mutations中要求不能写异步代码，如果有异步的ajax请求，应该放置在actions中

```js
import  { mapMutations } from 'vuex'
methods: {
    ...mapMutations(['addCount'])
}
```

上面代码的含义是将mutations的方法导入了methods中，等价于

```js
methods: {
      // commit(方法名, 载荷参数)
      addCount () {
          this.$store.commit('addCount')
      }
 }
```

eg.

```js
<template>
  <div">
	<label>{{ count }}</label>
    <button @click="subCount(1)">值 - 1</button>
    </div>
</template>

<script>

import { mapState, mapMutations } from 'vuex'
export default {
  computed: {
    ...mapState(['count'])
  },
  methods: {
    ...mapMutations(['subCount'])
  }
}
```

---

#### actions

>state是存放数据的
>
>mutations是同步更新数据 (便于监测数据的变化, 更新视图等, 方便于调试工具查看变化)
>
>actions则负责进行异步操作

```js
const store = new Vuex.Store({
  state: { count: 101 },
  mutations: {
    changeCnt (state, cnt) {
      state.count = cnt
    }
  },
  actions: {
    asyncChangeCnt (context, cnt) {
      setTimeout(() => {
         // 延迟调用mutations的changeCnt
        context.commit('changeCnt', cnt)
      }, 1000)
    }
  }
})
```

```vue
<template>
  <button @click="$store.dispatch('asyncChangeCnt',666)">async cnt = 666</button>
</template>
```



#### mapActions	

```js
// mapActions 是把位于 actions中的方法提取了出来，映射到组件methods中
import { mapActions } from 'vuex'
methods: {
   ...mapActions(['changeCountAction'])
}
```

```vue
<template>
  <div>
    <button @click="asyncChangeCnt(666)">async cnt = 666</button>
  </div>
</template>

<script>
import { mapActions } from 'vuex'
export default {
  methods: {
    handleAdd () {
    ...mapActions(['asyncChangeCnt'])
  }
}
</script>
```



---

#### getters

>除了state之外，有时我们还需要从state中**筛选出符合条件的一些数据**，这些数据是依赖state的，此时会用到getters

```js
// state中定义了list，为1-10的数组
state: { list: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]},
// 组件中，需要显示所有大于5的数据
// 定义getters
getters: {
     filterList (state) {
       return state.list.filter(item => item > 5)
     }
}  
```

使用

原生

```vue
<div>{{ $store.getters.filterList }}</div>
```

mapGetters

```vue
<div>{{ filterList }}</div>
computed: {
    ...mapGetters(['filterList'])
}
```



```vue
<template>
  <div>
    <div>{{ list }}</div>
    <div>{{ filterList }}</div>
    <div>{{ $store.getters.filterList }}</div>
  </div>
</template>

<script>

import { mapState, mapGetters, mapMutations, mapActions } from 'vuex'
export default {
  name: 'Son2Com',
  computed: {
    ...mapState(['count', 'list']) //获取值 state
    ...mapGetters(['filterList'])   //获取限制值 getters
  },
  methods: {
    ...mapMutations(['subCount']), //获取方法 mutations
    ...mapActions(['asyncChangeCnt']) //获取异步方法 actions
  }
}
</script>
```

---



### module

>Vuex模块化

@/store/modules/user

```js
const state = {
  userInfo: {
    name: 'zyuu',
    age: 18
  },
  score: 80
}
const mutations = {}
const actions = {}
const getters = {}

export default {
  namespaced: true,
  state,
  mutations,
  actions,
  getters
}
```

```js
import Vue from 'vue'
import Vuex from 'vuex'
import user from './modules/user'
Vue.use(Vuex)
const store = new Vuex.Store({
  modules: {
    user
  }
})
export default store
```

---



####  state

子模块的状态，还是会挂到根级别的 state 中，属性名就是模块名

1.  直接通过模块名访问 $store.state.模块名.xxx  `{{ $store.state.user.score }}`
2.  <font color='pink'>通过 mapState 映射：</font>
    - 默认根级别的映射  mapState([ 'xxx' ])     
    - 子模块的映射 ：mapState('模块名', ['xxx'])  -  需要开启命名空间 **namespaced:true**

```vue
<template>
  <div>
    {{ user }}
    {{ userInfo }}
    {{ theme }}
  </div>
</template>

<script>

import { mapState } from 'vuex'

export default {
  computed: {
    ...mapState(['user']),
    ...mapState('user', ['userInfo']),
    ...mapState('settings', ['theme']),
  },
}
</script>
```



#### getters

1. 直接通过模块名访问` $store.getters['模块名/xxx ']`

   ```vue
   {{$store.getters['user/UpperCaseName']}}
   ```

2. <font color='pink'>'**通过 mapGetters 映射**</font>

   - **默认根级别的映射  `mapGetters([ 'xxx' ]) `**
   - **子模块的映射  `mapGetters('模块名', ['xxx'])` -  需要开启命名空间**

   ```vue
   ...mapGetters('user', ['UpperCaseName'])
   ```

   



#### mutations

默认模块中的 mutation 和 actions 会被挂载到全局，**需要开启命名空间**，才会挂载到子模块

1. 直接通过 store 调用   $store.commit('模块名/xxx ',  额外参数)

   ```js
   const mutations = {
     setUser (state, newInfo) {
       state.userInfo = newInfo
     }
   }
   ```

   ```html
   this.$store.commit('模块名/mutations方法名', 参数)
   <button @click="$store.commit('user/setUser', {name: 'gopher',age: 1})">更新name</button>
   ```

2. <font color='pink'>**通过 mapMutations 映射**    </font>

   - **默认根级别的映射  mapMutations([ 'xxx' ])**     
   - **子模块的映射 mapMutations('模块名', ['xxx'])  -  需要开启命名空间**

   ```js
   mutations: {
     setTheme (state, newTheme) {
       state.theme = newTheme
     }
   },
   ```

   ```vue
   <button @click="setTheme('dark')">更新theme</button>
   ...mapMutations('settings', ['setTheme'])
   ```

   

#### actions

1. 直接通过 store 调用   $store.dispatch('模块名/xxx ',  额外参数)

```js
actions = {
  setUser2 (context, newInfo) {
    setTimeout(() => {
      context.commit('setUser', newInfo)
    }, 1000)
  }
}
```

```vue
<button @click="$store.dispatch('user/setUser2', {name: 'gopher2',age: 2})">一秒后更新name</button>
```

2. <font color='pink'>通过 mapActions 映射     </font>

- 默认根级别的映射  mapActions([ 'xxx' ])     
- 子模块的映射 mapActions('模块名', ['xxx'])  -  需要开启命名空间

```js
actions: {
  setTheme2 (context, newTheme) {
    setTimeout(() => {
      context.commit('setTheme', newTheme)
    }, 1000)
  }
},
```

```vue
<button @click="setTheme2('red')">一秒后更新theme</button>

...mapActions('settings', ['setTheme2'])
```



### 准备后端接口服务环境

1. 安装全局工具 json-server （全局工具仅需要安装一次）

```bash
yarn global add json-server 或 npm i json-server  -g
```

2. 代码根目录新建一个 db 目录
3. index.json 移入 db 目录
4. 进入 db 目录，执行命令，启动后端接口服务 (使用--watch 参数 可以实时监听 json 文件的修改)

```bash
json-server --watch  index.json
```



---



























































































































































































































































































































