Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33347606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 06:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nahp9UHv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkglRS+v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RtecYZryAj6elegOjjKVAt0r6ki3swJ8hApGMzqsx4I=; b=nahp9UHvK0q9EnhqcIiXP80Bop
	trLInc5jssYGngPdRPwHm+jLYYnE3/Pxw6N+bZuX7RxDyfjmHW/uDhqAalMHC6rHZsqMFoMQhr+zI
	FD2qyj7WEV29Oc2qPdTSOaYYTr0Mxc5BWcuJXQ5q0IAW3RUEZcUHwqAYJqkGB1r/JXWycBsWHb2jl
	7fGqXIOptgI0KEN/QNhRE756fOghRcpHjsMM18+UgflOodefK2sG/QrQ3BLL35WXRmtWXJnW7Hdkd
	peKp3dfxd22j+AKp40ayszkTL1DsuLLuAwbl1yGpl9uZ6NVcGEwnXS3HQRa73T2fUnIKvCbH14dLe
	oZuduyCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXAb-00000007IV8-0PrL;
	Mon, 21 Dec 2026 06:46:53 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXAS-00000007IPW-3S4L
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 06:46:46 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-3117f9b9e64so171573eec.0
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 22:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835604; x=1798440404; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=;
        b=vkglRS+vFCAcljzG08Wi9i52kQHsk2Blp5oxrZb4ErFWTVkOxNjHgtdupspR9CmqaY
         srd6po7VQhw6IV70IoQaZ/cScRe/gCwLF+Ejz8YmyC9Zo1A2kZdTwt0zc2CBObsw28vd
         BPvifoHJQPNW3XpjO5DI+G9QTwms6eKdTqlkcRKrn59jUBgms0w3OYEuOeVumAWhmnSa
         mS/8+TkbHmcUB2TdP0asTjGePyJOQwiqkff0wISxy9C4iCuD/mQ6RmVKGnsfYguLAHSj
         1RV2KDrK3NVW5xM5DCxfvFgkso6QPQJ8MRrs+hMV+Zp87uUMCZfF+9a+dvAidZ0J77p+
         ufrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835604; x=1798440404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=;
        b=f7Z2c+8Bv7eYQmVRiM2QgtNbJ5VL8tKrLhkw82T1FkKfF0jTCR+Tw4RjRVXNwADuxP
         ge2fA5pk1QHEoMpZgKlmycfZ+qTa/jr/6mDW+8Jr4/2EbkLK05SlNp5Ffp+SKPFFBju8
         ZrIF8hDkDSUWHqTCG6hcRdAgASvxZ0H97tdrK01d8vxRtww5/pVnZQIOsX705qpZT/Yr
         zkV5HnU6sf4wuU2XMrlFDs1/PdcZtV+stLlmH2YL889MwyD+pe6A02Qe5UMMyy+ktYNd
         UMg87bdh5LA4FUeuGQ81Gi/3GXQepzYzW2THgrdA/+wSjC8t+MKlXv2l0UMVHItyj76/
         P+Fw==
X-Forwarded-Encrypted: i=1; AL+hErH/ZWkGYOg0oMU9tPZcvaDkOkB7TzfjdIlHqk3ydSDK+xJM1vQWusoJyoW4vbVcSw+lG6YFoYPiO6y0stIw0g==@lists.infradead.org
X-Gm-Message-State: AB4q+uE8SkfhZQqR7F3gbK4ZvE7sIAnODdEMnDVu7CSt/9nct5zAtoFN
	JRdI2jKbHVusFVvv9fjRhXgLxYEnH8BJTZ/KdYVWBhxfOXF5TM+dlU3s
X-Gm-Gg: AZFdTZf+WY2Y3fNHaLLtMGh2qJqPlAz01PyZtW68qRtOuMrkQUCSXNFpfRkwDc+5DBn
	Svs40tLcDktr4tDBaWsS09yV+nvvJSwAOaYw051gTues7E5+DZy19h4wYyqkJLwvy2LM2eugMZs
	xaKZhcya40G6Tk7rdPb0fLG9nTtplHjjQjKBl5Gl/4Y45vtAWxbWpoVGYqe5Y0LCmw/iDODdW7F
	eLxNfu5tp1BfpiDv22iXANJBuNoQCoc7DVtdBr5eL49CX4DYlU6qoz1pWwqrThruNmr4JWSb9z3
	goY07bt6BRwjTVqBtwl89uqMm/weqQtc4XNioi74yhvX6Pd5jA3CiuLRoLTOU981IgaPVLotKB4
	32tDnaAh/IdsJ4VMoQMfk2aZW/M/jDdw/6nFfDz2Nli8eYWy9FC4KUYIg2DGQn98nG5ro42l6Om
	qLupFylmDDOAcVqZly6hn1peIOPLKErLURcNZwkL1PFGZ4gxBbhHQ3u8IkGcGAhoyoj+5Hn0437
	jJAHAivfYwfzC0gWC/8wcrWOFG5dT5FgJbn6Mk5HvMv/BiIyEWuGC5aRn7btQluia/qLPe2u0lE
	DSI9QV973exhzLfSG/cBEf+HNHb5K4J2mHsylzTGbKuuDh0zHPsv+nMInK2ZM4spnko=
X-Received: by 2002:a05:7300:e402:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38a99bfcd23mr9062597eec.0.1797835604105;
        Sun, 20 Dec 2026 22:46:44 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:43 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Vasily Khoruzhick <anarsoul@gmail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] mmc: sdhci-of-dwcmshc: Report the core clock rate on Rockchip
Date: Mon, 21 Dec 2026 14:46:17 +0800
Message-ID: <20261221064624.129757-3-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064624.129757-1-li.richking@gmail.com>
References: <20261221064624.129757-1-li.richking@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_224644_875131_5EC917D4 
X-CRM114-Status: GOOD (  11.87  )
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

sdhci_set_clock() calculates mmc->actual_clock from the maximum
clock and the SDHCI divider. Rockchip DWCMSHC ignores the frequency
select bits in SDHCI_CLOCK_CONTROL and uses an external clock
provider to set the card clock.

For example, with a 200 MHz request on RK3588 the SDHCI calculation
gives 187.5 MHz (1.5 GHz / 8). The clock provider selects 198 MHz
(1188 MHz / 6), so the MMC host underreports the rate by 10.5 MHz.

Read back the core clock rate after re-enabling the card clock.
Keep actual_clock at zero when the clock is disabled.

Fixes: 08f3dff799d4 ("mmc: sdhci-of-dwcmshc: add rockchip platform support")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on a TL3588-EVM with RK3588. With the same DTB, compare
/sys/kernel/debug/mmc0/ios with the cclk_emmc rate in clk_summary.
In HS400 enhanced strobe mode the requested clock was 200 MHz and
cclk_emmc was 198 MHz on both boots. The reported actual clock
changed from 187.5 MHz to 198 MHz. Reads of the same 64 MiB eMMC
partition returned matching SHA-256 digests.

I used OpenAI Codex to help analyze the clock path, prepare this
patch and run the tests.

 drivers/mmc/host/sdhci-of-dwcmshc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 66ce9d049ef0..9a649b3f5fbb 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -910,6 +910,7 @@ static void dwcmshc_rk3568_set_clock(struct sdhci_host *host, unsigned int clock
 	 * which matches the hardware's actual behavior.
 	 */
 	sdhci_enable_clk(host, 0);
+	host->mmc->actual_clock = clk_get_rate(pltfm_host->clk);
 }
 
 static void rk35xx_sdhci_reset(struct sdhci_host *host, u8 mask)
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
