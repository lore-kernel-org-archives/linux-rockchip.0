Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591CA606A336
	for <linux-rockchip@archiver.kernel.org>; Sat, 19 Dec 2026 06:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j7kB+Hb8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=SJ+zzeKN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2S8ZQSvw3BtFhEdVUjcEZrXf7wvx4kiV6jb1xDHsj8M=; b=j7kB+Hb8ykhXqT9XO51urxrvN1
	sBKStrK3rfnRIJwNgSlD+D2w+vY+BArTVV9LsXt8MSTP5EJzRfRQrLjsKTVQ71wzePwNGDbjD0ucY
	Lq9NNZ9tVfyYoqWQWwZlMfnvN8Lc6Rog170kfX0zLu9QrUJWRtBBYEH4y55zScopVVtNZvBYVRoDx
	fOXR+PXyt1qD569JznVJgUzN1zI/g0SNs3WAzpI4zKtxVV18WPvh0eMNKLDQudmFyYhbIuJBS/xqT
	qeJ5cPtDMaU46pi9GCa74G2x65jdC5fATr4gOGKGbLlMpDyP6S3S6Y8ihuhKt5xeHrhuc6CJGYn+n
	b2JjDKyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoFZ-00000004FMx-3wGG;
	Sat, 19 Dec 2026 06:49:01 +0000
Received: from mail-m158195.netease.com ([47.251.158.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoFV-00000004FLB-2xxA
	for linux-rockchip@lists.infradead.org;
	Sat, 19 Dec 2026 06:49:00 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71834c2ac;
	Sat, 19 Dec 2026 14:48:41 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH] arm64: dts: rockchip: rk3568: specify PCIe3 PHY firmware
Date: Sat, 19 Dec 2026 14:48:35 +0800
Message-Id: <20261219064835.907584-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa28d0f517b03a4kunmbc0c4b8b127984
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSB0fVk9DTkNJGhkdHkodHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=SJ+zzeKNQxe41flyfGl1KdXQfjl/qjfMXGHEk4jyAQNCkD+OAqScN/0hW6QsH5l4edBG1c8P5VHNhic/TUx6WkxBzNq6l5AlzZRkhMsJXwK3BFke9AdJEn9fkCnI8q2YkQOs1FfPzePJ+XDbHx3r/sRELLYBFkFFuVKVp+pzWf0=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=0pNwpJ/ElL5CRp/u73etAFuS3wTweUaAkTzOA4omZgA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_224858_353384_9346E16B 
X-CRM114-Status: UNSURE (   8.25  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3568 PCIe3 PHY can load an updated firmware into its internal
SRAM during initialization.  Without it the PHY may come up with a stale
microcode and fail to establish a stable link.

The firmware file is available in the linux-firmware repository as
rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw.  Set firmware-name so the PHY
driver loads it during init.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index c8f846e5ad9b..7a526c83d6f1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -151,6 +151,7 @@ pcie30phy: phy@fe8c0000 {
 		clocks = <&pmucru CLK_PCIE30PHY_REF_M>, <&pmucru CLK_PCIE30PHY_REF_N>,
 			 <&cru PCLK_PCIE30PHY>;
 		clock-names = "refclk_m", "refclk_n", "pclk";
+		firmware-name = "rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw";
 		resets = <&cru SRST_PCIE30PHY>;
 		reset-names = "phy";
 		rockchip,phy-grf = <&pcie30_phy_grf>;
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
