Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CE9606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 22:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0WaVty8E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADIoVHSk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lwo1IAhYa50ryRSaAHi+0DT7/Dcrw3qLThNGYu96/Pw=; b=0WaVty8E5HFTl37+1RVW4MPYSo
	4dKLGoHs98Z14U7qGEOLcQ9QyR6skqE0j/jsD9O+EhN0YNdV7zg5u+7yyhOxk7MJFwby58UIt7ITI
	pTEMEbt7Unb6YnBHkOmxYKSVbuXuIfE4z/R0IXCg9e4cKRBR3HsUNMcl8p2Rar/cGy6kmvMgtMroc
	4WucDFmehi1HkZQaLofxAbPap2fknfghyY9vwSnMtZjQ2vlVkQfyC8DbKr/GLeXe6xNTCan9XOwO0
	S7PLBAdQ3Ac4irajjCPY/bNdw4Ki3f0j4i9WASKttXEPIoLE/I+jOoB7tWJ2Ixf70kfgzFrvhWx/i
	LL7Vdzlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKhj-000000049xh-2jvh;
	Sun, 06 Dec 2026 22:27:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKhf-000000049vj-2coe
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 22:27:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8EBEF60D44;
	Sun,  6 Dec 2026 22:27:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 478231F00A07;
	Sun,  6 Dec 2026 22:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596050;
	bh=Fn7PT+Q709wRux7N2etLR0WZmMyRRen4vM+dc2GIHIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ADIoVHSkRrOi7xoXEaR5J79Uj22y6xTfRv7dmZx6H03SQlwjOb+RS9leh1GJVHhb2
	 UHnNAC2nFzVVyQNjmEeIFuacKWm+c8LzAYxMKozMBLBNoNjAOpghvA7hxEqMo6uq37
	 2Id04aNR/3IcffIDs0HfP7NqUinm2Reo0+ewkk720vapjCI7pI45D9fvZZnQVrBmGx
	 PDsfn35H2dq/G02+AzjL7agQZw5XOCso1WHJNQWQiAa3kFXsrUrXGPBJHubqhlG4wu
	 WP6Wy4/I3piRJI0CheQu/wK97K5CcU+cht0NCMQP8B10dfPe5phkc1KL3ZxwsKJ3RF
	 bvNeW5O4PSYLQ==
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
Subject: [PATCH 3/5] dt-bindings: PCI: pci-ep: Add refclk-mode property
Date: Sun,  6 Dec 2026 23:26:10 +0100
Message-ID: <20261206222606.2922399-10-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206222606.2922399-7-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3849; i=cassel@kernel.org; h=from:subject; bh=khPi7D06vpw9VlhFgXU4mpAKuO6cWgUVB5vg/dwKLQI=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJFH/z39/7LaL7WyW+fGbvB1wnd8V/WXC5KnibrWbvOq 9No1TvxjlIWBjEuBlkxRRbfHy77i7vdpxxXvGMDM4eVCWQIAxenAEyEz4zhnza//M9y6bn2T/3l /D/P3m3JESuxY/m6lVvPRbu23Dt3dz8jw6Vo7d4VN3JVxFPTyg8vu7ZsukyY6waJ/H+aDebPxGc e4wAA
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

The PCIe Base Specification defines a Common Refclk architecture, where
both ends of a Link use the same reference clock (REFCLK), and separate
REFCLK architectures with No SSC (SRNS) or with Independent SSC (SRIS).
The architecture has to be known before Link training, e.g. to configure
SRIS mode.

For an endpoint, the architecture depends on the board design: whether
the board can use the REFCLK that the host supplies through the
connector, or uses a REFCLK of its own, and whether spread spectrum
clocking (SSC) is used. This is not discoverable, and cannot be derived
reliably from the clocks of the endpoint:
- In existing DTs, an absent local REFCLK only means that it is not
  described, so it cannot be taken to mean that the endpoint uses the
  REFCLK supplied by the host.
- An endpoint with a separate REFCLK without SSC still has to operate in
  SRIS mode if the REFCLK of the host uses SSC.

Add a 'refclk-mode' property, with the same name and values as the
property for the Downstream Port side in the dt-schema pci-bus-common
schema, so that both ends of a Link are described the same way. A REFCLK
local to the endpoint, and its SSC configuration, are described using
the clock binding.

Some endpoint controller bindings already have vendor specific
properties for this, e.g. "nvidia,enable-ext-refclk" (Common Refclk) and
"nvidia,enable-srns" (SRNS).

Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 .../devicetree/bindings/pci/pci-ep.yaml       | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/pci-ep.yaml b/Documentation/devicetree/bindings/pci/pci-ep.yaml
index baeb583e0bcd..f51b39b5f053 100644
--- a/Documentation/devicetree/bindings/pci/pci-ep.yaml
+++ b/Documentation/devicetree/bindings/pci/pci-ep.yaml
@@ -110,6 +110,39 @@ properties:
     default: 1
     maximum: 16
 
+  refclk-mode:
+    description: |
+      The reference clock (REFCLK) architecture of the Link, as defined by
+      the PCIe Base Specification. It depends on how the REFCLK of each end
+      of the Link is provided, which is not discoverable, but has to be known
+      before Link training, e.g. to configure SRIS mode, or the receiver of
+      the PHY.
+
+        common: Common Refclk. Both ends of the Link use the same REFCLK,
+          typically the REFCLK that the host supplies through the connector.
+        srns: Separate Refclk with No SSC. Each end of the Link uses its own
+          REFCLK, and neither of them uses spread spectrum clocking (SSC).
+        sris: Separate Refclk with Independent SSC. Each end of the Link uses
+          its own REFCLK, and at least one of them uses SSC.
+
+      Both ends of the Link use the same value:
+
+        REFCLKs   SSC                          refclk-mode
+        -------   ---------------------------  -----------
+        common    with or without SSC          common
+        separate  neither REFCLK uses SSC      srns
+        separate  one or both REFCLKs use SSC  sris
+
+      A REFCLK local to the endpoint (e.g. a PLL internal to the SoC, or a
+      clock generator on the board) is described using the clock binding, as
+      defined by the device specific binding. SSC is optional. If that REFCLK
+      uses SSC, and the SSC is configurable, the SSC configuration can be
+      described by the assigned-clock-sscs property. Note that both ends of
+      the Link have to operate in SRIS mode if either REFCLK uses SSC, so the
+      architecture cannot be derived from the local SSC configuration alone.
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [ common, srns, sris ]
+
   linux,pci-domain:
     description:
       If present this property assigns a fixed PCI domain number to a PCI
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
