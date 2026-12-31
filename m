Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755E9606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 02:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aXD5CAOt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=YKS4Bo6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9AqdUDfkX4BKmdeEPv376CKxDTNptO+ApLgqapwdXtI=; b=aXD5CAOtPysfY//Qgwsfzr1jzG
	t1PUWz5vkuvg7WUOaOzbB7RVLJrSt6LqdofSZSMz+e9QxpILS0T2DqKw7ibA2+BPhy6gOee6lHT2O
	/ONd70zuSHyWcQPOKAQqIM4IZlK2jhScEDOn0fmiWDXhM/G5o312bnfhbESB1jxAjKj5Kv1XHqn46
	x/QrMHN6gQqAstCR2IhAVmqlKDNC0wf3KN8ha4sJcdgtYw+xRYTKkai3YmKbP4AR/SK1EDOUOtuO/
	w64MM08yra4TqV6hPCOK7OYzwvFOXZqMDp0DQ4vRQQ9ImoCUNw3tFpkFSXdoAc9i6BIY/si4+g6nn
	oczPj+mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5uL-00000006mzc-3tNK;
	Thu, 31 Dec 2026 02:28:49 +0000
Received: from mail-m10216.netease.com ([154.81.10.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5uI-00000006myk-175m
	for linux-rockchip@lists.infradead.org;
	Thu, 31 Dec 2026 02:28:48 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72cdd881e;
	Thu, 31 Dec 2026 10:28:34 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	linux-pci@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [RFC PATCH] PCI: dwc: Support relocating Port Logic registers
Date: Thu, 31 Dec 2026 10:28:25 +0800
Message-Id: <20261231022825.3167024-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa2c9ed7cc903a4kunmbba076921286fc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTk1CVhkYH0pNQ0pCGU5JQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSE
	tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=YKS4Bo6R6kC6XNEO5yh426PluhrV4CtckZPAVUj7ZHi5kAnCtVExgfit8JzlwtpB9WhFiQ4Z6Pe3tfjRTBly1dnPxkVezpdU3cq0hrITXKw24J6Iyf9ahQKk2bgnSlzeERo1NWKcRZIRYPujrWq+VijEVxDPF5FR95YYWFt3E2k=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=wp5lKpDYGE0LU4qO+b7zrBNDO++vV5iZjQ1nWcjR/ks=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_182846_900985_C69B94A8 
X-CRM114-Status: GOOD (  12.77  )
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

The DWC core maps its Synopsys-specific Port Logic registers inside the
first 4KB of the DBI register window at offsets 0x700-0xD00.  For the
Root Port's own configuration space, the DWC core maps the 4KB
configuration offsets directly onto the same first 4KB of the DBI
register window: dw_pcie_own_conf_map_bus() and the root-bus path in
dw_pcie_ecam_conf_map_bus() return dbi_base + where.  Consequently, Root
Port configuration accesses at offsets 0x700-0xD00 alias the Port Logic
registers, exposing Synopsys-specific registers as configuration space
instead of standard PCIe capabilities.

This violates the Arm Base System Architecture (BSA) specification
DEN0094E_BSA_1.2, Section E.1 "Configuration space", rule RPCI_IN_20:
offsets 0x000-0xFFF are the PCIe configuration space and any
vendor-specific data there must be exposed through a Vendor Specific
Capability, Vendor Specific Extended Capability (VSEC), or Designated
Vendor Specific Extended Capability (DVSEC).  The Synopsys DWC PCIe DM
Controller Databook, Version 6.50a, Section 3.6.1 "Register
Configuration Space Overview" (pages 180-181) therefore recommends
setting DISABLE_CFG_MAP_PL_REG=1 for SBSA compliance, which moves the
Port Logic registers outside the configuration space to a different DBI
address range and makes them inaccessible through CFG requests.

Controllers configured this way (for example RK3668) place the Port
Logic block at a new DBI offset such as 0x400000 while keeping the
internal PL register layout.  The generic DWC core still addresses PL
registers using the legacy offsets (0x710, 0x80C, 0x890, 0x8A8, 0x8BC,
etc.), so those accesses would miss the relocated block.

Add an optional pl_offset to struct dw_pcie.  When it is zero, keep the
existing DBI address translation untouched.  When a glue driver sets it
to the new Port Logic base offset, dw_pcie_read_dbi()/write_dbi()
translate only the legacy PL range [0x700, 0x1000) to
pl_offset + (reg - 0x700).

This centralizes the PL redirection in the DWC core instead of requiring
glue drivers to provide custom read_dbi/write_dbi callbacks, and all
existing platforms continue to use the legacy layout because pl_offset
defaults to zero.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---
This is likely RFC material, as the new SoC that uses it is still pre-silicon.
That said, I'd like to post this patch publicly to get broader review and confirm
whether this is the right way to handle it.

 drivers/pci/controller/dwc/pcie-designware.c | 8 ++++++++
 drivers/pci/controller/dwc/pcie-designware.h | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index 406ee339ad28..ff59a281af72 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -392,6 +392,10 @@ u32 dw_pcie_read_dbi(struct dw_pcie *pci, u32 reg, size_t size)
 	int ret;
 	u32 val;
 
+	if (pci->pl_offset &&
+	    reg >= DW_PCIE_PL_LEGACY_BASE && reg < DW_PCIE_PL_LEGACY_END)
+		reg = pci->pl_offset + reg - DW_PCIE_PL_LEGACY_BASE;
+
 	if (pci->ops && pci->ops->read_dbi)
 		return pci->ops->read_dbi(pci, pci->dbi_base, reg, size);
 
@@ -407,6 +411,10 @@ void dw_pcie_write_dbi(struct dw_pcie *pci, u32 reg, size_t size, u32 val)
 {
 	int ret;
 
+	if (pci->pl_offset &&
+	    reg >= DW_PCIE_PL_LEGACY_BASE && reg < DW_PCIE_PL_LEGACY_END)
+		reg = pci->pl_offset + reg - DW_PCIE_PL_LEGACY_BASE;
+
 	if (pci->ops && pci->ops->write_dbi) {
 		pci->ops->write_dbi(pci, pci->dbi_base, reg, size, val);
 		return;
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index f5ed1c16256e..0bc819cd85ec 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -40,6 +40,9 @@
 #define DW_PCIE_VER_540A		0x3534302a
 #define DW_PCIE_VER_562A		0x3536322a
 
+#define DW_PCIE_PL_LEGACY_BASE		0x700
+#define DW_PCIE_PL_LEGACY_END		0x1000
+
 #define __dw_pcie_ver_cmp(_pci, _ver, _op) \
 	((_pci)->version _op DW_PCIE_VER_ ## _ver)
 
@@ -552,6 +555,7 @@ struct dw_pcie {
 	void __iomem		*dbi_base;
 	resource_size_t		dbi_phys_addr;
 	void __iomem		*dbi_base2;
+	u32			pl_offset;
 	void __iomem		*atu_base;
 	void __iomem		*elbi_base;
 	resource_size_t		atu_phys_addr;
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
