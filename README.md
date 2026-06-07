# MyCode

豆瓣电影 Top250 数据爬取与分析项目。

<div align="center">

![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=flat&logo=python&logoColor=white)
![Scrapy](https://img.shields.io/badge/Scrapy-2.15+-43B02A?style=flat&logo=scrapy&logoColor=white)
![CSS](https://img.shields.io/badge/CSS-3-264DE4?style=flat&logo=css3&logoColor=white)

</div>

## 技术栈

| 层 | 技术 | 用途 |
|----|------|------|
| 爬虫框架 | Scrapy | 网页数据抓取 |
| 数据处理 | Python | 数据清洗与分析 |
| 存储 | CSV / JSON | 结构化数据持久化 |

## 项目结构

```
MyCode-main/
├── optimized_code/
│   ├── douban_crawler/          # Scrapy 爬虫模块
│   │   ├── spiders/             # 爬虫定义
│   │   ├── items.py             # 数据模型
│   │   ├── pipelines.py         # 数据管道
│   │   ├── middlewares.py       # 中间件
│   │   └── settings.py          # 爬虫配置
│   ├── run.py                   # 爬虫启动脚本
│   └── run_analysis.py          # 数据分析脚本
└── README.md
```

## 快速开始

```bash
cd optimized_code
python run.py
```

## License

MIT
