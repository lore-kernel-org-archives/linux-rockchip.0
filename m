Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C8B606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 08:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VAoYA/V6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=PDj6eBvH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XT1oI+rrk9FuNW7DFX14uVXf0toqM0i8akxqH61MrWI=; b=VAoYA/V6D/W4JP0e5ptvLc25uY
	4YO3HFgpB25qVOT4oBsET4NcxBMUHuMk6AvKTc7/grNtvqkwlL35JTRBbzIy4NOh1Z2qxQ9QQtDGn
	AvFd+R88wEYP16rvNRHakpQgw1GabIfcum64RXQtV9JTZ0EuEUsHI0xrxYPaiCnPKkG0I3MSNupWN
	BHCM4gumFpur7StyPTcviRF6eEHxUXNVYz3bmbF4Yp8tOPXRfSSp7wMbICnlnR6VAFPcOijdG/NEB
	0gU5fWlyhLk1/XVPYQFsFO8Vw+5BjxMFr/xW808yyvlqajTSZxRF8xgBGgiwGIh6I2TEHRyHAqte2
	twqEGk0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvbI-000000001Ba-1VIE;
	Fri, 11 Dec 2026 08:03:32 +0000
Received: from mail-m128128.netease.com ([103.209.128.128])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvbG-0000000018Y-17FA;
	Fri, 11 Dec 2026 08:03:31 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7092d7252;
	Fri, 11 Dec 2026 16:03:26 +0800 (GMT+08:00)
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
Subject: [PATCH v2 2/3] phy: rockchip: snps-pcie3: support per-port internal refclk
Date: Fri, 11 Dec 2026 16:03:10 +0800
Message-Id: <20261211080311.4020096-3-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa26420e32f03a4kunm1bf4ae87219d82
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSh9LVk4dSh9PTUJOH0gZGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=PDj6eBvHl3FMmawOVRMkbrsVCQnjLoN9I+mFkv2q0QL4qBpqXtWF0rYVoBNHcXG8STrc5/rVFBwFZ6ztE8pLNOeXyZgq3wTeK9dbkcqkccrbvCKT8IuQ0zVItwDP8DTi0YYi7yEAXZDEJOiq8/68LRgdaQaxoDt56EUHr0uavhI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=FOwRENEql6g7fktQ7h8RppCCuZShGnlVK7LwYeOy6yw=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_000330_546359_5469EA82 
X-CRM114-Status: GOOD (  14.36  )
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

Changes in v2:
- program ref_use_pad for both ports unconditionally
- reject internal refclk only when the port lanes are not both SRNS, on RK3588

 .../phy/rockchip/phy-rockchip-snps-pcie3.c    | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
index 5d51dcbe1193..5d9bf5c60d03 100644
--- a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
+++ b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
@@ -59,6 +59,10 @@
 #define RK3588_RX_CMN_REFCLK_MODE_DIS		(BIT(7) << 16)
 #define RK3588_PCIE1LN_SEL_EN			(GENMASK(1, 0) << 16)
 #define RK3588_PCIE30_PHY_MODE_EN		(GENMASK(2, 0) << 16)
+#define RK3588_PCIE3PHY_GRF_PHY0_CON6		0x118
+#define RK3588_PCIE3PHY_GRF_PHY1_CON6		0x218
+#define RK3588_PHY_CON6_REF_USE_PAD_EN		((BIT(2) << 16) | BIT(2))
+#define RK3588_PHY_CON6_REF_USE_PAD_DIS		(BIT(2) << 16)
 
 struct rockchip_p3phy_ops;
 
@@ -79,6 +83,8 @@ struct rockchip_p3phy_priv {
 	int num_lanes;
 	u32 lanes[4];
 	u32 rx_cmn_refclk_mode[4];
+	bool port0_use_internal_refclk;
+	bool port1_use_internal_refclk;
 	const struct firmware *fw;
 };
 
@@ -207,6 +213,20 @@ static int rockchip_p3phy_rk3588_init(struct rockchip_p3phy_priv *priv)
 	u8 mode = RK3588_LANE_AGGREGATION; /* default */
 	int ret;
 
+	/*
+	 * The GRF is not cleared by the PHY reset, so program the reference
+	 * source explicitly for both ports instead of trusting the reset value.
+	 */
+	regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_CON6,
+		     priv->port0_use_internal_refclk ?
+		     RK3588_PHY_CON6_REF_USE_PAD_DIS :
+		     RK3588_PHY_CON6_REF_USE_PAD_EN);
+
+	regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY1_CON6,
+		     priv->port1_use_internal_refclk ?
+		     RK3588_PHY_CON6_REF_USE_PAD_DIS :
+		     RK3588_PHY_CON6_REF_USE_PAD_EN);
+
 	regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_LN0_CON1,
 		     priv->rx_cmn_refclk_mode[0] ? RK3588_RX_CMN_REFCLK_MODE_EN :
 		     RK3588_RX_CMN_REFCLK_MODE_DIS);
@@ -401,6 +421,34 @@ static int rockchip_p3phy_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	if (priv->ops == &rk3588_ops) {
+		bool p0_int_refclk = of_property_read_bool(np,
+							   "rockchip,port0-use-internal-refclk");
+		bool p1_int_refclk = of_property_read_bool(np,
+							   "rockchip,port1-use-internal-refclk");
+
+		/*
+		 * An internal reference clock implies a separate-reference-clock
+		 * (SRNS) architecture, so both lanes of the port must be out of
+		 * RX common-refclk mode.  Reject a request that does not match,
+		 * otherwise the port would mix ref_alt_clk with a lane that is
+		 * supposed to receive the clock from its link partner.
+		 */
+		if (p0_int_refclk && (priv->rx_cmn_refclk_mode[0] ||
+				      priv->rx_cmn_refclk_mode[1])) {
+			dev_err(dev, "port0 internal refclk requires both lanes out of RX common-refclk mode\n");
+			return -EINVAL;
+		}
+		if (p1_int_refclk && (priv->rx_cmn_refclk_mode[2] ||
+				      priv->rx_cmn_refclk_mode[3])) {
+			dev_err(dev, "port1 internal refclk requires both lanes out of RX common-refclk mode\n");
+			return -EINVAL;
+		}
+
+		priv->port0_use_internal_refclk = p0_int_refclk;
+		priv->port1_use_internal_refclk = p1_int_refclk;
+	}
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
