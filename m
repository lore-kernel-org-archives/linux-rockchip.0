Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5C860A2620
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t5B+H1/3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oj5Rg9eH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r+QrrqNlZwGM23Cmu34l51VhZNn6nHA88OWvWeIe3C0=; b=t5B+H1/3xHEpxqYpgjb4UtaJUO
	LUimESey+KT2kmvPUuCpl8LdILToenpOS9yIREgmfHUKW9mQWkw5qOWuz44j4s2LMDmqm7mfMt11g
	GlzpSb1ID9EKruk3UqSJIzBYWGE1dkA9GahmZtc6nxv/Bjx3s+MdbY+NMuUztfVj/plz00uWwTr8a
	rFV3BVY0vDZeWUTDaxmK0EPyFnzAdny+xr4+8v9RO6ZEx8efxLJCwhI6sGDIi4T55cWVoz+HSxMYj
	mFikWNlm34mYDpmilSGAuV0DwrCJBuKVX+hJxkNRN/7jJq8M9Ce4+lkWWob/EqMcCRIzmmcUR+oXx
	olYMCKOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7S-0000000CuhS-1coV;
	Wed, 16 Dec 2026 08:12:14 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7A-0000000CtxM-2yCK
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:59 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc36889656so11731555e9.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408715; x=1798013515; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
        b=Oj5Rg9eHucJ1PZsvFef7eqMuTWLUYfkUPfcSK1EgEpel4jR6HDZkYjgzh5E1y2jSar
         Fnou9PQNTA9wYkl1addNATb9i+p3lujjcg0BTQkiiHmB6VkV9cj49uvR7Hq3vcDL0Dxp
         9skavlebp57uyx8h7IJPAYVOkagBGqNsShzgSkXHWUTH87s99jbzMQPDRRHrQ/9HAH4O
         n1GcjHzW+42WEVrI6WYBkEBfauRQNgyO5y/fse4ML1CgC3LLL4KsAQkjlB1j1/j4aOyl
         J+K93DWHLuW7OT7rTsbEfAqzU6juzs3QqOZxAdb6niX6dwsBeij5WQgSzAnzxwbBnHrz
         3rYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408715; x=1798013515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
        b=xJM7khT56IQqxHgr+gdIwp3+gUXUzdu0XbhfZKe90ZKS1S/WUv3WkMt4vTBHMqpYJf
         v/8EcfDcah9o+EumLGsO+I1lLX6UhZivjuCrM4shsqaPeaHX7f262WKqDSHccf/4cabY
         zPUBy83+Y7tiddeksEwU/bwkLVqz02TlPQDUJZk1ezUe3QoJuXjXxcTWMYlhm6vgsTb/
         C0kzpmDayMPV/vjD2paevkjJ+Ef3fo3t2+uLHTBIlfDbSgwORn3j1JfBvaGxdWrqKPKz
         bwsb+JxuGXEkJPi1+EYSySvjIERDPTrdxhXxucZMJjY7G7//Xy2qnhGpTa0eZ/ACqvuk
         dqrg==
X-Forwarded-Encrypted: i=1; AL+hErEZ13Wni5GzdTtCgMP8ud7kUjVCTzlPcseVRz64saXwe7FBrtP+/wWwaqikRCzY1Gh6pvgafIkJce5qu81sCA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH2cAtNBZ13UTMCxUcczgrsGz1yhX4TXTqPVfCIrTtAakNa11L/
	k3ban7kxfWVKUXdgFlt57d5KHgRAhiQcSypK9fF00D8b0d+b8MXK1HDt
X-Gm-Gg: AZFdTZd6Ee88EuwQzsu1gQeU7WX8uGJh1Q8dJxyT6KPNrw3ZMDMeCn9ysuGDBK0mtnv
	YatU+UyB/JUTkYNqxIqdgRvBCJkBo0ZxkTmmywNcXqn+cO0Xu3tKEkKZuFBnq6alxAXNqGj/oNj
	uzHl1ORZ7EA+1ivflrv++JfVhNnDnnqnfM7UbDLcTTyupGIy2S3PDNovZv+rpl6Vm8A3VSl2VHN
	Vjm16ENsc7SuMP+Mm0F3JAfQZOcVYwoW8yrDXvH9ICbnrHBYmD22IpZYm88U3fjOps4AGqEVKja
	OoWufyPhvdIdjJQ3w5iBw+7CqVXi9RUW0pDfPcvwa8lVkLwFcqXhpzEWuHb9n4tVwVM2u0ltr35
	E2qp/qd6whkoAzuYzbnPW/Zt/jEQkZr9k144L3n3cyNmD27/8g9OgqP7TYPZqSAFFfvi95grGw/
	who1KruhiZJvQ0b6FEnFMJR4PaZ6mSDccWA/AnpJs+49Sfysfx77ghRTIGMlYepU3NcctvLpjKj
	F9tCf/jyYQlHcrYg+VyDpEf12F6tOtvunrruuwhgzN9nxrKTQmc88onOwDIwbz3zvq4DHIEgN6T
	1xaldFNZhRqBgWBIgVR/Lb5lfOfm0PGS75G8aAtyben8SJ9UniuwA9RiQppdlx96TjxCSGVLSD1
	DZio4DV4mMJ/9hHmtjtVr
X-Received: by 2002:a05:600c:524f:b0:4bd:95e5:da5b with SMTP id 5b1f17b1804b1-4bd95e5dcd4mr7885065e9.18.1797408714550;
        Wed, 16 Dec 2026 00:11:54 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:54 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Wed, 16 Dec 2026 09:11:41 +0100
Message-Id: <20261216081143.2332759-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001156_753623_9035E68D 
X-CRM114-Status: GOOD (  14.13  )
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

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to GFP_DMA32 when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the devm-allocated cores array: the latter is freed on unbind,
and create_bo can still run on an open fd at that point (the driver
uses drm_dev_unregister(), not drm_dev_unplug()), which would be a
use-after-free.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..5debe6755 100644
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
@@ -72,6 +74,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
+	 * freed on unbind.  Note that on kernels without ZONE_DMA32 the
+	 * GFP_DMA32 flag is dropped by the page allocator; arm64 always
+	 * provides ZONE_DMA32, so this is safe there.
+	 */
+	if (to_rocket_device(dev)->soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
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
