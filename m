Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141C0606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 02:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vlRyCbu1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=kVHvGf5k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:References:
	In-Reply-To:Message-Id:Date:Subject:To:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=MU2agKz18PstU+9M01QXHeALwKmlNl225S5HpRZ80z0=; b=vlRyCbu1HvIx8U2ShuobBpfu58
	zpCzXqJxjNkAkcG7aEgKpkQLNd3pWagsEEXayvjBXfLd4zwP18HB/Xo8u8FyRmgF4V3YGQ7Au9qsA
	GqnOYfFKW4KowVGarF5uM0JyMoVVBvgyfLbt4z+W1+X8hjvt54HIKohsl9oxX1O1/3hBV7iU+CM6M
	wBpm0SyRzz7/64HrTxGg+tRy+AnV44M2xlhDSJDPA8WeJv96MdjRQUGdtJX1nCauaDvTf8iFWnVN2
	GplevJSb3wJvgSXz57y/Tbq5ci4z8tRAYjOJXP93DSCLPly89mIhpu6NKkMDVZ4s9JKpax4P5v4Kw
	H7X1xP6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTae-0000000Dfwu-2gou;
	Thu, 10 Dec 2026 02:09:00 +0000
Received: from bg1.exmail.qq.com ([114.132.65.219])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTaW-0000000DfsW-03KD
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 02:08:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1796868436;
	bh=tjbF2C59jVZQ8n4nT16x0yM6tuahBbBrdlJ35QiJdME=;
	h=From:To:Subject:Date:Message-Id;
	b=kVHvGf5kHbPOVhIqFn1ilu52ceWgLdqmhkcntEJN6uNOL+NO71d3CLdbpFw0Trd/s
	 hsTqB3Y1JFZfk9XR0KzSm5qhLbPlRy2UhsY9WrarqqpilH2+nEqo+8XNnmpyM3dCXQ
	 2UPfh1KXkevFJ1sZm2bGM753IDNgKTnTwrt3K/fQ=
X-QQ-mid: zesmtpgz7t1796868434t8f7aefc0
X-QQ-Originating-IP: oi1qyuzY7FERIeNGXfyArncuZY6GWJmw9pPFWk96pPg=
Received: from DESKTOP-8BT1A2O.localdomain ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 10:07:04 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7823255666568310734
From: Chaoyi Chen <kernel@airkyi.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: [RFC PATCH 2/3] drm/rockchip: vop: Drop rockchip_drm_dma_attach/detach_device()
Date: Thu, 10 Dec 2026 10:06:50 +0800
Message-Id: <20261210020651.167-3-kernel@airkyi.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261210020651.167-1-kernel@airkyi.com>
References: <20261210020651.167-1-kernel@airkyi.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M3uTjkO5QXGxXwZZ1b9XRsdLTXTSzKXIhMp9Gs2rDvEUesyuMwiokpDF
	q3Fqwh6Osot9Lv6NrnzIfEWrRxI02dqieISz6koFmpHxgJJnKwpCN8ghjrlZRznD5v/tbk5
	C4Adjj+7wWnhjasBagNDCIZ73hQbrA2s7f2hARZ6UghvrONGDy+Qdb/jmKwMCWXx6u3OAQ7
	am+/exYDUwTYWzz/eCOStmu8CF7QewtMBgUoXLNUCAL6BSIUgpR2y8rWF944FKQ5NY63F2l
	tHybhD10T6aQH2nN4k/sO+4u+fZ/KdiPB7Yur1RAAg65Qv8dKP8SnyyoUOdmR3oSTbJrSrP
	+yS9F+aPiVRVTQpZaWaQiYI63xL+3zC24GhuxlWw5qTtLesicSZsQ6bEg58YUUhBRtzqbZF
	KrUTeV/s5ogfQn65LQs1XgGNz7ZYs6TGQV08QgiDRd1NVcosJ86dA5CrCylxdD8TNHn54f7
	HHdQ7x0x8csOtas+cFXP4j1WpplAsLZtV32hxy18oVntRWqYj/KX3zIX/3Vz44jE3K3n9CZ
	WTajm3wlYKSzT4cTBeWm4bm1yaKkKLm0sLHSW2hIIeOIxcUkHBHPaA48jbGV1Vhz29a3DKc
	JpLvKNlPY6TL4Ei5dDlNNHacN3nYlFsZBVVS8liOGyEMPHZHU00ET28n2G0i6RvbpUhrLZR
	jvwdWLWv+Ub1V92uXOLXBUbNuNn+walzzar/2sTLnCSLo7vPxwDNcQmZ3wTmMZ6wA2j5nO8
	Shsb1D2nXI+BKTgwrDt1VeB3ej4gRhA9z+rm1loPcnSEGO9Y9doT2qExfTo83hVQLaWFNEs
	DqDbvTlcoRLkyylViyW7aNDqGtEf7YL/IQljPXivnl79VtRuYP1bR5qGzAm2y6xTJXAlomi
	SryOCho5kjO45Y25zyY3bMlFcT17hvzASkAUMLbJgxzBQ9gamDKI8cDQ/fGj5suESUsOfJd
	mTN7QldYRqVdxcuNXiwHcmn5tAw1Utk5ADPBnNalvssVYr1Pr53xh/3wIOP1JHpIMnJ29kh
	4/KLiK1swWlsT5dhx/sjqj3zBs9Rn3Uomq2pqtHA==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_180852_406008_5568A523 
X-CRM114-Status: GOOD (  11.40  )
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

Attaching the IOMMU at CRTC enable time, after the VOP driver has
enabled the clock shared with the MMU, dates back to when the VOP MMU
DT node had no clocks and power domain of its own.

The rockchip-iommu driver now handles the MMU clocks and power domain
itself through runtime PM and re-enables iommu on resume, so we no
longer need to explicitly manage whether the IOMMU is enabled via
rockchip_drm_dma_attach/detach_device().

Drop these things.

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop.c | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
index b418545adcf2..033ca366f436 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
@@ -636,19 +636,6 @@ static int vop_enable(struct drm_crtc *crtc, struct drm_crtc_state *old_state)
 	if (WARN_ON(ret < 0))
 		goto err_disable_core;
 
-	/*
-	 * Slave iommu shares power, irq and clock with vop.  It was associated
-	 * automatically with this master device via common driver code.
-	 * Now that we have enabled the clock we attach it to the shared drm
-	 * mapping.
-	 */
-	ret = rockchip_drm_dma_attach_device(vop->drm_dev, vop->dev);
-	if (ret) {
-		DRM_DEV_ERROR(vop->dev,
-			      "failed to attach dma mapping, %d\n", ret);
-		goto err_disable_dclk;
-	}
-
 	spin_lock(&vop->reg_lock);
 	for (i = 0; i < vop->len; i += 4)
 		writel_relaxed(vop->regsbak[i / 4], vop->regs + i);
@@ -699,8 +686,6 @@ static int vop_enable(struct drm_crtc *crtc, struct drm_crtc_state *old_state)
 
 	return 0;
 
-err_disable_dclk:
-	clk_disable(vop->dclk);
 err_disable_core:
 	vop_core_clks_disable(vop);
 err_put_pm_runtime:
@@ -767,11 +752,6 @@ static void vop_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	vop->is_enabled = false;
 
-	/*
-	 * vop standby complete, so iommu detach is safe.
-	 */
-	rockchip_drm_dma_detach_device(vop->drm_dev, vop->dev);
-
 	clk_disable(vop->dclk);
 	vop_core_clks_disable(vop);
 	pm_runtime_put(vop->dev);
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
