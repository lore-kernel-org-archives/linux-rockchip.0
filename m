Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A93C606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fC9OuFgU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=AL2RghE8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydtmK3a+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vtKH8mWzC+Cs8A1OUmjANfm9VMVXATh7++RqObvSImo=; b=fC9OuFgU20Qf9uonCR+50OyF6R
	sFYkmk/aO46p9YmZdzU/DqZ4RkqPbksORkY8pe4Vjx5dubcBTyuBgPAV/KewRfgnUtWwumi99vGXD
	g/rZ1qdDGVJBgrGK7FnLXXvKNjTxQlg4a0w8QkPxhdBxdm843tPDDOLcrY9i4gxeK1NLIGIR3oE7N
	jnqnf+rfH7Z8LR+0l8I5PBLDL1VG+STX/AoZWAMMa3gNrsFM8P80I2C5XUt0mGwpDUwSJhmVyZlSX
	xDx24gZpfBMmmDHkqHFd8YzxtSns3dry28TFlH6XRghPC6hG2s+/v1BkwnhFkxYjBQ6Bvt+WCQzVm
	lTjIfoxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpi-0000000DNpC-3ejj;
	Wed, 23 Dec 2026 12:52:42 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpT-0000000DNi5-2NdD
	for linux-rockchip@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:52:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=SOg9rP6t1smsONLdO/NqLHgvUc+aUid7u4+lSLibJBw=; b=AL2RghE8QgCL72fLxZ8lazWjPR
	+qJEA4x/qj/NHqSL0obux+BVekjKwgkaD3GzNpDYYeXxccJ/uVxzZBQ6s0QRC5YP0Ve8G5n2OslGq
	+Uvcj3ZNsdstK7BBcJFxnjOI991TIzeVNp+FB+Iculv0y/gN3lyasA8wvFzgICgR57Pf2jZXIbNgx
	HPY7Ss2K/8gVPNtu1EAM4QXopmD/ik0s3G989WTZpg4AzoKieGe2TjXjQznNSajdErHh+uNnqFilr
	psHsz/gQI7qe4W2yeeaI6lyE99jCz7G/YfpP4ujX7ch2B53fOFIR6NQJyu/trl8H3b1JjbeF0lPoj
	98WZ8jRw==;
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpP-0000000CEzS-34ir
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 12:52:25 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so1380530a12.1
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 04:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030342; x=1798635142; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SOg9rP6t1smsONLdO/NqLHgvUc+aUid7u4+lSLibJBw=;
        b=ydtmK3a+JGlUUWV38t5lGjy0GrgJo5TWaOUlnThBpjXGnOUpQYQNm2N5/8vGxPaBXH
         mEWX2+FAscJMrikq6SaHjbcA3SdLPtz0xbV3Heh9TUKZ9v/zyhhKFxQEmMT8KSnxLAlA
         Nxn/4724kR+VixJjb7pBRmTCwjz891Yp4Sd/s4omylNnTAj1UrrRiPGPu3Jm3XYOv50F
         Y9SPgB7a5LKqeehKdTRTMubpMKZyp/JSNmlpNKGIEyc0r1HBzWnkp99T1tBIuMpxkxxm
         3DX/KVdlWgSfnqZrv1elrSLZq6455uFr16WmeI3SmhLTVjWIhIGPGT16c2torWcMU4nE
         Eo9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030342; x=1798635142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOg9rP6t1smsONLdO/NqLHgvUc+aUid7u4+lSLibJBw=;
        b=dIN6MJ/r6YyUQNyqdhAD5gyPj/gMqd+vv0eqrPmjxbjBKtcuvVlF/qu/G4LXNvWwhB
         Rienp0Fade/dcI8p+2YmMkpuMHaD1yb0hiyJC4c60OP7vbdQ/4XmWhrO7PGrN9DeDNbz
         nkjjaz0fah8MWeQvIxEMxbFAwiBcroja3BImDuVgZzrPfHT73/70rc0fd+26AO/LsCB+
         F2mTwT08Yq4s1D8N1bbYa1XJF/Ve1t6O2jxykxiPDtErImGgX6AZRucEFmlV2HEcV5Xz
         ySvE9u3p3jrZBa5lzJAOF0ArPmVN03pJGzXbalY4Jq1RV8WQZ3uwyDOEfMFdF0Lso3vC
         fbdA==
X-Forwarded-Encrypted: i=1; AL+hErHlokPvo3TfOGNYvxPuEz4FkaudXKSCE2oaZvMfHkC5DVyt+gh5L52eFWCy8DhoDxwBsQRLK7SfCxqTrO45Hw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGqJn57hjFY1VbCRv+eowTJ4SMLodjQBAj3mk4js/Edo/nhpz4s
	3gp8ATRBfs+TXcaZUDSGIRoWNvoXiZueq8AVzaXvi68bRyfmpkjaFEn0
X-Gm-Gg: AZFdTZeW0vSmjuLBQGd8zK5IufhtGMoGrEzW2kBxLzmOgwFHh7GfrMX+bdQS+aT3qOF
	A8/HgGv/g5AclW0k+fgA3mNjogGtAbjOOiSF85YtztoNtgVWZVS16WTFzd4ns5xkmqe1Njk+1QZ
	a2vdV808uSD8vTNjOOrb5uGnsTRN+isCcuqYWRHUnIHzwrzwR/xvLh+6Svanloh/LqiwHAQ90J5
	wegJkYeorG/3zoBSOWUfAaHqGzUyNT2MYLpg8fc5hdXoJM6q06TeWrvlYb5IFosHRC03iTl3FHA
	+jnSV2vBCuiAmffOtJq6Lggm5jGngSyT5xlJM2EYIkFf9xn8RQZRdQKn3pq8ZEcJYZfnxuwVFLm
	GGNiJx0HOPnY+9Q49ZAmcr6dAwdXtBtOuz7QVeVDLCI44286+QYWfZwAtad/pT8WG10B0hB9zwa
	RuA1Qk02nqWZAmPP+gJTgvs8GzLWlvFpIT3T6nUXhsRlqavOZ6Cj335sCfOU9PWPWBE6KdpBFTl
	7MB6NQjdbV3Y31FcG170ZcBn6pj1mQN0JuUHdklfFEF/HmAtLJAbBuaUW8VCnCjurd09uJE7xDb
	eQ1wexBZHqxLwYy5mmcA8pCd2xXsmTJP0rJvPyd+odSK2ArHT3hfMOZJRN9BABKCmD9wCUprCgE
	FqUHsrqyNIUBU48rBDW/tGK3qeNXAsXmSVniu4qrDlwZHt7V+FiFbgHxZyugJ0VnVycTzzwfa7T
	hjIBB6ksnMGnXoOKPrLrWnarqBBw==
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr4780581a91.67.1798030341869;
        Wed, 23 Dec 2026 04:52:21 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm18758346a91.17.2026.12.23.04.52.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:52:21 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: rockchip: i2s-tdm: Let runtime PM manage clocks
Date: Wed, 23 Dec 2026 19:52:01 +0700
Message-Id: <20261223125201.4888-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125201.4888-1-phucduc.bui@gmail.com>
References: <20261223125201.4888-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_125224_352213_9783EB4A 
X-CRM114-Status: GOOD (  18.27  )
X-Spam-Score: -0.2 (/)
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

The driver currently enables the clocks manually during probe and
then marks the device active before enabling runtime PM.

Use devm_pm_runtime_enable() and a devm action to manage runtime PM
and clock cleanup. Keep the device active while initializing the
hardware registers, then suspend it before registering the PCM and
DAI component. This also eliminates the driver's remove() callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s_tdm.c | 71 ++++++++++++---------------
 1 file changed, 32 insertions(+), 39 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s_tdm.c b/sound/soc/rockchip/rockchip_i2s_tdm.c
index 270a72da804d..201db44defe4 100644
--- a/sound/soc/rockchip/rockchip_i2s_tdm.c
+++ b/sound/soc/rockchip/rockchip_i2s_tdm.c
@@ -1288,6 +1288,14 @@ static int rockchip_i2s_tdm_rx_path_prepare(struct rk_i2s_tdm_dev *i2s_tdm,
 	return rockchip_i2s_tdm_path_prepare(i2s_tdm, np, 1);
 }
 
+static void i2s_tdm_runtime_suspend_action(void *data)
+{
+	struct device *dev = data;
+
+	if (!pm_runtime_status_suspended(dev))
+		i2s_tdm_runtime_suspend(dev);
+}
+
 static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 {
 	struct device_node *node = pdev->dev.of_node;
@@ -1396,20 +1404,27 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 
 	dev_set_drvdata(&pdev->dev, i2s_tdm);
 
-	ret = clk_prepare_enable(i2s_tdm->hclk);
-	if (ret) {
-		return dev_err_probe(i2s_tdm->dev, ret,
-				     "Failed to enable clock hclk\n");
-	}
+	ret = devm_add_action(&pdev->dev, i2s_tdm_runtime_suspend_action,
+			      &pdev->dev);
+	if (ret)
+		return ret;
 
-	ret = i2s_tdm_prepare_enable_mclk(i2s_tdm);
-	if (ret) {
-		dev_err_probe(i2s_tdm->dev, ret, "Failed to enable one or more mclks\n");
-		goto err_disable_hclk;
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
+	if (!pm_runtime_enabled(&pdev->dev)) {
+		ret = i2s_tdm_runtime_resume(&pdev->dev);
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   i2s_tdm_runtime_suspend_action,
+					   &pdev->dev);
+			return dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
+		}
 	}
 
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
+	ret = pm_runtime_resume_and_get(&pdev->dev);
+	if (ret)
+		return ret;
 
 	regmap_update_bits(i2s_tdm->regmap, I2S_DMACR, I2S_DMACR_TDL_MASK,
 			   I2S_DMACR_TDL(16));
@@ -1421,6 +1436,8 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 	if (i2s_tdm->soc_data && i2s_tdm->soc_data->init)
 		i2s_tdm->soc_data->init(&pdev->dev, res->start);
 
+	pm_runtime_put_sync(&pdev->dev);
+
 	/*
 	 * Register the PCM before the DAI: adding the DAI component can bind a
 	 * waiting card right away, and the card must find the PCM component
@@ -1428,34 +1445,11 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 	 */
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret)
-		goto err_suspend;
+		return ret;
 
-	ret = devm_snd_soc_register_component(&pdev->dev,
-					      &rockchip_i2s_tdm_component,
-					      i2s_tdm->dai, 1);
-	if (ret)
-		goto err_suspend;
-
-	return 0;
-
-err_suspend:
-	pm_runtime_disable(&pdev->dev);
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		i2s_tdm_runtime_suspend(&pdev->dev);
-	return ret;
-
-err_disable_hclk:
-	clk_disable_unprepare(i2s_tdm->hclk);
-
-	return ret;
-}
-
-static void rockchip_i2s_tdm_remove(struct platform_device *pdev)
-{
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		i2s_tdm_runtime_suspend(&pdev->dev);
-
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &rockchip_i2s_tdm_component,
+					       i2s_tdm->dai, 1);
 }
 
 static int rockchip_i2s_tdm_suspend(struct device *dev)
@@ -1488,7 +1482,6 @@ static const struct dev_pm_ops rockchip_i2s_tdm_pm_ops = {
 
 static struct platform_driver rockchip_i2s_tdm_driver = {
 	.probe = rockchip_i2s_tdm_probe,
-	.remove = rockchip_i2s_tdm_remove,
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = rockchip_i2s_tdm_match,
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
