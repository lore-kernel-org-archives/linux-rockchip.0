Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009E0606A332
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MGzUh10u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emC3WSiF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e0hjz8t6ZBh62m2ekh8oOVZDT29zUG2GN/1v9VdeQAE=; b=MGzUh10uCXpz7O3tMB8hc+CQB4
	rCX30aan4ajO76SR0p4p4VRmOFn1N+E+XaoSQlOhEhh9CDJYuX97R5jZ/P0DmcOoZtf3x77dC+l4C
	E0F1sWwkVJJZPPz58dyspdatsaUwZcFVGdCoRCmsx94Et3KC7O3CSnZSx0h4a9h09J+lB60paxJtz
	vjxVFZwDIMjxp0AjneK7ILGuOHRup6tCvTRsdmHymGvc4SW0VtgRv35go8i7WXem04CKH0B1gYCCC
	s7dPtGd4qB2a42vtkfPBe7G3CYUvJK6A8Nh+Qa2B5it2LqYvqpORQHl3SXnsT0gShMJ9Fv5JuAUXP
	D8fODUMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ7M-00000006tNo-2ADn;
	Sun, 20 Dec 2026 23:15:04 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5h-00000006sUf-2A8j
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:23 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4efce145bd7so251409f8f.1
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 15:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808400; x=1798413200; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
        b=emC3WSiFZrnahve2Vw6cyqFsLwXqm7oXFf72uF6KO7WH7ysVNpbcGHUOTu29JAaT6c
         pQTjbyScXbP0f7Jr+z4OLxfFshX9tt2Xcx8HEzZo2zJNOQ5K7lEKSXlSfKBl0eeNFQNY
         CVcS60zq+lBxHGPZvfHVIMMuq7F6IOD7+bZYKNFrtf8wOHeFDySo1f97Damd19R5GJJB
         xeZXzyqa8c9no/oYTyjX8IAj/eqGW4MOrCSG3vifdoUpNpm5zCfXg6e6CsssscDrSB/z
         0hkUFKZMOCQHHTmON32WiUl00pXSs5JJYgXwHpQfsuT4lWxYdawtyB45+LGpD4tXxfhA
         LXew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808400; x=1798413200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
        b=pgHcKmD2g8m3Ymly/qw0hk8eQ4Z/1Y5cST+z7y+klSUBw/nK75ghNB56AY6yWjcmrH
         ziVYkUgF6+j7OVrWWZPV+6n0I9MKQ1Zfvv6pGw72EDADJxQ060n/JM4m8pzS5UOm24UU
         ZWxl2oh7HvJly061u786sAItukKcbvHfT6dQa68Sg+CSGwq7i0xNUxnkqmFZOU+aFYDU
         yBlEsDy3iKMk5UbAuyCR8RKScY54WJYOwu8JHrOwOL3J+JZVpwhwjRWwEy9hRmeU95G8
         4sV7vhJysg2dyWL/f1uKGjVCwTWRh8ov+KtTNdbPJMQfUUFpAiuS4WgK/NC/e4VgzD/1
         rg4g==
X-Forwarded-Encrypted: i=1; AL+hErGJ8MwdduhVup16HNJuq03ZxwXYGo+n0wd2SZknwn/fu1+srk+OQjsao7aR5SjIZXr7umdicUNrdqP9rejhqQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGdGl5Iw3bzQVssrlGiQWKc7nAm+L26jZVRRj6RlZlLU3ZKOCkm
	9KDXzeZI2MxgeCdDr0ANc1T/caHwKXEpc0Ee2MlwrgfodYxDvnfhKa1g
X-Gm-Gg: AZFdTZdVY5AeMuC78jxuRq+yXFzjZd8hltDrFtjK6fNewXt4Fa8dRTAUfkaVWOeU6Vl
	kxgr9ag9ErAtttJgtrKEvROMSMHTR+BTn0mvqhNcR1BYsh+ZrOXGZAIWahtk/nU9CoYBxmTxj4F
	sqRxb4wLqyn+ZLyEF7LzhmS517hs1ULYFGNu0FIqXlHJ5RqtSxfrOhK5YL1yBvv4N/d4o8W4g1c
	7dQwx+Zbvta9nBZz7Dnz0CLeSJyE1i/6nCgRLFVCmEgnsnyuRG5jXocBnGvGuFbgnflRuCV6b8C
	St57nUYrkdVLzzvg1DFg9FTWWhmL8vV0cIdczy6zQYyBzUx+CYYpP9lFkmSX9IZNUQyUVAmGu/Z
	G7M9TZaZ7k/8foClP86LeahI0N2MhLvz5ZrZyaXM5RuyBVcthrPuILXL66Wnz48gphwhF3NxH6u
	AID/3qRqfpnPH1OQ91x4yLtPDN+B/iJVhVKguWvShjJ8V2PCCdF3F87T3D+zRn5BO8GhTGK2TB0
	Chtc+SR4a/aoQKkaXia7M+ktRUbxrvFzgxlbgwA0tpoDJzZbyCQUEmsw+9QQTjwjCoD3HS2Ut55
	fwyEvD1faHWPPchjy/QkuShK7mf8VwzO0z7XbvAwd1ALNvtuurK2ttRAn8Bwyk0nVpl7X1xTGfu
	F+Z0+hbbeOdYFxWMIloZITIXp6l950gAETnodbA7WzV1ZWQ==
X-Received: by 2002:a05:6000:988:b0:4ef:ecf4:f6c1 with SMTP id ffacd0b85a97d-4efecf50034mr147322f8f.43.1797808399746;
        Sun, 20 Dec 2026 15:13:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:19 -0800 (PST)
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
Subject: [PATCH v9 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Mon, 21 Dec 2026 00:13:06 +0100
Message-Id: <20261220231308.40951-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151321_713557_59E32487 
X-CRM114-Status: GOOD (  19.92  )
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
