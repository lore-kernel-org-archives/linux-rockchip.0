Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D421606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dpLkiZmp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF2FJNvC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JyX1f+pV6FUm0pvAl2SUxenNKWNTHQE56k4I9UWTUiM=; b=dpLkiZmpEGf4AdZrT91TO+FLDl
	HyiQRpn7FUAyBhz4qpr03yOPGXRyjJCixygkgy2elFHP9hY7pDIgXX7OvcgJRT29sOEbM1qdHaBwN
	x77y/kQTuO4a82qEak9jc+FpeqsvrCM+7dtyzCkDuE0OyKjl9ZCHFjhsdEAHwgWiYt/biWqzSrlxA
	BzTuGe1JP/zKIcZZWvM5Fkp/bGUZQG2pEoxF3wDyQf5n5/T0FuCuAKZmsHaDgO8veOVTaN3rQgoh9
	MsoY9+lx+Gz5yXd4RwI4cpmO+/5V59Gs70xDAJgX3Hy6wwPbxIytBsJfSPjrGp4hZ2oq5oRFMTvsU
	HKgzIvnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc1k-00000007tvn-2udq;
	Mon, 21 Dec 2026 11:58:04 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0v-00000007syW-3INl
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:15 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so8783295e9.1
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854232; x=1798459032; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=gF2FJNvCi9Dlz7anlydDazSy0ad+41g+++q1ZJLQYS5GRIFuxYq4VNBK+g9L/AXnV4
         wp6RfMEUGnI2xqzR7+oAVlMABTK4d1vAyBcQuufr2ROdxGAXNqSi/O8VLJT/fDOLi4VB
         Hx4JBK0qf2ERahO3gl/Yee+tusS/CKwLD1h5tQ7fdduXHWJvpO5VKaBkMZtj9fSF8025
         HpBAqitLNKDZ/tW6TD9tl9dUCwAkeEMURxEq3IGYfcrtkv/pDK0P8IZJBToC5jDLKRQU
         pAmKR1m+emLvbxN6ekKgmPK9P4siFObRTyBq4/x9r9nUDB3YEIyndMQJq3brorGkCt6C
         cBiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854232; x=1798459032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=MJLPY5wPfBU6o+YVy3fWt2NuQ2UFC8zexG0s+BbBdDAJw73HgZZw93PpM1MtGd1yYI
         Kp6sSYds+2MBK419WiOnatuDUhgOloMwtf7XWZ14Wvr7eYVzfmYIHpFViFEu/hTI9rpU
         113icAjW8fU1vTK1YsU51zoL8OEG9AMwGGXhxV813GgiaTpzwnFizqRLSpS9FJ21kg+I
         t5Pm4tQXLM+IDBiH28LPR7ZSW46wH8UzZ9uOiUh25HVVj0hMSSf6rI7ck0JEM4chRbSX
         Tghx0u0XVX6YCdkEqwlrW+0UlINzuxK1eVZId30H1O3MzelX4OA62btDRzdg1jscJ8tY
         940g==
X-Forwarded-Encrypted: i=1; AL+hErGP36JWW9fKZAJLjsJLvgXzgZ4GwwuenPbn0P8tRX4DY+4cHbsAyS0HvYoD2SyNGhHuQUDpQDig3GCsn/3BUg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEIowFsilAx4sCnYebqHkhfjSzkjk9qa6iR/7E8uwJq7aYaI2M8
	L32aONpu7ubcskx7aX/9XTSe7h+rvECEPLU49VbwiIyV7q9ijf+Nea/L
X-Gm-Gg: AZFdTZfHhSSbexENmfvzsycZ4hfohK3D674HKkQOUIIsLQ31DxpbjeuE8tYKbORyeUt
	VjhnJhtY5erLZ5LQzZn6cNqpYzwaYfQk4KgQyTXLLZBzald2tpwOdhvPRYBjUxpfR06pVQayqAc
	l251PZmbX5QUmHtqOgjuX9sy061i6yoRqAeQ/PEjZiI0Zq2ACyk/dAVDijLM84Idr88LKVfj74N
	p9SJFQmF2lt9Y7XafQfQ5V+0WozBXwM3xC4ZF9XyGvT9r7xdc2e5yNhi9cysLQ+vrvuAXFsuYyu
	Nu01toKlizMuuEsBF+u+1gAKTujfXVx/yP5Rndr426dTu9afNoZnd1cNhonpteRkFYK67lvQYRY
	vYBLDZeia9YivSCOX8bIF9fzk+gRRe9H+A01gzyeN8ytSm3sBX1mVs1+63oMYwKQeqQFA0m8h3y
	5Rcd4fzW9mEJgBkoPjvFchsgwfPldKS+lpvA1bvHvb2Y213n54uYv8pWzxgl15Q7R8HcdwUBzU1
	5N0k3Qiog9B2DDNX/HNLnZMlfDBqYh8+KXHyT5QVxs8/UPzqp4kapQnfLccQ5nf/0nRLdB9HEyG
	43ezhAsrNeh34l7AFkyKLDsB2z3vMhvh5hPuBVix74+7+mnF0WK1yNejW2EDnRgHpbfw7GVrOVZ
	rhIuQCy0jte4x1mMRgtN7
X-Received: by 2002:a05:600c:3ba8:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdb253d6c3mr106783895e9.5.1797854231919;
        Mon, 21 Dec 2026 03:57:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:11 -0800 (PST)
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
Subject: [PATCH v11 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 12:57:02 +0100
Message-Id: <20261221115702.99742-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035713_846669_4158E160 
X-CRM114-Status: GOOD (  15.69  )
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
