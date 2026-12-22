Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F754606A336
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XWvLrH5g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbLHUQl7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JyX1f+pV6FUm0pvAl2SUxenNKWNTHQE56k4I9UWTUiM=; b=XWvLrH5guEx4Ggk53mGKtnGSd1
	oZoYER0GR685Ju7PqlvRYZ1YUjM8tqOsSc3Q3zx9BpnjNk09bHMy5FubdEZQZukVfGHbqlZiLTIH2
	xdsWbfbfMTBSR6Yk6Bv9QOH1cRC4X0DnN+BzUwfJjWz4cwu9QrygLKUP4p7pTDGHpqz8ulhEPwVwF
	vOLvC+0r8AEhFElBqPcA9ACqJuasoFYd/TXbAfyXqFo176eXbUHYFXoMVVWq21HbFplhAbG5/TjiL
	4uS2LR8RPasHN/BSclLUBfgNIiyQHT84Mz/CTV7Ya9Ou2v6vVzqpUXqCB2KJKcymhKoHv4/E2ptpb
	dOIL796Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4O-0000000Adri-0q7I;
	Tue, 22 Dec 2026 12:34:20 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3x-0000000AdKt-3pts
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:55 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so498710f8f.0
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 04:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942832; x=1798547632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=EbLHUQl7Gp30E7fxhaZFc5F/2zG9DWjZN24KJYqjSqi+Wpj2tbGC9PrhtBiqVXPjLa
         6Qyxh3lirfv8ncHXxgYuRq289wjJtvwFtjzZNJvH/uKLyZS7sMy+qRE/ncr5PoFkRiMG
         gUyzu9750njG/oJfT8IKbzMVJ/h2GNxebTchRn4crzjf+pZOLuRSL5dBgXv/tEjBYABH
         EMZIDU5FmHQmYw7Skt7CK4eA4YcW8tDOaQ2eSwHeKwEDiPB7JqNkeBctMPBCHsRR+KUu
         evkMo7h73uxyMW7olXh/LaUYc2Lzx9o928Thi2kYO3hHiBZPmI4YIRU5+hKKNhKspQA3
         snQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942832; x=1798547632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=NfFbi8aYq3Gop54tJB3E91XVJhZbTOytQxnPNcU7mQPPdtQv7oHon7c+tBo/uOcIhd
         x3ReD+D6+oOW3YpKaVzajwAs/g0djzEeFppPcU6D/RqZDNnkF+/NXt50PIH9AncontEs
         PpYjyXAPO3l9ablVhK+SZzMVoAwMWegnM0fhWSgFu3G6AoSun5O9SBeF4wXAsncZfkCM
         yMU7iUNmqC6PmadGkw4D/3cceXO8CtC2lZxeUyOuwT6PFid1KdxJ4NdAdNWJhK73pIee
         1ofnJLt0h1EK/jXAwhAYDW04xzEqvOmcdmpv51PVmmBMJRRkA6H5oMG/KTb56ljDyY02
         Po8A==
X-Forwarded-Encrypted: i=1; AL+hErFA9myCcWXoxYtcR9fU1YBNtRvVsmqEM3DdUR3C41Ovm3XloHkG7E0/OJhz+JTs2QxUq6IuZa/0WqyFUk/47Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGkAeBgrRCxPvRYNJIVbGm1Pzat/lSfsRRdf/niAbhZgUth345K
	PBKpybjbwzOsTm6zIMH7U5rdf1eFu9adshpWY4pYI0UsSN8RNsfAlNRG
X-Gm-Gg: AZFdTZcWUjEhTc8w/JuFZ1k2PEBhlhcK9JYF7+3dfS+JzQBhumM2+3ju9lKxigdhIOi
	uh5fVAhltGZ1163I5HlmzkGdLN0T8QItN+kLPgWx3EoyOca60Cyw7/Jlcw+zdOqBA4GinMvWWOk
	VGemNSzuBDasSAppVNumYn+A+yNfd5ZgnIDo9S8Q5et7B4I9W4vHVw7t6lB5at3G1Tj5DG7Wow5
	/AsoJJXCPb49y80XjCIX4qe0Dn6wtuHwJMtshpdQ207WOFusfVcehoXwnlUUjnndF4hLzYs5wMe
	MV0vMzTJNc3RlPVn43aiOhAGh2rDBXY4Xjt2CBEMbE+Tg1y6esuRXHlmigALICeYWcb4rfQHVzJ
	QhcNQpIL3zEEYxl0NiwMkYl0eg5A7cQWbqt5P4UolEpL0JaHrHMqEuPBXIR8xTzNtasCHnnhHww
	g3LZXyzEYSwLQ9CiAncpjYKVWmMMnEsEBhTte+tSK3j6UBynVpgKSBh+f15mg+Wdq3zPhWhmNG4
	RhNQfAZFCWDqU+AD1GbYYj6PmTADVPR9Ynv7ek6ARO0VsUutJ4zDgnxcazhSgwbg+SLx93uNw8n
	tpzngNe/eiJtYIQJMfx6Yfq7GpQp3r4CWkX4dTRerBKueCMPCPyTNEvoYFvjo6WtcslZxrkhhuy
	l3RJnxsUiyQBKrziayz2QtWoA3Q3IWTDOX8az2idTpQ==
X-Received: by 2002:a05:6000:2311:b0:4f1:384d:e03c with SMTP id ffacd0b85a97d-4f1384de2a7mr1402947f8f.18.1797942831835;
        Tue, 22 Dec 2026 04:33:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:51 -0800 (PST)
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
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Tue, 22 Dec 2026 13:33:41 +0100
Message-Id: <20261222123341.89205-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043354_000723_F9359935 
X-CRM114-Status: GOOD (  16.25  )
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
