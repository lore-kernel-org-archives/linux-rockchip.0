Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89913606A32D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 13:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lJNlHi51;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sleepless-in-helsinki.fi header.i=@sleepless-in-helsinki.fi header.a=rsa-sha256 header.s=MBO0001 header.b=uM0Cp89Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9SettxSskwoAU9Lx+bKIxehxztKtJtJtgdBbrCNhlfM=; b=lJNlHi51KMvz4M/leXEUydL1mT
	dReZWtGbE+MrFWSWFvwX69UywkCzKkN/uCEv9UcGAZzUFu2S7TpvZH6EN1PEbiLdZ0yuCsYD3kTn7
	KKjDZogXOzx/yXI0Hc4JnuRicF6oR2x0xAeQvyro+29v7SRoUJVXfNSlpKrdBWjNg1WTRqo4tyzgz
	nrNXgXECLoVK+6QCUBTitp8bnZfa+lnlKUHzksBNulia5IM58zoCZt3D2vSllX4kMLlahrjYKzH0Y
	WV0+AJNeMEuKsjMsa4MzKIDiVF7h7Hi2b6vHztV/lJMmFOl/n9i9dbp4PDC04sIAw8V5IeUm6WqEz
	Rbo9fV2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHcA-0000000C6Xf-3DrO;
	Wed, 09 Dec 2026 13:21:46 +0000
Received: from mout-p-102.mailbox.org ([2001:67c:2050:0:465::102])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHc5-0000000C6WI-3Yzj
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 13:21:44 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jkxLl0tmYzKqL2;
	Wed, 09 Dec 2026 14:21:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sleepless-in-helsinki.fi;
	s=MBO0001; t=1796822495;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2m+CwGYhJjBrE6sKfcueq4RIz1DnZY/93u0ResLWs/Q=;
	b=uM0Cp89Y0JYpXRNqMnkjFgXD29foiCHeAPgpkVUiVNl0Hj22JMCsmmkdRGvYGowc0UD6kI
	s+tYcdUW9VzZ+sc6ZKp+tU1SIUnABMFzgEZ2Us9jLwY1FNiatOJwuE8ZbOjUaPVH3eYpnJ
	71XiemYknGATt67CAxCxMcI2BhWQNht5kACCshtTDhcCvkxLqWGRaWlBSRYzOh6wSW7C1D
	K5/vclTkdbaXzD02vTsna+7ajaYdPydPYiy7A8UQoqm428b5wmTzQaLOnundapsAGf4yqT
	7nwZFG+jiEDstQdRh5mmwKvP9Zwodj9ksCASRZDt2gokWANawXYNhaSA8Vh3aw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of huba@sleepless-in-helsinki.fi designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=huba@sleepless-in-helsinki.fi
From: Huba Nagy <huba@sleepless-in-helsinki.fi>
To: linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	Huba Nagy <huba@sleepless-in-helsinki.fi>
Subject: [PATCH] arm64: dts: rockchip: odroid-m2: fix Ethernet TX corruption at 1 Gbps
Date: Wed,  9 Dec 2026 15:21:23 +0200
Message-ID: <20261209132123.426006-1-huba@sleepless-in-helsinki.fi>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jkxLl0tmYzKqL2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052142_164799_B28D9A28 
X-CRM114-Status: GOOD (  13.84  )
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GMAC1 node relies on phy-mode = "rgmii-id" so that the RTL8211F PHY
inserts the RGMII TX and RX delays, and it does not provide tx_delay /
rx_delay properties.

dwmac-rk applies fallback MAC-side delay values (0x30 / 0x10) when those
properties are absent, so the delay ends up applied twice: once inside the
PHY and once on the MAC delay line. At 1 Gbps the resulting skew is large
enough to corrupt every transmitted frame while RX stays clean, giving a
link that reports up but carries no usable traffic:

  rk_gmac-dwmac fe1c0000.ethernet eth0: Link is Up - 1Gbps/Full - flow control rx/tx
  rk_gmac-dwmac fe1c0000.ethernet: cannot read property tx_delay and rx_delay, set them respectively to 0x30 and 0x10

On an ODROID-M2 with RTL8211F this manifests as DHCP never completing and
a continuously rising RxCrcErr counter on the link partner (roughly one
corrupted frame per second while rx_packets stays flat), while the same
board running a kernel that leaves the delay line disabled when the
properties are absent negotiates and passes traffic normally. The failure
therefore appears as a regression at a specific kernel version rather than
as a boot-time error.

Use the MAC delay line instead of the PHY-internal delays, with the values
used by the vendor and community trees for this board.

Tested on Hardkernel ODROID-M2 (RK3588S2): DHCP, SSH and sustained
traffic at 1 Gbps over IPv4 and IPv6 with no CRC errors reported by the
peer.

Link: https://github.com/armbian/build/blob/main/patch/kernel/archive/rockchip64-6.18/board-odroidm2-fix-for-ethernet.patch
Link: https://lists.infradead.org/pipermail/linux-arm-kernel/2025-August/1053632.html
Signed-off-by: Huba Nagy <huba@sleepless-in-helsinki.fi>
---
 arch/arm64/boot/dts/rockchip/rk3588s-odroid-m2.dts | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588s-odroid-m2.dts b/arch/arm64/boot/dts/rockchip/rk3588s-odroid-m2.dts
index ea4d86a..d4fc820 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588s-odroid-m2.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588s-odroid-m2.dts
@@ -229,9 +229,9 @@
 };
 
 &gmac1 {
-	clock_in_out = "output";
+	clock_in_out = "input";
 	phy-handle = <&rgmii_phy1>;
-	phy-mode = "rgmii-id";
+	phy-mode = "rgmii";
 	phy-supply = <&vcc_3v3_s0>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&gmac1_miim
@@ -241,6 +241,8 @@
 		     &gmac1_rgmii_bus
 		     &gmac1_clkinout>;
 	status = "okay";
+	tx_delay = <0x3a>;
+	rx_delay = <0x3e>;
 };
 
 &gpu {
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
