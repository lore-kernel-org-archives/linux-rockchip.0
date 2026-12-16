Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE20606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fIxD+Tu5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ybh/rzu3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/G8rJQZhbNEEw4NKF92xV2UsfDCdgZk3/5i/YMK+/yE=; b=fIxD+Tu55+ippsPOX/pGjbb87e
	jDEmBrh3MuE0EWSjDbZ/WvLuLvOF5wHzcAFrGiMc2NCsCVxPCtekqsfjqxjXGhU/5t584lZmPBpgJ
	rXdf/OL4k2ojytg0AiRXWnLl1WBPQrG5c+Oe7FdRdsBfjsAcMrKIyxJShAT+J1bWhgyuGM11+psP+
	AKDXnrML8d+eVMWlHnuahUNUTvF/ZSYWUdmVjB7XwyZkUJmFuAGj9CC4YYvSohPuHwE30OlndOKER
	9orkWwaxoF70GYIDA8uJujmFNUuQvXDmPRjqHVaXT+R146WwE4wD5YTpNf8J6DBNgDe+NBa2XrPKw
	Rk2I17/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7b-0000000Cv12-12yh;
	Wed, 16 Dec 2026 08:12:23 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7B-0000000CtyP-23iO
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:12:00 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso15690095e9.3
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408716; x=1798013516; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
        b=Ybh/rzu3qp3ZEywv0aD/YiKvFwKV3C5du1vIh4X0ZADxDYED96Tt+F3q07/BiLPIRu
         97cq7BaBWOdpqmDgM2LYiWztkVtLX+GrZBoEIEiFZoHgVOa4xn8mRL7MbYcR1zI/bfK5
         uP5USoUbsYbEPTM0Tq+1m6yJdetRc5p91OIxIFTIfp4spqMECpovGoYw2uObCfasmSBI
         RT4nYGJgB+gk7rxjY77g1qlknIXaSaHGoCALow7GuhTBtbQ+qAVxG9y/D7D2bMJP0vOw
         QqHZfRUsKGIBBaZetahQli/P05qjLywR6KYKZYhaD0TMAqn5chmWjJB12QNq1Qi2ktyH
         kN8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408716; x=1798013516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
        b=SmcNoFjltv0OZrUcMskjV+sjnDhLCS8qMOk0Su/kje8Ez/8WdsjFygpG+z9TYM1MOo
         CTMBfS7MhgFoUUU2HBzo2GfpXQHk9+P/LZ/QIUjkNkj3ZWoxO9eeRx+y3m5zvn3AuW9q
         yEZ5AKDviVxpxWvd9QQ91x0FlB/OQHObxjLNr2n+XelC/NoAWIUGVP6/Dx0uE/OPMfRY
         B1mmK0AIqCgqYhdmsllYVvghx9td1qIoxgMO+jmJJbX0mShgDDhF1++xyf8h+fslFodZ
         uxardsWwUyxjpqdgj7+f6Z0zoLciljrbomBleZ3RU5hgLzmAJcNwlkq2ejgRDv366SW5
         of3Q==
X-Forwarded-Encrypted: i=1; AL+hErGtj9QCUdCL/KSb8kv2ooGIPYM5qoSZLl8m8ntQmGDKj438YvC/XlKKip3HLWibVJhMM0JN9W0koIZaaCK8Kw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGr5ij8P+dUTeaRUYjKp0DpJBHwVzlWY45Zc4S3u8EmrC3yKXxS
	SVQDJseUDpfgbOfg1ijlIrrkLiM0gMoc4IbDXVM56GSylljNk1drhzW6
X-Gm-Gg: AZFdTZcaLWl/zHwyivynZzOgbeBvLn89R2XtXTMFDz12X4oxkiVerDbo25MOD602vwg
	fK7Tg+vx3EF/4tfVZ+deLVS7M7E6/36RzIUJAaqdDSTlklB4hIfMaGGlniuVgj4Sd456BRyQ5cY
	BmGSQeqS0aP/WQtSbppskNixyLTSNQVdvdJQHsS2injfmZh6WhQHNCVfjEv1x425sIUTXoTkAqF
	Bo3VPzZf1njLldRbMJI1Cr7uTwYMvo9t2smejqwqJ9LJsm6MV84K3tYRCo5nuagoXDJDbnFCb1Q
	/VxfQJAM500Y96DidfrVQ8++JMx0fSlNqRGtSQ36fNiRmUsuQ4w52w76B6JaNlWCzUChUotF4oJ
	gRbND7lWlplGhVytzqcu01TeZx3O2+5sO0jC+ZR5ic9cQrDQzYoyvKDqXdBFmIk6tFmwAEwFrhV
	gfyb2LUoD+JijDtXBAUTYzlOaUJJb9uv1wq9ErfL0/YV6X2sQ0Gvb5v4/FP3bc41HFGwsBnAMpR
	TBoCtdnRAHm4JxU4+5n5YBxsEE3324tUR+u4jLxRzWjwJ+XFIpfoCgxh5mNOzJM0UnTzDmHP4Qi
	INGsgXss1wgR/l9sbEJE+e0zsf3xCiwyfQEDczCBM62IHvBlDO1c/AuwuxgsQyKVufQT8fpxShp
	o8VFiITA9GvPYwxbWyvr/
X-Received: by 2002:a05:600c:8b08:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd92d1b9b3mr34950115e9.18.1797408715845;
        Wed, 16 Dec 2026 00:11:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:55 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Wed, 16 Dec 2026 09:11:43 +0100
Message-Id: <20261216081143.2332759-15-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001157_566772_24A4A91F 
X-CRM114-Status: GOOD (  15.71  )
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

From: Midgy BALON <midgy971@gmail.com>

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The DTE address field is 32-bit but the PTEs can still carry a 40-bit
PA (per Simon Xue), so only the table allocation needs constraining:
keep the 40-bit DMA mask and add GFP_DMA32 to the table allocations
for IOMMUs whose DT node uses "rockchip,rk3568-iommu".  RK3576/RK3588
keep the plain v2 ops.

Matching on the IOMMU node's own compatible instead of the machine
compatible also covers RK3566 boards, which share the rk356x device
tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..67a65dc5b 100644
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
@@ -1233,6 +1236,16 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
+	/*
+	 * RK3568: keep the page tables below 4 GiB for the 32-bit walker.
+	 * Match on the IOMMU node's own compatible (not the machine) so
+	 * RK3566 boards, which share the rk356x DT nodes, are covered too.
+	 */
+	if (iommu->rk_ops == &iommu_data_ops_v2 &&
+	    of_device_is_compatible(dev->of_node, "rockchip,rk3568-iommu"))
+		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,6 +1383,19 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32).  The PTEs
+ * can still carry a 40-bit PA, so the DMA mask stays at 40 bits.
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(40),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
