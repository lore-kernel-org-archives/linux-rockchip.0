Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A4A606A321
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n5CDxhsr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJtnMshm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=36vkzYjDwdJi4jVZin6IGyedCRN5t+SooBb/M2CYM+g=; b=n5CDxhsrsg9MsHGvpbkQPuQiX0
	xU+S3e3t+Oz8GodwFpKF6ZfJ5XdlKHXnrLJl0QNlJjcRAVzwscqCbRUltg64FQv4lgpPz4x9bPXJ8
	uUgo2nl7S/a/S9iLdRDvHctcJ0BwJAPSpRsDWo0yHa2zV4S2xkratG2yv0KQ+MyeJurGIU98WHsBY
	HG+RIUhwFfsXvQZCr8gAsQUJJ+EG8r96w8PxHJmjggzVSPnCVeHowieEzHybVRGtR0qnfwbw+X03G
	U508i0Pe99fqN5jn5fRjgcEGIhEKqNfdLty5bnayPMlp0716nMU+FnQCKOJZmLG0eBHitxjKS7V2C
	mFgOdVJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzCe-0000000FOGt-2Qcm;
	Thu, 17 Dec 2026 00:18:36 +0000
Received: from mail-wr1-f45.google.com ([209.85.221.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBu-0000000FNVU-1zjs
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:51 +0000
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so83453f8f.3
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466668; x=1798071468; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooaKmZCzf7sYLyD7IcAb+yyTzIQRxF7PQ0Cjfytzf8w=;
        b=KJtnMshmiAMu5guQtGmupd0Uq1urcrhfHjb/wZlMGcVanP0CoSknaOVPwCtFENpITT
         vL6tpFQRqItYJL3nbIvHs8DtyqQGNyM0i6izX0IKWbz+tC16eenyrPUOm82gjTr+cx3l
         6tMO9HqBz+jYblMfbDVEvxl/n6fk48CsgDUrhCA9JviRwMXolkwjLYm2oNsQkDWkfHF/
         3FyNh4n3h2CmaJSnxw5Gsb/7t2vSLyfe6RCYpmbwDJbhLkrU9a+8Purkr77z+vHdECgf
         xoCEnoTqNtzeCg2CR7eaTQDjdYL6t9nNmvb7KsEJSiwR7oMJelIdVCqr9MGn1Hmxq98e
         A9Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466668; x=1798071468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ooaKmZCzf7sYLyD7IcAb+yyTzIQRxF7PQ0Cjfytzf8w=;
        b=RWWg6X2YH3rX7iT8cfqnxkSYXI1wJdtv2LuIzdplU+D5dLpyV7nP49mFAQic02AA6k
         WmMB1Sqs0qB0fvYbuHptqKrYNIDRnxodqtoV3IIKiPOVsb03xfas6JMelBnSZh//ZUvG
         3MGvjpCLFJzp7LQhQotUR6kGwzzuPknw/Vtwx/xsbRikkxVGvT9JhQkdu5ADe4wk+AUm
         JjU1SPJ3yZTnv7rnvAD4wyPi10euq7oBvpfGmRknZjW7IInaigX1yWGdC2bqRV4jLYiB
         HmvzuUZrTXIycAI/P2AEYOVvsmpMOLFQGh5J8jCEK4GPL9/3cZ1T698xIW+4bR4iM5qn
         YDiw==
X-Forwarded-Encrypted: i=1; AL+hErHHDvJzlqodD8dAXrVAnY6YC+QIIrQzT1rBGNADr4yrXo7S8uI/Zsu5BqeUSXSTyUF9okeUasA3ZcSrNuqq6A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGM6aFQsWtdXdjt8fsf64jHf2coe9og+ZYuR31d+2Zp6n44zuid
	1FCOEgWDElVjIBKof20vZuhVItwjCdVmd4CNrJ9N5sqeaSY+uFUXAezQ
X-Gm-Gg: AZFdTZfKx8UOVoDjL870CsirXfPGUmuFV7xrg0ChfyF1AfgWJAc7wAqN64ePwkIBE+h
	yxpHhhFqxkPwDycnwtxDe/m8AKTE9C+sMQBdpwnPF6uU/WvvuXoSaD0LQqQ1byIg2o+a8gCSEJM
	PQwM0zqCHV+cWOdGI0CDCQDRNaqb4ItGArHewzDWRpFVp0Tcz/fW8ga2an34Fd6eJM4CxBdufHP
	n7M2BhDe6Fyp8ZlhZ4W9ixIa8DpWIiTZWKoOmrqZ0tqHm1AQ5n647v6s7TGKg0MoqvGRg/hN+A7
	57dfFW3ct+a45bl7TVcgcgcR66XRns1Q2fVUeob1tSahJtzFi8KWhLHhDDP46qYRaPrPAZnmmgv
	mqRoI69AckR6NRt3eRpdp9tlILd9rbZEnAij8RFQTKH6XOEPE4xHBw9uk734jmdEtOBPpYSs53n
	g+aC/cfnykyh7WZnx+Lni0XP+p7XRM51oaM/IutaaGYop6JrN4Q4JJQ6GrGs5ldl/cLbA0G/6vc
	T+k6uIg04Lfp8TG45o5tUBHo3fR0f1lRlVElLvWtGb/N6ydDESWuYHh9igOg92UxlXF+JmBZGmI
	m7XEFHcTFV4T7LafCgb43aPxQcQYI3g0QYHy74fSNwuk+rAHT2jvx6o0yyeY6mhDNVzP5nuafFa
	26DnJbL/LUNkrfHwqTocCOVDK
X-Received: by 2002:a05:6000:2f8a:b0:4ea:2b86:78a with SMTP id ffacd0b85a97d-4ec209bcde1mr215950f8f.56.1797466668380;
        Wed, 16 Dec 2026 16:17:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:47 -0800 (PST)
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
Subject: [PATCH v8 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Thu, 17 Dec 2026 01:17:33 +0100
Message-Id: <20261217001735.3242899-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161750_540889_65F6FEF4 
X-CRM114-Status: GOOD (  17.85  )
X-Spam-Score: -1.8 (-)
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
 drivers/accel/rocket/rocket_gem.c    | 32 ++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 82e796ea3..1c7beef43 100644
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
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores, sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 5443e4c16..edd3c83ba 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,9 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -78,6 +80,36 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
+	if (to_rocket_device(dev)->soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		if (IS_ENABLED(CONFIG_ZONE_DMA32))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		else if (IS_ENABLED(CONFIG_ZONE_DMA))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA;
+		else {
+			drm_gem_shmem_object_free(&shmem_obj->base);
+			return -ENOMEM;
+		}
+
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
