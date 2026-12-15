Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8381460A382C
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U2XFeyNJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgQZmQta
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=byU86XBX+oy6doFcfDfPbRgr7vULD+/UhqwfX9+dLCc=; b=U2XFeyNJF27yyNrJi5JHv3pqAP
	EJ1fshhsBzJeovj+UkLfoxa8IfDLpvtsfgeptpdVMVIN/+v7CMluyPt0D2yyeB9WRaUKw5p0HG9JA
	dbVKPKg6UDqe7McdUNnI/dJYeQplj9EJqRTDHELFuYAz/HwqYmhk5tbQxKgSW5PXFBw4mSmaJEi/N
	HNBvEF3AzZpIXQ572eiHu9bMW+P2nT5wMIkTG+SdV6+kNdmAbMU0mO3MmKjftujolsIQawAbCKTts
	YuQ6bm04++mRD+ToHXMXXD4K+89cbKvCk4nThHszNzzCEPH0xQiWdUxR2CRzs860T5nV/cpda++2Q
	GX0OqmGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0e-0000000ACfc-0Pta;
	Tue, 15 Dec 2026 10:43:52 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0O-0000000ACPr-13Sz
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:41 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-48dee593f18so466345f8f.3
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331414; x=1797936214; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yuMrkVlZAd5rSzyrorVDxwag36lOENfbyCHtzLL/qVc=;
        b=HgQZmQtaWrdS2byPs/1fyMti+z4lkzJ5W055sL8rtOUBZ1OMooMl7w/VvfitGd6AZ7
         cZaNMRtMEt2afkeKa7prwK3hTzgt08+LiBbqgd2McbmBj3F/OUq6Ml7RVH9PTvM8dPVI
         g6w/6ubMkb657lTgLuy6JZslVIlQX1ct93BCBntmQqII1gfZ8klt+HQZ4SR1fHYgp4M5
         9kIMlujnBy38kqdT017140ZfnVZvgVw4v83XHYwyiW+1CZAyQ86qoEjBVPg4svuYP3fm
         N8MLZflkwpNKOnS18yfa+AGLpocuGkV4VepVXNt4zoNEk2TfJD2LPvakXtLMs1gNGlSu
         o7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331414; x=1797936214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yuMrkVlZAd5rSzyrorVDxwag36lOENfbyCHtzLL/qVc=;
        b=vh2WOZMp1L2ttCWawmqn8l7qbfM09tCh+EsBHBe49FqWBy8tJeo9JFss0LC45CdQnS
         Z1yTPruydcVqmBoW0k/ojR6cSSZ4q81e6QmnHt1H122mWbJhoim2lrthSGyBgH5ggPT0
         HTSqfK9V00q55LF81k2usCRq6w1yhkRIf4pqkUYNmfLUYcnIFjS8zs83rxMuOSELCXLk
         peIwaK1l3fQ+6A/qJ56DnZ3sZB73p9BCQySx23Pu9ZD01DaGx3rt4ODhdqvCfQ5hDo/c
         q4krpoQyFT945BLr/wE3a1Og84WjOAA8ACiw7rgMQ6X+vcOckin6i8afraKoXJzCw1aO
         EbzQ==
X-Forwarded-Encrypted: i=1; AL+hErHSv3aCtOqB18GbC8DdDyMD2+f49ne5oCc4jCwMlwEdIK1yIbIZjOVmmqPn9xuGTvZ72Cw1R9k+fO1zRDrCvg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/vsflBNijVAF2/14+7EyJaHCqNOMCCVchWnHg6i++/5lgwjsci
	LBDruHqq7xuw2xvLR2gg4sClqxdlypH4QMNwHQn6BIC51L16DPqJJRRy
X-Gm-Gg: AZFdTZdY23FkgYKkSQVaxLNpY7pbBVvi99nQjR83+Tfktmfz69iu/Lt1mF71xPcAptA
	16v+y8NFGkumxlpveqXnnrRQEHa3lvgxUMzWzZLSsNG42XvPljxGhmMQidSN61Rg5mzAx7li77g
	eXDblfMD0JqLokxgunim75x3e8zUmrWOTTmuU4+TN3G5NMOnyELER4bn6KTM7WGjUhTFy8nxt8k
	WjGY8/TcieRluDsyP4KRqZmQw5Vyr9vqKO8GmWMaIGcxDJJppVAN8x+WrIc3+aeQ7tF1aukjf2Z
	OJl6xcmmqwgdYEVG9llR+S5Qii59618+xzNEshMnPEAjnsVU5Y/K+PIDOlqbNrVjt6tr5H4crQZ
	jBfavyE8MxDLJNko3jpJ0poxSicoKLUtudbs93gEEhy20tWiqljsZLcYLIqShGnIGR7ivspz7DX
	cEc8N/tqT7/SCBjCt6a85unNgI9wUVwHAD8AVUkIi2AneFPBQumYTYPaNET5GbQ2IO6rLlbOoAq
	AdUt6bpPDn0OKxxRG1aKdad86osORVe7MsB+Akvo2NTlluSBMddU1V0l+TqAgjWSfNnL9s8j48p
	fT98iH1rcQU4mloCdZK6p/tUoSPEbP2wMqd6rFTsqamGZciaBRlYm93QWeRdS1baQA/X9n+PR5U
	=
X-Received: by 2002:a05:600c:c167:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd88e558cdmr64088445e9.15.1797331414240;
        Tue, 15 Dec 2026 02:43:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:33 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/15] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 15 Dec 2026 11:43:18 +0100
Message-Id: <20261215104332.1959585-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024336_314039_01BAAE32 
X-CRM114-Status: GOOD (  15.61  )
X-Spam-Score: -1.9 (-)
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

From: Midgy BALON <midgy971@gmail.com>

Add a per-SoC data structure carried in the OF match table, currently
holding only the NPU AXI address width, and use it for the per-core DMA
mask instead of a hardcoded 40-bit value.  No functional change: the
RK3588 AXI master is 40-bit.  This prepares for SoCs with a narrower
address width.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  7 ++++++-
 drivers/accel/rocket/rocket_core.h | 11 +++++++++++
 drivers/accel/rocket/rocket_drv.c  |  6 +++++-
 3 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index d4c06ad4b..bacd4456d 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,6 +7,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -21,6 +22,10 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
+	core->soc_data = of_device_get_match_data(dev);
+	if (!core->soc_data)
+		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
+
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
@@ -56,7 +61,7 @@ int rocket_core_init(struct rocket_core *core)
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(core->soc_data->dma_bits));
 	if (err)
 		return err;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 0b7e82ae7..f9939cf24 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,16 @@
 
 #include "rocket_registers.h"
 
+struct rocket_core;
+
+/**
+ * struct rocket_soc_data - per-SoC configuration data
+ * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ */
+struct rocket_soc_data {
+	unsigned int dma_bits;
+};
+
 #define rocket_pc_readl(core, reg) \
 	readl((core)->pc_iomem + (REG_PC_##reg))
 #define rocket_pc_writel(core, reg, value) \
@@ -43,6 +53,7 @@ struct rocket_core {
 	 * the devicetree.
 	 */
 	unsigned int index;
+	const struct rocket_soc_data *soc_data;
 
 	int irq;
 	void __iomem *pc_iomem;
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20ede..306962f0c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -242,8 +242,12 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3588_soc_data = {
+	.dma_bits = 40,
+};
+
 static const struct of_device_id dt_match[] = {
-	{ .compatible = "rockchip,rk3588-rknn-core" },
+	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, dt_match);
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
