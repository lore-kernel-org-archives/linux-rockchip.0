Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDF6606A69A
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fzAYLtsK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F/CGJV7N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q1skxyAMBVF/7bG4TH6rYXJ8yiPcM3ZjtJPWM2cZa6M=; b=fzAYLtsKIe813TXMRqEbepPAPM
	J+wi+FXyrIDpSdu/UJvXBXIDYYN4CEKeaoUOF8wUkJMa8mloQyVqbmbhhfKrpFqxulZPxWD4O4ocu
	gZiei8ckkcZH41cQzzu9wljFLNbaghuKgoJ7eKLVg+Lf7Xgv++ZPQYKXwOQ+qifqnAjn3OOPYmrsQ
	XSwLIIx9hovkhx+4TrrUx6f2vX7YvKKK3FnxuYNH6waiOBSuXHFJUquVVQ2OsYX3YypbaZfqiHiov
	09mRVVdFqjONDUHA1gUQ6wqN8WcU/nHu8nzjfOyAtkfZdFOUZChYYliAxWzE2G5e2C1UIruisAP/F
	AEMHKaPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0c-0000000ACdW-0iWR;
	Tue, 15 Dec 2026 10:43:50 +0000
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0P-0000000ACQ3-1seZ
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:38 +0000
Received: by mail-lj1-x22b.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso5607571fa.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331415; x=1797936215; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAUp7vk+RpTieRUwwXL67gs3kvx64MqW0ny9X3RSdRw=;
        b=F/CGJV7NoTiq/93SqDw0SFTTUsupaBtFB+a4G8Ve2eqW0Cu7pmKgQqrSO/G0X3TXE+
         w8VhrEZasjJHeDVHOFx7VSY7lu1Z3CpHxgEkJdmp7az4XHHzVNK+LM0FIWvc3JrdTodK
         P7CvWtGQQF67Fa2jdWQug+dunALbgJej2n40Iqka3teumwgfO3pW7H/Zw3xfbzyF5p+d
         mts0RB/njq2/yJUtxcCjiusHGGEFgz7z57D8DVnV1oaZBAfvc7KdcfpHrdxMXsnuTZts
         TafnHWSyNKDuLm9E2AXSOYEhKc3WdS/KbgQR5Jjlqe9XbQbrRtU3Am9xxoMcsHuA33Hh
         Fb6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331415; x=1797936215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YAUp7vk+RpTieRUwwXL67gs3kvx64MqW0ny9X3RSdRw=;
        b=cpwZeIw5YbHZGc/JUUtmIyArrftPX6U9TTlnLIH0ZktMHjX6lkyBD2ZCr9xsMYdgMn
         ELGB0AzWLyR8OoAj9zLEGWt/eeB3QiTT53ZMDiLEwOTIQGNPuQ8NjFqaDwLiqmKPS5X4
         KnlaXjjqfoWJp5W08BgBidKSczT9RO4UqTvkMiazcmCs6RuUvy/1GiwsoHGoOBkImfH1
         R6Mpqa3HXJt3xS+nIsHdrIzktMXGiK0MvVk9Tho60pKOG+5h6Qaj5Ok4ZyziZzzetrlA
         qP/oU6yubve791S8cfVaXSfg+bO0/209XVhX24Xclau/OIaAdn0Lf/BLwAHksBN2mOj+
         V3pg==
X-Forwarded-Encrypted: i=1; AL+hErEpysFlFvzRucacvggLGu6A/QvTIbUj7wei/Ah7TP94rjTvixGwyIZT/DFlLiSN8654osXGGPnxHefqnIdu5w==@lists.infradead.org
X-Gm-Message-State: AB4q+uHW4Hcwe4B7d/RR9o3Nlodw3M025PJMw/nKocScL3/FDFJfhUxc
	hZRDDceZ/3FVMdh+fshgQ97wUgETtfzMh08W5qITaiTxsZmb81ucR7ihoVPo5FFY
X-Gm-Gg: AZFdTZf5od4iTXrbJeihTPwGAI8E+OFVJdWDJXrlYstBb3D8+qSnim7TSTu+VDvZT/L
	bS7vhIUEBQsIcj2Mi53cBkPTKPUTZ8hD7gqtT5vvlxRwMg3m5FjYO5YFufQl5Bgv3UWkXSgtYWr
	hzMvZXw7llQk40kazj0kD6oPfc8KIwMhVVuuPcVOYe3/9zWrJGQlfkCmVRdZR7jcoBqh97X+/S2
	bQuuDyNIrRCQKWWQwEufFFwSx8tX6U3wkHPdwKs6cqmVgEtvj7VSgz59tyU8ZC0J427OeKdmOWr
	qMxm9XIdHtFR6tfMJHa/0lsteeJFIno+f6/vWjy2HrqCS4RqORQcbKoPDGs+oxNR8hxOJQKSYKH
	WMo7BmyZuVdKO/GRJMD2g1t+vu0CYJtboE8Gcf4RCzzLbgzSlUNfMzk7f1JeTwg90xciSuAxwlo
	2/VJgD0RJZ77f4hAuDQlTGv6mdu2cC2oR5P8y3P6hts92mYBZa8wWKqTMijyBAaGHc1sio4WnDE
	/7ih/GWhPRNDHKcjJqwGfUXb3BVQ5eF1W84syCdUEamoKpDl9ByhMwykZ8osVVuyDeoTbw/ZSyb
	mrHo7TwhRgd5R+T2iQluptH4F2feJABG+do748HVN3RMkGinCi3BtlR3bcfs7BZSOwMhNunUJTE
	=
X-Received: by 2002:ac2:4c4f:0:b0:5c3:80c9:2b91 with SMTP id 2adb3069b0e04-5c51897d3a9mr2529902e87.54.1797331414893;
        Tue, 15 Dec 2026 02:43:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:34 -0800 (PST)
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
Subject: [PATCH 02/15] accel: rocket: Derive DMA width and core count
Date: Tue, 15 Dec 2026 11:43:19 +0100
Message-Id: <20261215104332.1959585-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024337_569647_FF1C953A 
X-CRM114-Status: GOOD (  19.71  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

 from match data

The probe already has the per-SoC match data, which now records the core
count and DMA width.  Use it for the cores array allocation and the
device DMA mask instead of re-scanning the device tree for available core
nodes.

While at it, reject a device tree that declares more NPU core nodes than
the SoC has, so the fixed-size cores array can never be overrun.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h   |  2 ++
 drivers/accel/rocket/rocket_device.c | 16 +++++-----------
 drivers/accel/rocket/rocket_device.h |  3 ++-
 drivers/accel/rocket/rocket_drv.c    | 13 ++++++++++++-
 4 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f9939cf24..de71749db 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -16,9 +16,11 @@ struct rocket_core;
 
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
index db137e2ec..bad736a31 100644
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
@@ -27,19 +25,15 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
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
index c62d56701..b8983553a 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -23,7 +23,8 @@ struct rocket_device {
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 306962f0c..62ca2b209 100644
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
 
@@ -199,6 +203,12 @@ static int rocket_probe(struct platform_device *pdev)
 
 	unsigned int core = rdev->num_cores;
 
+	if (core >= soc_data->num_cores) {
+		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
+			soc_data->num_cores);
+		return -EINVAL;
+	}
+
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
@@ -243,6 +253,7 @@ static void rocket_remove(struct platform_device *pdev)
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
