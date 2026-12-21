Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FC5606A332
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qtG3DNVN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3JJquSK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e0hjz8t6ZBh62m2ekh8oOVZDT29zUG2GN/1v9VdeQAE=; b=qtG3DNVN7CPbHDUdbggWSCT76e
	CQ7QZiXJqLzk34CUzAxjXriRnPWOLE0z2r/v7jdVYH59/XK6l40bjBQil7yoXuYMSl4L2VTox9xUZ
	s0/3KZvpcTH+oSGGrF6r/GZxUGKwfWubyyneqWxbcNED+AEGrFkwOerLvCtrIvrRfMnSGX6G0FEv5
	UCNkF8pjoQ1ZSN0NT16jrO7oPHFktzU+v+eUQCnSjxpIT8QcDwgCyWLewEGzx03mGEd13U6QwzRoL
	TfGKrFExmyekbA9p5+Qqmxp6sLC/b8IveIs3ugeSpTViXgemuCNU1peskzj+OATIaFoaIr7GzftwT
	QJiS9ERw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZWJ-00000007a5u-1oBe;
	Mon, 21 Dec 2026 09:17:27 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUg-00000007YdX-1IpF
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:16:01 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so197021f8f.2
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844545; x=1798449345; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
        b=b3JJquSKvFdH8rAdI6Klr0WyOpNEDh0yBDsngBrxRGoEseDMEAiYGMW9MPtJdQ1TvA
         vmAT2S2RqhCWndylE1Cggkp8hcwqB1iYOowJeEwWwvPgUTQjh8zn11DE0IOCG43QWJ/r
         5kJwci0vdDkNCPEFEkY3PYhdELkQ/GNXr7W1TOnyhiVne6Al8iP1zIj3PO9Ri2Rb/wih
         Etf+sxUBXFwhzXhZ7pTX6LEkRxl1fyq4cA6coqXNH+57POHt1O+xegq5ZxvC8KFu8iAK
         v7F6ps1DQY36GImUF+ngM7wf6tqwABXxVJzM9bKV0UZp95ICY8y+L3AJo+LwXo30CkMg
         lzxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844545; x=1798449345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
        b=swiDRjdEvxF2XiGYtUuULSNEbIzqK7LjB54Sl+gUmwOTjvoum5wgqyKRfVn/5TmM/F
         ZgzgOLZCPPlNbOftlk/xQOmiF6W086mCez6RvPUc1QIYYVnWuRzYg9Pwrwfjrqe8BYnc
         2u11F6CY4vcloj7zbC4l+81yvnnn3emIyHe1Da8j+L7oI51pUP7jXF5jD7ZED/2+mo/f
         fTtV9yjj5KXZS6xevbZQYJeQzW+vgx6bze3p+P5tAtbeExUgUagemfCVCpan1KBMQ4/v
         vHCeCN5m6zNvgBspPvqdZr6wfTlz0QdUgCLquulXH8WwhNgdNkhnicDOTLcyeS29YMSu
         uO7A==
X-Forwarded-Encrypted: i=1; AL+hErG5nXuoGTZhhy5R7zF+rg4NauImdQ3vptNHJHmSQXIQqaS2Eu93beI0wC55+ICHYEKnwElefD2s+oruzQvmrA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGskXZ2sufhvV6WAxv42m6n+9LZVj5wyLh+E/mCXbj4O/A1IHAR
	Pkw/9ZbdBFl+FzPEDte857ggkeNUI8ZDNLs/FcBKIgbHfihL8WVlZrtJ
X-Gm-Gg: AZFdTZdiHePIVJaFAniSSxZ96Pf0/NqJ4Ijs6eNAkmmyIbm82s8g/SqM89VcoK3+DT3
	E0bwk0xm08F53vyYMS9eS5DE7jNpCu/LFiUzOzFXKh0EffQS6UQPbIe473rPXNLyvZJglOUJ1BG
	LZ+AdWFfXJvyOSgn5PDU+xmGbMrw3bnqBWu4F3g+R2+iOjJXYGLmK/mYWZYZtRMKi1rjfesaHLJ
	3la+51zuvgWf3HZvyNjVlKw7u8legRzewt1KYRQ2yvk8f1eWiVsEY8hn+nVzJS2WMt0in4RSgfC
	7zohxStQOcfQR4wPebvDTH/1F0csglazZaETgZb3ZVqsBcUg44pqRUcouG1I6PAEdU08QYPfVy1
	B1OrduFLETpY/WX3R4MOHhnOiKLZU7B5vaR+qd99trrKWJhciiB5PIf52SJfGbz8T/K9fFrbshe
	ITBVEufYaY/zoDFQ7cKEkRtP5wl9yuwD3t+x5J2p5eQh2bUZ5w0A0jW4GspGtdeN+tJbDs/k3zo
	wGYF9rRXFc+mFhPNThVFPJonblKLrZFEGiqWcMw7Lx5u6IndacHICrQv1uQtjOPWD6KzhYOAH5h
	asOdfcZDRtqyMql3L/+IQyoQOPIe58vwZ99LUtTADjhFXApD2dwGiY3pxS26YgSOqP7jZC+Y5/v
	FFQ8eizXiP9xb3AQgJgun
X-Received: by 2002:a05:6000:290a:b0:4ef:e672:a1b8 with SMTP id ffacd0b85a97d-4efe681e553mr2272546f8f.23.1797844544550;
        Mon, 21 Dec 2026 01:15:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 07/09] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Mon, 21 Dec 2026 10:15:36 +0100
Message-Id: <20261221091538.17135-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011548_088082_3554CC6B 
X-CRM114-Status: GOOD (  20.18  )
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

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to low memory when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the cores array.  The cores array is now drmm-allocated, so it
stays valid for as long as the DRM device (i.e. while any fd is open),
which also makes the reset-pending check in create_bo and the
postclose detach loop safe against unbind.

Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages can
land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when faulting
them in; fall back to GFP_DMA when only ZONE_DMA exists, and fail with
-ENOMEM when the kernel has no low-memory zone at all.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c |  3 ++-
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++----
 drivers/accel/rocket/rocket_gem.c    | 37 +++++++++++++++++++++++++++-
 3 files changed, 47 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index a678f77da..c7d7389b1 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -28,7 +29,7 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	rdev->soc_data = soc_data;
 	rdev->max_cores = soc_data->num_cores;
 
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores,
+					sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 64efd74a5..538ccc228 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -247,20 +247,24 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->cores[core].index = index;
 	rdev->cores[core].soc_data = soc_data;
 
-	rdev->num_cores++;
-
+	/*
+	 * Publish num_cores only once the core (and its locks) is fully
+	 * initialized, so the create_bo/postclose loops never see a
+	 * half-initialized core.
+	 */
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
-		rdev->num_cores--;
-
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
 			devres_release_group(&drm_dev->dev, rdev_group);
 		}
+		return ret;
 	}
 
-	return ret;
+	rdev->num_cores++;
+
+	return 0;
 }
 
 static int find_core_for_dev(struct device *dev);
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 995807250..947f092fa 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,10 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/mm.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -91,6 +94,38 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open).  The cores array is drmm-allocated for the same reason,
+	 * so the reset-pending check below is also safe against unbind.
+	 * Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages
+	 * can land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when
+	 * faulting them in; fall back to GFP_DMA when only ZONE_DMA exists,
+	 * and fail with -ENOMEM when there is no low-memory zone at all.
+	 */
+	if (rdev->soc_data->dma_bits <= 32 &&
+	    totalram_pages() > (1ULL << (32 - PAGE_SHIFT))) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		if (IS_ENABLED(CONFIG_ZONE_DMA32))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		else if (IS_ENABLED(CONFIG_ZONE_DMA))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA;
+		else {
+			/* No low-memory zone, but RAM can exceed 4 GiB. */
+			drm_gem_object_put(&shmem_obj->base);
+			return -ENOMEM;
+		}
+
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
@@ -167,7 +202,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 err:
 	rocket_vm_put(rkt_obj->vm);
 	rkt_obj->vm = NULL;
-	drm_gem_shmem_object_free(gem_obj);
+	drm_gem_object_put(gem_obj);
 
 	return ret;
 }
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
