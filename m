Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168CA606A321
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 22:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tMR4FO8e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJWZIlws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1WooEHx/Ectj1YIWxrGjSCdL8r4B+5h9dbcFa2Ng3ZA=; b=tMR4FO8e4T8xgBkhDjH1w5d7/B
	XhQTTBmgbUiWLjXfb+FCRAxB6HUc0V0N3QkwUCD64zbdABYWi+vbup4jjMLOtoO5E6+I42W3mUwoh
	9tAZgpkwrwuaYgQ5qRy0mfMMjrssgPozG7uBbM/EVfLVGuEzrdPQfg+3G94Xt4uksdoPhZKUfifyq
	uHbeyOf92O2nqN2xw7B+o3RuazFtwo9AWGxQxCORJy1tAwnGlD8XQkErd64JKRaW5y5VEKW9n8AGt
	h/9que51BlXy4O6Yn1U/rSivFDiWvH5y5khUwW5hdDoHcFqKwmLFUeZXGWu59QhNrLYnKYMMXiG6d
	+D7IzNeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKhp-00000004A14-3VDI;
	Sun, 06 Dec 2026 22:27:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKhn-000000049yY-3TNy
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 22:27:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EEAC6146A;
	Sun,  6 Dec 2026 22:27:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25EFE1F00A10;
	Sun,  6 Dec 2026 22:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596057;
	bh=P7S0U1edkvCacofeEnlYgM0huWVlEbehBqmuQ+YIumo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eJWZIlws3TqeLKfXdTf6pJJXONCswGoIptMUpBYOI+Ey18kIk31aCbTDoo+ny2LFD
	 8hKKDMHmR9gtvlcQPzBK9Jd4k8+xeTZlutJqogFIc0hRLhqyXVX1j/f3tJJrzrFpNj
	 vl2sdlVs4A7n+rDtCu8gwTRlyMcGB51NCEQfrPuI8lzyGZfbDjNofSv/9T5GMzO4/n
	 DBzPtYY4/xZ96pCWcd63HE3FJM7pK3LAejUddQYC2sBy7J7oQn2mOY7plOymPR8R2a
	 deMs0uFTmOjezJKFcIxOXw0KF34M7EudzgUBm41Bt/uflpeGkF7dnzbSBwgas4bfD3
	 Jt56mMA4yYp5A==
From: Niklas Cassel <cassel@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Koichiro Den <den@valinux.co.jp>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 5/5] arm64: dts: rockchip: Set refclk-mode in the ROCK 5B PCIe overlays
Date: Sun,  6 Dec 2026 23:26:12 +0100
Message-ID: <20261206222606.2922399-12-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206222606.2922399-7-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1506; i=cassel@kernel.org; h=from:subject; bh=p692mn8fg37wc1L48BGREnugnN0yUkTuJHcp4NC0zKU=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJFH/xXXiqjaDt545zJK89cmndCaZPs+fWmi7bJXf517 mCksORJqY5SFgYxLgZZMUUW3x8u+4u73accV7xjAzOHlQlkCAMXpwBMpGgpI8OCPc6HV/wwaVEI 9tk13Z9tv4AFQ1tEpuL8+Zb+bDyzvC8w/C+eV3B1bom+g2jmj3WdCQnH3vryzLnQKyyQ9VJdTC/ KggEA
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both overlays configure the PCIe3_4L controller for SRNS, but only for
the PHY, using the vendor specific rockchip,rx-common-refclk-mode
property. Also describe the Link with the generic refclk-mode property,
so that e.g. the Slot Clock Configuration bit gets cleared.

Keep rockchip,rx-common-refclk-mode until the PHY driver can derive the
receiver mode from refclk-mode.

Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso   | 1 +
 arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso
index f229cb49da68..8e3df994a40c 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso
+++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso
@@ -20,6 +20,7 @@ &pcie3x4 {
 };
 
 &pcie3x4_ep {
+	refclk-mode = "srns";
 	vpcie3v3-supply = <&vcc3v3_pcie30>;
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso
index 1a0f1af65c43..f2a82a323322 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso
+++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso
@@ -14,3 +14,7 @@
 &pcie30phy {
 	rockchip,rx-common-refclk-mode = <0 0 0 0>;
 };
+
+&pcie3x4 {
+	refclk-mode = "srns";
+};
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
