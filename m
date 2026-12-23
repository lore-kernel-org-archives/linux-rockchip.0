Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35603606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 05:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q6PXCGtL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNRV0J/c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i2W/3FAb9p5DU/N1LxVLVk2O3wdK1ScCwwvtVgRJLJ4=; b=q6PXCGtLwUto0dP/lpkqmPWokp
	HQZzUUzH2UhCauUKkDRMkmwhJ0jbro42pp0QxwLLfL78yLAnMgazz+6jtuNZJOxiS14Y6B0Nb3Ipt
	XFhlcJM3FVe8Hd0zcU5ux/D6+b+jr/l/TBPEjrWLsus0jMX+zZFB7fTFzwbHbpxaJdhdbzwVhn+9N
	ScMThOGAnYDY8Py8x/KG0+VhMEM/8oBOImC/kA1QeAoWy2LCmjRBwqLI0Jtf2d9WAcg+neC5930Fb
	yyeFB/BfyiZ1mDYI2kvJP8ryNJGEQQlYDEL8W1g1T5RofH5cZYiEtZvvllbxz7ycZujrQunZlddHG
	5Xzsul/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4y-0000000CTZQ-3ZeR;
	Wed, 23 Dec 2026 05:40:00 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4i-0000000CTR3-1J6u
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 05:39:45 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so949717a91.1
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 21:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004383; x=1798609183; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5uiRaHL+YUYGA6plPwbyTgIbt9UOG+wN3Q1JJgFHfFg=;
        b=ZNRV0J/czeFJ1o7AMlCXOsO9WKVOo1D4ZNJXVjJNgZKMJFtEZdUeIyFB9hgc79l/K2
         gNUXXO23DW+xSvZ1OtUUl61X+guwwP62thwtmSYuQKK4RpZLiKNwhA/zNrP+rosAX1AM
         mq9uUppGSzONHEEjVuM1bnyEv5QIHkoEpSt7gJbeHn5QE4QomLd9H9Vdt9/s3nsNfjU+
         aYhuza/eRlrfsEA3gvloj6pcKR1xSyMmhyhr0VXUxo4FZzkYc8vcNna/pyP/1hlz11qh
         H9x8QfUXPMoIZBkSpxcP3o0uTxYSIB57kkC0I2ED3NnfyBDUyTlshQShJfmlyD2b0wZe
         mO4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004383; x=1798609183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5uiRaHL+YUYGA6plPwbyTgIbt9UOG+wN3Q1JJgFHfFg=;
        b=FYEnaiC/RBjumMyEnrUYZ2FLp/oLeqCF8Ec3ajDamZL7zHYZspLLJSakgNujQUHVft
         d/l2Wb5/cfB4Kis0tafAjVZYfsJ2avpW35aRqXI1ba2ltfbS0lZ33Jhg2UzTDxXstg/2
         4pVc1VfEhbxGs7aXsQjQ6DKtIACTpwaERCoSNYA25f3BVKvS8IyXsez+0x1HJMBQauMh
         LDXgEW18vlk+CR6/8P1RFh1+2N/3cdnUMRO9zvMUi/sVB+qPhEOVpfETCX6vNL7p9lpY
         lguW9/BqpMRUjaByqYxD5Y0OhpdW+lH13UT086/he5pGgOlZXmYxIfhc+vmZgnlkRTXf
         nplQ==
X-Forwarded-Encrypted: i=1; AL+hErEylo8cxlhM8BUmevajxI+/tlaw0E2NKIhG8G2XRSiXsGgGLFRNcNSqBquDjoB3+Iy8DlJjuZN9S31fdhgyuw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFiVT6QBhsoyD4rw/TtuLcHiKq4KktYDaVD3J422H/d1vYXiskS
	94kzd7BY+9GGoEhhDal9X8B1CYb2OBs0auAWjZCiUkaz9M/Q3x9xNe8x
X-Gm-Gg: AZFdTZegj7lugyr0TQGrZibtzMdHwNYS5OEw9JDrenBoMoJun4Ywn5kFou7Yg9QQtH6
	Tz6xJP4IW6W6i+JILZZphNkxhgMyWMRBWvPwl0zYi6iy5R33UcUOVw9QWMrU0tt4NERv5/76mfY
	qoquzJ1gc3TfLFG99ENFCdiik7GpiOcCwaCD+953JtTdVY/XUpwdVC/Vc8H+BEGcY6y6r/bH0/F
	0mIdUiv1vtlS0aR0i1QkqAlAyqKx8HvCfCgbM2drQklU015q2FeqYSQANFxp9qYWbeBiBrXRYjZ
	XMoXxYKgzngBthB1T3NEZXoKSsnfROgYPs2BZu+zhQ4kzm/l2yJ9hkKDGRa+MxIQ5eBEZaXhcPQ
	HGgu6YdTkt0kfpEaBu7TaWmqmAYkMyzU2Sb7dWvxqnFZuCuycdXLBr/su13D4SV0Q+LtV/pAgIA
	IlvnQy0EimQoYfpMWlrnF28NywRSAyZuBHnv1W5EAVioWD8SqRSh8K3Jk3cCwt6F0jXvzr6Jjbs
	mZDZ3NI1rP3rkU36N/nfboKwQiIzDJ1uEh3mISJE0L5I4lguAn+KElVc75Yk1UrjZrEDeD5EDyP
	0NILBXsPDK3p14z+zjK2xudrP2J0395F4HlhDd43AFKvMTukt292Sk+0IRt8UUR1Qz6eOpZn/Gf
	IsptCtp9/10k5TA/GHN2AmfUXC5NY9OjIvk0lyfQ/fF1wZszaouv42n1Zm1rQDRu2eA==
X-Received: by 2002:a17:90b:2801:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3bbbb7c373cmr3661408a91.35.1798004383168;
        Tue, 22 Dec 2026 21:39:43 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:42 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Wed, 23 Dec 2026 12:39:05 +0700
Message-ID: <20261223053905.184995-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223053905.184995-1-phucduc.bui@gmail.com>
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213944_360108_4E5BE087 
X-CRM114-Status: GOOD (  12.24  )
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

From: bui duc phuc <phucduc.bui@gmail.com>

hclk is acquired with devm_clk_get_enabled(), so it stays enabled until
the driver is unbound, even while the device is runtime suspended. This
wastes power.

Get hclk with devm_clk_get() and enable it from the runtime PM callbacks
together with mclk, so that it is only on while the device is active.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0791045bb790..e9992544f369 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -92,6 +92,7 @@ static int i2s_runtime_suspend(struct device *dev)
 
 	regcache_cache_only(i2s->regmap, true);
 	clk_disable_unprepare(i2s->mclk);
+	clk_disable_unprepare(i2s->hclk);
 
 	return 0;
 }
@@ -101,9 +102,15 @@ static int i2s_runtime_resume(struct device *dev)
 	struct rk_i2s_dev *i2s = dev_get_drvdata(dev);
 	int ret;
 
+	ret = clk_prepare_enable(i2s->hclk);
+	if (ret) {
+		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
+		return ret;
+	}
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
-		dev_err(i2s->dev, "clock enable failed %d\n", ret);
+		clk_disable_unprepare(i2s->hclk);
+		dev_err(i2s->dev, "mclk enable failed %d\n", ret);
 		return ret;
 	}
 
@@ -114,6 +121,7 @@ static int i2s_runtime_resume(struct device *dev)
 	if (ret) {
 		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+		clk_disable_unprepare(i2s->hclk);
 	}
 
 	return ret;
@@ -783,7 +791,7 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 	}
 
 	/* try to prepare related clocks */
-	i2s->hclk = devm_clk_get_enabled(&pdev->dev, "i2s_hclk");
+	i2s->hclk = devm_clk_get(&pdev->dev, "i2s_hclk");
 	if (IS_ERR(i2s->hclk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->hclk),
 				     "Can't retrieve i2s bus clock\n");
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
