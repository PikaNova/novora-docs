<template>
  <div class="novora-docs-home">
    <section class="docs-hero" aria-labelledby="docs-home-title">
      <div class="docs-home-container">
        <header class="docs-hero-top">
          <span class="docs-brandline">NOVORA <i>/</i> DOCS</span>
          <span class="docs-status"><b></b> 官方项目文档</span>
        </header>

        <div class="docs-hero-layout">
          <div class="docs-hero-copy">
            <p class="docs-eyebrow">部署 · 配置 · 维护</p>
            <h1 id="docs-home-title"><span class="docs-title-line">从第一次部署，</span><br><em class="docs-title-line">到每天稳定运行。</em></h1>
            <p class="docs-hero-lead">Novora 的完整操作指南。选择你现在要完成的任务，直接进入对应的步骤和检查清单。</p>
            <div class="docs-hero-actions">
              <a class="docs-button docs-button-primary" href="/start/01-quick-deploy">开始部署 <span>↗</span></a>
              <a class="docs-button docs-button-quiet" href="/start/02-first-hour">部署后检查 <span>→</span></a>
            </div>
            <p class="docs-hero-footnote">从安装、初始化到考试日使用，所有入口都在这里。</p>
          </div>

          <nav class="docs-start-map" aria-label="快速进入文档">
            <div class="docs-start-map-head">
              <span>START HERE</span>
              <small>4 个任务入口</small>
            </div>
            <a class="docs-start-step" href="/guide/00-deploy-paths">
              <strong>01</strong>
              <span><b>第一次部署</b><small>选择云端、Windows 或本地内网</small></span>
              <i>↗</i>
            </a>
            <a class="docs-start-step" href="/start/02-first-hour">
              <strong>02</strong>
              <span><b>部署后检查</b><small>完成初始化并确认系统可以上线</small></span>
              <i>↗</i>
            </a>
            <a class="docs-start-step" href="/configuration/">
              <strong>03</strong>
              <span><b>配置学校环境</b><small>账号、班级、设备与数据同步</small></span>
              <i>↗</i>
            </a>
            <a class="docs-start-step" href="/appendix/a-troubleshooting">
              <strong>04</strong>
              <span><b>维护或排查问题</b><small>升级、备份、网络与错误信息</small></span>
              <i>↗</i>
            </a>
          </nav>
        </div>

        <a class="docs-scroll-cue" href="#docs-paths"><span>继续浏览</span><b>↓</b></a>
      </div>
    </section>

    <section id="docs-paths" class="docs-section docs-paths" aria-labelledby="paths-title">
      <div class="docs-home-container">
        <div class="docs-section-kicker"><span>01 / 04</span><b>按当前目标进入</b><i>DOCUMENT ROUTES</i></div>
        <div class="docs-section-heading">
          <h2 id="paths-title">你现在要<br><em>完成什么？</em></h2>
          <p>不用先读完整套文档。先选当前任务，后面的步骤、成功标志和故障处理会按顺序展开。</p>
        </div>

        <div class="docs-route-grid">
          <a class="docs-route-card" href="/start/01-quick-deploy">
            <span class="docs-card-number">01</span>
            <div><h3>第一次部署</h3><p>从部署方式选择开始，完成 Novora 的首次上线。</p></div>
            <strong>开始部署 <i>→</i></strong>
          </a>
          <a class="docs-route-card" href="/start/02-first-hour">
            <span class="docs-card-number">02</span>
            <div><h3>刚刚部署完成</h3><p>完成管理员、恢复密钥、班级绑定与上线验收。</p></div>
            <strong>执行检查 <i>→</i></strong>
          </a>
          <a class="docs-route-card" href="/configuration/">
            <span class="docs-card-number">03</span>
            <div><h3>配置学校环境</h3><p>设置账号权限、年级班级、教室设备和数据同步。</p></div>
            <strong>进入配置 <i>→</i></strong>
          </a>
          <a class="docs-route-card" href="/appendix/a-troubleshooting">
            <span class="docs-card-number">04</span>
            <div><h3>维护或排查问题</h3><p>处理升级、备份、网络访问和常见错误信息。</p></div>
            <strong>开始排查 <i>→</i></strong>
          </a>
        </div>
      </div>
    </section>

    <section class="docs-section docs-deploy" aria-labelledby="deploy-title">
      <div class="docs-home-container">
        <div class="docs-section-kicker docs-section-kicker-dark"><span>02 / 04</span><b>先选一条路线</b><i>DEPLOYMENT PATHS</i></div>
        <div class="docs-section-heading docs-section-heading-dark">
          <h2 id="deploy-title">你的 Novora<br><em>准备放在哪里？</em></h2>
          <p>不同环境对应不同的准备工作。先选部署方式，避免在不适用的教程里来回切换。</p>
        </div>

        <div class="docs-deploy-grid">
          <a class="docs-deploy-card" href="/guide/vercel/01-source-code">
            <span class="docs-deploy-tag">CLOUD</span>
            <h3>Vercel 云端</h3>
            <p>适合快速上线，使用托管数据库和云端部署。</p>
            <span class="docs-card-link">进入云端部署 <i>↗</i></span>
          </a>
          <a class="docs-deploy-card docs-deploy-card-accent" href="/guide/windows/01-control-center">
            <span class="docs-deploy-tag">WINDOWS</span>
            <h3>Windows</h3>
            <p>适合学校已有 Windows 服务器或本机运行环境。</p>
            <span class="docs-card-link">进入 Windows 部署 <i>↗</i></span>
          </a>
          <a class="docs-deploy-card" href="/guide/local/01-overview">
            <span class="docs-deploy-tag">LOCAL / LAN</span>
            <h3>本地 / 内网</h3>
            <p>适合校园内网、离线环境和自主管理服务。</p>
            <span class="docs-card-link">进入本地部署 <i>↗</i></span>
          </a>
        </div>
      </div>
    </section>

    <section class="docs-section docs-library" aria-labelledby="library-title">
      <div class="docs-home-container">
        <div class="docs-section-kicker"><span>03 / 04</span><b>常用文档索引</b><i>KEEP GOING</i></div>
        <div class="docs-section-heading docs-section-heading-compact">
          <h2 id="library-title">部署之外，<br><em>从这里继续。</em></h2>
          <p>进入系统配置、查看产品能力、接入 ClassIsland，或查阅开发与版本资料。</p>
        </div>

        <div class="docs-library-grid">
          <a href="/configuration/"><span>CONFIGURATION</span><h3>系统配置</h3><p>账号、班级、设备、数据同步和学校品牌。</p><i>→</i></a>
          <a href="/effect/01-index"><span>PRODUCT TOUR</span><h3>效果预览</h3><p>后台、教室大屏、考试编辑和设备管理。</p><i>→</i></a>
          <a href="/integrations/classisland/01-overview"><span>INTEGRATION</span><h3>ClassIsland</h3><p>插件安装、配对、设备绑定和考试提醒。</p><i>→</i></a>
          <a href="/integrations/02-api"><span>DEVELOPER</span><h3>开发接口</h3><p>考试数据接口、鉴权、参数和返回结构。</p><i>→</i></a>
          <a href="/appendix/b-local-development"><span>LOCAL DEV</span><h3>本地开发</h3><p>搭建开发环境，运行项目并了解调试入口。</p><i>→</i></a>
          <a href="/changelog"><span>RELEASES</span><h3>更新日志</h3><p>版本变化、升级影响和历史更新汇总。</p><i>→</i></a>
        </div>
      </div>
    </section>

    <section class="docs-support" aria-labelledby="support-title">
      <div class="docs-home-container">
        <div class="docs-section-kicker docs-section-kicker-dark"><span>04 / 04</span><b>问题与反馈</b><i>SUPPORT</i></div>
        <div class="docs-support-layout">
          <div>
            <p class="docs-support-label">WHEN SOMETHING GOES WRONG</p>
            <h2 id="support-title">先定位问题，<br><em>再带着上下文求助。</em></h2>
            <p class="docs-support-copy">先按故障排查定位原因。仍无法解决时，带上页面错误、Request ID 和必要的环境说明，敏感变量请先打码。</p>
          </div>
          <div class="docs-support-actions">
            <a class="docs-button docs-button-signal" href="/appendix/a-troubleshooting">进入故障排查 <span>↗</span></a>
            <a class="docs-button docs-button-dark-line" href="/appendix/f-error-reference">查看错误信息 <span>→</span></a>
            <p><span>OFFICIAL QQ GROUP</span><strong>1067566386</strong></p>
          </div>
        </div>
      </div>
    </section>

    <footer class="docs-home-footer">
      <div class="docs-home-container"><span>NOVORA / DOCS</span><span>部署、配置与维护文档</span><a href="#docs-home-title">返回顶部 ↑</a></div>
    </footer>
  </div>
</template>
