<template>
  <div class="novora-docs-home">
    <section class="docs-hero docs-cols" aria-labelledby="docs-home-title">
      <header class="docs-hero-meta">
        <span class="docs-label docs-label-dark">N°DOCS</span>
        <span>DEPLOY · OPERATE · MAINTAIN</span>
        <span class="docs-hero-meta-end">OFFICIAL PROJECT DOCUMENTATION</span>
      </header>

      <div class="docs-hero-main">
        <div class="docs-hero-copy">
          <div class="docs-hero-brand">
            <img class="docs-hero-icon" src="/icon-192.png" alt="" width="192" height="192">
            <div>
              <p class="docs-wordmark">OFFICIAL DOCUMENTATION</p>
              <h1 id="docs-home-title">NOVORA<br>文档站</h1>
            </div>
          </div>
          <div class="docs-actions">
            <a class="docs-button docs-button-primary" href="/start/01-quick-deploy">
              <span>从这里开始</span><span aria-hidden="true">→</span>
            </a>
            <a class="docs-button docs-button-secondary" href="/guide/00-deploy-paths">
              <span>选择部署方式</span><span aria-hidden="true">↗</span>
            </a>
          </div>
        </div>

        <figure class="docs-device">
          <div class="docs-device-bar">
            <span class="docs-device-room">ROOM 高二(3)班</span>
            <span>DEVICE N-07</span>
            <span>期中考试 · 第 1 科</span>
            <span class="docs-device-sync"><i></i> SYNCED</span>
          </div>
          <picture>
            <source media="(max-width: 640px)" srcset="/brand/mobile-command-deck.webp">
            <img
              src="/brand/board-command-deck.webp"
              alt="Novora 教室考试大屏，显示语文考试时间、进度和剩余时间"
              width="1920"
              height="1080"
            >
          </picture>
          <figcaption>
            <span>FIG.00 · 教室大屏 · 深色指挥舱</span>
            <span>REAL PRODUCT UI · LIVE SYNC</span>
          </figcaption>
        </figure>
      </div>

      <nav class="docs-journey" aria-label="文档使用路径">
        <a href="/guide/00-deploy-paths"><strong>01</strong><span>部署</span><small>选路线并上线</small></a>
        <a href="/start/02-first-hour"><strong>02</strong><span>初始化</span><small>完成首次验收</small></a>
        <a href="/features/01-feature-overview"><strong>03</strong><span>使用</span><small>安排考试与设备</small></a>
        <a href="/appendix/e-version-compatibility"><strong>04</strong><span>维护</span><small>升级、备份与排错</small></a>
      </nav>
    </section>

    <section class="docs-section docs-start docs-cols" aria-labelledby="start-title">
      <header class="docs-section-head">
        <p class="docs-section-no">01<sup>/03</sup></p>
        <p class="docs-section-meta"><span>START</span><span>按当前目标进入</span></p>
        <p class="docs-section-tag">DOCUMENT ROUTES</p>
      </header>

      <div class="docs-section-intro">
        <h2 id="start-title">先确定现在<br>要完成什么。</h2>
        <p>首页只负责把你送到正确的起点。具体点击位置、填写内容、成功标志和故障处理，都在对应章节中连续说明。</p>
      </div>

      <div class="docs-route-grid">
        <a class="docs-route" href="/start/01-quick-deploy">
          <span class="docs-route-code">D-01 · QUICK</span>
          <h3>第一次部署</h3>
          <p>五分钟了解完整流程，再选择云端、Windows 或本地内网路线。</p>
          <span class="docs-route-action">开始部署 →</span>
        </a>
        <a class="docs-route" href="/start/02-first-hour">
          <span class="docs-route-code">D-02 · CHECK</span>
          <h3>刚刚部署完成</h3>
          <p>完成初始化、管理员密码、恢复密钥、班级绑定与上线验收。</p>
          <span class="docs-route-action">执行检查清单 →</span>
        </a>
        <a class="docs-route" href="/features/01-feature-overview">
          <span class="docs-route-code">D-03 · OPERATE</span>
          <h3>开始日常使用</h3>
          <p>了解考试安排、周测、教室设备、账号权限与公告等核心模块。</p>
          <span class="docs-route-action">查看功能手册 →</span>
        </a>
        <a class="docs-route" href="/appendix/a-troubleshooting">
          <span class="docs-route-code">D-04 · RECOVER</span>
          <h3>维护或排查问题</h3>
          <p>查找日志、备份恢复、版本兼容、网络访问与常见错误处理方式。</p>
          <span class="docs-route-action">进入故障排查 →</span>
        </a>
      </div>
    </section>

    <section class="docs-section docs-library docs-cols" aria-labelledby="library-title">
      <header class="docs-section-head">
        <p class="docs-section-no">02<sup>/03</sup></p>
        <p class="docs-section-meta"><span>INDEX</span><span>常用文档索引</span></p>
        <p class="docs-section-tag">FIELD MANUAL</p>
      </header>

      <div class="docs-section-intro docs-section-intro-wide">
        <h2 id="library-title">按角色与场景，<br>直接进入手册。</h2>
        <p>不必按目录从头阅读。选择与你当前职责最接近的入口，再沿章节中的下一步继续。</p>
      </div>

      <div class="docs-index-list">
        <a href="/admin/"><span>I-01</span><strong>管理员手册</strong><p>按超级管理员、年级管理员、班级管理员和访客划分操作边界。</p><i>→</i></a>
        <a href="/playbooks/01-go-live"><span>I-02</span><strong>第一次全校上线</strong><p>从上线前两周到上线后一周的准备、演练和验收时间线。</p><i>→</i></a>
        <a href="/playbooks/02-exam-day"><span>I-03</span><strong>考试当天</strong><p>开考前检查、考试期间处置和收卷后的记录与交接。</p><i>→</i></a>
        <a href="/effect/01-index"><span>I-04</span><strong>效果预览</strong><p>查看后台、教室大屏、考试编辑、设备管理和 PDF 导出界面。</p><i>→</i></a>
        <a href="/integrations/"><span>I-05</span><strong>集成与 API</strong><p>ClassIsland 插件配对、数据同步和考试数据接口。</p><i>→</i></a>
        <a href="/start/03-contributor"><span>I-06</span><strong>源码与开发</strong><p>了解项目结构、本地开发环境和参与贡献的入口。</p><i>→</i></a>
      </div>
    </section>

    <section class="docs-support docs-cols" aria-labelledby="support-title">
      <header class="docs-section-head docs-section-head-dark">
        <p class="docs-section-no">03<sup>/03</sup></p>
        <p class="docs-section-meta"><span>SUPPORT</span><span>问题与反馈</span></p>
        <p class="docs-section-tag">KEEP THE CONTEXT</p>
      </header>

      <div class="docs-support-copy">
        <p class="docs-label docs-label-signal">WHEN SOMETHING GOES WRONG</p>
        <h2 id="support-title">带上错误信息，<br>更快找到原因。</h2>
        <p>先查常见问题和故障排查。仍无法解决时，请携带页面错误、Request ID 和必要的环境说明进入交流群，敏感变量必须打码。</p>
      </div>
      <div class="docs-support-actions">
        <a class="docs-button docs-button-signal" href="/faq/"><span>查看常见问题</span><span>→</span></a>
        <a class="docs-button docs-button-dark-line" href="/appendix/a-troubleshooting"><span>进入故障排查</span><span>→</span></a>
        <p>OFFICIAL QQ GROUP <strong>1067566386</strong></p>
      </div>
    </section>
  </div>
</template>
