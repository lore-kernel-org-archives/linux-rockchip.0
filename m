Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C431F606A320
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 12:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0wV/WU3Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpkglF9B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e9ntDF9RMLBgMD2x7SsM3/IvGgCNI9GhUNGeT0JJo/U=; b=0wV/WU3YX07pjTNJu2AEif58zB
	80d1TSwFhqxR5lf8E1ZFH54CoUenpUNZ4xnr1USfcsNjpQQ5iXTxclCgxuDLXOgJc9J6YHrUNim9d
	H8YySDKZiNT0M2vwt/y+K9lzi5wrN8wdWTP5XrxLv/Kv58Clu7jNXt1VuSqcU1PyavQxoOMUsx4rC
	UD07wUPcicVs/wdj73jwynJmZOTk4Iw2xloe3R4yAdwTC4+FcP86b104wFYcp1DFhLOw3XChpUt7I
	xvGXPaETSuOG0kjt/tbEjFsq+vRFo9puh3SL4wm52u5aEDHPmnURYT+j/j0ssneuBmk0nd+nnBNlB
	/rEv0wEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdngI-0000000DctW-27BA;
	Wed, 16 Dec 2026 12:00:26 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdngE-0000000Dcrt-0DSM
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 12:00:24 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so834405a12.3
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 04:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422421; x=1798027221; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vEr7Pc5ePZvMT4I8qTkTiysZmyJDhjB0dJFHYAsjUA=;
        b=VpkglF9B9BtuTJSSgH+XozXhL+Fth16xxmslTBy4aFvqQCHQkiHtPSlYPMg+Lxat7t
         vMAzBvI34ZVNtxPVKvToeSS10jy/6SRg21CeC8JHyQwpplaEsFmh75BvK4id3VUwqt1p
         VCHbg4y0XiGgT7kMSr5bM2dmKZUX4NfOBWu+MvtbUuUdKL9Wg745zxmWQRhx9PiJcNRp
         3hkwT47cAPXltO/uAtPzcT6YaCWzGjI8KAPXFWIC05+vw9ZvNguMf6KgZ4ekfNQs1Pxl
         myQw2rAH1Qqkun5VpXBS0oZpJkk8644RghdGATdMAc2QPSnj1I5HOHgl/Jx+vcK4rVPA
         5YDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422421; x=1798027221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vEr7Pc5ePZvMT4I8qTkTiysZmyJDhjB0dJFHYAsjUA=;
        b=sFi9DfQgondhmtROYeAYr0BwF68Gpjo8HUENi7czIhHlkZR2zO8NcgVSHhX47nFHf0
         TTnANNl1Skz9sQafuLcESOJMBaKLWFFkcugFXXP9wG04DU0bIhnycgJb2xKRKV1ZVtig
         9XooLZoy8uHgMBh3dPKy3wj6j0p/5E0XPFm8FxEcXfMEEc2vC96EV3Xr9mvbWJRp5GX4
         Nl4kYN/k/mPX6rdNvAe/NDKW5fj93pScr/pH1LqaAynb+xeba9lTBsUrJBJYS+oPTPNK
         h9vjE0V7b8nLDuqQbSQiO4p428r/K5cYeKNhPjE7p/pC9XM5eHGEdJ6nzvjCQr5MXTe/
         p9yw==
X-Forwarded-Encrypted: i=1; AL+hErGFNT+NkPandN1XFtZ92VnJEyLga0BouCyhMXQf/wicxUMrbhaYTMIlm0ofwZ6GpuD3/pYsmBx62AuRIU4XJg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFf39guJvlhwjVYJI1BDPfCX2IcOxmzokrkgxGMNm/HGCspDOH+
	jn6n67jAQFM1FZgMjPplWa3O+6GNBUgqpxQa/v61yB/MZQLy1Vuymxa7DaoFhg==
X-Gm-Gg: AZFdTZfuU7MVQIQl/DUnmjPK9lT3frAMfQ+Ra+PlBQ4BqVZESBy3tr+Cp+Dq6w2CbM5
	YavPc5lqWSIwItqt2g2a99jbEMI64w57webKx5myxegqa1E1IWrm7fmcab/z6qQYsPRpwB6K31+
	B+SaxOI4cOlZGwprifpS1dLVN6rGZuH2L/j5h6kC8e0IfW7Zs4DzmF4a1GIPIhdP1yFFsLzQyGj
	N5ZeNgi78iT6T3Bz7iic6S6WvEfvuvB/+CyH1g+BszmnBwXTl7LLkZKeua42yIwPmlRg/Sw36Dg
	MV5OXFtmkfytOGUo9KaHqsCra9qFiGlpTqt3uHedxPoVyVFAbtvXF3phtBQWxEppHor+bXMiy8B
	t3yk6rboUSW340U+Z9gsmDVl6y5Ci0JuYqd1Q3Q7bJhEGzgQF12i32QJY3sVxIOyawAramTlJj6
	7qjPBkY+nz2i+9pSK4XOnuAcUf1FAO5zuvMJdeMt3iCUcYzb8bI3GZCwv/SdCJAelYVImg+9IGC
	oIz9Cefvc+dV2md4arvLiIruOKtozn3y+YzSmPCExFPMy2LKvKTpahh5Px2dMa5j1qXqaZceZj+
	60uL3FWUJCwGxRYVZhN8V3ZU3JC8YoVNzIJ+jYpqJU/Ny1wN3ZilEwWLV9XaA+zrcT2yTSK1gvu
	ZDEq30LbQ2vHLZ5SpC1svOK1lsT8HRsyG12JkymuNmDRUz7sGTbBRTSHyjUdpFBTvufMwS+m74S
	0B8imoc3RA7d4g2tQvabkBxAwRmQE=
X-Received: by 2002:a17:90b:1b10:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3b946066c80mr1825975a91.58.1797422421015;
        Wed, 16 Dec 2026 04:00:21 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm3549270a91.10.2026.12.16.04.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 04:00:20 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 1/2] ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
Date: Wed, 16 Dec 2026 18:59:49 +0700
Message-Id: <20261216115950.999-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261216115950.999-1-phucduc.bui@gmail.com>
References: <20261216115950.999-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_040022_110431_322F7859 
X-CRM114-Status: GOOD (  18.02  )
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

Enable runtime PM earlier in rockchip_sai_probe() and handle suspend
via a devm action to avoid manual clock and runtime PM accounting on
probe error paths and unbind.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Restore the pm_runtime_use_autosuspend() call.
 - Remove my own Tested-by tag.

 sound/soc/rockchip/rockchip_sai.c | 109 +++++++++++++-----------------
 1 file changed, 47 insertions(+), 62 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 5ed6eabdb070..3fcb8cfa51e8 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1416,6 +1416,14 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 	return IRQ_HANDLED;
 }
 
+static void rockchip_sai_runtime_suspend_action(void *data)
+{
+	struct device *dev = data;
+
+	if (!pm_runtime_status_suspended(dev))
+		rockchip_sai_runtime_suspend(dev);
+}
+
 static int rockchip_sai_probe(struct platform_device *pdev)
 {
 	struct device_node *node = pdev->dev.of_node;
@@ -1461,14 +1469,6 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 	irq = platform_get_irq_optional(pdev, 0);
 	if (irq == -EPROBE_DEFER)
 		return irq;
-	if (irq > 0) {
-		ret = devm_request_irq(&pdev->dev, irq, rockchip_sai_isr,
-				       IRQF_SHARED, node->name, sai);
-		if (ret)
-			return ret;
-	} else {
-		dev_dbg(&pdev->dev, "Asked for an IRQ but got %d\n", irq);
-	}
 
 	sai->mclk = devm_clk_get(&pdev->dev, "mclk");
 	if (IS_ERR(sai->mclk))
@@ -1480,75 +1480,61 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(sai->hclk),
 				     "Failed to get hclk\n");
 
-	/*
-	 * hclk is only needed until runtime PM takes over below, so it is
-	 * enabled by hand and not with devm_clk_get_enabled().
-	 */
-	ret = clk_prepare_enable(sai->hclk);
+	ret = devm_add_action(&pdev->dev, rockchip_sai_runtime_suspend_action,
+			      &pdev->dev);
 	if (ret)
-		return dev_err_probe(&pdev->dev, ret, "Failed to enable hclk\n");
+		return ret;
+
+	pm_runtime_use_autosuspend(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
+	if (!pm_runtime_enabled(&pdev->dev)) {
+		ret = rockchip_sai_runtime_resume(&pdev->dev);
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   rockchip_sai_runtime_suspend_action,
+					   &pdev->dev);
+			return dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
+		}
+	}
+
+	ret = pm_runtime_resume_and_get(&pdev->dev);
+	if (ret)
+		return ret;
 
 	regmap_read(sai->regmap, SAI_VERSION, &sai->version);
 
 	ret = rockchip_sai_init_dai(sai, res, &dai);
 	if (ret) {
-		dev_err_probe(&pdev->dev, ret, "Failed to initialize DAI\n");
-		goto err_disable_hclk;
+		pm_runtime_put_noidle(&pdev->dev);
+		return dev_err_probe(&pdev->dev, ret, "Failed to initialize DAI\n");
 	}
 
 	ret = rockchip_sai_parse_paths(sai, node);
-	if (ret)
-		goto err_disable_hclk;
-
-	/*
-	 * From here on, all register accesses need to be wrapped in
-	 * pm_runtime_get_sync/pm_runtime_put calls
-	 *
-	 * NB: we don't rely on _resume_and_get in case of !CONFIG_PM
-	 */
-	ret = rockchip_sai_runtime_resume(&pdev->dev);
 	if (ret) {
-		dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
-		goto err_disable_hclk;
+		pm_runtime_put_noidle(&pdev->dev);
+		return ret;
 	}
 
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_get_noresume(&pdev->dev);
-	devm_pm_runtime_enable(&pdev->dev);
+	if (irq > 0) {
+		ret = devm_request_irq(&pdev->dev, irq, rockchip_sai_isr,
+				       IRQF_SHARED, node->name, sai);
+		if (ret) {
+			pm_runtime_put_noidle(&pdev->dev);
+			return ret;
+		}
+	}
+
+	pm_runtime_put_sync(&pdev->dev);
 
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret)
-		goto err_runtime_suspend;
+		return ret;
 
-	ret = devm_snd_soc_register_component(&pdev->dev,
-					      &rockchip_sai_component,
-					      dai, 1);
-	if (ret)
-		goto err_runtime_suspend;
-
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_put(&pdev->dev);
-
-	clk_disable_unprepare(sai->hclk);
-
-	return 0;
-
-err_runtime_suspend:
-	if (IS_ENABLED(CONFIG_PM))
-		pm_runtime_put_sync(&pdev->dev);
-	else
-		rockchip_sai_runtime_suspend(&pdev->dev);
-err_disable_hclk:
-	clk_disable_unprepare(sai->hclk);
-
-	return ret;
-}
-
-static void rockchip_sai_remove(struct platform_device *pdev)
-{
-#ifndef CONFIG_PM
-	rockchip_sai_runtime_suspend(&pdev->dev);
-#endif
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &rockchip_sai_component,
+					       dai, 1);
 }
 
 static const struct dev_pm_ops rockchip_sai_pm_ops = {
@@ -1564,7 +1550,6 @@ MODULE_DEVICE_TABLE(of, rockchip_sai_match);
 
 static struct platform_driver rockchip_sai_driver = {
 	.probe = rockchip_sai_probe,
-	.remove = rockchip_sai_remove,
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = rockchip_sai_match,
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
