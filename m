Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78471606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U1I7TPwU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHpO1SkJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5VI2vYmKCPSORrzQKFblHaxCrMzzw4TRozPZNIc4xPo=; b=U1I7TPwUbFYntIBM0rbEZxu6X8
	6CDXEr7NW58oD+c72PLW8lY7h3cQOCMlJf6Bjdb9Lq44rY+HVhVliPmfpELJ/KQjG3aOyrnpj8pvl
	SOnTJnFDKGv34DF7rm7oKr4ZNQS2dm9Pd2OUcNBy8lZvQwzlfcNjFsKQBt6Y7VUjTp3KnkIBCNud6
	aCJvNUQU8ri2H3fgc+ZgJ92NlMNPHAUtew7tUxGUjZMec24LHhs+c6JKqKoShpXKhfZrfjgMbV6El
	HMlSqtEMvFEFZjvgyckkCbpVA9gFzcPk6O/fe0dNTyT9fbI1sCkSkS6u6eNlsLApK2T+5bL8dhJgv
	ZkLmt15Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXhK-0000000EIJo-1Wp3;
	Thu, 24 Dec 2026 01:32:50 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgB-0000000EHK0-39dm
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:43 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-86658ca4d68so1581017a34.3
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075899; x=1798680699; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=XHpO1SkJddjQlTNE6phOm/oonlwSd5oCE3dT0dlUhbOFLlM2IlYvBs+zaQvELLLS38
         3LVWXwnkdp6TqK0OPvZ+0WiZ3eFWpBzXW0sKlK0vVBa2OrNKZyW36bZfD7MLOyhsnadP
         qNwyS/6dEiQxoAQbRXpo0RNQ9L+fjFiqEy/EsX3AhOoDLuSGGzC+fxX/srhtDlSMryZP
         NDTYNVr5l2JHRYq8Rerm3aj+XdlBYSUXK6KMtjLZCA/SrsIJuAsr6qrqoSFX1H7pZfTV
         vhkv8MH/VAV0u7o36xOihkospfuFnbZxd2djc+nn+XeP4KmqYiNfYl+q4/+VL+E5WMhG
         XiPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075899; x=1798680699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=XA7vI5Z9EbtUG3ymFGD4W9ZHKJepa9sju6dcT9jILsoOxVFvRTNkddZPymugrWfAoC
         2Ao4HUBkCgQG9vaZzfyoh9TFShZ7t+tRgW+af3W8GX72Yh01KZ2AweF9sYlhElmky+J6
         eNwiDL54YkaNuLVITDjXUkYtOzWad6aseLCFnyCYJwHfI5DAN5JYKMidYRoaP203sWhy
         qdr6/CLlXLf22uqWx4XTfJBuud6Jv77BGVWs97vTpRe18PAkBjGUknDM2V/e2e0kJ7I3
         usrDuJInjGJIMu9kZZMWxUonx+MEfhf3rxfA6QiLbtw9EHSJM2iH2MFnpn57TXcMM6W5
         5FYA==
X-Forwarded-Encrypted: i=1; AL+hErFqYdj51z/GgQO+ncFqHWkTk+RUp2psiz1JdgH9rOerXDx2FWLNEy8SXHhf6IiFtAVx5PTvyu//Y20G/B3DHA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFSyCsQLiOgOu7sUCCHQP/Mua1NLh1uDEX7pMhVnpCjvI8Ig/LH
	rZJ+6x3lJqNlcgV8pZK6cdMONYyqqAki+gEMiMpRNuZS5WGPqBkKy087
X-Gm-Gg: AZFdTZd10C86ZS29h+eYqHDbSWFyyhwZqjj44xnxnj1PX1fiHLYgL7/VIedPIqjxRUT
	1XnGaf6fVogHZjf2Kx+zXzx/49lZPX3o1xplDEVsk6qJkwT+SavLY/rGqlet0YzhQeL+jofjyqq
	xAPsL8n8EIwt93qjV47Oi1J7GJXXOz6qL9c8YUaYvZ11H4+MZP1y1H3dq9G5KONWhI6DaMu1rQj
	mtXQSRYyhHzjDkZykzf/raVEqHaH5L/I3lWVGFO24wuwDhxX6CdzQfw1Q5YmCFOpobcBWeXQJp3
	Sy1fXKrSUiSagNtr+fjpyZrksjkmRFPqB8QaxxQNsJUIJ9KEe6RndYgES+aa6Gbzknkt/mwmDkP
	Nq8Dml1NcUSTLkTSYxhqydcIIOCZps2BZBX8SdvwvibIOky2k1qKIvnuV5JKhcuhCtKYTVr/T5D
	3mnZoKWWP5Yqzj+eBBGo57mErxZP6HgbE13A9TodrrVYEZCvVNnQpQ+q+4YayyUFIYNbVGnSOwP
	PJAK1DwukZ/kZ9yRYuce0bMFjKk3fQRJzJ0ueYsTBNUs3rKaYdKtRsHXNt/Z4rcqVEKdMAPTGxM
	BPhEMVQilJ2q7zf/VHFKy1zVOiEbubEccOIMQlyCITnHEXJb1w7y6PM1zc8jEzwpABgZ4nJifjX
	nrkkJo0k7THPu66r3BK4hMlTjqaXJr46UoRa91ehQ8cHc1jD8DoGrKMdWAG4TQWJSVixw+MWeVH
	DUBLPtE/b6SFzs
X-Received: by 2002:a05:6830:264c:b0:866:6b2d:67a9 with SMTP id 46e09a7af769-86684080f2cmr6193235a34.28.1798075898967;
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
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
Subject: [PATCH 12/12] clocksource/drivers/arm_global_timer: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:28 +0000
Message-ID: <20261224013057.3518964-26-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173140_448428_B80BBAF5 
X-CRM114-Status: GOOD (  12.02  )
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

global_timer_of_register() disables the clock on errors but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1b40e447af8 ("clocksource: arm_global_timer: Add ARM global timer support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..18983f387ba9 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -404,7 +404,7 @@ static int __init global_timer_of_register(struct device_node *np)
 	if (!IS_ERR(gt_clk)) {
 		err = clk_prepare_enable(gt_clk);
 		if (err)
-			goto out_unmap;
+			goto out_put_clk;
 	} else {
 		pr_warn("global-timer: clk not found\n");
 		err = -EINVAL;
@@ -460,6 +460,8 @@ out_clk_nb:
 	clk_notifier_unregister(gt_clk, &gt_clk_rate_change_nb);
 out_clk:
 	clk_disable_unprepare(gt_clk);
+out_put_clk:
+	clk_put(gt_clk);
 out_unmap:
 	iounmap(gt_base);
 	WARN(err, "ARM Global timer register failed (%d)\n", err);
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
