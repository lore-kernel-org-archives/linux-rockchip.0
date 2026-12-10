Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA93606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 02:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hUv9tskK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=IGiw5ZL4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:References:
	In-Reply-To:Message-Id:Date:Subject:To:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=T66Nx4qUxfrNBdXPh0Cd49raeJAfesloqORqPqDCnJ8=; b=hUv9tskKhQX548kX+HmcYBgDPg
	OQnjCRWfNKbdHhce++3zXi8tXfZkMpZAG+N+vxTp/YjEe8akb3DheRWiCjdxsHWRjEDi+N0cet67n
	C+h0lTKaFNx2MaNo6WNYUeKwYi7TOjEbnffupJFqYVFeOCyeDbfU4GC14Jl9d8GaqU6Z3b1pTgobr
	I1V5bwWd4xK083sbDbXa0zhlrENsRklHBlI1VEjXzvyZbC6INnkjSShndwmRg2t/8Yt3B25i0NlOM
	SiUivfzCm+SLpknCfuIb3tWK5k3ck2WQIFmaM7tgZhIeGUsg7clOp+SJIg/PVME/yEsm+y3ibTvD6
	SOhsUiKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTZw-0000000Dfax-1q36;
	Thu, 10 Dec 2026 02:08:16 +0000
Received: from smtpbguseast1.qq.com ([54.204.34.129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTZt-0000000Dfa5-1XBd
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 02:08:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1796868441;
	bh=S/pxAbKiQm7ztd3rQF4ESyTVcQzFYRz0XQsvofxyFaw=;
	h=From:To:Subject:Date:Message-Id;
	b=IGiw5ZL4w0B0zrooutUz8tXfkY1V4OwIfqXXzWAFxG5gzg73hjAjHk6AJS180KpqW
	 c/qA2HXlbct3woMIqa/JRzy9QwFTv/h06Kn4+wq8yTK9zOzOXExW469dkrfQ/tidfs
	 v9Jol7N6H4dHCuEbm1D+iPjisAxsmR3Cka12zx14=
X-QQ-mid: zesmtpgz7t1796868439t3a880604
X-QQ-Originating-IP: odQgDruk4pvjxSJplt4AJ8WvJDBOHby6XLq8u9RPN1w=
Received: from DESKTOP-8BT1A2O.localdomain ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 10:07:15 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5050857761049562248
From: Chaoyi Chen <kernel@airkyi.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: [RFC PATCH 3/3] drm/rockchip: vop2: Restore DMA domain after the AXI reset
Date: Thu, 10 Dec 2026 10:06:51 +0800
Message-Id: <20261210020651.167-4-kernel@airkyi.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261210020651.167-1-kernel@airkyi.com>
References: <20261210020651.167-1-kernel@airkyi.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NlWvLSkfVnGcKhWRQ6uEYChj+oLw2BWhbiaqD3pXWkFDZe3ultGOdTIO
	AktGQrekNahPA+EHS33/oQ/ICxOYpQCfFdoCkYKkFp7omcksrBUrrgy26tuds6kaaVPSaxJ
	cq7+W1uZ8EiT4lLEkQMt34UXeN1/ieFnp/vzEY+HQ/DdB07NA7d2zWguoJ0v36UI9kU3npw
	1dZBXnnkdnKk+lXWZ06ZImDsNeJesSgqYyU3GabGnfXlzgxwF2MapABJ2IXLEB9K4FD+zGk
	AIxod+lDSX9bN9RhlaNAWFMW1VYO+mw/L8FQoiZXAwncy9uUWNwblb97o7OGgLpADv41FzR
	eggQClNZurwOnPLYCmLamrJLL3sNqoxzhv7lG3LzYglxh75VyIpEW9RbxPVn5IPKhIywQ/w
	Gr5jwbcCHvRCJa4wUlbL7xlzV7h7Z5E8W+PULoqTOW8Jlr/pbVeorV1tdCNdTT4G+pgPWN7
	k4AlizmYp+eqnR8ej64Y72UdysUP9El9+mIP4SH6mSgUrMHBzgBJXuy2MrwXgvQClbEDQUC
	uRpWI2KGiRy3iWznjlh2mxjSqhZCraUrXi6wCBu20Pg6U+FbaWGQ9SyLGhJHNp+MR9NFaO3
	WpT6qczyzcWAJWTcfejMi7keCJj2QgtaFpkEHki67iHS5pJBI/cTdnHtb6ERX4m28Zg2GlC
	oKDfckZqhVJG5bSJdNSEChDY3tl+Qote3Np+z8SnMzDwsqOZaj8BhLLuXDuLlTQTbmGM2c0
	DPQGvMZWUQ5a5rroTCyXA1R/kosZpBGJbCvrRZH7AAYslsRrRO51CHNGDtDKvH+Lu1Clztx
	270GE4n4jcAKPNrGzJkuortRXrZqIUgx8b5eh96xfGuqsljgj6ftIxG3JKadG3plZb6yZJw
	Y5PDkw4ABzusvDypwmMj6bFOh/1TopPi85PULly43M9y6F/1/whf9MrZAx9HqdpONUvqiOh
	HlH4DFyFaAeKJFJG7NAw6l2361/jRCm5dql1ZqQ/SYw/9G6Zxe2K3QW/IaZ0bp1LQE60rDd
	hToyMPKA==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_180813_902640_4450FA47 
X-CRM114-Status: GOOD (  23.27  )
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
Cc: Simon Xue <xxm@rock-chips.com>, linux-kernel@vger.kernel.org, Tim Surber <me@timsurber.de>, Sebastian Reichel <sebastian.reichel@collabora.com>, dri-devel@lists.freedesktop.org, Francesco Saverio Pavone <pavone.lawyer@gmail.com>, linux-rockchip@lists.infradead.org, Chen-Yu Tsai <wenst@chromium.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, linux-arm-kernel@lists.infradead.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

The AXI reset also resets the VOP MMU, while rockchip-iommu still
considers the device attached to its DMA domain. A subsequent
vop2_enable() cannot rely on rk_iommu_resume() to restore the state,
because the IOMMU may still be RPM_ACTIVE and no resume callback will
run.

To address this, we introduce a empty domain and perform explicit domain
switching during vop2_enable/disable. On enable, we switch to the default
domain, while on disable, we switch it to the empty domain. This approach
ensures that the hardware remains in a expected state and does not depend
on the rk_iommu_resume().

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c  | 89 +++++++++++++++-----
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h  |  4 +-
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 33 +++++---
 3 files changed, 91 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
index 31a55f133965..fdbda6f5a118 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
@@ -39,41 +39,80 @@ static const struct drm_driver rockchip_drm_driver;
 struct rockchip_drm_dma_device {
 	struct device *dev;
 	struct list_head list;
+	struct iommu_domain *empty_domain;
 	bool attached;
 };
 
-/*
- * Attach a (component) device to the shared drm dma mapping from master drm
- * device.  This is used by the VOPs to map GEM buffers to a common DMA
- * mapping.
- */
+static struct rockchip_drm_dma_device *
+rockchip_drm_dma_device_find(struct rockchip_drm_private *private,
+			     struct device *dev)
+{
+	struct rockchip_drm_dma_device *dma_dev;
+
+	list_for_each_entry(dma_dev, &private->iommu_devs, list) {
+		if (dma_dev->dev == dev)
+			return dma_dev;
+	}
+
+	return NULL;
+}
+
 int rockchip_drm_dma_attach_device(struct drm_device *drm_dev,
 				   struct device *dev)
 {
 	struct rockchip_drm_private *private = drm_dev->dev_private;
-	int ret;
+	struct rockchip_drm_dma_device *dma_dev;
 
-	if (!private->domain)
-		return 0;
+	dma_dev = rockchip_drm_dma_device_find(private, dev);
+	if (dma_dev && dma_dev->empty_domain &&
+	    iommu_get_domain_for_dev(dev) == dma_dev->empty_domain)
+		iommu_detach_device(dma_dev->empty_domain, dev);
 
-	ret = iommu_attach_device(private->domain, dev);
-	if (ret) {
-		DRM_DEV_ERROR(dev, "Failed to attach iommu device\n");
-		return ret;
-	}
+	if (!private->domain ||
+	    iommu_get_domain_for_dev(dev) == private->domain)
+		return 0;
 
-	return 0;
+	return iommu_attach_device(private->domain, dev);
 }
 
-void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
-				    struct device *dev)
+int rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
+				   struct device *dev)
 {
 	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct rockchip_drm_dma_device *dma_dev;
+	struct iommu_domain *domain;
 
-	if (!private->domain)
-		return;
+	/*
+	 * Before rockchip_drm_init_iommu() is called,
+	 * the private->domain may not yet be ready.
+	 */
+	domain = private->domain ?: iommu_get_domain_for_dev(dev);
+	if (!domain)
+		return 0;
+
+	dma_dev = rockchip_drm_dma_device_find(private, dev);
+	if (!dma_dev)
+		return 0;
+
+	/* Try to alloc a empty paging domain */
+	if (!dma_dev->empty_domain &&
+	    domain->type != IOMMU_DOMAIN_IDENTITY) {
+		dma_dev->empty_domain = iommu_paging_domain_alloc(dev);
+		if (IS_ERR(dma_dev->empty_domain)) {
+			int ret = PTR_ERR(dma_dev->empty_domain);
+
+			dma_dev->empty_domain = NULL;
+			return ret;
+		}
+	}
+
+	if (iommu_get_domain_for_dev(dev) == domain)
+		iommu_detach_device(domain, dev);
 
-	iommu_detach_device(private->domain, dev);
+	if (dma_dev->empty_domain)
+		return iommu_attach_device(dma_dev->empty_domain, dev);
+
+	return 0;
 }
 
 int rockchip_drm_dma_init_device(struct drm_device *drm_dev,
@@ -155,10 +194,20 @@ static void rockchip_iommu_cleanup(struct drm_device *drm_dev)
 		return;
 
 	list_for_each_entry_reverse(dma_dev, &private->iommu_devs, list) {
-		if (dma_dev->attached &&
+		if (dma_dev->empty_domain &&
+		    iommu_get_domain_for_dev(dma_dev->dev) == dma_dev->empty_domain)
+			iommu_detach_device(dma_dev->empty_domain, dma_dev->dev);
+
+		if (dma_dev->attached && private->domain &&
 		    iommu_get_domain_for_dev(dma_dev->dev) == private->domain)
 			iommu_detach_device(private->domain, dma_dev->dev);
+
 		dma_dev->attached = false;
+
+		if (dma_dev->empty_domain) {
+			iommu_domain_free(dma_dev->empty_domain);
+			dma_dev->empty_domain = NULL;
+		}
 	}
 	private->domain = NULL;
 }
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
index d8bdc208ba77..87cdaad92a14 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
@@ -81,8 +81,8 @@ struct rockchip_encoder {
 
 int rockchip_drm_dma_attach_device(struct drm_device *drm_dev,
 				   struct device *dev);
-void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
-				    struct device *dev);
+int rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
+				   struct device *dev);
 int rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 				 struct device *dev);
 int rockchip_drm_wait_vact_end(struct drm_crtc *crtc, unsigned int mstimeout);
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 429cb957aa58..68d548f93ada 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -915,7 +915,7 @@ static int vop2_enable(struct vop2 *vop2)
 
 	ret = rockchip_drm_dma_attach_device(vop2->drm, vop2->dev);
 	if (ret) {
-		drm_err(vop2->drm, "failed to attach dma mapping: %d\n", ret);
+		drm_err(vop2->drm, "failed to attach DMA domain: %d\n", ret);
 		goto err_disable_clks;
 	}
 
@@ -923,7 +923,7 @@ static int vop2_enable(struct vop2 *vop2)
 	if (version != vop2->version) {
 		drm_err(vop2->drm, "Hardware version(0x%08x) mismatch\n", version);
 		ret = -EINVAL;
-		goto err_detach_dma;
+		goto err_disable_clks;
 	}
 
 	/*
@@ -961,8 +961,6 @@ static int vop2_enable(struct vop2 *vop2)
 
 	return 0;
 
-err_detach_dma:
-	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
 err_disable_clks:
 	vop2_core_clks_disable_unprepare(vop2);
 err_put_pm:
@@ -973,9 +971,17 @@ static int vop2_enable(struct vop2 *vop2)
 
 static void vop2_disable(struct vop2 *vop2)
 {
-	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
+	int ret;
 
-	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
+	/*
+	 * The AXI reset also resets the IOMMU. Switch to an empty domain first
+	 * so that no stale DMA translations are used after the reset.
+	 */
+	ret = rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
+	if (ret)
+		drm_err(vop2->drm, "failed to attach empty IOMMU domain: %d\n", ret);
+	else
+		vop2_reset_assert_deassert(vop2, vop2->axi_rst);
 
 	regcache_drop_region(vop2->map, 0, vop2_regmap_config.max_register);
 
@@ -2985,7 +2991,15 @@ static int vop2_bind(struct device *dev, struct device *master, void *data)
 		return dev_err_probe(drm->dev, PTR_ERR(vop2->axi_rst),
 				     "failed to get axi reset\n");
 
+	ret = rockchip_drm_dma_init_device(vop2->drm, vop2->dev);
+	if (ret)
+		return ret;
+	ret = rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
+	if (ret)
+		return dev_err_probe(vop2->dev, ret,
+				     "failed to switch to empty IOMMU domain\n");
 	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
+	rockchip_drm_dma_attach_device(vop2->drm, vop2->dev);
 
 	vop2->irq = platform_get_irq(pdev, 0);
 	if (vop2->irq < 0)
@@ -3039,17 +3053,10 @@ static int vop2_bind(struct device *dev, struct device *master, void *data)
 		}
 	}
 
-	ret = rockchip_drm_dma_init_device(vop2->drm, vop2->dev);
-	if (ret)
-		goto err_rgb;
-
 	pm_runtime_enable(&pdev->dev);
 
 	return 0;
 
-err_rgb:
-	if (vop2->rgb)
-		rockchip_rgb_fini(vop2->rgb);
 err_crtcs:
 	vop2_destroy_crtcs(vop2);
 
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
