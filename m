Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0777E606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 13:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kFGEHV+c;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=HQ8Wh+Jp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:From
	:To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GHHIoobCTKbadBc23X99mYpE9rJvlvSK9Two3d3KR7k=; b=kFGEHV+cnYXXmsZEYgtYh6lgLT
	2Xc07IJbOGHBOSd3JTO7BCweu9Tu/khvDXj2ptpQYIDSbz47f475i+KK/h84EVlbvy2O6rzNu9OSF
	qRoQQq/qiXeHzBfuowQbisA5k3l6Oln0zp9XmdXcvNF4iFY5S91I/Sq0Vs2UOChcG5FLVzQcOQE+2
	ScvLB1x6elRTbISUjWSuehSxRTofGR6RYQx9mDQn6az3JEWJzmydtOXU5/hnPsAR0hf17BhyX3ek/
	vVdcwsj8AAV2q7kBH5+zmg2feeIS1SLnmDVfTsjrjGRAQZ7si4GsVc/UBq0dVHa8wQWr/BM8BAuG9
	f6ztq3Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpPt-0000000DvBN-2O6q;
	Wed, 16 Dec 2026 13:51:37 +0000
Received: from mail-24431.protonmail.ch ([109.224.244.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpPn-0000000Dv9V-0nwZ
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 13:51:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429088; x=1797688288;
	bh=8y9SZAY7X5XKFgRdpCFC9b8TqISOSHdb23fgvVToPNg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=HQ8Wh+JpP1it39sYQx4MLIRsxs4m6WJI/h2FT5opskr14iBQ0jHzm79ry5i7QCoBI
	 Jch3KZkFRlcKBraRY5CyXpRii6RmzDk0HbiKs9ryjc2vuOI3nO4qpvVXpm34RZ8fzf
	 x1J+zgSDns77m1XZupm3rHYdke5nK1y9EOcKayAYI0RAd9KApD6hnlNIvAb411ZQhd
	 rDhnqCOHP4ii3PhU4Hs1o0hhM1QTlGpQ92PIVjWPUMb1yBnJyhQWXJmQZcS3/C79qT
	 BcX+bPkGPeptCRZ/jRWAJfgrDR6nudSUWtL4nEqj5vQ6Aaq+Lwq2O4TTsESn9WaV9k
	 fjhE5v+TNQyXg==
Date: Wed, 16 Dec 2026 13:51:24 +0000
To: Sandy Huang <hjc@rock-chips.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: =?utf-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding <damon.ding@rock-chips.com>, "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH] drm/rockchip: Release PX30 LVDS PHY on probe failure and remove
Message-ID: <AC6eV_C4qZVOjq8VRrUC_aQ_sIULUz513D3j7fnsz55KOGCmOTJhNPlqs9_JC_j48k_22hIyMjELmk2c0Eu-K_tOJeMzQx665erzXvoQL2M=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: c32979ea05da7246c40afbe44e8f2c823840c1d8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055133_122941_5C00C474 
X-CRM114-Status: UNSURE (   8.07  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

px30_lvds_probe() initializes the D-PHY, then sets its mode and powers
it on. A mode or power-on failure leaves the PHY initialized. The
successful path also has no matching power-off or exit when the device
is removed.

Register managed cleanup actions after initialization and power-on.
Device resources run the power-off action before the exit action and
also unwind initialization on later probe failures.

An x86_64 QEMU KUnit test forced phy_set_mode() to fail in the actual
probe helper. The PHY init count remained one after device cleanup
before this change and returned to zero after it.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: cca1705c3d89 ("drm/rockchip: lvds: Add PX30 support")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/gpu/drm/rockchip/rockchip_lvds.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.c b/drivers/gpu/drm/rockchip/rockchip_lvds.c
index 6b51fab44eb566ae332bb3ef0a761030a4179cbb..adc24b7c384843f9299bcaad8b755d7454ff0ab1 100644
--- a/drivers/gpu/drm/rockchip/rockchip_lvds.c
+++ b/drivers/gpu/drm/rockchip/rockchip_lvds.c
@@ -478,6 +478,16 @@ static int rk3288_lvds_probe(struct platform_device *pdev,
 	return 0;
 }
 
+static void px30_lvds_phy_exit(void *data)
+{
+	phy_exit(data);
+}
+
+static void px30_lvds_phy_power_off(void *data)
+{
+	phy_power_off(data);
+}
+
 static int px30_lvds_probe(struct platform_device *pdev,
 			   struct rockchip_lvds *lvds)
 {
@@ -498,12 +508,21 @@ static int px30_lvds_probe(struct platform_device *pdev,
 	ret = phy_init(lvds->dphy);
 	if (ret)
 		return ret;
+	ret = devm_add_action_or_reset(&pdev->dev, px30_lvds_phy_exit,
+					lvds->dphy);
+	if (ret)
+		return ret;
 
 	ret = phy_set_mode(lvds->dphy, PHY_MODE_LVDS);
 	if (ret)
 		return ret;
 
-	return phy_power_on(lvds->dphy);
+	ret = phy_power_on(lvds->dphy);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(&pdev->dev, px30_lvds_phy_power_off,
+						lvds->dphy);
 }
 
 static const struct rockchip_lvds_soc_data rk3288_lvds_data = {

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.54.0 (Apple Git-157)



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
