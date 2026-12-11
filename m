Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE36F606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 08:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c2gseF5S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Mf9s1ieR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r6yG0Y5tkZnV0/K7n9VPZpB4ibAKMESNzYO+Op3BRMo=; b=c2gseF5ScSr4tj+M7h0raI2RX4
	HkCvB0FkJokGzbCRhjCi1XbQ+YfAFHcvj7tETtJA6e8/chBSU7WNKKh5ga01oStw2E4ozNAqBhBbm
	AUUm3RUOwYj0F6YqVLzWrMAKweWiboGpSm9r0kTz9cQ3tcwl4b6p12MYEZBy6pt3eX4YzTqJ0Ax6Q
	1gRUsbUADM5ztw/F/tAS8EnEyTr+TAvshZi2Vb1SxOsq7W2l78tJ0Lz/bVBM6/CDeGx9qNeJD3xvm
	ArLOCrZ9Fyl6ItlrM8hjoQzAJNT/dPtlKFAVynm2X6G3uxNmtgX4etDOoZ0M6PdmYCaB2KhjjbfUQ
	3XIqIPBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvbK-000000001DT-2KeU;
	Fri, 11 Dec 2026 08:03:34 +0000
Received: from mail-m2431.xmail.ntesmail.com ([45.195.24.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvbH-0000000019r-432r;
	Fri, 11 Dec 2026 08:03:33 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7092d894f;
	Fri, 11 Dec 2026 16:03:28 +0800 (GMT+08:00)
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
Subject: [PATCH v2 3/3 DON'T MERGE] arm64: dts: rockchip: rk3588: add PCIe3 PHY ref_alt clocks
Date: Fri, 11 Dec 2026 16:03:11 +0800
Message-Id: <20261211080311.4020096-4-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa26420e9a803a4kunm1bf4ae87219da1
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHRlDVk4fT0MeQ0lDGBhMSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=Mf9s1ieRnUF4cdbTeFvp7FTp1b7kk9o7mQgvF087rwWBT07Ul7xdMgWLQ6d7zD/G/CEgd5gpyiyPkfmRrDknY6inhoJZm1mKRb1eKl93c71jn+J1+ynlvNnhCsMXkulSG/Mity86IO9hEv8ptAqO25XU20aT98Xz/WOFJI2VV7U=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=A5oOjNjP7UsbWGGxdjAtu0vTtdbkTBs8FLWZNA/yoeM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_000332_231524_8A3FE9C4 
X-CRM114-Status: UNSURE (   9.34  )
X-CRM114-Notice: Please train this message.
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

Describe the PHY0/PHY1 ref_alt_clk gates on the RK3588 PCIe3 PHY so the
driver can enable them when a port uses the internal reference clock.
The gates are sourced from PPLL, so set PPLL to 100 MHz which is the
reference clock fed to the PHY.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>

---

(no changes since v1)

 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi  | 2 +-
 arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index dd1c2a79fb0a..90b929427460 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -753,7 +753,7 @@ cru: clock-controller@fd7c0000 {
 			<&cru ACLK_BUS_ROOT>, <&cru CLK_150M_SRC>,
 			<&cru CLK_GPU>;
 		assigned-clock-rates =
-			<1100000000>, <786432000>,
+			<100000000>, <786432000>,
 			<850000000>, <1188000000>,
 			<702000000>,
 			<400000000>, <500000000>,
diff --git a/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi
index 2bcf30d8a338..341708b5b8c2 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi
@@ -663,8 +663,11 @@ pcie30phy: phy@fee80000 {
 		compatible = "rockchip,rk3588-pcie3-phy";
 		reg = <0x0 0xfee80000 0x0 0x20000>;
 		#phy-cells = <0>;
-		clocks = <&cru PCLK_PCIE_COMBO_PIPE_PHY>;
-		clock-names = "pclk";
+		clocks = <&cru PCLK_PCIE_COMBO_PIPE_PHY>,
+			 <&cru CLK_PHY0_REF_ALT_P>, <&cru CLK_PHY0_REF_ALT_M>,
+			 <&cru CLK_PHY1_REF_ALT_P>, <&cru CLK_PHY1_REF_ALT_M>;
+		clock-names = "pclk", "phy0_ref_alt_p", "phy0_ref_alt_m",
+			      "phy1_ref_alt_p", "phy1_ref_alt_m";
 		resets = <&cru SRST_PCIE30_PHY>;
 		reset-names = "phy";
 		rockchip,pipe-grf = <&php_grf>;
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
