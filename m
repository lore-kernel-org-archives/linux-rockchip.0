Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDF3606A69E
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 07:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BWIGqKG8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=avDMlCKc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O7tlNq0joGkLzQ1rRFZNHcOw1LyQ2CktsbG42gHy3a8=; b=BWIGqKG8fBL6OZVZdSufW9znCF
	WYZCY0FaZBrzyaoqkM4Y61tNbRVwAGreSoT8dP04IUjN1Vzg013ks+F0FZs+4Oij7Ghc/La3SL358
	K7sjxoGIK+/cxQDewYXgj4Fvy5QQiL61RHDsMA/bO6tflxXAFrEYcBayJc68eDrKSORvhIL6s0han
	RQ7EAAdBlRLoQAVclC9EX5mziwzxJUBglyG8KykoT3R8xby83UZR10UWv5B5On+CUef5VDvmkZICA
	Umg46s4vYTpuZEz19MfwexxL/Y5OFcAO5EZvA9soPyqqDzNF1h1PsFSDT0bIj1TaY1RirtzyOSlC+
	qQYASaeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Mj-00000001mYU-3HM7;
	Mon, 28 Dec 2026 07:41:57 +0000
Received: from mail-m16023653141.xmail.ntesmail.com ([160.236.53.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Me-00000001mUn-2mG1;
	Mon, 28 Dec 2026 07:41:54 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 727196a9b;
	Mon, 28 Dec 2026 15:41:43 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	linux-phy@lists.infradead.org,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH 1/2] phy: rockchip: naneng-combphy: Configure RK3588 gate_tx_pck_sel for L1SS
Date: Mon, 28 Dec 2026 15:41:31 +0800
Message-Id: <20261228074132.2629015-2-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261228074132.2629015-1-shawn.lin@rock-chips.com>
References: <20261228074132.2629015-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa2bb991c9803a4kunmbfde17f235fe7a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQ0JLVktPTUtDSB4ZTk5CQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=avDMlCKcQqFa0pTees5LE0daaw13KgYrOV4At+sULyJ8JMGm5HeTHCqY9S0ubTduEpNTLMGMYaL+3KliM4prPFnlaxM0uOrqWCngcIYAn3LIa1V4zJiBcbCxLVevzjHRAjUu1dCkWt5Y/bYnmAT/G2HfjHT4x6s79xrdOwUSTbo=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=FZm0XV60N6SwaWrXP7ydYJFO2tVxhfaHjFg9+SKSVmM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_234152_967652_AF4F3A22 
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RK3588 does not configure the gate_tx_pck_sel field before entering L1 PM
substates. BIT(7) of PHY register 0x74 is the gate_tx_pck_sel bit, and
BIT(5) is the Bypass idle detection bit for PCIe L1.1 and L1.2; when set,
the PHY cannot detect link idle and the link stays in L1 instead of
entering L1.1/L1.2.

Update BIT(7) and BIT(5) of offset 0x74 so BIT(7) is set and BIT(5) Bypass
idle detection is cleared, while preserving reserved BIT(6) and bits [4:0].

Fixes: a03c44277253 ("phy: rockchip: Add naneng combo phy support for RK3588")
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>

---

 drivers/phy/rockchip/phy-rockchip-naneng-combphy.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c b/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c
index 8e40001fab2d..b3cb07699978 100644
--- a/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c
@@ -112,6 +112,7 @@
 #define RK3568_PHYREG30				0x74
 #define RK3568_PHYREG30_GATE_TX_PCK_SEL         BIT(7)
 #define RK3568_PHYREG30_GATE_TX_PCK_DLY_PLL_OFF BIT(7)
+#define RK3568_PHYREG30_BYPASS_IDLE_DET		BIT(5)
 
 #define RK3568_PHYREG32				0x7C
 #define RK3568_PHYREG32_SSC_MASK		GENMASK(7, 4)
@@ -1375,6 +1376,13 @@ static int rk3588_combphy_cfg(struct rockchip_combphy_priv *priv)
 	case REF_CLOCK_100MHz:
 		rockchip_combphy_param_write(priv->phy_grf, &cfg->pipe_clk_100m, true);
 		if (priv->type == PHY_TYPE_PCIE) {
+			/* gate_tx_pck_sel length select work for L1SS */
+			rockchip_combphy_updatel(priv,
+						 RK3568_PHYREG30_GATE_TX_PCK_SEL |
+						 RK3568_PHYREG30_BYPASS_IDLE_DET,
+						 RK3568_PHYREG30_GATE_TX_PCK_SEL,
+						 RK3568_PHYREG30);
+
 			/* PLL KVCO fine tuning. */
 			val = 4 << RK3568_PHYREG33_PLL_KVCO_SHIFT;
 			rockchip_combphy_updatel(priv, RK3568_PHYREG33_PLL_KVCO_MASK,
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
