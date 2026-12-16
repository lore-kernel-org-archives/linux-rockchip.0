Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EE5606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XAWWOBtK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqfGd0UM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pWBUx3RG0gyHptHzMXa5/DLRPCOyuKaAcLHYMD8dCkM=; b=XAWWOBtK1asPoqRQiCXjKgTawD
	qDBtJtg/KZBKBl7ScUJfRp8YGRkkrSAV5pGVj05f480gr+5CZhfseqMMUluXmDbZfNfT9+cNdS1tS
	bruN1dZFE8AvLlBf3UfnrR7ifNreIT9Jsu+tjNVf6ec1u0PkLvDaMf1tmNq7Ye0VsSZg3jm6bg1oo
	SgEx05Xml9hN8ddXRXdVZD/iMgLkgOnXQ1c+ekbf5ZqFsWbjcpCyVkgqvA5brINzaPN4V3JBrYr2/
	ebH6SeplPLVDHiKTy5iagC20AoYTXuFj0xNHkWDAucPQy0S0pHd0ISiDSnbRq+FP1g9W8yinJdNxT
	c4QSO0xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdliv-0000000DEkV-0zkc;
	Wed, 16 Dec 2026 09:55:01 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhq-0000000DDUw-1RNO
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:59 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14173565e9.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414833; x=1798019633; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
        b=gqfGd0UMQfjPxjDLRqxfxQFh35IIGmMB+9hj+c9nReG9RYHaXMJEN01+jiFUH/WlNj
         Uyda65xP6ik8XEdkF1i1jcu7zjxiUWrD9cbTg5EZAzqAmGMSSUpSjUGS6feDKLJxmLrU
         uRqrtrt9zGbirR6emQfyal8BPrf31VHGnsCIIL59nCAtsNF2ytKCzm4Twngoua9z4wLo
         XWlg45lDcPmerkcuBzZ17xZn7tkKS5vp6+JlNK8QrZtTpeGk2xnasoXtt3Pd2YjP5BHd
         WGHEybNJA0lMvBfrj7pEmSZDwjsrSu7bbXIJlHOeaPEnj8BaB0zktS+MgMcQO1cbKDwp
         PwrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414833; x=1798019633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
        b=m5aQTL5VMbB4UKnqMLRozm3UKiOix2KoXMJCCT4VYbo/CztN7pyETiukjDBmQaBQ34
         J3mPLqT7xihytZTUV4Hiq0Rvs27T9INStdSCFoH/cdnt8H6SUnDjrjoP0tsCMe8pW5Gt
         tZmhgDSf70C/MBX9WOjW8NQ0EL6nWFkCPctBhsxlH1Bo8Gj2j4toce3OysSduEyFV3xC
         AaZ1MI+BkxJm3EqSEgAmPk8Y2SpCUtG5mqDJlAklX4RN/g7kLJ+AcYyUZFtOZZ9mp7ni
         0ERfcltDWdW3Pllxby8UePVWoruC61cdSRl/D04pcL/f+fS8wb7bQP87IORhtKv8/70Q
         Wg9Q==
X-Forwarded-Encrypted: i=1; AL+hErHZAJ4E4yry+Cmj0PBzbvdNBC1xA2Fya+OnOyNvq2amHwG3W/14fsS43cpSFMc2wq/Qeg4Uv0fl1p1BaKoQtg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFmRYAl4JggnOKDHghfYHajtWVCnk8UdrhhGzeSDkLFdp6bOl/M
	BYUuQPe9+M9SLXu2rnU1jaJLq3AJ3VuKWn4oiZNnFq5mc1SNPqbMVwzz
X-Gm-Gg: AZFdTZfERuFmwq2ilYMZ7lYjQKjfDvSX0SiYOTxn/1UarJrlqBNZ1DgHEk0qRjHjLHW
	T0RjfF4Yzb+PecONN9PqRJ8ICYldIVz1Tivg/YOTauNfs4MfRLKJC0qatGpjYW4IKpQoyV5nIoa
	6s6TEINtjo7d3J2esghwuFlT5AA9tgIIMN11+9h0vVMCmPicvXnlxW2036EhyA8mPtQlktVnubF
	DFJCg/jB1KWGyGnYWTAufnZ9OzCNDZdjr9GI3LO865mQZlJxlfhvz79i1bykruyzIzuLQKb4b0T
	WX+h+LYdYeiI6B28Y7osIZa7DIMuoP3WQ4VDyke3KK0t0BypzHdwNbs08oB9EfG3LW0fOpDow+j
	agMDILvM7rFiI63AzCrE7qXOtTSTtA4llZAQwGYAS1afVHebP6Ck+9Lh61g6SFPuC92esIy58v1
	ksMbolpoTFjBoiwssfu8h2Iwf7S4cJoQE9GfBR/lwAm7ho7ImYFRFu2VRsZE7oh1fXk2wkqIbJs
	QzjDbL4ppbk5v7cgB7iCpAZy774eaNnrCby7222603tCv7ss1F/9GUTEdEJbqQdxs4xMyNz7vrN
	E1ZEr43vsWpmnHDdMGuRZhprlVvH7AV65JcielKYBBboDpEeI9XdoO4FV5HrSyA+wNH6Fz0FWI3
	MaVrdQTkoHwTyrsoO+Quu
X-Received: by 2002:a05:600d:8402:b0:4bd:9417:dc50 with SMTP id 5b1f17b1804b1-4bd9417dd9amr19977255e9.15.1797414832655;
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Wed, 16 Dec 2026 10:53:43 +0100
Message-Id: <20261216095343.2504526-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015356_278643_B6F41045 
X-CRM114-Status: GOOD (  18.65  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
allocation and the DMA mask need constraining.

Select the ops through the match table instead of overriding them in
probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs to the RK3568 ops as well. List
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
v2 ops) ahead of "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
a 32-bit DMA mask); of_match_device() picks the first table entry
matching any compatible, so each SoC gets the right ops. Matching on
the IOMMU node's own compatible also covers RK3566 boards, which share
the rk356x device tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..020efe642 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1214,6 +1214,9 @@ static const struct iommu_ops rk_iommu_ops = {
 	}
 };
 
+static struct rk_iommu_ops iommu_data_ops_v2;
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
+
 static int rk_iommu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1233,6 +1236,7 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,13 +1374,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
+ * mask is kept at 32 bits for the same reason.  The PTEs themselves can
+ * still carry a 40-bit PA (see rk_mk_pte_v2).
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(32),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
 	},
-	{	.compatible = "rockchip,rk3568-iommu",
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible, and of_match_device() picks the first table entry
+	 * matching any compatible, so list them explicitly to keep them on
+	 * the plain v2 ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3568-iommu",
+		.data = &iommu_data_ops_v2_rk3568,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
