Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95B5606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V5uwc3pu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=QLBD7MYp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LNEB6fqwFpTen1dAwpfpsezZpTmtnJkDPX1fV6XQ22g=; b=V5uwc3puupWaZ5O3m+kvqJtfMT
	UEyV8AV5Mep/tFp2E46r8eral4UpQ1/jaWKdQYpN04BjiWN35HTMcR3WHfjBy/Xs1g6iZ3kKdLvjH
	HNCAw4XL2Jos5SNQLoh0ri+WtV0hgMyvPQ6oe4/LI7kt9p/cSrQa3i0n9nQjH7aQE95g0Iv4BF2ui
	Vm/bA1dDrHplVXvva+YP31OSh3vNq7fBDM6wP13/1b8T7dvtxMRs8ZN21PVZeXSQpGVb6LtMjSYva
	Cr6qNG3vo7VS5KnJDZEz1/Mq2wgkpU4R9cIW7yCSp3uxNILRN7xgptUmd9YemwcIA9VLUJgr50V3M
	YAffulRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBah-0000000GtNg-13NX;
	Thu, 17 Dec 2026 13:32:15 +0000
Received: from mail-m2441.xmail.ntesmail.com ([45.195.24.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBaa-0000000GtMK-0lTo
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 13:32:13 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715030892;
	Thu, 17 Dec 2026 21:32:04 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>
Cc: linux-mmc <linux-mmc@vger.kernel.org>,
	linux-rockchip@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH] mmc: sdhci-of-dwcmshc: Move Rockchip CIT setup to CQHCI core
Date: Thu, 17 Dec 2026 21:31:57 +0800
Message-Id: <20261217133157.2861182-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa28433e8de03a4kunm0f25bfeec89bc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGRpOVklNSkxCGR0ZSEJKSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=QLBD7MYp54WlJQOyCBkn+2bQwIimxY+muOcYNjzhAGZ51cQ0idd1K+s+ERksyVvuHSj1QJ/xmtlxJ6Sg3c36c/J4BBdCTltiKwS1BMSVd0RTKDV/vRdHpghsBzoaef+UCOKsDz1FsbzDwJaMEHjDvnEAJKKft8lqM0JhVMSnzjc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=782ZuIytROG4m0wAuba0QcCYpxnTiso5wnrpTn/yqp0=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_053210_463911_06F61259 
X-CRM114-Status: GOOD (  16.62  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Rockchip CQE implementation programs CQHCI_SSC1.CIT in
->pre_enable(), but that callback is only invoked from cqhci_request()
when !mmc->cqe_on.  It is not called when CQE is enabled during card
initialization, on the first request after resume (after
cqhci_deactivate()), or after SDHCI_RESET_ALL.  The reduced CIT is
therefore only applied after the first cqe_off()/cqe_on() transition.

Use the generic cqhci_host::cit field instead, which the CQHCI core
programs every time CQE is enabled in __cqhci_enable().  Set it in the
common Rockchip postinit callback once cqhci_init() has allocated
cq_host, and drop the SSC1 write from ->pre_enable().

Setting cit from ->postinit() happens after cqhci_init(), which is fine
because Rockchip does not set cqhci_cit_ns: cqhci_init_cit() returns
early when cit_ns is zero and leaves cit untouched, and the CQHCI core
only consumes cit later in __cqhci_enable().

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

No Fixes tag is added because, although the original commit failed to
update CIT on some paths, it did not cause any actual problem or
regression in practice.  This change also depends on the new
cqhci_host::cit support in the CQHCI core.

 drivers/mmc/host/sdhci-of-dwcmshc.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 5ec02b250de5..e7af02538102 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -288,6 +288,9 @@
 /* CIT_NS for the JHB100 SoC */
 #define JHB100_CQHCI_CIT_NS		320
 
+/* CIT in timer cycles for Rockchip SoCs: 256 cycles at 24 MHz = ~10.66 us */
+#define RK35XX_CQHCI_CIT		0x0100
+
 struct rk35xx_priv {
 	struct reset_control *reset;
 	u8 txclk_tapnum;
@@ -705,11 +708,6 @@ static void rk35xx_sdhci_cqe_pre_enable(struct mmc_host *mmc)
 	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
 	u32 reg;
 
-	/* Set Send Status Command Idle Timer to 10.66us (256 * 1 / 24) */
-	reg = sdhci_readl(host, dwc_priv->vendor_specific_area2 + CQHCI_SSC1);
-	reg = (reg & ~CQHCI_SSC1_CIT_MASK) | 0x0100;
-	sdhci_writel(host, reg, dwc_priv->vendor_specific_area2 + CQHCI_SSC1);
-
 	reg = sdhci_readl(host, dwc_priv->vendor_specific_area2 + CQHCI_CFG);
 	reg |= CQHCI_ENABLE;
 	sdhci_writel(host, reg, dwc_priv->vendor_specific_area2 + CQHCI_CFG);
@@ -971,6 +969,14 @@ static int dwcmshc_rk35xx_init(struct device *dev, struct sdhci_host *host,
 
 static void dwcmshc_rk35xx_postinit(struct sdhci_host *host, struct dwcmshc_priv *dwc_priv)
 {
+	struct cqhci_host *cq_host;
+
+	if (host->mmc->caps2 & MMC_CAP2_CQE) {
+		cq_host = host->mmc->cqe_private;
+		/* Tune CQE Send Status Command Idle Timer for better performance */
+		cq_host->cit = RK35XX_CQHCI_CIT;
+	}
+
 	/*
 	 * Don't support highspeed bus mode with low clk speed as we
 	 * cannot use DLL for this condition.
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
