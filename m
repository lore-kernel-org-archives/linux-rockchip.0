Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54290606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 17:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4MGfiVOU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q4rsLMuN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aEgPidzHCWKZTfQUOt0gmhicNIloyyIS1yzDmmHnoYc=; b=4MGfiVOUcaMlGA8SEI2mqSYmT9
	FjhjwePn19L0gk+QnTyxT81o5+eyIldZjUTI+cwNN6npax1JjEA9R6Wkll52gb7BpiST4b7LtzQiw
	3cnKq6g+IG8gTbSKdM+eCK/ro2qbiwrGBMkXt193deQjsws7VXfOscwdgr6nssxOhK5r7kE8UnwlS
	H4bbmI8mbtajGac9wkGENW1Xg2NRHtdh5h+fbuOZEormJ1UXUoe2cLOvbE5nHLgI+OK0Ea4qdOBXP
	s0ddgeMMtxw1Sr3RxHTyaMAVXlyrRTfxxsQXCzUvt+cf2IoFGM2L2fw8GqviYOx32bQMa8O27KuMx
	OJX/rqRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWJE-0000000BGht-1air;
	Tue, 15 Dec 2026 17:27:29 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWIg-0000000BGdi-0JSX
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 17:26:55 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f04f61282dso5632245ad.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 09:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355613; x=1797960413; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4EYIPjAlAjpJZSRL1yajrU2F/aMIf7HIQeoWQFoI2I=;
        b=q4rsLMuNp8E7Q9FjBN1d0oHVyRJZ6UDF3i0k/0OW2W44yW6wggdV9nlj8lc3WVhQT+
         ABeeBdc8+xp8X4Jr/YRn8L0t7mmGFqa1yrJWv8wW4SHckRf7WwWITeLLlxnw7unLQE2h
         4nrHYEyocuDcB/PXlBzkQ9ZogESLK6iXZ4FXwGHNDXtj/APpaHyjlypy7hz/EmPSxfHV
         eRpsuSAhbtZwQApunsuKc5ORxym2vWP3Kfl7Kfj+0c2G/GFnxsrjsTuQE/k5CJ7zW+yT
         noprd4EE7Cf2PLYg6XJC8bdwywF0KcnaCXVw10HpAXB/WmQJfdoB3Wzy4bfPy2fs6qyt
         QjiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355613; x=1797960413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/4EYIPjAlAjpJZSRL1yajrU2F/aMIf7HIQeoWQFoI2I=;
        b=sRRuYRS2lj+Cgl2Tu0bh6dPJYK9titshJDbGacK7lSMcflBjD9zSI7p1BVe0mGjrHH
         qqQ0XHSuBHy7klwKy1TaMR7p0Bkpol6HQiU3ui5I2GKb/Fv+dmaahecVzLHRw0+e/FxW
         JVx+wnYVxBcTyOv2tD8b3lTTJ6lDHsUb+8V1TX46J8qRD3Y01RhtjxKdGWdZciUZKjgG
         OyGQISuCvCUJaetCtKnpfEHEuXV5+9HFxLmI6KY4CrRvr4VopQsMrPkE+YxH/LJWzIbI
         tRXC7zN/8AFokzggm4TTXSu6GzqKeQCidRI+znxhPGP/HOfpbGxil0p13zn70crumuB6
         W4aQ==
X-Forwarded-Encrypted: i=1; AL+hErGezDLX7ypidnUEGGWQxWW0VVHF2fitVE9BdNR8igkyXK0zk7o2aueza5djVoPMedgDdoeB4bIfye8tlaOwKA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHQLYQPRqr2NMyxyVSVHO285v/H8hGXvD/Ue9WTZQkFMWgLlwoD
	ZaT3RMLSnWyZCtAXUKIychVoZsrfYFm5TGA/BiZB10HMRR++Gf42F+ah
X-Gm-Gg: AZFdTZetjCLAy4rCov2CVtQA+ExVemyDoMgzfKNRQxoda+RtWZGb9kt0Z73fhxXOxYL
	hmEbOVgjJ8U0Ghh9BE/wahKHMqOBSBLtaIsF6qVlx4M+3/K86A6S9Bj6orGdjYZamvcfWsAXMdf
	MAg7ZMvBPoHv/fQ6trsoQLd1aqXtMXTdCpWT45aNaG4ojqE3hXvDHuluijcko80lKixmmiSf/Kn
	GHt6dUL7Hx8DguZuQrXVUN62L/Nt+tcgCoOJPiuLLY4I62V6Jpg4Jog04N/utrQWE/7hKXaMQnt
	bjTI+klhJUtTAB0kGd0U4Qz1UBLtzHr9hjXULVdP1R+96pbK1RFjNMjG3jDxvGbMk59NNoGUv/e
	/4ZhRrcUf+2l7hmcAhbcXigseVyThySxHHYf0o8pbdsMpaoFyytizmc+SHZ00VfZZSUjkjlpKPc
	BJ5LABVhSgv2NbeTbEtttpAModkQ6bsvhVszK0w344kgEn6jOUpkWESWaOwt2Bj4Ir1oTCvxs0r
	c9Q/vpDIL/hBnMMqCfl4gVyopT73x/ThySosk/AqGiQqKHL/+gnj8pUaEUWD6tmHzdMHwVY1D75
	2gcpR6ie5Cm906PSZ+vkBmMp+cvukPkRjnZPpYZzP7op4w==
X-Received: by 2002:a17:902:f789:b0:2f5:46b:2279 with SMTP id d9443c01a7336-2f5046b2799mr26199515ad.26.1797355612933;
        Tue, 15 Dec 2026 09:26:52 -0800 (PST)
Received: from nixos ([103.176.18.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e488csm25342765ad.4.2026.12.15.09.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:26:52 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: hjc@rock-chips.com,
	heiko@sntech.de,
	andyshrk@163.com,
	dri-devel@lists.freedesktop.org
Cc: chaoyi.chen@rock-chips.com,
	damon.ding@rock-chips.com,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	mripard@kernel.org,
	Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH v2] drm/rockchip: rgb: switch to of_drm_get_bridge_by_endpoint()
Date: Tue, 15 Dec 2026 23:26:18 +0600
Message-ID: <20261215172618.24859-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215121917.1097704-1-imlunex2011@gmail.com>
References: <20261215121917.1097704-1-imlunex2011@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_092654_634428_6555DD73 
X-CRM114-Status: GOOD (  14.17  )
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

The panel_bridge API is being phased out now that every drm_panel
carries its own embedded drm_bridge (see Documentation/gpu/todo.rst).

The driver currently wraps the remote panel in a temporary bridge
using drm_of_find_panel_or_bridge() and drm_panel_bridge_add_typed(),
then tears it down in rockchip_rgb_fini().

But the replacement API of_drm_get_bridge_by_endpoint() hands us
the downstream bridge directly, for a panel remote it simply
returns the panel's embedded bridge. Switch to the new API, drop the
wrapper and its removal call, and release the bridge reference
with drm_bridge_put().

Compile-tested only.

Signed-off-by: Samir Alam <imlunex2011@gmail.com>
---
v2: use of_drm_get_bridge_by_endpoint() instead of the also-  
    deprecated devm_drm_panel_bridge_add_typed(); release the  
    bridge reference on all paths (reported by Sashiko on [PATCH v1])  

 drivers/gpu/drm/rockchip/rockchip_rgb.c | 31 +++++++++++--------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_rgb.c b/drivers/gpu/drm/rockchip/rockchip_rgb.c
index 2c6ae70253..b248d6924d 100644
--- a/drivers/gpu/drm/rockchip/rockchip_rgb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_rgb.c
@@ -14,7 +14,6 @@
 #include <drm/drm_bridge.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_of.h>
-#include <drm/drm_panel.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
@@ -83,8 +82,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	struct device_node *port, *endpoint;
 	u32 endpoint_id;
 	int ret = 0, child_count = 0;
-	struct drm_panel *panel;
-	struct drm_bridge *bridge;
+	struct drm_bridge *bridge = NULL;
 	struct drm_connector *connector;
 
 	rgb = devm_kzalloc_obj(dev, *rgb);
@@ -107,12 +105,15 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 			continue;
 
 		child_count++;
-		ret = drm_of_find_panel_or_bridge(dev->of_node, video_port,
-						  endpoint_id, &panel, &bridge);
-		if (!ret) {
+		bridge = of_drm_get_bridge_by_endpoint(dev->of_node, video_port,
+						       endpoint_id);
+
+		if (!IS_ERR(bridge)) {
 			of_node_put(endpoint);
+			ret = 0;
 			break;
 		}
+		ret = PTR_ERR(bridge);
 	}
 
 	of_node_put(port);
@@ -123,9 +124,11 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 
 	if (ret < 0) {
 		if (ret != -EPROBE_DEFER)
-			DRM_DEV_ERROR(dev, "failed to find panel or bridge %d\n", ret);
+			DRM_DEV_ERROR(dev, "failed to get downstream bridge %d\n", ret);
 		return ERR_PTR(ret);
 	}
+	if (!bridge)
+		return ERR_PTR(-ENODEV);
 
 	encoder = &rgb->encoder.encoder;
 	encoder->possible_crtcs = drm_crtc_mask(crtc);
@@ -135,21 +138,12 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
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
-		bridge = devm_drm_panel_bridge_add_typed(dev, panel,
-							 DRM_MODE_CONNECTOR_LVDS);
-		drm_panel_put(panel);
-		if (IS_ERR(bridge))
-			return ERR_CAST(bridge);
-	}
-
 	rgb->bridge = bridge;
 
 	ret = drm_bridge_attach(encoder, rgb->bridge, NULL,
@@ -172,6 +166,8 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	return rgb;
 
 err_free_encoder:
+	if (bridge)
+		drm_bridge_put(bridge);
 	drm_encoder_cleanup(encoder);
 	return ERR_PTR(ret);
 }
@@ -181,5 +177,6 @@ void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
+	drm_bridge_put(rgb->bridge);
 }
 EXPORT_SYMBOL_GPL(rockchip_rgb_fini);
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
