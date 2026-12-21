Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC911606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 16:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SJf9xOv5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qN3tzvPO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=63rp9utbXr5EJNkgadFxDtK8/ZsbPN/XEhLAz5HTxbk=; b=SJf9xOv5Go0Dy0lyzIbGaDKJUI
	kQL7BUfZG8fuwUqHL1UUhqdsCKxOgJ7y08sdAFjjdVSu5yf6mG/R0nsFQVQQm+PuERIPnUkRk2cI7
	6CWySB+B44u8LJms0BbuQmEEgkLuku6EOCzErcPLoqBU1IeaIPBexED9fwOtkVx6X1UlY8pbqsHpQ
	29GQpCidaGDh8nvTpr9not0rTMlpUysYMzCjy0HWVWFEF609qP+TWKo3P149Nro1fCY3WfKaGNfVP
	+faL47jlzh0Wb33RrhHWlAxL0j490zq6VTMBNIrfq6XhdJ44wljlfFg+WDIH5vyD7wph5TSPn0d+v
	9CSTrB4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgYb-00000008avj-3eNI;
	Mon, 21 Dec 2026 16:48:17 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgYZ-00000008auP-2KNM
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 16:48:17 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2564916a12.1
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 08:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871694; x=1798476494; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ou+by95Pv+rO+11SHq5c9WREcdFHOlFLtB8L0fMSePw=;
        b=qN3tzvPOdFfukfEyGeDcIO0mwNcNuE7+vmmQ5y7YXTwEhkkvSvnBn+vC6a87U0X6bm
         mlxKQs9Hsy22tjBoIQ4k/AjHHoVTOK8xHeQ9ouKwwFVlNGKJoPXSqukGquB+ptd3oQYC
         L3+fDRmc2CL+0Xh/G0tvWB1xqKl65RnptASTeniZxh00YZOO9nbh4GfKborN3HQr1NgP
         Vc4bh1JmbRjazGlZX5LVoBNFbEOFAaB5U7ZjcU2dLE68fSYUDblCmcYp6EJs2/qN3y9i
         MDibqh5Kef62mZHsbR4bFYXqONsyd1jMLXCC45m16KxAjNSeh8LViGUgYwmMXVyRTL2b
         u34g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871694; x=1798476494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ou+by95Pv+rO+11SHq5c9WREcdFHOlFLtB8L0fMSePw=;
        b=1X5v5Dk8OBEQO3D2l2wYL+n2aAN7MrzI01CpVWkm5QRzxJToFb8X8/z/XC0yDzPhgv
         w9lZDoSRyL5ADFmjFTCk+PSzD91mdJZYzXT6AF/f0BKD1BtF/Vde9UBPlF58vzwBoUSj
         vhmnY48rIxxmqzRUsAxISYXrrHJXm/AtBQ3nhHVj5P8KTQT8RKcUsS6P1RVcTbUBST/I
         NGknUUJMVertxnCCBzeGUN7uDsQOZ2Fex5RrIIxZmf7TAjLlkG7TSrp+pGLpCMWdnMRt
         yl4RLmtVTLdJ4NefyBygHm6A4I8kDy3SohYtuCD5QRzEXbwy+c2ZEq/3X0M8N6LBExGQ
         R9/Q==
X-Forwarded-Encrypted: i=1; AL+hErFLaMHqnMHhYYPGCcH0QcHLF5II9pSMiZsw95Svqm38p26E+7+UjKRZONiVaDCqUMpj83wTimlryvRXRPYKlQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGmgrIgtCzzxZVnO7axpGCksl+w6y14keOCOGgxaKzfoXVeuYD9
	ig/uBQ1IVSZS24w8UxKdpUkY0sC2P9iHV0ACR0fwuMO6njw7Tsg1dMBC
X-Gm-Gg: AZFdTZdxniBez+8pIpDaMGmkxhBfZ1TVB0aNMiFhJ5zWMgVGfR/OnN22DolrN18mUQv
	o5MdlsOJzL/JCCwFDVv2FYqVNqiNA1B5t6DLzgLe+rstbXFh5F7kuvpis4k5GikJL+VEkTU7xR+
	g3z9Wfi9ILBbew6PL0zzAsbqa/AZTb24sy9F10oKE5PLZ3u/vtzloZH9NF5RjWS4bcUoNIdz2XY
	UM4Wp9oGE2u5NLBOwqvCH7fAE1nf7YeYV4bV1PwqHVJ1za+vKhgkE2zrz4MErLDVAGiQ/lr3vyM
	Q5cOTNXZxaoN6Qr7RegsHKFBVyJphAkp37SyXHd4O3Klb1qrjn0Fp1DLF+7xPz7UNjO7P7lhmgV
	48CwiffABNF9ukURRbkor2bpvNFk5cUr+Tflu+/0+JheDJejEpuoKzZcap83cMW+O7uTPEaCCMP
	kiEecCEo8Uvy1Zt5o0XMP6wdCUGMItv/LFox0OGE+vhjZ4cyld0lniWegYLCHP/aDFAtrlqDcB4
	1TJ8X0k3tpvjlqITu8OLFMjraySI1q+84N06NdL+HXC1M37N88ogby/cDEtUO0EC0PnkDCAKDqd
	pMM3Zi1FgDqjBJzbB9RH9tH3kgVi6xg3u3xMliQc+eHIh40=
X-Received: by 2002:a05:6a20:a111:b0:3e2:8f4:ce69 with SMTP id adf61e73a8af0-42cb399a637mr6770441637.5.1797871694465;
        Mon, 21 Dec 2026 08:48:14 -0800 (PST)
Received: from fedora ([103.176.18.217])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm6567652a12.0.2026.12.21.08.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:48:14 -0800 (PST)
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
Subject: [PATCH v4] drm/rockchip: rgb: switch to of_drm_get_bridge_by_endpoint()
Date: Mon, 21 Dec 2026 22:47:55 +0600
Message-ID: <20261221164757.62669-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_084815_629678_B35DBB78 
X-CRM114-Status: GOOD (  11.84  )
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
v4: fix teardown ordering, drm_bridge_put() now runs after  
    drm_encoder_cleanup() so the bridge isn't freed while the  
    encoder still references it (potential use-after-free) 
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
index 4cb12eb67a..a7ac4da317 100644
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
@@ -172,14 +164,15 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 
 err_free_encoder:
 	drm_encoder_cleanup(encoder);
+	drm_bridge_put(bridge);
 	return ERR_PTR(ret);
 }
 EXPORT_SYMBOL_GPL(rockchip_rgb_init);
 
 void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
-	drm_panel_bridge_remove(rgb->bridge);
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
+	drm_bridge_put(rgb->bridge);
 }
 EXPORT_SYMBOL_GPL(rockchip_rgb_fini);
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
