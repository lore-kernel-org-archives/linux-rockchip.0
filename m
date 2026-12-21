Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50635606A330
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 16:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ty0cQGgi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI2hWsRV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B70dUc+ywOnpvv9yaXTdR3S/CpJLQ0nSLeFnEFNjaKo=; b=ty0cQGgiNqSBoQZ3UVZpwB5fg7
	BAIQzTshaO5EeY6D/be8lGVmLBLHespTb5I0IIegXJueMt2hdRsGLYQ9ZcSfu/2lqf1QeLLhH0he0
	0FNHiXaO7AMtiJSWg5uhkYqAPI2y1Qev2c62gw43mcHV6tPH4Avr2h50fCdnka+KbrFYJI7CE8Kpi
	ICdBio0bugCqqIKmpbInGPQr8O5UFAQWc3bqaqLdWV1hnIptR6Dpa6izV3yYCb3nuPiGIH8QdGkvu
	tISxVSVRc0z0ilG9PZcH2MM+++CIJMgn9GFsRm2qhB1lfkGiSDcC5AML6o2Z+j7SwBrHUkJTDER9S
	MIjNwTzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgK4-00000008Ys4-0Wcl;
	Mon, 21 Dec 2026 16:33:16 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgK1-00000008YrM-3Jcx
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 16:33:14 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so93305a91.2
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 08:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870793; x=1798475593; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=32jQBDfWlkwW5jPSU+h8iRzRa0X1hr2hOIDoXyL1xNA=;
        b=ZI2hWsRVKfJ20+hJtf4oq/PIQzNeVGYt/I+aCe9kOYbMlv6QQ6mXz6xJaHt0+nUD8k
         usk+YS0MvFXmUSYvYh6/El8kOrwi6Occ8w+hduQzGtjnLknxMtq6erFCzRKbGljk26d+
         z6CRLg5DwNkHn7fBUmM+2Nzpp4geWryDtfP5CACM1rsOoOaQvGVBrgC3RBJ/QYLkQKqX
         MczEQruFDap9IeXlNHrBD1kh04Dg6IJTBzerg1XzhMaxKutzuhSDSYEhK1L812YdzO1S
         1SPCZioeom8U8tfEZU5li4oRMv/aMBgnGQvVkPKqiTbinC80t9JEslt/n0YwdYOTFMYy
         JNpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870793; x=1798475593;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32jQBDfWlkwW5jPSU+h8iRzRa0X1hr2hOIDoXyL1xNA=;
        b=vCyczMLbNzLEDpZHvdDMKl+mRxmU8vuLdYH6Lr9JD0/rra+B8vs77qmdkdWnd5nDyl
         i4JS4bk7CPCbcEKCatMhWBidu4D0gYtN0CBq/oX7Zv0kkSLJsS2pspCsFJ+kt9yGRjr4
         7x8DfbSKPUNjwZUPNVJZtNqJmtIlzPdfXVRucPk0NVCpwgBCWZb5EEWXxdcbrKBM+6+/
         ONZpz8vKzJvyNuWNlkdDaYFs+kI8A1Dm8hRmXXmylPKgbGvQe2ySeZapBdezt3hpSqKf
         YDPYhMexgplW3+o5jaJF4adHe8RSnCkgVP5yW7KPgofE2+x4jKoaZBwGn5OIdkS74u4x
         Oeww==
X-Forwarded-Encrypted: i=1; AL+hErF5vSALCxGjexYSurxydb+HRPJAz+cv16f08sjNQnjis82l/jLK/Qsh7AgK2ewWJa85FzYkFjjg0j0Dyg1+HA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEcP0xgvwyWv8kX++xXe23boHsr6JCN6PyQerHu0z4tY4Fa2b1W
	gbytj7hs8ND/ymX4+YjtSi3Wxe1IQS8RWjKDXr+z3vniAmgzfANvh8jX
X-Gm-Gg: AZFdTZd1JaEOgduA86oVzmywu9sI5hoC2Ga7S5/wb0xaD61YxlGW3EKnw6LXmfKj6IR
	kHillGd8uKznW9WD+1RyKtjb2xAUCBH0wH9JZgjptUp8Du9LGVECSzoykuJZopb4GHI9eN6pq66
	QXyvl3x5tXdk5v7v/t0kiE+aCXIuKS1B9T5p8ka2ntb2BzM8U/pu2l4g0axELEnTMQLVjXCyNz+
	oy6SVg9+WK39LuqV0Zl67jp7wSNQ4GTv4E85G1ZT3v+vViEZc2VN+0VRXJuVemsA7R2OQ1AY2vM
	4ONtJ58TqWHCPvCuBLtyoQfTGBVmSzPp7eoUMbG4R6fDnj5BpJrbP9AQLzEZdKaP9VwTRuxNV/U
	E0I7wLcaSG2smSUL+cAY6mNRuzBGGAJsWY8AMj/sSVztHNw2QGAfbFCZVA/rSWTr1bDqZEFnfbB
	WeiTMxPM5TpU/IcRRWXR5YNNupsChddFfNLw7KMw7pUuFYPxiAyANDrZwyd48Z8Uc/WyUPm+aLz
	OvCaIAZd+Wu45NE3qwVaFY6xf8E8Mt8tmR/EnhXpkSZrm4BhEU9zmWif/Gw9ZejjSeqfB3mCrMS
	4k6jvEsZIjusjTgsN/rslSrH+88UdKeyHiGnXLvFT9T2stBvgC0ji0VnpqzIBu6VUCe3
X-Received: by 2002:a17:90b:2ec7:b0:3bb:ab70:928f with SMTP id 98e67ed59e1d1-3bbab709300mr746010a91.20.1797870792515;
        Mon, 21 Dec 2026 08:33:12 -0800 (PST)
Received: from fedora ([103.176.18.219])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm10471159a91.10.2026.12.21.08.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:33:12 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: hjc@rock-chips.com,
	heiko@sntech.de
Cc: andyshrk@163.com,
	chaoyi.chen@rock-chips.com,
	damon.ding@rock-chips.com,
	mripard@kernel.org,
	luca.ceresoli@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH v3] drm/rockchip: rgb: switch to of_drm_get_bridge_by_endpoint()
Date: Mon, 21 Dec 2026 22:32:51 +0600
Message-ID: <20261221163253.60472-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_083313_823863_6AA360DE 
X-CRM114-Status: GOOD (  11.59  )
X-Spam-Score: 1.5 (+)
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

The panel_bridge API is deprecated now that every drm_panel carries
an embedded drm_bridge (see Documentation/gpu/todo.rst).

Replace drm_of_find_panel_or_bridge() + drm_panel_bridge_add() with
of_drm_get_bridge_by_endpoint(), which returns the downstream bridge
directly with a reference held. Drop drm_panel_bridge_remove() and
release the reference with drm_bridge_put() instead.

Compile-tested only

Signed-off-by: Samir Alam <imlunex2011@gmail.com>
---
v3: rebase over the (linux-next) conversion to avoid conflicts;
    remove dead NULL checks since of_drm_get_bridge_by_endpoint()
    never returns NULL, it returns a valid bridge pointer or an
    ERR_PTR() on failure.
v2: use of_drm_get_bridge_by_endpoint() instead of the also-
    deprecated devm_drm_panel_bridge_add_typed(); release the
    bridge reference on all paths (reported by Sashiko on [PATCH v1])
---
 drivers/gpu/drm/rockchip/rockchip_rgb.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_rgb.c b/drivers/gpu/drm/rockchip/rockchip_rgb.c
index 4cb12eb67a..cb37927869 100644
--- a/drivers/gpu/drm/rockchip/rockchip_rgb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_rgb.c
@@ -14,7 +14,6 @@
 #include <drm/drm_bridge.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_of.h>
-#include <drm/drm_panel.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
@@ -83,7 +82,6 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	struct device_node *port, *endpoint;
 	u32 endpoint_id;
 	int ret = 0, child_count = 0;
-	struct drm_panel *panel;
 	struct drm_bridge *bridge;
 	struct drm_connector *connector;
 
@@ -107,12 +105,14 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 			continue;
 
 		child_count++;
-		ret = drm_of_find_panel_or_bridge(dev->of_node, video_port,
-						  endpoint_id, &panel, &bridge);
-		if (!ret) {
+		bridge = of_drm_get_bridge_by_endpoint(dev->of_node, video_port,
+						       endpoint_id);
+		if (!IS_ERR(bridge)) {
 			of_node_put(endpoint);
+			ret = 0;
 			break;
 		}
+		ret = PTR_ERR(bridge);
 	}
 
 	of_node_put(port);
@@ -123,7 +123,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 
 	if (ret < 0) {
 		if (ret != -EPROBE_DEFER)
-			DRM_DEV_ERROR(dev, "failed to find panel or bridge %d\n", ret);
+			DRM_DEV_ERROR(dev, "failed to get downstream bridge %d\n", ret);
 		return ERR_PTR(ret);
 	}
 
@@ -135,20 +135,12 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	if (ret < 0) {
 		DRM_DEV_ERROR(drm_dev->dev,
 			      "failed to initialize encoder: %d\n", ret);
-		if (panel)
-			drm_panel_put(panel);
+		drm_bridge_put(bridge);
 		return ERR_PTR(ret);
 	}
 
 	drm_encoder_helper_add(encoder, &rockchip_rgb_encoder_helper_funcs);
 
-	if (panel) {
-		bridge = drm_panel_bridge_add(panel);
-		drm_panel_put(panel);
-		if (IS_ERR(bridge))
-			return ERR_CAST(bridge);
-	}
-
 	rgb->bridge = bridge;
 
 	ret = drm_bridge_attach(encoder, rgb->bridge, NULL,
@@ -171,6 +163,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	return rgb;
 
 err_free_encoder:
+	drm_bridge_put(bridge);
 	drm_encoder_cleanup(encoder);
 	return ERR_PTR(ret);
 }
@@ -178,7 +171,7 @@ EXPORT_SYMBOL_GPL(rockchip_rgb_init);
 
 void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
-	drm_panel_bridge_remove(rgb->bridge);
+	drm_bridge_put(rgb->bridge);
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
 }
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
