Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A24606A680
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qt7e0qzR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twLmy3PY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zacmQyK7eSmtgxcO3ZREMeJXG0pAXLKV8ey8tik92uY=; b=Qt7e0qzRA/bfQoe2LewPLo+CFW
	dPqmi6uikA+QS4oD7QPB6VhkNh1cMUtuUKhKRxlULRKnzu+RVxS/PRY7g0tbisVzlK4hU/zXd2U3V
	+Qzye61WEOA/rpYiSIU7W/IRTaOh/xxYzLq75I/gPi/Bk1fUI2aLFFgBLXiLZLvHtn/N//2wPJlAr
	fkjwa3wwhXNkmUKJVESDpWdIUnH1nBjU03mpJ0Adgiv2UIpGVwuGd/JHSYBFEm5D8rFJ7TijUq3Vv
	QL+Gcfc7c0vkKAHsIE9RGEjj3RS9Bf3eVOiilLOAV+moTdwwIdWn04Ixu7zLB4ScV94WuDEt6SIsZ
	j2vhWUgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfr-0000000EGzC-3QSz;
	Thu, 24 Dec 2026 01:31:19 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfp-0000000EGwV-0noY
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:18 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-865d82bfaecso1446665a34.1
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075876; x=1798680676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=twLmy3PYe9bd7AFKE9+9/Lb8h75S5TRfXMCOxCsJC/ncP5nX2xqWm7NvhOWdLvaM6w
         MT2Yb1REK2TncW9FKhpgKsDuvW5wtu4YgppobxLWS4uKzV/l+MQny9CzvjWm/EBbF9Ha
         6iAoQhA78RL93wPRbfEaZVh4yU1KcM0fJcvvJFcXU1Dhc+WQTnR1QTrTBC6C8PoBm0VF
         SVJfDzeIW02/MXUYoX6/pzxAeLjscx6Po6E9pwwfd/bT0TGbKx1rxnp6rV3mxaRzpo2I
         HWupZt9ss81b8O06/W5zVbTgx/xVBTRbe3mNaTe5wahIR82SmjkKSPKYXxrjfcpeD4kP
         cZHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075876; x=1798680676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=tGaq5sWc3S5Mq6qy3a4Xu6HqrPNJv6sMYE1Jx/6E6KGXjBkbk5b/4i7Gh6WCqv+b6x
         AY/D2NbsBxKpCHS+mnIAvasikoL2Yca8iQb44+nWbyf6oYBNpoyMtf8hdASuC4QSbPVE
         27yPut/rDxriczzBZvsy7fzshtYfcZukuHPVrT99QAOj6+Dc+aIJK0bwQbG8rRQPIvtk
         My7ZP6G1fV3go+BDjSvRzc3dI8si18WHbcEfiuUiaBjbDapyGMADp4ZcwYpcM4LVK5l2
         BDkbvzV64VRTS/Nt2MDK9rICKwe5AaEH5QvBueevlM6qLjsbesmjGRscQ5RNHYd4tdNB
         tGUA==
X-Forwarded-Encrypted: i=1; AL+hErFmg4OSXH387oT7W9hYktz3cVMucaV1BJCFGkUCCy40Pt5aiJaiV3Z51tsHx3ThvJH/OfwA+vpNm0v2FuCFWg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGkw9UePHoWYxvWBESptgWO/Cl8VAcjn0gL89pDADuqFJxtNYBi
	LWy+4ZgURpI+OJeyRIe7kAE70LHLay5woQRSxzsCZRi7wAcuaqm0eTlU
X-Gm-Gg: AZFdTZePa5pJOKNSJWF3LpXtCI99VFAyOoGRK+fa4I2cTHtEnWDrENFyLPHtXknHlMR
	rBk/5pUP+UsG74LfMP2FGHz9XYzYJoGp0XPS5ksQjDRf+OukAaJy8eyUW0NcMOIy76TcgbLioJm
	zXIiYCutp6DzM8eu+RbhRP40Z7NmpNfr4ZA8byvkN1YBNgZcrHfVA6DUw8xqOdhiYuZniQlStXP
	NNwdfUVa/Wj14tsE+DroH9Ayjkj72ctMyppiH1zsOrkBDHc5nNGHrhDdaLilBDTzKGxq7hVGWiG
	xsHjynvPP4VjWrrQ5P2JrBye5ihpBmqCGdWJ/GDtTMNppx+8Ve3xTqoxIEJWB7ke3M6WCz1oDpk
	Bhv+AAQ3EEmerqT2LuIZbZx+wSeDVkKD+YXv3SauyiB2+oyrQXvEBhtZU+SZw8N1rIQZCGMQ4yR
	R69eoHNjf55ctne8SgiynXOop2mKACDzPUfD0SHfljDWoqnCwRcZbmOfpIv9iPe9E6nwp+QD7YO
	AlJ+oi7mnPDGN+ZIPJzx7LiD1ioplpp7wsQhC1TmZdDcvdPtW1rbyOfsj12CydEnzpXjgpvEtGk
	jstm4k7ISA07BQmtXt3BIiPVgeqrNaodVeEaOQKgVL93DajYHuhBLh/+aVcp6uvjV+10ZMhI/uc
	c2PB0V2yJOdy1uTDXNWm1otvv1e5yGu2xT60kTYdzejilnIuVvbTNYlsofQxhJMshLLeAu2L+v2
	YRxGRbEWExB8Uh
X-Received: by 2002:a05:6830:3e04:b0:866:73e8:f747 with SMTP id 46e09a7af769-8668400fc39mr7899333a34.16.1798075876105;
        Wed, 23 Dec 2026 17:31:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:15 -0800 (PST)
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
Subject: [PATCH 01/12] clocksource/drivers/exynos_mct: Put the tick clock after reading its rate
Date: Thu, 24 Dec 2026 01:30:17 +0000
Message-ID: <20261224013057.3518964-15-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173117_250934_2625F05A 
X-CRM114-Status: UNSURE (   9.44  )
X-CRM114-Notice: Please train this message.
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

exynos4_timer_resources() gets the "fin_pll" clock only to read its rate
and never puts it again.

Put it once the rate is known.

Fixes: 415ac2e240f7 ("clocksource: mct: use fin_pll clock as the tick clock source for mct")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/exynos_mct.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/exynos_mct.c b/drivers/clocksource/exynos_mct.c
index da09f467a6bb..659629d5b584 100644
--- a/drivers/clocksource/exynos_mct.c
+++ b/drivers/clocksource/exynos_mct.c
@@ -518,6 +518,7 @@ static int __init exynos4_timer_resources(struct device_node *np)
 	if (IS_ERR(tick_clk))
 		panic("%s: unable to determine tick clock rate\n", __func__);
 	clk_rate = clk_get_rate(tick_clk);
+	clk_put(tick_clk);
 
 	mct_clk = of_clk_get_by_name(np, "mct");
 	if (IS_ERR(mct_clk))
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
