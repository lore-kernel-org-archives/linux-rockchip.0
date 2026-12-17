Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE19606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 11:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GLr63iGo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=AeP6pwqJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7Zkk+RIzedIKPQcZzJ4o/LAHsK1TVXyUXMlLTF1+8V8=; b=GLr63iGoSGU53u48vW6/HAwNel
	9/YDKnQAj+z5zx/lbM7czPF76AX1TO9S8rQH+H5KIbqyrvxid6jea+97f1vhk3AMO6I2MAmP5zMLB
	tG+dxLUR18dHmhruyfsDNM3EPkUJDe9z9URhbZK1IK5jpjahwFu+jmjNfUw/m+JBSZ2zCMqBfneXO
	Sppt/xzkmABMtxcvVwKo+OMXL7MU6hRX9HT/UoWd1pbFXSwj8wBaDierG2x41jXgB+hF6prGGytKj
	TuYpoK+dVOvKE5ZV9ETsOQYvH1R6Oqev1vk6VwYMamhyLY+WCygQCgXHF9OPQAEynNVbLUcnpt3sb
	z6dB9XMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9kZ-0000000GaXT-43oM;
	Thu, 17 Dec 2026 11:34:19 +0000
Received: from mail-m60194.netease.com ([210.79.60.194])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9kV-0000000GaVR-0DXk
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 11:34:18 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 714dca687;
	Thu, 17 Dec 2026 19:34:10 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-pci@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Niklas Cassel <cassel@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH v2] PCI: dw-rockchip: Configure RC port BDF from root bus number
Date: Thu, 17 Dec 2026 19:34:02 +0800
Message-Id: <20261217113402.2759678-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa283c7fa8803a4kunm7efdcff8bafdc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTBgaVk5KGEtPTh9IGkwYGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=AeP6pwqJTzl+//ekWhHpUhxy4o6EdhovGQdXzMg7Dyn2dQAXSGXEI9+5Tn6oO5YA0beIjtMAhFtS8yDB+dshMotvJS0qyPjYK82JtZJlzZ3mjvnGS5VJcqpf/vJSXdFjGE/KX08SvchxOR2iNqjQR12NMiBNwWrlfU3GzKw0/UU=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=3eZTRlPvF1lY16hFDWgU6JxrWwYhubBRDSK+Hnf49VY=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033416_445880_1B8F5E0D 
X-CRM114-Status: GOOD (  11.11  )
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

According to the Synopsys DWC PCIe databook, section 3.1.1 "Bus and
Device Number":

  For Downstream Ports, you must configure the bus and device number
  using the app_bus_num and app_dev_num input signals to set the bus
  and device number respectively, in the Requester ID.  The
  PL_APP_BUS_DEV_NUM_STATUS register reflects the value of the bus and
  device number configured by your application.

The RC port's Requester ID comes from PCIE_CLIENT_PORT_BDF (app_bus_dev
and app_dev_num), which resets to bus 0 and device 0.  If the root bus
is assigned a non-zero bus number, the port's Requester ID no longer
matches the BDF of the root bus.

Program PCIE_CLIENT_PORT_BDF with the root bus number taken from the
DT bus-range resource before starting the link; the device number
stays at its reset value 0.  The register's upper 16 bits are per-bit
write enables, handled by FIELD_PREP_WM16().

Fixes: 0e898eb8df4e ("PCI: rockchip-dwc: Add Rockchip RK356X host controller driver")
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

Changes in v2:
- Only pass bus number as we hardcode the dev number.
- Add fixes tag (Sashiko)

 drivers/pci/controller/dwc/pcie-dw-rockchip.c | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
index a5364c51a526..06530824945c 100644
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@ -81,6 +81,10 @@
 #define PCIE_CLIENT_MSG_GEN		0x34
 #define  PME_TURN_OFF			FIELD_PREP_WM16(BIT(4), 1)
 
+/* Port Requester ID (BDF) Register */
+#define PCIE_CLIENT_PORT_BDF		0x280
+#define  PCIE_CLIENT_BDF_BUS_MASK	GENMASK(15, 8)
+
 /* RASDES TBA information */
 #define PCIE_CLIENT_CDM_RASDES_TBA_INFO_CMN	0x154
 #define  PCIE_CLIENT_CDM_RASDES_TBA_L1_1	BIT(4)
@@ -149,6 +153,13 @@ static void rockchip_pcie_writel_apb(struct rockchip_pcie *rockchip, u32 val,
 	writel_relaxed(val, rockchip->apb_base + reg);
 }
 
+static void rockchip_pcie_set_port_bdf(struct rockchip_pcie *rockchip, u8 bus)
+{
+	rockchip_pcie_writel_apb(rockchip,
+				 FIELD_PREP_WM16(PCIE_CLIENT_BDF_BUS_MASK, bus),
+				 PCIE_CLIENT_PORT_BDF);
+}
+
 static void rockchip_pcie_intx_handler(struct irq_desc *desc)
 {
 	struct irq_chip *chip = irq_desc_get_chip(desc);
@@ -445,9 +456,19 @@ static void rockchip_pcie_stop_link(struct dw_pcie *pci)
 static int rockchip_pcie_host_init(struct dw_pcie_rp *pp)
 {
 	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
+	struct rockchip_pcie *rockchip = to_rockchip_pcie(pci);
+	struct resource_entry *bus;
+	u8 bus_num = 0;
 
 	pci->dbi_base2 = pci->dbi_base + PCIE_TYPE0_HDR_DBI2_OFFSET;
 
+	/* Configure the RC port Requester ID from the root bus number */
+	bus = resource_list_first_type(&pp->bridge->windows, IORESOURCE_BUS);
+	if (bus)
+		bus_num = (u8)bus->res->start;
+
+	rockchip_pcie_set_port_bdf(rockchip, bus_num);
+
 	rockchip_pcie_configure_l1ss(pci);
 	rockchip_pcie_enable_l0s(pci);
 	pp->bridge->reset_root_port = rockchip_pcie_rc_reset_root_port;
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
