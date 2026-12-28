Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A417606A685
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 07:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cD4waXsF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=JRgMPAZb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dHGxbBZUyqCBO+nt1Hws4Hf5aFbc21s9trTf9Nt94xQ=; b=cD4waXsFC2Tmn5l7FO6ghDvSBc
	zlLBxrRbCEqYm3GnuZDw9Vk53QDVWl2d4vok/7nuBkWWWjA/k99PBtrgpJyAM3DiE5ygGj/ZSzQ6T
	BmjDGfESQcG4P82ZWU+OZ3ePYZFYDQR8VCRMijKbf7IJfmDBAR6nrODptXtqPBEt8Aav9l+vANQ4s
	V3ce6qI8jtMUhaf2yir7R2DorTCAD02rILhB9zXMZJSZVY/TjTVHooqB9HB1xsvU/roT8s6j2KxIB
	2QKD5hflij0Uigzu+OgGQmX+AJXjQnnOZzW0OZsX59Fj3s63MzKZ6yiooi4wKBA7oFuuQtCXA2IaS
	HOaK1L/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Mh-00000001mWs-1x62;
	Mon, 28 Dec 2026 07:41:55 +0000
Received: from mail-m60103.netease.com ([210.79.60.103])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Mc-00000001mUq-3oLy;
	Mon, 28 Dec 2026 07:41:53 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7271956da;
	Mon, 28 Dec 2026 15:41:44 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	linux-phy@lists.infradead.org,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH 2/2] phy: rockchip: naneng-combphy: Fix rk3562 L1SS gate_tx_pck_sel setting
Date: Mon, 28 Dec 2026 15:41:32 +0800
Message-Id: <20261228074132.2629015-3-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261228074132.2629015-1-shawn.lin@rock-chips.com>
References: <20261228074132.2629015-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa2bb9921f103a4kunmbfde17f235fe8f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGh5NVk4fGkMeT0MfT0xISVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=JRgMPAZbLmgK1MzQA/KhFikpqylUHNhohpOtMRlXpD1+L6tLy3A1bF3dGxrGHxr4TcBv6+DM5WnX4Hoz1qxONrPqaaHLRPUWZGG8c6SQ7wRzBphjpXbweMCd4YnFsQ+Fy8GUAl4W/jmbMTa0IGLzbEBMkRPPhpBrxzZa+peNAxI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=OpyD8bxgX0tXToelVTVsoNmws0utbtadTSPR54JGmR0=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_234151_482892_C8C781CD 
X-CRM114-Status: UNSURE (   9.82  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3562 L1SS workaround only sets BIT(7) of PHY register 0x74 and
leaves BIT(5) untouched. BIT(5) is the Bypass idle detection bit for
PCIe L1.1 and L1.2; when set, the PHY cannot detect link idle and the
link stays in L1 instead of entering L1.1/L1.2.

Update BIT(7) and BIT(5) of offset 0x74 so BIT(7) is set and BIT(5) Bypass
idle detection is cleared, while preserving reserved BIT(6) and bits [4:0].

Fixes: be866e68966d ("phy: rockchip: naneng-combphy: Fix PCIe L1ss support RK3562")
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 drivers/phy/rockchip/phy-rockchip-naneng-combphy.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c b/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c
index b3cb07699978..274cddcfbf6d 100644
--- a/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c
@@ -111,7 +111,6 @@
 
 #define RK3568_PHYREG30				0x74
 #define RK3568_PHYREG30_GATE_TX_PCK_SEL         BIT(7)
-#define RK3568_PHYREG30_GATE_TX_PCK_DLY_PLL_OFF BIT(7)
 #define RK3568_PHYREG30_BYPASS_IDLE_DET		BIT(5)
 
 #define RK3568_PHYREG32				0x7C
@@ -758,8 +757,10 @@ static int rk3562_combphy_cfg(struct rockchip_combphy_priv *priv)
 		rockchip_combphy_param_write(priv->phy_grf, &cfg->pipe_clk_100m, true);
 		if (priv->type == PHY_TYPE_PCIE) {
 			/* Gate_tx_pck_sel length select for L1ss support */
-			rockchip_combphy_updatel(priv, RK3568_PHYREG30_GATE_TX_PCK_SEL,
-						 RK3568_PHYREG30_GATE_TX_PCK_DLY_PLL_OFF,
+			rockchip_combphy_updatel(priv,
+						 RK3568_PHYREG30_GATE_TX_PCK_SEL |
+						 RK3568_PHYREG30_BYPASS_IDLE_DET,
+						 RK3568_PHYREG30_GATE_TX_PCK_SEL,
 						 RK3568_PHYREG30);
 			/* PLL KVCO tuning fine */
 			val = FIELD_PREP(RK3568_PHYREG33_PLL_KVCO_MASK,
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
