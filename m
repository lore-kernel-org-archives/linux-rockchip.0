Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67ED4606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 22:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K3sXV3QL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acQGekhg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7TMPAmEJP35AmuxmCiGZEqFmxudQGcrYZrVoaj0uRcE=; b=K3sXV3QLqp0gP/h4z0EGlP0dw3
	rF9pz3Op7S/WtapBTMrOKb0oolGw1HUOpl6DT/reSvyld3DsH1symlbZeyPARod0IITck1oYTdtUD
	eOq7Rfgy55dV2ZQbdlKotANtOdXzxsOr3fVMln6bDQ8URTTdNL1knqyO9mLfsxdadjoXsm//qxaDD
	iOGk2Fdpumovf13wzCGypfIavpyQzbD6zEAgm6QY3kxKp/FafPoTFJVa2TmxtL6pnAS3pqKHAPBlh
	P8q5fMtM4/BS1nC8beIC0Bvzj9kHY9/s6jtg2K/oKGNMpeNXsLIs0caoxmvoTRJQjD0cQQqyJwfwQ
	OCdEJkEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKhi-000000049vV-1yRJ;
	Sun, 06 Dec 2026 22:27:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKhY-000000049uV-0jK5
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 22:27:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8462B40573;
	Sun,  6 Dec 2026 22:27:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66FC81F0092B;
	Sun,  6 Dec 2026 22:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596043;
	bh=WDYwsYrj1qLk2g2rSA1i4QZv038+S6G6amU38e1xO/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=acQGekhgmcGmQ7eK6qqXsSKRFDhUjgHO0DCc8lxNOFhLE/WSdNdPF4NxAo3Fy7jYE
	 4cnBS/MD9RNYQzKv1CwVW2LH2u/NOFCUS2qv3MVqCqA9kw0IPkdpzkjX9mJdyBaOPa
	 ikSG+rGm5njb956Qso9ZAt9Mx3GARoh+TbU63wOrtAk2OnMAhvjD/0Vwm8r/yP0FUZ
	 q5f8+UO9XGiKMUwVLwZ7KU2Gz6SWQhdxxxCfNUD/AE/9wMtSProaNCjqWa4GhEKfHm
	 QmYcZukm3MGtWhdeCo0Wrc6YlkRxYv0QkupopUbrKNyhWN5shaerrq9HP6ZfNOuPEJ
	 kIJl2sMVk3MNg==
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
Subject: [PATCH 1/5] schemas: pci: bridge: Document the REFCLK supplied to the Link
Date: Sun,  6 Dec 2026 23:26:08 +0100
Message-ID: <20261206222606.2922399-8-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206222606.2922399-7-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1576; i=cassel@kernel.org; h=from:subject; bh=Es0Jd7d7FxF0J9o5DXpuqIoYvBcONVn70QCG0fe3Vqs=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJFH/ybbLSPZW+G1FntvMUC2aeqjzz3zT3x/Sm7tvqvh cn282fnd5SyMIhxMciKKbL4/nDZX9ztPuW44h0bmDmsTCBDGLg4BWAiM0MY/uf94OJY62OsuqXU P/b18ie7b2+d/1A6iE284+bR7AT9U6sY/heF3iu/8Kjw6RYtFu0niem794hsu/ig9/X2H9p7uPo OC7EDAA==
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

Several boards describe the reference clock (REFCLK) that the platform
supplies to a slot, or to a device soldered down on the board, using a
clocks property in the Root Port node, e.g. the R-Car Sparrow Hawk,
Salvator-X(S), ULCB-KF and Geist boards. The Linux PCI slot power
control driver enables this clock when powering on the slot.

Document the property in the PCI-PCI bridge schema, since the REFCLK is
supplied to the Link of a Downstream Port, not to the host bridge. The
spread spectrum clocking (SSC) configuration of the REFCLK can then be
described using the standard assigned-clock-sscs property.

Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 dtschema/schemas/pci/pci-pci-bridge.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/dtschema/schemas/pci/pci-pci-bridge.yaml b/dtschema/schemas/pci/pci-pci-bridge.yaml
index 39a53eb..38552a6 100644
--- a/dtschema/schemas/pci/pci-pci-bridge.yaml
+++ b/dtschema/schemas/pci/pci-pci-bridge.yaml
@@ -28,6 +28,15 @@ properties:
     contains:
       const: pciclass,0604
 
+  clocks:
+    description:
+      The reference clock (REFCLK) that the platform supplies to the Link of
+      this Downstream Port, e.g. the REFCLK of a slot or of a connector, or the
+      REFCLK input of a device soldered down on the board. The spread spectrum
+      clocking (SSC) configuration of this clock is described by the
+      assigned-clocks and assigned-clock-sscs properties.
+    maxItems: 1
+
   port:
     $ref: /schemas/graph.yaml#/properties/port
 
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
