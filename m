Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCDE606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 07:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dWoEPGa3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=BwZdBOEv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mdGREDxhHzNtJv8pxNHntWToGPZ7N2HQTmY/LbYdnac=; b=dWoEPGa39GwNAHQ0FfPXEGClaP
	xzsOencAKAiXluwwzzbSK3CDcmz2PTWJNPMGBpHIwsjYq7lvLVXM6ZkIx2pgTMt7L90UqvfFhdLYc
	4fYDF58qeCey8Gx7udZ8kQj3D9nxJOIf9qvxEyutYuyr3ChCiIu2fy87Z2JbUGkM7ioBJjT05uaK+
	gSwjI7ZeZvOVZBp3f2L62l1Dw/SED4qmR8KL+q2Voux1EcE+xvNopHrNGXHmw6NfS3C4OZcx+gJgk
	fic6u9lxZN5x7CP8L57gf3gI/E/TvsskBPkxRPncRvj+4W4CGkx9Z9E1rSgtEcB71f8bnHiOJiZty
	R8myBu9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ3i-0000000E5Px-3h46;
	Thu, 10 Dec 2026 07:59:22 +0000
Received: from mail-m12793.qiye.163.com ([115.236.127.93])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ3f-0000000E5OE-1Hu5;
	Thu, 10 Dec 2026 07:59:20 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d14f8e;
	Thu, 10 Dec 2026 15:59:14 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Niklas Cassel <cassel@kernel.org>,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-phy@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH 2/3] phy: rockchip: snps-pcie3: support per-port internal refclk
Date: Thu, 10 Dec 2026 15:58:20 +0800
Message-Id: <20261210075821.3039234-3-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa25ef6af4b03a4kunm0cf6f6ae15342d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHx1OVh9NGR1PTklCGB9DGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=BwZdBOEvTg22E85vSu3rlndJVC5hZcShAnSXv5OriHKASjEeDqLVaQKRuIUZH9FM4hPh4vjTL/J+pQOC78a+nHi9iKF0p8jxvjHdrYe56ufPi+VgImc99Q7jFXiwepC/LL0QkCVTUUs1CbjN0HQA4Zb46GPh8cH2iAAJsZo8gPk=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=ZRpn4sWC61RP655+e0xXBtkE0LaSc6mBVYe6+yWMShM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235919_578840_8CE3289B 
X-CRM114-Status: GOOD (  12.66  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RK3588 the reference clock of a PCIe3 PHY port can come from the
external ref_pad_clk or from ref_alt_clk (the SoC PLL).  Add
rockchip,port{0,1}-use-internal-refclk to select the internal ref_alt_clk
per port and clear ref_use_pad (bit2) in PCIE30PHY_GRF_PHY{0,1}_CON6
when requested.

The request is only honoured for a port whose lanes are not in RX
common-refclk mode, since an internal reference clock implies a
separate-reference-clock (SRNS) architecture.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 .../phy/rockchip/phy-rockchip-snps-pcie3.c    | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
index 5d51dcbe1193..3c5c890b49ff 100644
--- a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
+++ b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
@@ -59,6 +59,9 @@
 #define RK3588_RX_CMN_REFCLK_MODE_DIS		(BIT(7) << 16)
 #define RK3588_PCIE1LN_SEL_EN			(GENMASK(1, 0) << 16)
 #define RK3588_PCIE30_PHY_MODE_EN		(GENMASK(2, 0) << 16)
+#define RK3588_PCIE3PHY_GRF_PHY0_CON6		0x118
+#define RK3588_PCIE3PHY_GRF_PHY1_CON6		0x218
+#define RK3588_PHY_CON6_REF_USE_PAD_DIS		(BIT(2) << 16)
 
 struct rockchip_p3phy_ops;
 
@@ -79,6 +82,8 @@ struct rockchip_p3phy_priv {
 	int num_lanes;
 	u32 lanes[4];
 	u32 rx_cmn_refclk_mode[4];
+	bool port0_use_internal_refclk;
+	bool port1_use_internal_refclk;
 	const struct firmware *fw;
 };
 
@@ -207,6 +212,14 @@ static int rockchip_p3phy_rk3588_init(struct rockchip_p3phy_priv *priv)
 	u8 mode = RK3588_LANE_AGGREGATION; /* default */
 	int ret;
 
+	if (priv->port0_use_internal_refclk)
+		regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_CON6,
+			     RK3588_PHY_CON6_REF_USE_PAD_DIS);
+
+	if (priv->port1_use_internal_refclk)
+		regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY1_CON6,
+			     RK3588_PHY_CON6_REF_USE_PAD_DIS);
+
 	regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_LN0_CON1,
 		     priv->rx_cmn_refclk_mode[0] ? RK3588_RX_CMN_REFCLK_MODE_EN :
 		     RK3588_RX_CMN_REFCLK_MODE_DIS);
@@ -401,6 +414,30 @@ static int rockchip_p3phy_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	/*
+	 * A port has a single reference-clock source selection, so the two
+	 * lanes of a port must agree on the RX common-refclk mode.  Reject a
+	 * mixed configuration instead of guessing which lane wins.
+	 */
+	if (priv->rx_cmn_refclk_mode[0] != priv->rx_cmn_refclk_mode[1] ||
+	    priv->rx_cmn_refclk_mode[2] != priv->rx_cmn_refclk_mode[3]) {
+		dev_err(dev, "rockchip,rx-common-refclk-mode must match for the two lanes of a port\n");
+		return -EINVAL;
+	}
+
+	/*
+	 * An internal reference clock only makes sense together with a
+	 * separate-reference-clock (SRNS) architecture, i.e. when both lanes
+	 * of the port are out of RX common-refclk mode.
+	 */
+	if (!priv->rx_cmn_refclk_mode[0] && !priv->rx_cmn_refclk_mode[1] &&
+	    of_property_read_bool(np, "rockchip,port0-use-internal-refclk"))
+		priv->port0_use_internal_refclk = true;
+
+	if (!priv->rx_cmn_refclk_mode[2] && !priv->rx_cmn_refclk_mode[3] &&
+	    of_property_read_bool(np, "rockchip,port1-use-internal-refclk"))
+		priv->port1_use_internal_refclk = true;
+
 	priv->phy = devm_phy_create(dev, NULL, &rockchip_p3phy_ops);
 	if (IS_ERR(priv->phy)) {
 		dev_err(dev, "failed to create combphy\n");
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
