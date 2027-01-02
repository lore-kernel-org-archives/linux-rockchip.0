Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7824B606A683
	for <linux-rockchip@archiver.kernel.org>; Sat,  2 Jan 2027 02:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cIYWi2xu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=j48x6mZk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3lpDdHY9ld2QthO9oYz4d6eCemVhmiV3WFLemNuhGxU=; b=cIYWi2xu6CSpji1+Ra08/QNbeK
	qDHYUIs/mpRpJhaZ7ZbPjQBiweEPRia983u9AOh695f9hdWtZzIAD0bHowG1nj2YBF/RgBn+0Z9kN
	oZxbCnJ/f1ENqOkXRrIQVTCf/bD4pUv+ILdSoiTpqEMc+UmKA6LAquqDfneyeFJknADcrWoXfOmeB
	h/31O+kDKhneQht8GugYa0d4K7I7ej+eOOYSb6wMuPOyJjdKUFmztdxQ5IPwVmys84zaINhSOQLmJ
	UVDueHUr17B/3kWCotzQkcGJqb5wVTaGIm1Fkh6SKX4SDCh7lmXtoPfgajyKg2RLDbTTSlaLnUG7o
	09xM0uBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjopf-000000024O3-0pEH;
	Sat, 02 Jan 2027 02:26:59 +0000
Received: from mail-m1063.netease.com ([154.81.10.63])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjopb-000000024Mb-2gC2;
	Sat, 02 Jan 2027 02:26:57 +0000
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72fbdacb9;
	Sat, 2 Jan 2027 10:26:46 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Zhang Yubing <yubing.zhang@rock-chips.com>,
	Frank Wang <frank.wang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v2 2/2] phy: rockchip: usbdp: Support DP lane polarity inversion
Date: Sat,  2 Jan 2027 10:26:28 +0800
Message-Id: <20270102022628.832120-3-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270102022628.832120-1-damon.ding@rock-chips.com>
References: <20270102022628.832120-1-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa2d438905d03a8kunm9ac838281da4c1
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGh1OQ1ZKSUJMH01IH0
	1DQh5WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=j48x6mZksAZMJ0Ko8rv0hIYLtL7pe1qr2R++Tfu0n59OAssYZnhF3wAyrFNw3BrH+HN4p1Tw0i0mKzjr1bcdkBFpLLBxzPpLJArdEIKNkxYQdBScawwM3fcXVC61UeDWA2Kd0lAtP17FJPIGRIsjvSvu8bx90706f8A3N5Jbqk0=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=F8zBZYldDmqffzaDHgNFTt00vMxmgAhAqWWg0elyfvs=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_182656_240352_1330DA92 
X-CRM114-Status: GOOD (  11.68  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boards may route the USBDP PHY DisplayPort TX lanes with inverted
polarity. Parse the generic tx-polarity and tx-polarity-names properties
using phy_get_manual_tx_polarity() with the "dp" mode name, and program
CMN_DP_TX_LANE_INV_EN when configuring the DP PHY.

If the property is absent, PHY_POL_NORMAL is used. Select
PHY_COMMON_PROPS to provide the polarity parsing helpers.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v2:
- Replace the Rockchip-specific rockchip,dp-lane-polarity-inverse
  boolean with the generic tx-polarity/tx-polarity-names properties
  parsed by phy_get_manual_tx_polarity(). (Sashiko)
- Select PHY_COMMON_PROPS in Kconfig.
---
 drivers/phy/rockchip/Kconfig              | 1 +
 drivers/phy/rockchip/phy-rockchip-usbdp.c | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
index 39759bb2fa1d..d7ab41a2e081 100644
--- a/drivers/phy/rockchip/Kconfig
+++ b/drivers/phy/rockchip/Kconfig
@@ -138,6 +138,7 @@ config PHY_ROCKCHIP_USBDP
 	depends on TYPEC
 	depends on DRM || DRM=n
 	select GENERIC_PHY
+	select PHY_COMMON_PROPS
 	select USB_COMMON
 	select DRM_AUX_BRIDGE if DRM_BRIDGE
 	help
diff --git a/drivers/phy/rockchip/phy-rockchip-usbdp.c b/drivers/phy/rockchip/phy-rockchip-usbdp.c
index a8a73480283f..346d389327f9 100644
--- a/drivers/phy/rockchip/phy-rockchip-usbdp.c
+++ b/drivers/phy/rockchip/phy-rockchip-usbdp.c
@@ -19,6 +19,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/phy/phy.h>
+#include <linux/phy/phy-common-props.h>
 #include <linux/phy/rockchip-usbdp.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -51,6 +52,7 @@
 #define CMN_DP_LINK_OFFSET			0x28c	/* cmn_reg00A3 */
 #define CMN_DP_TX_LINK_BW			GENMASK(6, 5)
 #define CMN_DP_TX_LANE_SWAP_EN			BIT(2)
+#define CMN_DP_TX_LANE_INV_EN			BIT(1)
 
 #define CMN_SSC_EN_OFFSET			0x2d0	/* cmn_reg00B4 */
 #define CMN_ROPLL_SSC_EN			BIT(1)
@@ -191,6 +193,7 @@ struct rk_udphy {
 	u32 dp_lane_sel[4];
 	u32 dp_aux_dout_sel;
 	u32 dp_aux_din_sel;
+	unsigned int dp_lane_pol;
 	unsigned int link_rate;
 	unsigned int lanes;
 	u8 bw;
@@ -984,6 +987,10 @@ static int rk_udphy_parse_dt(struct rk_udphy *udphy)
 	if (ret)
 		return ret;
 
+	ret = phy_get_manual_tx_polarity(dev_fwnode(dev), "dp", &udphy->dp_lane_pol);
+	if (ret)
+		return ret;
+
 	udphy->sbu1_dc_gpio = devm_gpiod_get_optional(dev, "sbu1-dc", GPIOD_OUT_LOW);
 	if (IS_ERR(udphy->sbu1_dc_gpio))
 		return PTR_ERR(udphy->sbu1_dc_gpio);
@@ -1332,6 +1339,8 @@ static int rk_udphy_dp_phy_configure(struct phy *phy,
 
 		regmap_update_bits(udphy->pma_regmap, CMN_DP_LINK_OFFSET, CMN_DP_TX_LINK_BW,
 				   FIELD_PREP(CMN_DP_TX_LINK_BW, udphy->bw));
+		regmap_update_bits(udphy->pma_regmap, CMN_DP_LINK_OFFSET, CMN_DP_TX_LANE_INV_EN,
+				   FIELD_PREP(CMN_DP_TX_LANE_INV_EN, udphy->dp_lane_pol));
 		regmap_update_bits(udphy->pma_regmap, CMN_SSC_EN_OFFSET, CMN_ROPLL_SSC_EN,
 				   FIELD_PREP(CMN_ROPLL_SSC_EN, dp->ssc));
 		regmap_update_bits(udphy->pma_regmap, CMN_DP_RSTN_OFFSET, CMN_DP_CMN_RSTN,
-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
