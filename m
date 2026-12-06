Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D19F606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 05:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0+IJlEde;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkjIb7O5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RgpJI0p1xhqYIsVTnm44TmKK6BrvOoC1vu2Nh2fN08M=; b=0+IJlEde+KESVT+80BiflVkx0C
	RR6tajay8rNVpeEfG+GkEpdm4Q7dru7G2TNLsfbDJgupP9gtuPie/6zQzcowWA+Mhdi5cStq38iBi
	saKC+97/krPeQjaZCE8Jwd4lB6bT9TwMB3ZQqZ6cW+1qxBbqrVBy46JPzgNE1milReEeYasJFdh7y
	3B34U7GnRTgujo/3xY92tybJV0FphAHo/VjbRTRYgQZNh3d/QRubnLQ8gW2IV9X4cNiH/SH+EgWC8
	XjWDFsPoNu1TfgDi4Ua9+sIVVnx6dq6o2XHFama99wIrmDy8O6A/y2VCURzG6n4Il98pnhzVxCMIO
	KBPJib2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa4Q2-00000003Eoj-2SU1;
	Sun, 06 Dec 2026 05:04:14 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa4Px-00000003Eng-3kHG
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 05:04:13 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38747f42472so3706420eec.0
        for <linux-rockchip@lists.infradead.org>; Sat, 05 Dec 2026 21:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796533449; x=1797138249; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2QcTGXYmAZRpr/xgr4FLsdHMDpVe5BHqhmZ99TQpfFU=;
        b=BkjIb7O5z7L9V8QVXdp2sfKopPxpZ3eDLoqUIikEcFbFXIhFYgZUFGvmg7Vn1tUw1M
         iRHBeIZUGiLdGCZ++/aBOPgsayW3rcUZVqyrQ/qcJ2bKcDcOpCzZ6C3O7iwNVP68Ctmw
         0YJqoURdap/HENGbqVY9nOZVh3ajoshvjtadRccLyhNPG0Or87OaJWiwm7BZaKnMRdEm
         H9W/FI98ERWK1B5pOX+qySuf9VPjysfCnMUSWgAokReU8iHaqVn96VmGLf+LD1qhu7U3
         1q/RQSiCWGfK2d3p2ZanMvKLhAqD6vO6HK0A3b1r2p98+iZxc/JhX4O2Cz7gQs7OE71G
         nNdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796533449; x=1797138249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2QcTGXYmAZRpr/xgr4FLsdHMDpVe5BHqhmZ99TQpfFU=;
        b=muj2OE2uVuiwY0NwRLsOD84wdE3/9Mqvqu9rixrWshYNzWXOzhOhhOQQ7aX2mu8zto
         GY2oKYB7ceebOHj607ZU7h3GdllwG4jepPd3lhnPyS5tVW/cb6z778lR6rY18Cyj9286
         yPuZYmbpOjRBSEuM1uutwFIx1g1zZdKxAFZrIhnB6x3ke/FiKWGe5I6q5T8J7ipb1CA8
         Z0tO8aNELrW5XOWO0H5aQcXMx7v7lnLe46EtQdfHo1tGWFq71Om8MvOsUklMOKnGjuEu
         3sK1deOL5OEz3se3SbwlwcDciXlp0T+hGRuFgCeQsXKfC1vG1GtDJzKph1Rzxx7/d3Fm
         0IDg==
X-Forwarded-Encrypted: i=1; AL+hErEOC7f2I9aAy5127nXOB64QCY/XLaNo9E/+mRSaJvfjJvp23QbORPZYWi6Du66qcgseJVu/JpLNwkpp6Vf/2w==@lists.infradead.org
X-Gm-Message-State: AB4q+uEg6uK3dFvGktR4pU+QqhW3eECy+LpylwXESGSspLgGuzfPN23l
	FzrGB4Pc7MbhCYPnsDiFGM1i9tA5G4Ia2BwkOp5stHhPCWZ/ANwH5iiQ
X-Gm-Gg: AZFdTZeC62VKdvn6rscRBjTKzWElg7DrsQHlUzfkBO1SXax568Y+9dp/H5Dlcne1BxS
	JBhaO/wpBcmt4SrNKWfONwrdhK3mbomVcibb7Jygqb598hzuCM1H+Pyp7h14GLL99nlunOyTIog
	EXjocSIms/jW9YduMKs4gIOVAc+bHlD9I0/EkhaHjOrSTi5VdSaRfNz5xFKJ+nJcnnXoL5AJxbS
	+FaFvHs4IFXyX5vBiq7Vpw9uT9T9uRF1u0a2tmAy4OE+uPgXmAEo9H/9fAPZIC2y7biSjypOqvi
	Mqjim6hz1DpaPIq3CqPOVJy8qyWuXBt1jpNFLDcTDkbBqcmxwNMdXvksdJ3aqGSz0X6wpO7yqHF
	XQ87u/IBaal9VJpGhIZfOG6t+sZYFZsiI7nqOIqQ2u+OTjeaAaFNzCNWKKNbu9Qvm+3l3ueR27r
	Z9IcPqMSimSDHJ1I954a4mE0FgAiYd8dTfQhs0i4qTdSz3xMNwvSZ/sYryzHLFcLYq0F12DKi1B
	ut8KnzmCTWaW3/ShFGVNAdOLZJ+Hq4Ihs3RDSqUucPHbEsFSDdukAOTUi1SexWkeiXF+T5l2uMW
	EZtr26wB3cK62EFNVBqahYTMQOf6x+az7HOqj7c=
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr6891100eec.29.1796533448587;
        Sat, 05 Dec 2026 21:04:08 -0800 (PST)
Received: from arch.localdomain ([152.175.35.29])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm29086280eec.2.2026.12.05.21.04.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:04:07 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Jun Yan <jerrysteve1101@gmail.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH v5 RESEND] drm/bridge: analogix_dp: use devm_phy_optional_get() for the DP PHY
Date: Sun,  6 Dec 2026 13:03:58 +0800
Message-ID: <20261206050359.202772-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_210409_963597_5D0B23AF 
X-CRM114-Status: GOOD (  14.66  )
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

The DP PHY is optional: the Rockchip RK3399 eDP controller has an
integrated PHY that is part of the Analogix DP block and is programmed
through the controller's own MMIO registers, so its DT node has no
"phys"/"phy-names" property. The other supported Rockchip variants
describe a separate PHY and are unaffected.

devm_phy_get() therefore returns -ENODEV on RK3399 and the driver logs a
misleading "no DP phy configured" error before falling back to a NULL phy.
Use devm_phy_optional_get() instead, which returns NULL when the PHY is
absent and propagates any other error, and drop the open-coded -ENODEV/
-ENOSYS handling and the spurious error message.

The behaviour is unchanged for both CONFIG_GENERIC_PHY settings, because
the real implementation never returns -ENOSYS:

- CONFIG_GENERIC_PHY=n: devm_phy_optional_get() is a stub returning NULL
  (devm_phy_get() returns -ENOSYS, which the old code mapped to NULL).
- CONFIG_GENERIC_PHY=y, no PHY described in DT: devm_phy_optional_get()
  converts -ENODEV to NULL, exactly like the old code, which mapped
  -ENODEV to NULL in its open-coded check.
- CONFIG_GENERIC_PHY=y, any other error: still propagated, as before.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Reviewed-by: Damon Ding <damon.ding@rock-chips.com>
---

Changes in v5:
  - Fix the comment and the commit message to mention RK3399 only.
  - Link to v4: https://lore.kernel.org/dri-devel/20261115053625.404795-1-jerrysteve1101@gmail.com/

Changes in v4:
  - Rework the commit message to explain why the behaviour is unchanged
    for both CONFIG_GENERIC_PHY settings, with one bullet per case, as
    requested by Luca Ceresoli.
  - Link to v3: https://lore.kernel.org/dri-devel/20261110023721.2014061-1-jerrysteve1101@gmail.com/

Changes in v3:
  - Add missing changelog entries and reference links
  - Link to v2: https://lore.kernel.org/dri-devel/20261013134659.335829-1-jerrysteve1101@gmail.com/

Changes in v2:
  - Added comments to explain the changes made.
  - Link to v1: https://lore.kernel.org/dri-devel/20260924020417.868588-1-jerrysteve1101@gmail.com/

 .../drm/bridge/analogix/analogix_dp_core.c    | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
index 8bccd20a224f..15d9e8ec1c27 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
@@ -1428,21 +1428,13 @@ analogix_dp_probe(struct device *dev, struct analogix_dp_plat_data *plat_data)
 	if (ret)
 		return ERR_PTR(ret);
 
-	dp->phy = devm_phy_get(dp->dev, "dp");
-	if (IS_ERR(dp->phy)) {
-		dev_err(dp->dev, "no DP phy configured\n");
-		ret = PTR_ERR(dp->phy);
-		if (ret) {
-			/*
-			 * phy itself is not enabled, so we can move forward
-			 * assigning NULL to phy pointer.
-			 */
-			if (ret == -ENOSYS || ret == -ENODEV)
-				dp->phy = NULL;
-			else
-				return ERR_PTR(ret);
-		}
-	}
+	/*
+	 * RK3399 uses the Analogix DP controller built-in PHY,
+	 * no extra PHY configuration is required.
+	 */
+	dp->phy = devm_phy_optional_get(dp->dev, "dp");
+	if (IS_ERR(dp->phy))
+		return ERR_CAST(dp->phy);
 
 	dp->clock = devm_clk_get(&pdev->dev, "dp");
 	if (IS_ERR(dp->clock)) {
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
