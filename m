Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C82D606A32E
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SXg0d/er;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iho7SIDI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ds157FYAl3fNfl8VrAuICWmATZ1BqIU8B+HAqDO13eY=; b=SXg0d/erZo3jZMDa25iWwt6zzO
	i8K7GAA1Ivrt3jA6AYI7cUSkZl4I/pKwbpqGC4hlY3YsKo9kds+m5VeTMZt/UgcjpW+Jrz5lUZxhm
	IfLWNrraWmcZyrJ2u/u7GmWsNxQkqpt0tNNPd0JqRmYQRwTCqKbQU+tycwIy3zZfvBxdkFb3Z9GV2
	n5K3PEPW3mnZRw4+3A6GK/YFhzlgNtkaudx1OuJgys6dIymJLy7QAt+xRiIYZHhXydzMAYBooUpXI
	5h0AEbqd4nk7lcOqMQOBB+asilqHMHipHyWo4r3lTrziyX5XBYCY1YpEKMG/N/o5UINsPqGPYb96e
	xraWAYcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0q-0000000AD7e-0foR;
	Tue, 15 Dec 2026 10:44:04 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0Y-0000000ACaG-0mB4
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:49 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so383908f8f.3
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331424; x=1797936224; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
        b=Iho7SIDI3vQhqTKxywU2VDYb/NNYSVkUPgYZ+RuveWZEhUVgJM/psD6tLvjXXqe9Y5
         9fYfwllOZGNgevJmjUgAwgqAwywgx+gijZQV/4tFoYahtXmAAl3ZFK0FiMeHI0u41ka+
         PlOLqmsj9ZARlKKVEZIMTMW7d08bxgLalhqeod2b103VGPbXIvQdQvHdcQLLDKOkgE4m
         0h2vbkqq+x7HzMoYvuRbYghgSrBnm5jOJGsPgwlRDUI+Qygs5rqyvkzQZuNnj0URDL1d
         pK3BKcMx4ubqcucY7nHFOIDMX6cUZFFQ4ClKku5ASkUXN3xlW/1wf5JvKDSglrkpr2Ya
         uZTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331424; x=1797936224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
        b=PlgxAGffzFXK9BW/R8SMx3O+hIupFNUGwSZG0zGCZme1OspAt6tgjxV0038p14qOTg
         T4L83CJuLdngC7h51V0UZmwZ6crWXUVbNt8TdjpToY6PnKOrJ4bvXS0YXVDdMwKO+wmz
         Uoif8Lp3rnzXtghERnKNk/7dtSCEz/BDwCnsH4jZi0c6TZlFiVxvKIV6ykr/30hEgvgY
         8g7vtHpMjKwW2Y+qX7ykKIpbl4GsxjjzKnlY0ebKXkGpi1+KubPDbCi1tddtAuIdG9f3
         4lMxgF1yLH7SgDcFhqBEXX/EtAtaKnzrS44RnRjlp0h54aRc+hZbdoUFhcKqq7hMxKAf
         MdUQ==
X-Forwarded-Encrypted: i=1; AL+hErHr+TTM4EkbTCHbOctdDASTphTDH/xuACz7zD/Xen2aWNl4U3E+E1YYJj+M4t2GRWXrcZnFBZDwTG9fcinCLQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFPvFgaUW7YVO478V8jc7PlIyUCahSwaGifwGCMjQiBEzsb4kgy
	f0eiLH8+r8E5Sz/ooypoxjSr4S/tuQ+5hmVnFAwIoHOzPR1lkUohibAO
X-Gm-Gg: AZFdTZd0Q/7UIfgyHwkcDUQ+1ui/oDNSmcEACTRbmJ8ZSbAFhRjpE9350vYmv81I9Iy
	bm9tJkghG8A391o4EvjoSEPC7Ro5DNkSQN0R/WtGj6c4LQttwQyAjczP3/4K49RI5Xhbh/KtGih
	5ULB25Imule6ozYkc/MoAYLC6r8VeDgqnwfzYQIPF8A1B8ZLtifAqFDM+1tvW5z3wStYv+If3LP
	CmMlY3iDuCFTJiyHD6HVhMfLaL6HM8dnd5xYwPVhzNDeXVj6ly7bdBry9TlDqFNrElvM2us1rol
	uYeyTTsKX2yEBBG35j0thISgGoq6aB6xBurFMcLu2JfRr/4L6R5aUgaLTGN2ccJl9xEBwTIlPMx
	oRqwhsuq4MYIHJvxsMODAgzcBmjn/eY/ieDXS1hydoOf7XnL2/rKbFLdn8MPe0ztuMHZ8ClxOwD
	TO6jBQdYxvIpK3d6XanG8iUduGasSN4yFaZt1EqCDOcaLy6QjCAImoqlIDycloyRZ70oBYT80xF
	/MGTSPn4bmsWxsxArZnrqsNrp5utMFuv3VPJlOO2cVIb1Zc7rOgiI0AdSQtxawfY/JpGJXerdvG
	B7BPRPvx5/rCkN1TRllRULhsUJemEYPBD38UblBaMym/m28TukId6yfrGE2vNif47krbvMh+2BM
	=
X-Received: by 2002:a05:6000:490d:b0:48e:870:7791 with SMTP id ffacd0b85a97d-4e55a212aadmr17942163f8f.26.1797331424413;
        Tue, 15 Dec 2026 02:43:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 14/15] iommu: rockchip: Use a 32-bit DMA mask for RK3568 v2 IOMMUs
Date: Tue, 15 Dec 2026 11:43:31 +0100
Message-Id: <20261215104332.1959585-15-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024346_335798_51B6A36E 
X-CRM114-Status: GOOD (  13.95  )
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

The RK3568 MMU page walkers are 32-bit AXI masters. With the generic
v2 ops (40-bit DMA mask, no GFP_DMA32) the page table is allocated
above 4 GiB on boards with more than 4 GiB of RAM and the walker cannot
fetch the DTE, so the first translation faults (BUS_ERROR). Select
32-bit ops on RK3568 machines; RK3576/RK3588 keep the 40-bit v2 ops.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..c967d4b64 100644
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
@@ -1233,6 +1236,13 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
+	/* The RK3568's MMU page walkers are 32-bit; keep their page tables
+	 * below 4 GiB so the walker can fetch the DTE on >4 GiB boards. */
+	if (iommu->rk_ops == &iommu_data_ops_v2 &&
+	    of_machine_is_compatible("rockchip,rk3568"))
+		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,6 +1380,21 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the MMU page walkers are 32-bit AXI masters, so the
+ * page table itself must live below 4 GiB.  On boards with more than
+ * 4 GiB of RAM the generic v2 ops allocate the DTE above 4 GiB and the
+ * walker cannot fetch it, so the first translation faults (BUS_ERROR at
+ * the faulting IOVA).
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
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
