Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71366606A320
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ojgcZ37C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=BqinG3lQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAvwwcHO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=07xgTQRZ6UWiv5C90Il4boRyQAOUn/JSjZfKspMaXWU=; b=ojgcZ37CSg4E/qiLSYoEcz6cfG
	z56sQmhK6OTqf+Q66vuZGUFdM9q7SRtYCTKz/uk68LGQ9XXkjEB71ZMA/BBzLK9kLLlE1EqYQm83E
	0oc55l+9E5N1jdEw2mqyYSFrrr+k7poTCm20kv37pR2U4OvH4Qj2539rcTkbD6Qw+dB+92mGvbjk7
	s0IKP082ZziNIhSJPzpub75zC8redobO1OIKHstqVEs9NEs3R+nGgUHRfngkTA2dLiA3Y9xF+9mhA
	e8jg4p1MF8BiMI99bT8T1lvLhsYlWEUKHDbBzcLL+TFsjQcYdnUsb1yhh6t/sqkA2CdgVT6jrjMO0
	nN17dfVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzCC-0000000FNmV-064s;
	Thu, 17 Dec 2026 00:18:08 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBr-0000000FNSh-3xKP
	for linux-rockchip@bombadil.infradead.org;
	Thu, 17 Dec 2026 00:17:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=; b=BqinG3lQ54N5Sc8Z+vlRiowwcV
	3zzyCyGyNlkhzw0ja36gbOS83rIxdKIIm+EWdipWzF7Sbf9bE2Jxnv/dnrtkHP0LN1l3yPIVJuiRU
	N9BgTwnFSmDelQ8HDBo9zXJPCsc+/P/Htdmlbn/FU1oJnIZakBBEWmrgQfOPEv7rGC+rJfTYL16cN
	ZeyRGq9b6kJRhzORfem+LSWE1tPgWmIJWIYuVlnWivp1ef8qHsGdbDnRt4x4XPwsByoqhGuxYScWr
	Tlvoo06w2/8PRkzsyp8arSdzW5kuK/uyY4NSKM7ZvBrNTnDsNoEN1ByVgZ3y2hyRaFKZK3T0X0i7G
	d+Bt25gA==;
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBo-000000078LI-1Okm
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:46 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso80185f8f.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466663; x=1798071463; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=oAvwwcHOssuHOosjsVhn+lYinGglBWO6SIifKt4u4P9WZXscurZGtmOBRwJsQgS6pE
         wFEGwwZ+72xcg+CwdKASMYZOMIDnKGVZSMS4zyOVvHIH04zQ/iJOv/x+LsGPVDZH4WV/
         hzLEf4kLj30L/ysDawgJ8SA4MsrI54pds7o+d2C3wHed4ozeOEIBNIP2s9JFyA8gg/b2
         SN0gj1Aoc3GKw9eNFpvZNSeWJ6woVC6yWtFE2mD01dlYWjD8JPMzRX7ligLlu5r7PhOB
         2lwtXbsggHNbK1UbhmjqFArhcUzNNDgUqN9mR+LGrQz+BQO3UyM2YUKU4cEX7An23jn9
         mXNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466663; x=1798071463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=0uVMN1cmxxzqsebUndndQqoO6SmQ2M7Js02Exj1KzHdSZaflhaJo7cb8qwZ3Oz+TNl
         39SLrdVoets/cuIuCip0gx2/tWgQv+Je5xFubOruo5IvxPbTCYGtJc7TNMDJwcP1WVCh
         9X3rg766yEzip8rmRsrH3WCDhoHVRriSGlxciQdTjxkSH7MpydNyz77JrwGgufMPwDkK
         6Hnz7/2dKWESC3HsOtRpG4ei1n+iRobJ6OCMinuUSeqOzE8qAyrtchIlWjENbtCMQ4cN
         X3cbsE8BfTU6sboaqBL2/fA65NTBbAEPsKZaXQu6V0YBurcB52fP9p1p3uxVye97iF0P
         htCQ==
X-Forwarded-Encrypted: i=1; AL+hErHiwxjxQSlEgBGic/KHLwSA/LVrB6h2pNYsBhz46/GVAS5qDvBx0lPeenHTwJwwdam4D0wZ0Vdn93LDes0uRg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGRDptZrinrbXgm+K+yrsVF8UJo1q/u0GK0svZw1xz0SJgfE8/8
	ez4GJCXo8tLb4zoQm5jw0DBH7xrijOaawI8QppixehTRLQifdtXcbexd
X-Gm-Gg: AZFdTZfVEOz18LextRhUQi3VihK17Fj720q1xPiF/mR94WGFpyfcgHFCUv//sFq2ukD
	YsgnbE2t+olEmbNnFvzs173dW6TXsYiHTkO4K0vlITQ9AGqU6V4MU+PvLIsWDBzGM51YncSnhq4
	cHeinDzVaiw9QG3ptbxSY9Cek/2TlP+dCanUQdeM4o9eN3cQJSoQ7kEnoO+7nH/b8ASV1LIhuNZ
	qcc/59Z+TELxlWA6AjPajsxMBc8M09Bh84XrHdsEWS0afGssnL1RQc39LwZ8AU+iwlhVFDR/Giz
	jUjPuzDvX+uthtfn+BgLn0AzSIIUpkNWPrkUdEB0cOhLlvdMOT5LlANbShziyTNDepaI4pVbOVK
	Od9hY+4fHc+7GFXsFA6vE17F/t03ATx8dLYCJW8+akvDpQDJvbTCrnrtGaB6VFf9rJvWrs1ngZo
	U7c5gGSbV6MsiWQ3lD6rPOqpAjOhOrOE4FLQ+yVLVGRwQ/YDzV5CXffPj/wBtwZiIWtaS3Dgl5N
	2AbVnQ/69g+N+idtIKLZEBiFWLEqbPZlp7GpaNXzf71KIqWdMS7qcdjnR5y9C3xezIlgOCF1nRf
	JROYj0PXC35UfI7fn8rO8R03om1HIsE9VUh7m+wBHMOJJ6fr1VDBLOQejM1XxumglcnRXREoGSw
	9PUc38y/UVQhgYcJEDH0LfocS
X-Received: by 2002:a05:6000:24c9:b0:4e8:9fe2:c825 with SMTP id ffacd0b85a97d-4ec1d5ab544mr226431f8f.37.1797466662940;
        Wed, 16 Dec 2026 16:17:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:42 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 06/13] accel: rocket: Derive DMA width and core count from match data
Date: Thu, 17 Dec 2026 01:17:28 +0100
Message-Id: <20261217001735.3242899-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001744_310868_B94D66CA 
X-CRM114-Status: GOOD (  21.91  )
X-Spam-Score: 0.1 (/)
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

The probe already has the per-SoC match data, which now records the core
count and DMA width.  Use it for the cores array allocation and the
device DMA mask instead of re-scanning the device tree for available core
nodes, and cache it in both the rocket_device and the per-core struct
so later code does not have to re-do the match-data lookup.

While at it, reject a device tree that declares more NPU core nodes than
the SoC has (check against rdev->max_cores, the size of the allocated
cores array), so the array can never be overrun even if core nodes of
different SoCs are mixed in one DT.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c   |  5 -----
 drivers/accel/rocket/rocket_core.h   |  2 ++
 drivers/accel/rocket/rocket_device.c | 17 ++++++-----------
 drivers/accel/rocket/rocket_device.h |  4 +++-
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++++++++-
 5 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..1d96db868 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,7 +7,6 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
-#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -22,10 +21,6 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
-	core->soc_data = of_device_get_match_data(dev);
-	if (!core->soc_data)
-		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
-
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 97c028879..2fd114adb 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -14,9 +14,11 @@
 
 /**
  * struct rocket_soc_data - per-SoC configuration data
+ * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
  */
 struct rocket_soc_data {
+	unsigned int num_cores;
 	unsigned int dma_bits;
 };
 
diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index db137e2ec..6753faca9 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -6,18 +6,16 @@
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
-#include <linux/of.h>
 
 #include "rocket_device.h"
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver)
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data)
 {
 	struct device *dev = &pdev->dev;
-	struct device_node *core_node;
 	struct rocket_device *rdev;
 	struct drm_device *ddev;
-	unsigned int num_cores = 0;
 	int err;
 
 	rdev = devm_drm_dev_alloc(dev, rocket_drm_driver, struct rocket_device, ddev);
@@ -27,19 +25,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
+	rdev->soc_data = soc_data;
+	rdev->max_cores = soc_data->num_cores;
 
-	rdev->max_cores = num_cores;
-
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, num_cores);
+	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(soc_data->dma_bits));
 	if (err)
 		return ERR_PTR(err);
 
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d56701..922d667cb 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -17,13 +17,15 @@ struct rocket_device {
 
 	struct mutex sched_lock;
 
+	const struct rocket_soc_data *soc_data;
 	struct rocket_core *cores;
 	unsigned int num_cores;
 	unsigned int max_cores;
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 306962f0c..c2de13f6f 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -174,9 +174,13 @@ static int rocket_core_hw_index(struct device *dev)
 
 static int rocket_probe(struct platform_device *pdev)
 {
+	const struct rocket_soc_data *soc_data = of_device_get_match_data(&pdev->dev);
 	int index = rocket_core_hw_index(&pdev->dev);
 	int ret;
 
+	if (!soc_data)
+		return -EINVAL;
+
 	if (index < 0)
 		return index;
 
@@ -185,7 +189,7 @@ static int rocket_probe(struct platform_device *pdev)
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
 		if (!rdev_group)
 			return -ENOMEM;
-		rdev = rocket_device_init(drm_dev, &rocket_drm_driver);
+		rdev = rocket_device_init(drm_dev, &rocket_drm_driver, soc_data);
 		if (IS_ERR(rdev)) {
 			int err = PTR_ERR(rdev);
 
@@ -199,11 +203,18 @@ static int rocket_probe(struct platform_device *pdev)
 
 	unsigned int core = rdev->num_cores;
 
+	if (core >= rdev->max_cores) {
+		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
+			rdev->max_cores);
+		return -EINVAL;
+	}
+
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
 	rdev->cores[core].dev = &pdev->dev;
 	rdev->cores[core].index = index;
+	rdev->cores[core].soc_data = soc_data;
 
 	rdev->num_cores++;
 
@@ -243,6 +254,7 @@ static void rocket_remove(struct platform_device *pdev)
 }
 
 static const struct rocket_soc_data rk3588_soc_data = {
+	.num_cores = 3,
 	.dma_bits = 40,
 };
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
