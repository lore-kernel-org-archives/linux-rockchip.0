Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6175606A682
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 11:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gBPQUTp9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hD7H/w9F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fq87DFVgHWgyew+LLRtIacrxb+hqmg/nZHEoOa3HpwA=; b=gBPQUTp9qNktYZcEFsJlX9VOti
	CuhhjwoZoKD/vI0WVs2eEdhsp2Upn3zW9ac1c6KwXCL7VIpRt1d+zTuEhEe3elPbFzzLweUn8oC+r
	STuV3+Oy6jpWi+MucCSS1ugURCGci+BVMEv6tuUf7lsypYO+reKKkgEr0KC/xb9pfh5kciqt8kMon
	buJyVnWn00Hj963coWZIUXgSOsJYt2VlIqCmYUYp5ZfMW+nDltIM7VMCa/FZdwHw1ae9ItGQMZGIA
	WVxE7DxuS336FKBvD+KfwUlgfD5UJ/MF4w7qhvkxyk1rXEiVPxOS2ak6H11hoP8sg6ryMEtcA7rGr
	3AYufAJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8h4-000000025eC-41Bs;
	Mon, 28 Dec 2026 11:15:10 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gs-000000025U6-350Y
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 11:15:00 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso3168731a12.0
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 03:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456498; x=1799061298; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WWfk3AYGwAXuiz3+84/PxT9slkkMBd5aJiKz3W16CiA=;
        b=hD7H/w9FbTULdRsXcb6/RnpLiYpLRkzmi2XuHCYt3qq96o0zc4voNXGtdx9we3LNhd
         SOpHCsLbzzWwMvkQpfHAHjnhOdbEqXQfQ5x0rptwyjACZWbrFsM4ltiXAMLFRK7DRwaw
         /3u+fqJ25vhau5HRmJ4tGG9/gG9jGZfzpD/e6FLgZMonP4VXQeFUFSs9EOPTJYc0qGaG
         P9IATRi97WzT7iagi41BHWeCvUMhi06daDJbQBn+b6qg0V918eB7C89U22m3euvEEzUE
         unWTy8d0sHDmIVBR1n8r+IziTfF2aMAZogADLPjQLJH89/LVUtPuyO9VGAvSjxUQhHeM
         d7sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456498; x=1799061298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WWfk3AYGwAXuiz3+84/PxT9slkkMBd5aJiKz3W16CiA=;
        b=ygnivogzIWY0g3usji6ls+rVlzReznFJaLhqnFMMOw7r2Fss5negNlIfGqL8m2CDZx
         R32TfPci483mJioJNNCg7vHDmYmpRWgQEb+1P34iAhyJkrq1MlK9FqkAQxMOMFVK4h3O
         HNMEGDg6DhUKkiLSG9luoqpes2IFxMu3LcisksCPcWT5vBUOnxSSOBl01p0Au7HbQZNj
         3prrhlX8+r3Xx3ZRzM2Q/s91vIPtcWQZ203WdcF68KkySy5335OVDbIxwGZfNwSOWWyd
         GcTCMloahK1iNMw5FH15JwHVfeLB9Gyyf9MBRB77yv9x1aKaXY7SR9sOTVHSLaXjZC0C
         CXBw==
X-Forwarded-Encrypted: i=1; AL+hErGVmI5kmGUGJpxeKizpd3VUqUErok7xe2+epob2ljyEREwuYq0U0pH4Rr5I8K5Mb9+i9x4yVSHiFLmUGJhh/Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGYKP+zaq/tGN/3AaKZntVdqu0O0h73B+5N/dTqWwSG4E4BpwNJ
	wB1g1tbJR7P6F02/r2VhVSTBtkclD4Y0iha/JFWG2KhdzyWFC5ldNLcw
X-Gm-Gg: AZFdTZdhv2bNJVBw6ldpyW65UOMttyL/XF9CfxDO0/X/AI+K2a16YAaFXJ7qCC6CAy1
	tWk9om+9t8gdU5hi9AYrRhJsWyN+WPyHO4gLAc+NB/24O1wqU4IcHJKZ3YHuFR9PY+L6hbSfLw0
	202LHI6EM/p5d7D6ExmUodIYksAw1PdwgNEgO/26BNt3rvsJWg3nzf92R7LFlZwfyCVzGTBeB69
	HDJbGhz7JpKu9OQeWmR8mAL9jIXmn0HnrXd4oG5NwwVIH4CpWxC2lW4OJX1lWziRTbe3idohTjh
	oo7HKSX/ZIPnZjb4HktUmI3njKrjw5Saqb/mKsOcd5pEv3cmzCLUO+kYG6gYKuiwPAo3DhoTzVC
	QwKDthl9PerQmk7MSv/8caVagw3cTvlyydvNc1yERTbMqrkQJ9MrUN4x9j9pG57Of7q1+OYbJdr
	UsiQDn1k+odZ2rg8a8MSDkwhrhnS4xYgel2GdMWOUs4zT2dAVh1LaIjVP0UR/lW5QyWDSkz6/Mo
	Db20E65rcA7qYMICrLUCiwE8V2YPlRMv4pdIkiJBHjo6aZd8ZiB7MjMr9A91UMwSGO7fvEFdiDZ
	CsdkfB+eO81QOEJ8/t5sOUY8Aa4bPsSvH3nfSJu8k2G69tjxJYZZBetVg4/YbCSmHVsFBHbgmn9
	G9nV8oTDednDRj0XUEJ0qK6NP+NEScVuNrzzwpFJTdRvTr/gQqLefZ6IowshPlSPzCw==
X-Received: by 2002:a05:6300:218d:b0:42f:2fca:38c4 with SMTP id adf61e73a8af0-430de5e70a0mr17533035637.70.1798456497708;
        Mon, 28 Dec 2026 03:14:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:57 -0800 (PST)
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
Subject: [PATCH v3 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Mon, 28 Dec 2026 18:14:26 +0700
Message-ID: <20261228111426.153806-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228111426.153806-1-phucduc.bui@gmail.com>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031459_166788_5AC08795 
X-CRM114-Status: GOOD (  14.98  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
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

As hclk is now off until the first runtime resume, set the regmap to
cache-only mode in probe() to avoid accessing the registers before then.

Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Note: Compile-tested only; no hardware testing has been performed.
It would be great if someone with Rockchip hardware could test this
patch and help verify its power-saving benefits.

Changes since v2: 
 - Add a blank line between the two clk_prepare_enable() calls.
Changes since v1: 
 - Set the regmap to cache-only mode in probe()

 sound/soc/rockchip/rockchip_i2s.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0791045bb790..424b7c81361b 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -92,6 +92,7 @@ static int i2s_runtime_suspend(struct device *dev)
 
 	regcache_cache_only(i2s->regmap, true);
 	clk_disable_unprepare(i2s->mclk);
+	clk_disable_unprepare(i2s->hclk);
 
 	return 0;
 }
@@ -101,9 +102,16 @@ static int i2s_runtime_resume(struct device *dev)
 	struct rk_i2s_dev *i2s = dev_get_drvdata(dev);
 	int ret;
 
+	ret = clk_prepare_enable(i2s->hclk);
+	if (ret) {
+		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
+		return ret;
+	}
+
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
-		dev_err(i2s->dev, "clock enable failed %d\n", ret);
+		clk_disable_unprepare(i2s->hclk);
+		dev_err(i2s->dev, "mclk enable failed %d\n", ret);
 		return ret;
 	}
 
@@ -114,6 +122,7 @@ static int i2s_runtime_resume(struct device *dev)
 	if (ret) {
 		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+		clk_disable_unprepare(i2s->hclk);
 	}
 
 	return ret;
@@ -783,7 +792,7 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 	}
 
 	/* try to prepare related clocks */
-	i2s->hclk = devm_clk_get_enabled(&pdev->dev, "i2s_hclk");
+	i2s->hclk = devm_clk_get(&pdev->dev, "i2s_hclk");
 	if (IS_ERR(i2s->hclk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->hclk),
 				     "Can't retrieve i2s bus clock\n");
@@ -805,6 +814,9 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 		return PTR_ERR(i2s->regmap);
 	}
 
+	/* hclk is off until the first runtime resume */
+	regcache_cache_only(i2s->regmap, true);
+
 	i2s->bclk_ratio = 64;
 	i2s->pinctrl = devm_pinctrl_get(&pdev->dev);
 	if (IS_ERR(i2s->pinctrl)) {
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
