Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EC7606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dv/Y0Z+h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XSQPniMb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RSarsUN4Ft5TdVGnH8zGvtG9v+GZt+QCGaA/mLcnnVc=; b=dv/Y0Z+hYK8WpK7TBj+dJ5JbJ3
	dnxXCopVcAvyS+6o8hY3VzlI4PwUn9OgHfbU0Z5o/6MSC0lOJ6jMlnuBCIl9qqWzd2f/cEp3GH7W2
	r6jPbgvqNiSXvvrOLUhTSn3Hvv4PZrvQcWlRUAJMXi/pUo/xFl3KG9GrWo4dpc5Wn5GBE6IRST+74
	T6NtKqOhA59eNPopKIXArpqbWy/JiKbgms5FpxmNyH+5o2M4ht5iiUI4AkkzAd665emimCIa/o2BJ
	G1+q33bUJ2YndUrVhUganWxeaxwQ1FpqWq7OXIB+VMJq7aU3+EWGmnZiUdwj8dLmGGW7we1n33rHz
	sP4dqsAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzCu-0000000FOWW-1241;
	Thu, 17 Dec 2026 00:18:52 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBw-0000000FNXv-0vfk
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:53 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4e8cea62795so58064f8f.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466671; x=1798071471; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
        b=XSQPniMbAica5S2y15QtBX1mqmqRTfIvKLU4uwYG04yldkgl2Tk+m0Oq5JkfHOrnYL
         c0e6GyXn/PqP0IN7SR56czID9aetFEqVLjVV7uCrxazaBzKzzoPiu2WB/CxNZIvoewFO
         ZZmOvfzKFYePLlnX+r+nMUh6JLtIHiFBzqykGqHBsY+WPCwkzbYB58ehzWhAS7awUM0F
         aIAqHrPk0pVldjbEmZLVStFdS1GfoxH0PaOBrtFiL0QUtolNuZOU16iK5J68gddaf3XR
         dHyA8bJOLgBqIwGCBau6HcDdWL61VTNy5GdxSTVjtFmG8Vrf4SrtlS2CraN4kUxD04Ya
         bSww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466671; x=1798071471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
        b=SiU9ZP39/5sF7cDgidmDEe8BPborHXlPNu7K3aJ4PYOxJDQoPXNCDL5vTHwtb3ujT4
         Jcyrtw5VlbGLyAeujbrCKfDLQAXLF1BhjrQB+9anMTgDxf6iYK3GFKCUaXnImxVCyVQ9
         KCJFWQblx6RyJOL1gUtIA8hiaYUix4znqLPILSLrsrMLPLJ6NtyzqXbcqt9Wna2d+MGD
         RPviapra4UG9Y6NNUuOrs7cOUXcm5FTo8p8nKGmL3g5k/Sb/Qo11M7Mb0+O3Gw27xx6R
         G1SEtECaLMYq9f3YX9cW5aSO8lfJHSqWYAziDUHllw6zdrG4FntD+g7IO2Y46Vwf5yy8
         UKZw==
X-Forwarded-Encrypted: i=1; AL+hErEX5XvBU8Ul+VjDAB7l+UAdhbvZRBsH6lqOYIVc7pL5/v/mkCfQkf24wvZ7MEtDAmZUDLabw+F+PQQSnp9CJA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG9H9ce9BDNH1ggVB7TQhYooRIOTAJlqKPMCjTFVlEaYzoEqAwu
	A3z55krdAeg65GLolO8SrB88/B9Jqef8iBP33z2phY1S9eUxXIrMFwA7
X-Gm-Gg: AZFdTZfmikk8zJ4UXet6MFudX3WqhMlx8/g6B/FXkq7tz2B1de2q4UKGDveU65J5edb
	tXtFHhteSHF90zDbtvRgbYsAHcdRhj70nAa/T8niQmKd3I4dHbcL4OYgOuJAptrbHOcJIU2gscv
	/DupkSK401cT4tnIB/GTigymE8z39f889PeFT0aSo6qqqxXxr+J4IJzLTnaQ1d6DqAzz1Tf8Tw9
	vgPnZfkAWPrpi1LHF2NJgpcxLUnaV0HvMT4/LauIQZPGzwf5xWhBuoDZtNwINyXpfAC0S5oAjtV
	Jc0lysbIOJE6Yv0LqDXYZVFkVOgzJYcgNzNr7BH/WwHQCPKmP6Hejh8Xr0JTcWj8BP+70aFiE03
	Ovc1OgFq+zL8uUMOQ68m8imQ/exe21rLLN235mvUTiDj9dZRCCva8WbQ6/lkwVfxH6Y7B/MFOnr
	5J92G2Bhm3Z6Dq73Z9KReVpg2bXMo6oq7ECPDi7nNgHreLzZNP/6N4zx5ZWpV2Btkv7DkQZ4Nun
	tT1YfETzN+xoWZadyuApIHPVZzvDEzW33kaoyWlbUW/L6eU38pWes9P6DQQT55yPzscNjpPUsuM
	37NOBjI7B0RZxPpM6XhtPNGJINB7cHe/aP4heX2+Ux9xvaLbNQqOFz51lG9k6VV/wT89WsIeNrl
	yNA2L5ud0OjifKbGwhX4d1aHh
X-Received: by 2002:adf:ff88:0:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4ec1af38b6cmr251335f8f.2.1797466670533;
        Wed, 16 Dec 2026 16:17:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:50 -0800 (PST)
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
Subject: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Thu, 17 Dec 2026 01:17:35 +0100
Message-Id: <20261217001735.3242899-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161752_277247_72468720 
X-CRM114-Status: GOOD (  16.03  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
would downgrade those SoCs to the RK3568 ops as well.  List
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
v2 ops) alongside "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
a 32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each SoC gets the right ops.  Matching on the IOMMU
node's own compatible also covers RK3566 boards, which share the
rk356x device tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..53f74fbec 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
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
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them on the plain v2 ops.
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
