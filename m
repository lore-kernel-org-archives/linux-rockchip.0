Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F700606A680
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=htKKcF9t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=b0kWm0TJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTy8/8V/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JyX1f+pV6FUm0pvAl2SUxenNKWNTHQE56k4I9UWTUiM=; b=htKKcF9tsQCeD5l6y2hWA0C0rw
	hCB09IwuffIKGCe56OmrOcCMNEcYq1dMvVxn9oS183v/gK2IqmY1P0JWG0/h+S8U1iDC0fwApoyEF
	1ctEW4mT1Vew+2gAywRUM7ym9A7Wlx2X9yuxpS6kwuqPdZk0AmQ+d1GA16p+46vIdS6/XmCnHdSRV
	qUjtPzG+9JHl4jcCMO1sIF4yISVQG1r4gMIsn8r16iwFyHilmisUtgeGwYPi6ZQ+/3IHamZAljKOC
	h0N8ZJkq8LlpIVR4hcfAu82DDGkUKKk1W+1TVq+Zl6m+AEn7BRSvpPhCsQb8QrR/LIfxWA8NwdHnW
	KatuUwpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUw-00000007Ypx-08t4;
	Mon, 21 Dec 2026 09:16:02 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUp-00000007YkK-2I4O
	for linux-rockchip@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=; b=b0kWm0TJSpTivV1pW/4hkAaETE
	0j/oiafap922VQaKAjjQ+LDF2KLK+n8zJenih/bWpxNOKxGmDFeCaNT8f/DA1YP71BXrZgNtSGUfd
	PsId/Qy2EyflsKYnl5TUm2AlTDRkKg31p4Bl2Xq4ly5esIm6NSabmL6zKwrGkpuUaA8ZYyJwvkJuC
	A+dmzQ3WbfYnNV2zCKhJ65Kln/vYLJE5g7dwmJynThaGraiHsEkNjqAJ/CtdJg7yeSc0xrTY7u4RO
	7WhohTDVDOdS5ERRuq6SlJta4PBGl8XSGrJzx2OgRdmBSLeCvHSSHeXVpbrrOoegBJeJY30CWmD2A
	34OSGjCQ==;
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUk-0000000AJjK-3Sfs
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:53 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so34882225e9.3
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844547; x=1798449347; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=zTy8/8V/zY22bzWdBJPiVqRkcer9QX+jGMh/zZeKYGQKYM7STzf93iTjsTchBvN5uC
         +uH81b0X7rS778nssMfBoV+TrOc1twjF+bpa+WUY8QOj3orOxnADm+JZ/SnKj+PvBbeg
         u24RvgPkYRdMxUi7xI//IyOX0YVgqlrEiEgz9dCErL7Kwk9+/o+lE8P0O43I5fw3O4ad
         Efte5JBdJFvTpGD217MBdrP4blaSoCHI9iinNFNBJ1Vf1KmnSY/81oHNUch8FrLul6vk
         WoqaRJ4hYhSO2pFUKdWCQaQSlbvFvBAIxJrW8/sAC2ElqcHMlU+ItRdJpz2DlZQ1TKEX
         V4vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844547; x=1798449347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=YQASItdJASBfRglENWwehQn2lC0Ieb6X2Bz6PbGHwnCDLhbvN/0hEY/NO3m84sJMoZ
         w/V/chZgd2Mu3rfguV6TNwKfHva/MDpLwnj1s0xX/xtG/QGgmiGDzAd23ijBhRjkTH0l
         vB/f3g0C94NJtZCcDJTiQrslnZYWS0qRqFwKpsfT5bl+Tuc3xYHThdLJVOVwEzQwthbS
         bsAIn3npWFH4vRY4otk6m/kw45+BAaf6WU8Cpcp1+mtYuIZh30ZI/BjFvRSW2UG24M8q
         liy4f7PJVKv/VH/h0yUOYp6duBdsnNTf19qzT9bufTKpp+b2orckEP1WuUJuWfx80tt7
         MP9Q==
X-Forwarded-Encrypted: i=1; AL+hErER/wK0IwqwEyyShf3N1d5hKAgo5q1Gsf6+jRwOjb6zv3/ZU97y59WSorQEyELqQs6VrhLMRZcCz6fwXkC0CQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGwGDIJLX37Dn4GiLSghpRi43ShvWIqA4Ynj2frcL9dPlAUaWSI
	toLox/+nnpmOp3/mhW39Wm2ioYE7sfvF6Tz8nJ3pzkpLZ6YkIYT92s09
X-Gm-Gg: AZFdTZd6+C1h/U9Zwf2EKKlnJWjV/vaBNqnlQZ2wVV2+Hybt8bSadYywjPlpE+SZMC9
	a1gdJx+xxrtM/UpqllNzEMKeb6LzpY9qRPV0zvAf/i2zthNE2Dd4JJzLZQ4LeP5Yad4Gb1n0ihS
	8dj4gn3b4I4nnGB9mpDXSTI2hoSQ+Qr/nqJFkZknBPeViyVcY/xjFCTEZ32HVy/BjvtMJsPHmHC
	/85XQKmCa3VH/JwNVB1OXZ4+bEZ8u+EACwwhyNJ10jrgwSjHH+5ssGX5GRh4vzAHkBU6ZbT7w+0
	U26h6WZiVnd/YXrs/HZwAIUguILYPC/JZlu3QVcWiHg0kIpHcMsxGYQ9s9+1/EWHHEEP7MrcZtJ
	n06Y/yGJLVEPLZN+EeSwPTwHnD7XzIVd0+wGCI8v7arzDA9Yluc4RAqAxj2OTMzHtx7bsWtknQL
	wSeQJLybnbXUqH4LghD2weAmZVwlb1kdDGOBmQFc3HYUdN123c8TgZppwUozUKs1/VKy2Hn3vLG
	2RBR9eV0J62K9zFL4titWJ60wMVxu/hTEtsols5oNYk6BNZhLsl/S20IT2Rmcc2kFY02CSqPGjj
	oraZcA1ge+/DvJRx11OBAjGJ7gs34vZj1Y2M2DDtY/qXI09YdPF0mcgGdp8ZuVa+lzjOgzjVT3m
	hULkO1UrMazjrzxwk07zI
X-Received: by 2002:a05:600d:818d:b0:4bd:c53b:cd06 with SMTP id 5b1f17b1804b1-4bdc53bd040mr24244215e9.29.1797844546717;
        Mon, 21 Dec 2026 01:15:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:45 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 10:15:38 +0100
Message-Id: <20261221091538.17135-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091552_129980_807AD47B 
X-CRM114-Status: GOOD (  16.60  )
X-Spam-Score: 0.1 (/)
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

On RK3568 only the NPU and ISP MMUs (an earlier v1.0 revision, DT
compatible rockchip,rk3568-npu-iommu) have page walkers that fetch the
DTE/PT through a 32-bit bus, so their page tables must live below
4 GiB; with the generic v2 ops (no GFP_DMA32) they are allocated above
4 GiB on boards with more than 4 GiB of RAM and the first translation
faults (BUS_ERROR).  The PTEs can still carry a 40-bit PA, so only the
table allocation and the DMA mask need constraining.

The v2 MMUs behind rockchip,rk3568-iommu (VOP, VPU, ...) support 40-bit
DTE/PT addresses and keep working above 4 GiB (verified with Fluster
video decode on an 8 GiB RK3568, per Jonas Karlman; confirmed by Chaoyi
Chen @ Rockchip), so rockchip,rk3568-iommu stays on the plain v2 ops.

Select the ops through the match table instead of overriding them in
probe: the RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs too.  List "rockchip,rk3576-iommu",
"rockchip,rk3588-iommu" and "rockchip,rk3568-iommu" explicitly (plain
v2 ops) alongside the new "rockchip,rk3568-npu-iommu" (GFP_DMA32 and a
32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each IOMMU revision gets the right ops.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..0f982923d 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,47 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 NPU/ISP MMU (v1.0 revision): the page walkers fetch the DTE/PT
+ * through a 32-bit bus, so the page tables must live below 4 GiB
+ * (GFP_DMA32) and the DMA mask is kept at 32 bits for the same reason.
+ * The PTEs themselves can still carry a 40-bit PA (see rk_mk_pte_v2).
+ * The v2 MMUs (rockchip,rk3568-iommu, e.g. VOP/VPU) support 40-bit
+ * DTE/PT and stay on the plain v2 ops.
+ */
+static const struct rk_iommu_ops iommu_data_ops_v2_rk3568_npu = {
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
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them (and rockchip,rk3568-iommu itself, the v2 revision used by
+	 * VOP/VPU/...) on the plain v2 ops.  Only the NPU/ISP MMUs
+	 * (rockchip,rk3568-npu-iommu, v1.0 revision) have the 32-bit
+	 * DTE/PT fetch limit and get the constrained ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
 	{	.compatible = "rockchip,rk3568-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3568-npu-iommu",
+		.data = &iommu_data_ops_v2_rk3568_npu,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
