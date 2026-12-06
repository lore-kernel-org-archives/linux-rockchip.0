Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30C2606A321
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 22:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LOKwIGcM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCTbOfC5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=13B4zMtMAI+aSGPApMCtaHRGKf6eS+lLCrwhxLrzWAI=; b=LOKwIGcMmBFfuy70FAXlftc3AD
	hci8FUHwpbMweULtLun/6Jh+dosdSfK4k9b9lwQ2Z4pBRTodtJ2SpMEo5/PboCYu8GDhfe1Vrz3bS
	jLQU8Yme7QIy/Ap1xfHSe3An3RvCuLsRlD566zfTaA36omgbMnzKqxgBGsahbgNcTA2rt3FNxprCN
	9KvW6q8J3mmqY8PWixtCB7z3qR/wYcvjqjbEiORKE3vYTCdWhRATuDln5OdHIillRy/Sah9a98zE2
	CQuvGj0KKeexJAVMxz0FjUPhAF2gvn8sC1CyuT5Xzq2A3G6HGKfyG5a8EDH46+JzDyiKbR9gKTyQO
	sNOlvWUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKhj-000000049xa-2Pdu;
	Sun, 06 Dec 2026 22:27:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKhb-000000049vJ-0p9A
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 22:27:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EEC4740BC4;
	Sun,  6 Dec 2026 22:27:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D17171F0093B;
	Sun,  6 Dec 2026 22:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596046;
	bh=aDlutYcgSg5xqcmz3SkdRQPEEeH2hJfkDgU15+uO9To=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CCTbOfC5kojPzoSSAFZgAPXM8qJgvJPuY2HB+PMm3JMtUH8qmsaGM97YxSvNjWhCe
	 +6KxmIWN9yEHvo4cNYjjYDe/1hyK0wedAWoXPcUCBJOjFrCV57x/pSBVqpTRtjArSF
	 BfrJ1ZPW6Ye4eFCa8l9rTE50QQP1z/sn/95vft+HvAj3jp0V+jaJVHRStfikQuA5ud
	 v5udcI+WRRfdaCmdnqaAe6+b945H2yZSPa64nlyWC30fSZn8sEsff+rvEiW6gVuUNE
	 eRyVkCqgcZB74hmBhyr+Zfq+nHC5y9mWvRU1Bj2RNk3+Nm+2M0jnhgqhQH1cePWB1i
	 D07Noe0qjbUvw==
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
Subject: [PATCH 2/5] schemas: pci-bus-common: Add 'refclk-mode' property
Date: Sun,  6 Dec 2026 23:26:09 +0100
Message-ID: <20261206222606.2922399-9-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206222606.2922399-7-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4367; i=cassel@kernel.org; h=from:subject; bh=FOg311tjX9AOb4twYx49BMTvLKHOAezNYhb0iwU8ie8=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJFH/yfLT45VE/2eN3EF08/WpxTWPzuvJ9ohK7TxylsT qd/N6t97yhlYRDjYpAVU2Tx/eGyv7jbfcpxxTs2MHNYmUCGMHBxCsBEXNcxMvyM5Iw2mq9roTv5 8nWtLVJ/7utvb2RM0M/vlPS6Gqy/7iYjw5zqw+9M2/k0mA6+WBFbyKi6/rnNW++nMs7fhW+Eea7 7wAcA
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
The architecture has to be known before Link training, e.g. both ends of
the Link have to schedule SKP Ordered Sets much more frequently in SRIS
mode, and some PHYs need a different receiver configuration for separate
REFCLKs.

The architecture depends on how the REFCLK of each end of the Link is
provided, which is not discoverable, and which cannot be derived
reliably from the clocks described in DT:
- Deriving it would require an absent clock to have a meaning, e.g. "the
  Root Port does not supply a REFCLK" or "the endpoint uses the REFCLK
  supplied by the host". In almost all existing DTs, an absent REFCLK
  only means that it is not described, so such a rule would change how
  existing DTs are interpreted.
- A Root Port which supplies a REFCLK to a slot has the same clocks,
  regardless of whether the device in the slot uses that REFCLK, or a
  REFCLK of its own, e.g. an FPGA card set to use its local oscillator.
  Describing the latter would require describing the REFCLK of a plug-in
  card, or of another board, in the DT of the host.
- Both ends have to operate in SRIS mode if either REFCLK uses SSC, but
  the SSC configuration of the REFCLK of the other end is not known.
  Always using SRIS for separate REFCLKs is not an option either, since
  SRIS is not free, e.g. DWC based controllers do not support L0s in
  SRIS mode.

Add a 'refclk-mode' property, which describes the REFCLK architecture of
the Link. Who supplies the REFCLK, and its SSC configuration, are still
described using the clock binding, so the property only describes what
the clock binding cannot.

Today, this is either hardcoded in drivers, or configured using vendor
specific properties, e.g. "nvidia,enable-ext-refclk", "nvidia,enable-srns"
and "rockchip,rx-common-refclk-mode".

The same property is added to the PCI endpoint controller binding in
Linux, so that both ends of a Link are described the same way.

Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 dtschema/schemas/pci/pci-bus-common.yaml | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/dtschema/schemas/pci/pci-bus-common.yaml b/dtschema/schemas/pci/pci-bus-common.yaml
index bfac42a..5480c1d 100644
--- a/dtschema/schemas/pci/pci-bus-common.yaml
+++ b/dtschema/schemas/pci/pci-bus-common.yaml
@@ -160,6 +160,36 @@ properties:
       not to advertise ASPM L1 Sub-States support if there is no CLKREQ signal.
     type: boolean
 
+  refclk-mode:
+    description: |
+      The reference clock (REFCLK) architecture of the Link, as defined by
+      the PCIe Base Specification. It depends on how the REFCLK of each end
+      of the Link is provided, which is not discoverable, but has to be known
+      before Link training, e.g. to configure SRIS mode, or the receiver of
+      the PHY.
+
+        common: Common Refclk. Both ends of the Link use the same REFCLK.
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
+      SSC is optional. If a REFCLK provided by the platform uses SSC, and the
+      SSC is configurable, the SSC configuration can be described by the
+      assigned-clock-sscs property of that clock. Note that both ends of the
+      Link have to operate in SRIS mode if either REFCLK uses SSC, so the
+      architecture cannot be derived from the local SSC configuration alone.
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [ common, srns, sris ]
+
   aspm-no-l0s:
     description: Disables ASPM L0s capability
     type: boolean
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
