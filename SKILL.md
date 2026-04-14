---
name: iPaaS-VitePress-Content-Automation
description: 自动生成B端iPaaS行业数据集成解决方案文档，按栏目归类，并自动发布到VitePress构建的产品官网
version: 1.0.0
user-invocable: true
metadata:
  openclaw:
    requires:
      tools: [file_read, file_write, shell]
    permissions:
      - 读取本地模板文件
      - 写入 VitePress 文档目录
      - 执行部署脚本
---


# When to Run
用户输入包含以下意图时触发：
- 写一个集成解决方案
- 自动写官网解决方案
- 生成并发布解决方案文档

需要提取的信息：
- 集成的两个系统版本名称
- 集成单据/接口范围
- 业务场景
- 目标栏目（用于指定栏目，非必需）

# Workflow
1. 解析用户输入，提取集成的系统版本、同步单据、业务场景等信息，缺失则自动追问。
2. 读取模板文件：
   file_read: ./template/solution-template.md
3. 参考模板文档结构来生成md内容文档,生成完整 MD 内容
4. 生成文件名：格式为{系统A}2{系统B}-{业务名称}.md
5. 将生成的 MD 文件写入解决方案目录文件名用第四步生成的文件名
   /项目目录/docs/cases/{filename}.md
6. 修改/项目目录/docs/.vitepress/config.mts文件把新增的md文件添加到cases列表中，自动意图识别出来分类栏目添加到对应栏目中
7. 执行自动发布脚本：
   shell: ./scripts/deploy.sh
8. 返回结果：发布是否成功，成功的话返回线上可访问地址，显示地址的前缀是 www.yourdomain.com/cases/{filename}.html

# Notes
- 文件名必须为英文，不含空格、中文和特殊符号
- 脚本依赖 sshpass 实现免密同步，请提前安装
- 发布会覆盖服务器上的旧文件，操作前确认内容正确
- 栏目路径固定在 cases 目录，如需调整可修改脚本路径
- 每次发布都会重新打包 VitePress 并全量同步