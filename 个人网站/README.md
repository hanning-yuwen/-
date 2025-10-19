# 林玉宸 - 个人网站

这是一个基于HTML、Tailwind CSS和JavaScript构建的个人网站，展示了您的个人信息、教育背景、项目经验和联系方式。

## 项目结构
- `index.html` - 网站主要内容文件
- `package.json` - 项目配置文件
- `打开网站.bat` - 快速启动网站的批处理文件
- `微信图片_20251014105935_28_71.jpg` - 您的个人头像图片
- `README.md` - 项目说明文档

## 如何打开网站

由于这是一个纯静态网站，您有两种方式可以打开它：

1. **双击打开网站.bat文件** - 这将自动在您的默认浏览器中打开网站
2. **手动打开** - 右键点击`index.html`文件，选择"打开方式"，然后选择您喜欢的浏览器

## 表单配置说明

目前，网站中的联系表单处于**模拟提交状态**，提交后不会实际发送邮件到您的邮箱。要使表单能够真正发送消息，请按照以下步骤配置EmailJS服务：

### 使用EmailJS配置表单（支持QQ邮箱）

1. **注册EmailJS账号**
   - 访问 [EmailJS官网](https://www.emailjs.com/)
   - 注册一个免费账号

2. **设置QQ邮箱服务**
   - 登录后，在控制面板中点击"Email Services"
   - 点击"Add New Service"按钮
   - **重要提示**：如果EmailJS直接选项中没有QQ邮箱，请选择以下两种方式之一：
     
     **方法一：使用SMTP服务配置QQ邮箱**
     - 选择"SMTP"选项
     - 填写以下信息：
       - Service Name: QQ邮箱（或您喜欢的名称）
       - SMTP Server: smtp.qq.com
       - SMTP Port: 465
       - SMTP Security: SSL
       - Username: 您的QQ邮箱地址（如1251401244@qq.com）
       - Password: 您的QQ邮箱授权码（不是登录密码）
     - 如何获取QQ邮箱授权码：
       1. 登录您的QQ邮箱网页版
       2. 点击顶部的"设置" -> "账户"
       3. 向下滚动找到"POP3/IMAP/SMTP/Exchange/CardDAV/CalDAV服务"
       4. 开启"POP3/SMTP服务"和"IMAP/SMTP服务"
       5. 点击"生成授权码"，按照提示操作获取授权码
       6. 复制此授权码作为密码填写到EmailJS中
     - 点击"Create Service"按钮

     **方法二：使用其他支持的服务**
     - 您也可以选择Gmail等其他EmailJS直接支持的邮箱服务
     - 如果使用的是Gmail，需要先在Google账户中开启"允许不够安全的应用"或设置应用专用密码

3. **创建模板**
   - 在EmailJS控制面板中，点击"Email Templates"
   - 创建一个新模板，定义邮件的格式和内容
   - 可以使用变量如`{{from_name}}`、`{{from_email}}`、`{{message}}`等来接收表单数据
   - 建议使用以下模板格式，与网站表单字段对应：
     ```
     您收到了一条新消息！
     
     发送者姓名：{{user_name}}
     联系邮箱：{{user_email}}
     消息内容：{{message}}
     ```
   - 保存模板并获取模板ID

4. **更新网站代码**
   - 打开`index.html`文件
   - 在`<head>`标签内添加EmailJS的脚本（在其他脚本之前）：
     ```html
     <script src="https://cdn.jsdelivr.net/npm/emailjs-com@3/dist/email.min.js"></script>
     ```
   - 在`<body>`标签的末尾，找到表单提交处理代码（大约在文件的第550行附近）
   - 将现有的模拟提交代码（setTimeout部分）替换为以下EmailJS代码：
     ```javascript
     // 初始化EmailJS
     emailjs.init('YOUR_PUBLIC_KEY'); // 替换为您的EmailJS公钥
     
     // 使用EmailJS发送邮件
     emailjs.send('YOUR_SERVICE_ID', 'YOUR_TEMPLATE_ID', {
         user_name: name,
         user_email: email,
         message: message
     }).then(function(response) {
         console.log('SUCCESS!', response.status, response.text);
         contactForm.reset();
         alert('消息发送成功！我会尽快回复您。');
     }, function(error) {
         console.log('FAILED...', error);
         alert('发送失败，请稍后重试。');
     }).finally(function() {
         submitButton.disabled = false;
         submitButton.innerHTML = originalText;
     });
     ```
   - 记得替换以下内容：
     - `'YOUR_PUBLIC_KEY'` 为您的EmailJS公钥（在Account -> API Keys页面获取）
     - `'YOUR_SERVICE_ID'` 为您配置的服务ID（包含QQ邮箱的SMTP配置）
     - `'YOUR_TEMPLATE_ID'` 为您创建的模板ID

**注意**：
- EmailJS免费版每天有发送数量限制（通常为200封邮件）。如果您的网站访问量较大，可能需要升级到付费版。
- 如果您遇到SMTP配置问题，请确认QQ邮箱的授权码是否正确，以及是否已开启相关服务。
- 如果仍然无法配置成功，您可以考虑使用其他第三方服务如Formspree、Getform或设置自己的后端服务来处理表单提交。

### 注意事项
- EmailJS免费版有一定的消息发送限制
- 为了安全起见，不要在前端代码中暴露敏感信息
- 您也可以考虑使用其他后端服务来处理表单提交，如Formspree、Netlify Forms等

## 网站自定义

如果您想进一步自定义网站，可以修改以下内容：

1. **颜色方案** - 在`index.html`的`<script>`标签内修改Tailwind配置
2. **内容** - 直接编辑`index.html`中的文本内容
3. **图片** - 替换`微信图片_20251014105935_28_71.jpg`为其他头像图片

## 技术栈
- HTML5
- Tailwind CSS v3
- JavaScript
- Font Awesome

## 响应式设计

网站采用响应式设计，可以在各种设备上良好显示：
- 桌面电脑
- 平板设备
- 移动手机

## 联系我

如果您在使用过程中有任何问题，可以通过以下方式联系：
- 电话：19559899611
- 邮箱：1251401244@qq.com