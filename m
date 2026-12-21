Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FBD606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lykYQgYq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=O2dH+aGP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4QhHONWE+/CgueFoT2Z0uCRuYRHivJVg67qlr2hZBIs=; b=lykYQgYqo3IYlMZXky/I4nST6j
	cvEXpKYD/RXhcaI2wUuCv5cL4zb5lNqicKdszyvkgYoY7tzfD9l5okc734L0A2GKcUBFQ4x1JSGpl
	BNSgrcDN3I5e5aHhnIN788tCk0AVfdDKSxlLYlTa9XoYJjYGHMeQe4fpjU8BQh38WHNZhcAhh1W4X
	L0Jm6d6gf7coFUh2BDhTUocla4hrPyjI6XlQW2wvqGowgrXqgTAX6uSIZSo158uuwJZmrq8fLLUuA
	L//gVu1+sBy9Cj3NcuYSc6FS/yMXB6N5B7yi1tQ2obRFRq0zh44LkKRFF6F86jXR2z4EJfAgq1aP3
	8Pd1EcOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZPz-00000007YE8-0SBh;
	Mon, 21 Dec 2026 09:10:55 +0000
Received: from mail-m82135.xmail.ntesmail.com ([156.224.82.135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZPu-00000007YCy-3i4I
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:10:53 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71ac8376c;
	Mon, 21 Dec 2026 17:10:38 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>
Cc: linux-mmc <linux-mmc@vger.kernel.org>,
	linux-rockchip@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH v2] mmc: sdhci-of-dwcmshc: Move Rockchip CIT setup to CQHCI core
Date: Mon, 21 Dec 2026 17:10:28 +0800
Message-Id: <20261221091029.3939905-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa297ddfe4d03a4kunm79d6ebf528be44
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHR8YVkpOGU0YQ0pJSh1LGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=O2dH+aGP7pAT7vgjqE+/Av8nscDxmfLOlYhid/sPPLC7iEANfefT75ZHexbVcUUGC+QJ0SDsJJa5IB4qfN7jeIAfBRFB5ukVNgcHOFk4ZkHV2H7epXlu6QyAqwNCuya4/7KvBDwjFOHKviAJnJCIueuI5ZVY85AYaf3i3vS5j9A=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=v8lgP2egZzyjlki/wdL6Pt2Mo03U8E5bMA/YIj5LXaY=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011052_318832_BE2B9AAE 
X-CRM114-Status: GOOD (  13.02  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
programs every time CQE is enabled in __cqhci_enable().  Provide the
value in nanoseconds through cqhci_cit_ns in the Rockchip platform data
(10666 ns is 256 timer cycles at 24 MHz), so cqhci_init() converts it
to cit, and drop the SSC1 write from ->pre_enable().

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

Changes in v2:
- Use cqhci_cit_ns directly(Adrian)

 drivers/mmc/host/sdhci-of-dwcmshc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 5ec02b250de5..022dd14a3e98 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -288,6 +288,9 @@
 /* CIT_NS for the JHB100 SoC */
 #define JHB100_CQHCI_CIT_NS		320
 
+/* CIT for Rockchip SoCs: 256 timer cycles at 24 MHz = ~10.66 us */
+#define RK35XX_CQHCI_CIT_NS		10666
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
@@ -2160,6 +2158,7 @@ static const struct rockchip_pltfm_data sdhci_dwcmshc_rk3568_pdata = {
 				   SDHCI_QUIRK2_CLOCK_DIV_ZERO_BROKEN,
 		},
 		.cqhci_host_ops = &rk35xx_cqhci_ops,
+		.cqhci_cit_ns = RK35XX_CQHCI_CIT_NS,
 		.init = dwcmshc_rk35xx_init,
 		.postinit = dwcmshc_rk35xx_postinit,
 	},
@@ -2176,6 +2175,7 @@ static const struct rockchip_pltfm_data sdhci_dwcmshc_rk3576_pdata = {
 				   SDHCI_QUIRK2_CLOCK_DIV_ZERO_BROKEN,
 		},
 		.cqhci_host_ops = &rk35xx_cqhci_ops,
+		.cqhci_cit_ns = RK35XX_CQHCI_CIT_NS,
 		.init = dwcmshc_rk35xx_init,
 		.postinit = dwcmshc_rk3576_postinit,
 	},
@@ -2192,6 +2192,7 @@ static const struct rockchip_pltfm_data sdhci_dwcmshc_rk3588_pdata = {
 				   SDHCI_QUIRK2_CLOCK_DIV_ZERO_BROKEN,
 		},
 		.cqhci_host_ops = &rk35xx_cqhci_ops,
+		.cqhci_cit_ns = RK35XX_CQHCI_CIT_NS,
 		.init = dwcmshc_rk35xx_init,
 		.postinit = dwcmshc_rk35xx_postinit,
 	},
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
