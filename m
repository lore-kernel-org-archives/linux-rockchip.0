Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDF0606A329
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 07:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yTUE2bV8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MlNRelWS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bj12y8bhlC0htjLbj769jfq5dD6yOSZs6PKnPCTVuKA=; b=yTUE2bV8thVwX+K8dd4x/BlioP
	myZ/9l4JhH91xxw1ZwfN0whNYAfcTOZTkJi0gNzYPMxAmt/zYqwBIaS9YB1QzV1el9rGklah2ft7q
	82UlOwSn+TTmzCM3i6qAMw7JDtdSUDVS4dyjbSp5nKj/cAwV8LUwA1Aww4QIRjqfmzujxQ4ctonHE
	M4/aQE8X4r4kb9uQOz2WAcIQeBY6d9k4abVOHIn5/j5S6QTknhFlCyxYtQKwLM0LdwDVoYng/penW
	0Whg9lpLMKbAITeCWU+9qZMNz9eKehkt9VULCXs0Mf6xH0EE2TgfuJ7F/5OsSGIS9hJykWgJ2lZjI
	VRSaox2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ3P-0000000E5KC-2Mwo;
	Thu, 10 Dec 2026 07:59:03 +0000
Received: from mail-m15595.qiye.163.com ([101.71.155.95])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ3M-0000000E5Jk-25ms;
	Thu, 10 Dec 2026 07:59:02 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d13602;
	Thu, 10 Dec 2026 15:58:55 +0800 (GMT+08:00)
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
Subject: [PATCH 0/3] Support using internal reference clk in SRNS mode
Date: Thu, 10 Dec 2026 15:58:18 +0800
Message-Id: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa25ef6651403a4kunm0cf6f6ae15331e
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTElIVh8aQ0xNHk0aTEgaHlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=MlNRelWSto0Q+lXq/iybhg6WksrTfn+3vd4FMsBJIWuC8Scu6Y/KKmdqRPz2gmE22aIa4M62/afSiDszwrpSXhKYDcHe85r/FE5VAxXEvDF7l8FgdfEfPz+zfeErFGvJtpXD7fXWRkz7Onr33WInmulY1VEUFe6QtYRNIc1bDfQ=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=oMZdV1irxEWEazGHU6UVCRScY7wKexYt+UxFjAszL6g=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235901_052831_DBE171A2 
X-CRM114-Status: UNSURE (   7.49  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On RK3588 a PCIe3 PHY port takes its reference clock either from the
external ref_pad_clk or from the internal ref_alt_clk derived from PPLL.
In separate-reference-clock (SRNS) mode, allow a port to select the
internal ref_alt_clk instead of the external pad clock.

Patch 1 adds the per-port DT properties and lets the RK3588 PHY take the
PHY0/PHY1 ref_alt_clk gate clocks. Patch 2 programs ref_use_pad per port
and rejects a port whose two lanes disagree on the RX common-refclk mode,
since a port has a single reference-source selection. Patch 3 is a example
which describes the ref_alt_clk gates and drops PPLL to 100 MHz, the clock
they feed.



Shawn Lin (3):
  dt-bindings: phy: rockchip: pcie3: add per-port internal refclk
  phy: rockchip: snps-pcie3: support per-port internal refclk
  arm64: dts: rockchip: rk3588: add PCIe3 PHY ref_alt clocks

 .../bindings/phy/rockchip,pcie3-phy.yaml      | 29 +++++++++++++--
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi |  2 +-
 .../arm64/boot/dts/rockchip/rk3588-extra.dtsi |  7 +++-
 .../phy/rockchip/phy-rockchip-snps-pcie3.c    | 37 +++++++++++++++++++
 4 files changed, 69 insertions(+), 6 deletions(-)

-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
