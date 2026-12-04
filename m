Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907E4606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 06:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ikvgV1ir;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4HdQYPd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VJKO77TBpVhg3qrnpGqYdwRJGRvt0ycr9FPsDjLHqC0=; b=ikvgV1irPG8Yy3S3540SucFXTN
	8vNlM1Ti1UJolK2JI7YDhLn3pkcKQjKdA7aC9MHPt1joGM/Bayep0i5a1atSSLPXM3eIFeJmdg7mH
	2Xg2FNNrUg7BncvFdFUO94N4MxFoVb1PDczYkA388ZIilX59pkeGoEmtCdiPuYIz3Cz2r9zVU9iIt
	olYI4cJ7NbW/iC+aJd7Qc+9K1ZBFPjaEmJ14wObOmYUg872JeEcOxyB5N11HjEBUMJzWi0m4pw9ES
	Nmn9zYm46b0s3PkvoWS4mOZRD+4RpRgRmmWmnyfaDOJj+H50/znouFBgai+20GqFoPf72FcPrjPRN
	iEINWJvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMje-0000000Gn7k-3pA6;
	Fri, 04 Dec 2026 06:25:34 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMik-0000000Gmtd-1E9m
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 06:24:51 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so3525535e9.0
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 22:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365477; x=1796970277; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=;
        b=T4HdQYPdsUPKA/fCThDI8xZQIEHUWBdtn5F3Z01pO/rODdTU0oHMgReZ9ERJFc0TAY
         Fxs74ULww+s/3FQU1cTsuRJCQh4drLxsbyW1fGV1nWFBneSg1QuP0ejtY2iAeQgn8L0A
         nElLQYuZBtk0ONrvAbNVdoMYf4cs2BiFQIipAECzplOKwygeMiNenXNWurVVwqv7XYGV
         JXVUBqsIgT37DNyjmSuIvEx2Yz2++wZ+tZlI4LC//iEqqzifwCS8emd15Llhcg2j8XKh
         D7UZ6ymAU36JNAoLuQxKYaz1scjprlQzcvc4q4snbwvwLruBLZPMbpSb41w/On9lg9NW
         Xx7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365477; x=1796970277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=;
        b=X34INtKjH3NdaxN0YzniTXZN9k+3pBHn6/NWjy0ysS4JiibZoEW1mKrWnPap/iWSqx
         WPMZTix/UhMPF75UyI2W15Zr+9206Kp2Q8C2Hcasvz8zZV59bGTVOp3raysaHiHhkOwi
         4fLUoQpGtHTdvPCYk9O/mj2TKgNEn7MCEw5G/Ie/fl+6PMKbrOL/oLHP5LCiVW/Hr09i
         LhtUih+tkssxR48Oj290kYMa2TnkpYt8MiImb/2Cz+AWHN1gvoiHTwnnkTLMOUXL1EiK
         ZJ2E+TJJktbT5fUINw85CD71ZBmbA8EQhBHibZ8Bm4BG3rkQibnghe0dc/dAg+ezCtS4
         BGcg==
X-Forwarded-Encrypted: i=1; AL+hErFBh9keFFOGo0Pqbtv50O7avzvDuyelj8T5fysZV//EqbFIpCzCC0tuP1dLB252TxvojPQMeU1jw0WMcTLsbw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/20GAQR9cpi8HTV1/3Jj7wF7Xq6iU0tojMgOb/nmDAg980y8a/
	bel2vBzJopcwyb+l6LPBPWdzJ8v8mATKZKwPEkHPBH7dBWmOGbLUCIY=
X-Gm-Gg: AZFdTZfx/o8wgbXrj0sT+pQbUiUcQrdC2iXTZz+ib85HSnjxSLn+2xZRthJ1G3k5eNw
	l2jpVr/X/XU2Inj9/BJGiQ66XMJFOw/CmR4vk4u5rRjAYz5s+hnHusJcM8bgIKutR3GG8bzF1Mt
	uaEbLznNTPx1xDyPCi2tX8LVJvXi8sKYgXLIykdYa/8e8JgDYyWi4uI+XzDuovIRN17yjayoqL1
	gFENQtX3AW9J+vMOMEXQdX8olxJPNFeucTIIpLcBj43Zl2XMShdXCbOArRgJFm+JYfw5OT8UCzb
	beUnvbsAqOpElZtngut3a4iNFLQjFN3TR9SeIhKceiDYeoyMVcQbGcjaFHLD9YsAboxHYSQbX7x
	F0GTLp94r5jIMrQQatxD+Pq/CJqgODr/V5dEGz5q6FeJdrnrNQ7pLVjKxA2A6GuPb5QnJgrIiPH
	dicXf58wZIIf9ZB/t9SiOzB8dWHJ99ehCntjUKOckD8+ajxGg2Gu25lLKcgsus2JlCzQkrHLUj4
	PLbt8g3MOjBj10XN05eyrNDIAk9rzKrH+9pmd0+HJ9+iiitBrDZQZ26lbxb3tJXYr+QFqpcXJAL
	/cL92yelsKT/MRSh3OmwjgkeFtrxo76ioy5/h7xk9+l6rimcu6amIDGMAlR8rKbDogUQsKI7tES
	s9k7WUlgi+NUNFa2MwAh2MTXFWG2eRhEh
X-Received: by 2002:a05:600c:800e:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bbeb8cb08emr14793255e9.14.1796365476534;
        Thu, 03 Dec 2026 22:24:36 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:36 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 3/3] drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain
Date: Fri,  4 Dec 2026 07:24:10 +0100
Message-ID: <43f9ba0b26794fc58762d4e3188796fbf92becd2.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_222439_400082_95E0AECB 
X-CRM114-Status: GOOD (  25.75  )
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

The driver allocates its own IOMMU domain and attaches a VOP to it on
the first CRTC enable. If the bootloader left a window scanning out of
its own framebuffer, that buffer has no mapping in the new domain, and
the VOP reads it until the first new frame is latched. On a ROCK 5B+
started from EDK2, with the buffer mapped in the default domain only,
this shows at the first modeset as

  rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810400 of type read

and the two "Enable stall request timed out" lines come back later,
when the compositor takes over.

When the devicetree describes the buffer as a reserved region of the
VOP ("memory-region" with "iommu-addresses"), the iommu core maps it
1:1 in the default domain. Collect the direct-mapped regions of every
VOP when it is bound, then give them the same mapping in the DRM domain
before any device is attached, and reserve the range in the drm_mm so
that no GEM object is given those addresses.

A region that does not fit in the aperture of the domain is skipped
with a warning. The mappings are kept until the domain is freed: the
driver does not know when the last read of the old buffer happens.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c | 121 ++++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h |   2 +
 2 files changed, 123 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
index ba417f7e9e474..aed22787c05e2 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
@@ -88,6 +88,121 @@ void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
 	iommu_detach_device(private->domain, dev);
 }
 
+struct rockchip_drm_resv {
+	struct list_head list;
+	struct drm_mm_node node;
+	int prot;
+};
+
+/*
+ * Remember the direct-mapped reserved regions of a VOP. The iommu core maps
+ * them 1:1 in the default domain of the device; rockchip_drm_init_iommu()
+ * gives them the same mapping in the DRM domain.
+ */
+static void rockchip_drm_collect_resv_regions(struct drm_device *drm_dev,
+					      struct device *dev)
+{
+	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct iommu_resv_region *region;
+	struct rockchip_drm_resv *resv;
+	LIST_HEAD(regions);
+
+	iommu_get_resv_regions(dev, &regions);
+
+	list_for_each_entry(region, &regions, list) {
+		if (region->type != IOMMU_RESV_DIRECT &&
+		    region->type != IOMMU_RESV_DIRECT_RELAXABLE)
+			continue;
+
+		resv = devm_kzalloc_obj(drm_dev->dev, *resv);
+		if (!resv)
+			break;
+
+		resv->node.start = region->start;
+		resv->node.size = region->length;
+		resv->prot = region->prot;
+		list_add_tail(&resv->list, &private->resv_list);
+	}
+
+	iommu_put_resv_regions(dev, &regions);
+}
+
+static void rockchip_drm_unmap_resv_regions(struct rockchip_drm_private *private)
+{
+	struct rockchip_drm_resv *resv;
+
+	list_for_each_entry(resv, &private->resv_list, list) {
+		if (!drm_mm_node_allocated(&resv->node))
+			continue;
+
+		iommu_unmap(private->domain, resv->node.start, resv->node.size);
+		drm_mm_remove_node(&resv->node);
+	}
+}
+
+/*
+ * Map the reserved regions of the VOPs 1:1 in the DRM domain and keep their
+ * addresses away from the GEM objects, so that a scanout left running by the
+ * bootloader keeps working when a VOP is moved over to this domain. The VOP
+ * reads the old buffer until the first new frame is latched, so the mappings
+ * stay for as long as the domain does.
+ */
+static void rockchip_drm_map_resv_regions(struct drm_device *drm_dev)
+{
+	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct iommu_domain_geometry *geometry = &private->domain->geometry;
+	unsigned long pgsz = 1UL << __ffs(private->domain->pgsize_bitmap);
+	struct rockchip_drm_resv *resv, *other;
+	u64 start, end;
+	int ret;
+
+	list_for_each_entry(resv, &private->resv_list, list) {
+		/* Same rounding as the direct mappings of the iommu core. */
+		start = ALIGN(resv->node.start, pgsz);
+		end = ALIGN(resv->node.start + resv->node.size, pgsz);
+		if (start >= end)
+			continue;
+
+		/* Two VOPs may point at the same region. */
+		ret = 0;
+		list_for_each_entry(other, &private->resv_list, list) {
+			if (other == resv)
+				break;
+			if (drm_mm_node_allocated(&other->node) &&
+			    other->node.start == start &&
+			    other->node.size == end - start)
+				ret = -EEXIST;
+		}
+		if (ret)
+			continue;
+
+		if (start < geometry->aperture_start ||
+		    end - 1 > geometry->aperture_end) {
+			drm_warn(drm_dev,
+				 "reserved region [%#llx-%#llx] is outside the IOMMU aperture\n",
+				 start, end - 1);
+			continue;
+		}
+
+		resv->node.start = start;
+		resv->node.size = end - start;
+		ret = drm_mm_reserve_node(&private->mm, &resv->node);
+		if (ret) {
+			drm_warn(drm_dev, "cannot reserve [%#llx-%#llx]: %d\n",
+				 start, end - 1, ret);
+			continue;
+		}
+
+		ret = iommu_map(private->domain, start, start, end - start,
+				resv->prot, GFP_KERNEL);
+		if (ret) {
+			drm_warn(drm_dev, "cannot map [%#llx-%#llx]: %d\n",
+				 start, end - 1, ret);
+			drm_mm_remove_node(&resv->node);
+		}
+	}
+}
+
 void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 				  struct device *dev)
 {
@@ -100,6 +215,9 @@ void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 
 	if (!IS_ERR(private->iommu_dev))
 		drm_dev_set_dma_dev(drm_dev, private->iommu_dev);
+
+	if (device_iommu_mapped(dev))
+		rockchip_drm_collect_resv_regions(drm_dev, dev);
 }
 
 static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
@@ -127,6 +245,7 @@ static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
 		  start, end);
 	drm_mm_init(&private->mm, start, end - start + 1);
 	mutex_init(&private->mm_lock);
+	rockchip_drm_map_resv_regions(drm_dev);
 
 	return 0;
 }
@@ -138,6 +257,7 @@ static void rockchip_iommu_cleanup(struct drm_device *drm_dev)
 	if (!private->domain)
 		return;
 
+	rockchip_drm_unmap_resv_regions(private);
 	drm_mm_takedown(&private->mm);
 	iommu_domain_free(private->domain);
 }
@@ -170,6 +290,7 @@ static int rockchip_drm_bind(struct device *dev)
 	}
 
 	drm_dev->dev_private = private;
+	INIT_LIST_HEAD(&private->resv_list);
 
 	ret = drmm_mode_config_init(drm_dev);
 	if (ret)
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
index 4705dc6b8bd7d..f107342527c6d 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
@@ -67,12 +67,14 @@ struct rockchip_crtc_state {
  * @crtc: array of enabled CRTCs, used to map from "pipe" to drm_crtc.
  * @num_pipe: number of pipes for this device.
  * @mm_lock: protect drm_mm on multi-threads.
+ * @resv_list: reserved regions of the VOPs, mapped 1:1 in @domain.
  */
 struct rockchip_drm_private {
 	struct iommu_domain *domain;
 	struct device *iommu_dev;
 	struct mutex mm_lock;
 	struct drm_mm mm;
+	struct list_head resv_list;
 };
 
 struct rockchip_encoder {
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
