Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE958606A33F
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=riAHDS0k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYesrTWY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4iCOD7A4wQm1bK8u4hNp0IMy6LXNqm4T4iaLVmdsCmg=; b=riAHDS0kkxIoXqp1QH+iYiMBi2
	5loBdzXhPZSVL2vXDnTfERtjfYpcRwxG0ZIb/W5eveA+muYhv9GUnAILl1xOfAhwL5putx34mxgSQ
	UOizweHIvJrVt+pxoqNzi8HVWq3mJFGi6j2zIpIWR+5r/ZKPvcVwB33OWLoEpkDgdSH8LSnMa86oU
	lT7eqCThGVboyVTKPsTdTV7k56yKhmGD+B+th3FSEJUoEyE6FmWUlA5NuDzsDmeojtjrIG80lg8al
	AuBv7YGOIVHU987v9mDRHAQyiDohH0Ll4XO6YuGZdZ75xQxRoa5slyiZvRyxtpgof4xoH825NvZn7
	6+Z3mv9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgn-0000000EHjk-35MA;
	Thu, 24 Dec 2026 01:32:17 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg4-0000000EHCh-1mbU
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:36 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-866709790c8so1274865a34.0
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075891; x=1798680691; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=lYesrTWY3pBzXChBi2gWAf8+I8Y1sPq+UWPMbcl6aJLmbtFh3cZ4FSdGIzzYd28SS/
         5G0LOF9Kz7Alp80gmxsdF7GrZEuClE0Y83IO3FlHSFqgVAexKa9T9IBVKErfmuQCXeE/
         jkvgJF0TZPq+NKfXquAn+MUjbFNgyIXa7d6altuacJN64KCO1yMcuMMtKvDKaQhhMueT
         0q3WjQJYf5vMqi+mK30jRU1v1k5AitWEGrjSDvVu2TIUQu4QJIZTawm46nkP28pMe/GY
         GdZCIWAwXve7S3J5Cvn02rp2jcuT86qS8jdwbev9WbTvNhHJ7pHdC7g/DZvCzjFgpTw8
         HUvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075891; x=1798680691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=ifX8SY/hzmk3iQNZr20Kvv1ztc0vKcS8p3YjRKWDq1k+ZH8Y7+sGSdmqZnQSlAeucp
         8YBmEvKF/SLITtrO7iYYu8jPU8EBEmMY3w+acqbBVwmtjZjIOGjB7RfrcjDADw1nFSKT
         aUy0h4kMTrvHtHz3sj+FKyPNFkfXNjmq8BpaOQhfxr6wu1OVH0ttIDa6FGktSBCLJi7j
         A5nkyuOTzGRYUWGz8h5Yho4KFxv8E5/KxbcekbI+jJd7UCkmaUIrVBGzs+1++q1GXgyx
         RyDKYc4V4TvLhWA0UThztZZUdooYky6lOyWWbz0e+Gkkeg/NgXmtqSvPxaL66zPtv3/X
         rp2g==
X-Forwarded-Encrypted: i=1; AL+hErG2b9iyiSU66aIP/RUJ7g8/2Cm6vkcP+jo3c6TXYRd6zGS5dT25KhBTDOLGCHHdwNnZHPWISveL5RjcEKSGgg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGQr9z+zjemDa6m6hBaijd9Mwq2l03zoojYLEZa6VGapFGhLBDw
	03dZSzA89nPuXOigOTepZxbkmxdTSHljPGfPK2cvtvYWN850adVOoKRe
X-Gm-Gg: AZFdTZfnoRDVwFdhAlvRMHQCZn2Qpp/k1zau7BZKC4ywbdGjQXztxzT5kp0CxcT+rje
	KoRLViefMxpP9x7PRVNNs0fBWItYuFcDM520olRzsNRwAms2cP12ALTZ+JjZbzzeuGjoxgASsrm
	kQJhjcQtrtuTVKm7Qcj88EI2bqFHf9JQZriCi5Qq6+6iasJuonCHtJTc4Um7AznKO4diDrZHSS+
	8d0dd/FzUsrfXw4pv6eNM/A1hCTiiIrJKY5ylVOZsSYVAqFdfIgypg/OoPs/J3gwpZHHxJ37zCj
	GJTl75Mnh1bKqzOumm+cVHQdduKD3W7KoWKzf/dTHFrA4wWAVftg64a/aWi2t3twAf9zh7KZbhH
	Xu9DTwwIp1vPvLmCEr+p/JLmJ4MzirK59quFCx67aaVReFyuByH0hQwetqI+/LLoKHbWsRHZ3/l
	gR/kFlGT4A68dG5bASMvmRv+Qgy7pSGJyfvZRzklJxHLpbdGCeTlGZvBOXpoPjFIJkMnJiMQnx+
	FWM6Sp6JaGBvbNFCAxdAOjs5RMoStOch1agffL3mUwzbAZatfh2kxKuc4xnpeED3+4wtUKUMQqt
	vZkh/xfRWfZqNXhY91HyJXBEWCeKPiIL1l6j3fbCYhEPC8yg2PSW38FrCI1PrLjPcrRujAD8sr0
	X8CS9Mfufmge23zaALsdMVELYNRlxxAOtgSDzu5XC2dfAOEHdnrfvabVu0lUPytNZ+huA6DJA2i
	FQUOUGxKGs6sp+voZeQd4/5w2hPXldbdSFUA==
X-Received: by 2002:a05:6830:2707:b0:862:c685:84bf with SMTP id 46e09a7af769-86683efa73bmr6765099a34.4.1798075891641;
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 08/12] clocksource/drivers/rockchip: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:24 +0000
Message-ID: <20261224013057.3518964-22-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173132_781272_334E98AC 
X-CRM114-Status: GOOD (  10.83  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The error path of rk_timer_probe() and rk_timer_cleanup() disable the two
clocks of the timer but do not put them.

Put them as well.

Fixes: 468b8c4cf396 ("clockevents: rockchip: Add rockchip timer for rk3288")
Fixes: 5e0a39d0f727 ("clocksource/drivers/rockchip_timer: Implement clocksource timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-rockchip.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/timer-rockchip.c b/drivers/clocksource/timer-rockchip.c
index 540a16667145..31adeeb13d74 100644
--- a/drivers/clocksource/timer-rockchip.c
+++ b/drivers/clocksource/timer-rockchip.c
@@ -153,7 +153,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(pclk);
 	if (ret) {
 		pr_err("Failed to enable pclk for '%s'\n", TIMER_NAME);
-		goto out_unmap;
+		goto out_put_pclk;
 	}
 	timer->pclk = pclk;
 
@@ -167,7 +167,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(timer_clk);
 	if (ret) {
 		pr_err("Failed to enable timer clock\n");
-		goto out_timer_clk;
+		goto out_put_timer_clk;
 	}
 	timer->clk = timer_clk;
 
@@ -187,8 +187,12 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 
 out_irq:
 	clk_disable_unprepare(timer_clk);
+out_put_timer_clk:
+	clk_put(timer_clk);
 out_timer_clk:
 	clk_disable_unprepare(pclk);
+out_put_pclk:
+	clk_put(pclk);
 out_unmap:
 	iounmap(timer->base);
 
@@ -198,7 +202,9 @@ out_unmap:
 static void __init rk_timer_cleanup(struct rk_timer *timer)
 {
 	clk_disable_unprepare(timer->clk);
+	clk_put(timer->clk);
 	clk_disable_unprepare(timer->pclk);
+	clk_put(timer->pclk);
 	iounmap(timer->base);
 }
 
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
