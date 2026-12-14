Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F2C606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 02:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ELO63yms;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=AMr5lwte
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EadphCO4rS3drlk9dBEG/UtCDvQ4jANSNn7aAQWS6tA=; b=ELO63ymsofonAjVjp4sMIKEay7
	Qj0dMNd2Mfml3qr/vlOtNnPb6JsJQhlRyYHUpWgzXjo2G4bpMGaMGDAClRMzRVyjYHUJ/Qadlms4K
	VmFw5T01iSf/P3Omtww39SSFzDzR3OJ020IMtOfs8YzE/eKclKxyogwq/0dMJFzrBZkpvyrMMJCJT
	0WICZqHt1VKpuoq9eaeufXSpIh4c7N5Lv7AyTJG5ehIISa2qgwGYUWlNNhdyodtctlk6dIYiM7dT7
	i9Fq4nDhbu4O3SNYEPr313ZHF3L+pseF8sBX+LMwsr1h22sf7UZCWwOar/FSxqC3agql5NQSerz92
	gur9qf3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwBF-000000064G9-3B1J;
	Mon, 14 Dec 2026 02:52:49 +0000
Received: from mail-m60109.netease.com ([210.79.60.109])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwBC-000000064FB-2Dxn
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 02:52:48 +0000
Received: from host-dc.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70c6643a7;
	Mon, 14 Dec 2026 10:52:37 +0800 (GMT+08:00)
From: Ja Mozart <zhangtao.ma@rock-chips.com>
To: Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	linux-rockchip@lists.infradead.org,
	Ja Mozart <zhangtao.ma@rock-chips.com>
Subject: [PATCH] PCI: dwc: Fix uninitialized pre_pos in dw_pcie_remove_ext_capability()
Date: Mon, 14 Dec 2026 10:52:12 +0800
Message-Id: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa27277650f09d9kunmbf1f57471255027
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ0xCVhofTk1LHh8eGUMeSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZS1VLVUtVS1
	kG
DKIM-Signature: a=rsa-sha256;
	b=AMr5lwtezBMiRC4r+fBjBSsETtwRserX79fLu9FIQk9cfwivstZkE/AZsXcucakjuow+WBBgRLkawBJa1SmON2AJ52rDzK+09rqYGDKRn3FVwTVIoNbvDVtgexPKzGDKlITh6FlFtD3PJ0c8Iw2TSszNcF1w2/ndDU8EkWCNAyE=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=Dro+dlVcSgyKyLTFZdVf0N7Y1PtiCr4wMOnLbYfTu+Y=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_185246_786198_ABE63436 
X-CRM114-Status: UNSURE (   7.14  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI_FIND_NEXT_EXT_CAP() stores the preceding capability position through a
u16 pointer:

	*(u16 *)prev_ptr = __prev_pos;

but dw_pcie_remove_ext_capability() declares pre_pos as int.  Only the low
16 bits get initialized, the upper 16 bits keep whatever was on the stack,
and that garbage is later used as a DBI register offset:

	pre_header = dw_pcie_readl_dbi(pci, pre_pos);

which can read from an unmapped address and crash:

  Unable to handle kernel paging request at virtual address ffff80009bd10148
  ...
  dw_pcie_read
  dw_pcie_remove_ext_capability
  rockchip_pcie_ep_init
  dw_pcie_ep_init_registers

Declare pre_pos (and cap_pos) as u16 so the whole variable is initialized
by the macro, as already done in dw_pcie_remove_capability() for the
standard capability path.

Fixes: 0183562f1e82 ("PCI: dwc: Add new APIs to remove standard and extended Capability")
Signed-off-by: Ja Mozart <zhangtao.ma@rock-chips.com>
---
 drivers/pci/controller/dwc/pcie-designware.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index 44f8125b9251..6099e29cadc0 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -265,7 +265,8 @@ EXPORT_SYMBOL_GPL(dw_pcie_remove_capability);
 
 void dw_pcie_remove_ext_capability(struct dw_pcie *pci, u8 cap)
 {
-	int cap_pos, next_pos, pre_pos;
+	u16 cap_pos, pre_pos;
+	int next_pos;
 	u32 pre_header, header;
 
 	cap_pos = PCI_FIND_NEXT_EXT_CAP(dw_pcie_read_cfg, 0, cap, &pre_pos, pci);
-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
