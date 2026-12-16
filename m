Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995B9606A320
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u0bxbGww;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/KAXpO5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=M9Zu0IZL8HeS3rdIqENOPBOeWpVtLkh2lZU1OHOIUxY=; b=u0bxbGwwxmGU1FAIv3zew597WQ
	0b0zx8TyILgLvGZLcVBbDXZDX06M1/HHZ8z1KdckNW9rzn/1WM0oP5ZmJRYNYFix1Q0bX5JyzdwqM
	vdQplcn8kRA+QVH3ri05aTqG1DIetZr8fcdIFStHb5iaLToy0rEndtSSqrzgzAGqPyG23r2E8HQde
	3KozyjfOhtf75gE9P2IvvnalwxjwUZd1f/Xsn2h+f3ngGjb6OMl6qrZk/gqDeWcVCFNXxyEomyK7x
	8SARpIIxIRhkgK8W70Jj7NBBexVUqlAOIt4eeMuk7PaO6zTYffnhGTgsaVR23bQluPZixBSwsBApi
	TbXNPcXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlig-0000000DES8-1BMI;
	Wed, 16 Dec 2026 09:54:46 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhp-0000000DDTb-2QcP
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:58 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso15457845e9.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414832; x=1798019632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=udRpzQlhpLNUJDq16NBl2IIiMBJznePpWHmLomm9V8Q=;
        b=I/KAXpO51IRao0ocfYvH/9vVxLzHmyDhiaAR6sBWjkfydLiajkWdcxql80EtzFpihQ
         w2FRe+iyFKHWroKT/fxCs2oGwauMdLwZMrTJBDaNu04tQVfl6VoAviRAA2We3xi5L7PV
         3q0rzWAucOOpO2ZYKcD+kAvfUIKUfyq18aJVmQgOMZS/n+4lvW6uTKYUFVoU6PdYdJ8n
         /B5omQCSIXaLoywlSZFmt/LNWCkLknQbXrcpxqDbg5EjMFi9nRu+bAyP0sEuZo6exwng
         RCI8sfTXqTg8n4sZ/+4uNolqnMnfT2s0OU+vtfnS5ou5hjAWSTGVjFC+vmwd9F47SQzX
         O4qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414832; x=1798019632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udRpzQlhpLNUJDq16NBl2IIiMBJznePpWHmLomm9V8Q=;
        b=JY4AMUGTEBdaaLN4xNWXKaH0fmkOOg70bXP+hsn2KipV7l4CeQPuwTjdlMlryiN3L5
         ycgtiDXvCZZNxXgzeI3em8gXxbSfAVHJtJH2udx2Vdw755RNBtd5NUsOHwYPbKCo3P00
         s1GBWSt8P6rhNqGwyiVuOUuOoSD3ekBh71/7qmwYcnJTAtOvDOfKnx6Ntbg2nCd51jtJ
         Z8kmHs248mgTs3uXlXlCMgVSo3ueyXoOcNaHABWtfTmJTIHGz33abjZbZ5gAz6NIU1xx
         73Uig6Kp93m4FqqVOFHfFE3ZuXl8fPBm0+Zh3ZCuXXExqlpC93hEkGleLrnXS3dpraEK
         gHZw==
X-Forwarded-Encrypted: i=1; AL+hErEbNxAlV3evvf74YYsoqpSdenfQt2CzJQ4vEMipiCk19kRIGZbfyNaXT3tMDq2bICUycbtQHlat59sKXjcYGA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGKNecQb+wnoK2vigBW/t2GDqmPqNuKOezbDv+o4dDAb3oEzgdk
	76kFP5NFX17el9vyS+YPxZ5AKiZrC90UMxF+KlCos1EglpUAAFljsM6H
X-Gm-Gg: AZFdTZeXtOJvNBEhNwCtb5DQAcj71Iae8pX+Jh8JwNHQqbeSoKwVxmebjoJL2EntQ8a
	2Y2c13By3le7PuBaQ9UUk4M5R6m0W2LbKYBZbyrd41iGJRE3QFmZt2rWYkvT9eJS+3uh4jZZKeO
	LZiI9/WBpqWM9EPYn065zPVxKX/XLzonW8o+pZGgfEh9/xs6ydQ/7hD8jyFvxF//9/4DA/ZMeib
	/D8M+sPbe9mThItKLx+bhiU5Em3dn/gHljQgftIV0y6fz9OW5OvxC4KuhYx/InaWWA8FyXP/zyG
	UsDcuTHvPricJ/a4vec+jjnIvSCplvvPK7r7T+yZULmea8hbH7/Kc7aiqhc/GmP/QhVws7OakcB
	XEOtK2kLkMIpCD0eUMfbEtqC3DXh6Mi2C59piy+sB0hmWM17qT+4/gfVxI0BWZ2gvOYHL8CHOM2
	a8wrSbE/LPcwTqs9dQzGqU8V+g8pyFMZY0vGmyT0T3/5q0XfVtH5DGOhP0nDsobmceFi4JQZh2e
	8rEYFKGnHo3+x8Z3vd6xhs0dO8+92I6CcNcHVweAhK8Io+0vsPgRPXgHfBxjXP8StBkUU/o3qwC
	VIqkYmJVJw8YLZVnGfiyJ7UgLQclh7RzxmTiMAtBPlqRVeZ0lJoKqXK9k0vI7Dr53KwdTHAdytI
	Y3WZ1Fg8Ui6kT2pCt+kwl
X-Received: by 2002:a05:600c:83c9:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd936c9588mr32112925e9.29.1797414831492;
        Wed, 16 Dec 2026 01:53:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:51 -0800 (PST)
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
Subject: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Wed, 16 Dec 2026 10:53:41 +0100
Message-Id: <20261216095343.2504526-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015356_090871_34DC7C4A 
X-CRM114-Status: GOOD (  15.23  )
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
through the devm-allocated cores array: the latter is freed on unbind,
and create_bo can still run on an open fd at that point (the driver
uses drm_dev_unregister(), not drm_dev_unplug()), which would be a
use-after-free.

GFP_DMA32 requires CONFIG_ZONE_DMA32; without it the page allocator
BUG_ONs, so fall back to GFP_DMA when only ZONE_DMA exists, and fail
the ioctl with -ENOMEM when the kernel has no low-memory zone at all.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 7ce991771..09361f17d 100644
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
@@ -74,6 +76,35 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open) rather than the devm-allocated cores array, which is
+	 * freed on unbind.  GFP_DMA32 requires CONFIG_ZONE_DMA32 (the
+	 * allocator BUG_ONs otherwise): fall back to GFP_DMA when only
+	 * ZONE_DMA exists, and fail with -ENOMEM when there is no
+	 * low-memory zone at all.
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
