Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D84606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zVe5kcBN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uffclalc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l5yeKzPH63bAMY3HsSSlSI+YESkpo3e9sivhGXpTx/A=; b=zVe5kcBNQuphOmy4P+fyziDW9m
	hmQbC3z4Oy+VzI8+CINSoK/Zh/guE1iINontEaOvIxQ9T3DDTZ3CXWkZivrl+6lkcCneUx7bHwfHK
	K2t3GItZRic2KgnCFFSGwOR6fTDsxfEzGtCKP4exS/vULIxNb6dIshrsNepCYBtD1qUqEvY3mSfha
	crQsROA6gP4Khgz8mYeSo5GPPwuJ8G68fLygSnt2MTyVZZO1CVaoyamNeEH2Uf7XPhOG4hbSZuIXf
	SBEAGtC4FSEQAFJsjxvbnnrEwluSKRHtdP0aiQ6YwOx3/ZS8771NmfsjwOvH8FSpz5zygCUMwmjl9
	nLDzdoyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgC-0000000EHLc-3Eu5;
	Thu, 24 Dec 2026 01:31:40 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfu-0000000EH18-0RkH
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:23 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-71dff013abaso854902eaf.1
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075881; x=1798680681; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=Uffclalcae2Fk3wIbiN98L3RLgCaIySRyYOaCkwdJuR5Er0YbewsXXA3c5in+AYBxM
         V2bZCOOH1N4jGBujbFQJIVezkUDF7MRTbYsPc7N03xogcFfoxTJP/LcKB1kZjfxoyNzT
         exIvyTe9vAWVCXasFLjsviLzQrpP2rSsTAz03ugrO+3p9g+v/yq5WTfSoaYCCOg/o74I
         M042GnDizZVW8tjj7QstMxJmuriEbmn13LZVYIqAbMeiH55E4q2kdkEED9evY/7hL2l/
         WndKeATZfcwtuY0XANW8N9OSzCqEHxI1jCY+GEvoPHtWN570v/hd8efyiOPPCn5slSR8
         CF3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075881; x=1798680681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=ExFxE9qVLTp9fwzAwSe7dfmpGNrSTcILnH22eKLuSoXOZJCWZ33dnOSBSR+DuBPy1O
         U8jxIR7+0B9Diw+XYtd5zeZzTefduBnetfCdvBDWM856CjV1QXgjBynIrIetZLn8iqxG
         vEcBFCDbeO0Aswsxtum8qx7JRr8EZrrlC/pFpTOPrx+Jpnp6+TPtMjZbHi2uZ2Ee/V+C
         oD9UiQRYH+aBCGZZXYn/Wwll0ORknZR5HwNSQSANsLfV2tMbfcT4WAwToEAXEIuVkuBi
         K6QqDVPgfUWKbjtrQL7QGzen/SfigwanjKS9mTxPyeApMO+69uHClJYBeU/OmV5fgpHq
         dFIA==
X-Forwarded-Encrypted: i=1; AL+hErF31YGD33K5Ek6UUc2E7xbTLr0C1s050yF83yORG+Vk8S8SLKvEkHQaOsE0lhgndykz1RfwFWgQtPZJ1pipMg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEvPHKgZ45fNejTfQBycHaeVZrU79d2P8ZwApxVOIOBHz5tb0K0
	ruK2XV+cWa3PKI0CnTNSgDleHre0N5gpafI3BXCnkGLjz6NEvqDX+O0M
X-Gm-Gg: AZFdTZdkq8nRZToLcuuzAgOVNsCldvB4Cnsz72+K+BwgcA1ILXE76ZMX0Exi1BNMBtl
	vGCY73DdFlw1wbKwUalG1nI7RkBgr57J1xN6GVvJGWedkuB1begdGEbvinpvuGiam141iU7Yfry
	RovIGKQpwTFrfUVfWSv26jWB1L3jHpuYRCGSzL9iHVeec37plr297qh5T/oWf+3QO4fxh1M2oUK
	aKTnW2Y2xFBxQIJ4fbUwGkzW7YdMkDeVIYD6NTlq5o6pa6YVkLjDBNVt31AJfYqD6j74bbtt0vo
	Yz0cv/RixT2/h8GhH+bRo6AxUJGOLnTIzsTaLoEIhWMXEAi4YpkR0VSOqxAcY/p8fS/W4+K7S51
	B0EOhw7rK5U8cJfWyiv4hXnjuj53ib+WHNTo5fITbZtvm8R0+kbEyGycUb2zbSLFa0BYbZ3ngzG
	/OuxKEXv1hdwzLg7YoxNdhKDt11N6y9SD7h94aCVnYl0qj7X6ErD1KBxuKRYIhq0JzL7MNf8Mdp
	GeE2g1Jx0tIHzWDSeBXxyAP+QHqJViKD8IXwTKrAMvAHRJUJq5AEEY/CGXNUznXSBmFxCqK2gVb
	yD2XIaoFLWtGU+plZVlMBZyllCE8nlFYBRhJ00i+GTT6cH5HgSenFtLUjzbcQOkW2oqZV1S3/V2
	zXbXVc+D6nW8H//teLcPmTe7AZfmGJM+1UdWwdlSOk5ltQSFAj1a4gcKDL1k/siEjvAtBtw5MbK
	h1Hiyo53gv3peFukDhB/VRVvDmnxQLkmmOCw==
X-Received: by 2002:a05:6820:1384:b0:71b:3b7:f5c0 with SMTP id 006d021491bc7-73ac7d99553mr6117548eaf.66.1798075881039;
        Wed, 23 Dec 2026 17:31:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:20 -0800 (PST)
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
Subject: [PATCH 03/12] clocksource/drivers/integrator-ap: Put the clock of the unused timer
Date: Thu, 24 Dec 2026 01:30:19 +0000
Message-ID: <20261224013057.3518964-17-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173122_248664_F4AAB1A5 
X-CRM114-Status: GOOD (  10.09  )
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

Integrator/AP has three timers and the driver uses two. For the third one
integrator_ap_timer_init_of() disables the clock again but keeps the
reference to it.

Put the clock as well.

Fixes: beb5818bd012 ("ARM: integrator: move AP timer to clocksource")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-integrator-ap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-integrator-ap.c b/drivers/clocksource/timer-integrator-ap.c
index a4c700b11dc0..5f736b1ec9a4 100644
--- a/drivers/clocksource/timer-integrator-ap.c
+++ b/drivers/clocksource/timer-integrator-ap.c
@@ -217,6 +217,7 @@ static int __init integrator_ap_timer_init_of(struct device_node *node)
 
 	pr_info("Timer @%p unused\n", base);
 	clk_disable_unprepare(clk);
+	clk_put(clk);
 
 	return 0;
 }
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
