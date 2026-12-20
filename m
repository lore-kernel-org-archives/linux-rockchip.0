Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836DC606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SSDcedjV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=imsJABp5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JyX1f+pV6FUm0pvAl2SUxenNKWNTHQE56k4I9UWTUiM=; b=SSDcedjVhtAhsGPTxbdNHEkrBq
	MrieiEUqdFxeH4Mc2FgSt/aDR8AQJulWRCVDobNKPrdq0CbNDPmbUCPmVfeHOmsmTtJYlf24RJJ9j
	sDb+oJpY2rDH4GL+AsylaevqbenZcvWKtiXwUV5tP/RNja983OFLhKFMOiIuAUwvhy+uZHRKC62mm
	exWr98oc94PLM25ja6C4+N9Do48yGozDO5VHkwLqDJB9HRGsYEkEv4X6OLbpIU9yEIhkQ9p9OJ1RQ
	xsiy9X3YrNZYsxwZ6ihMjhhvw0zRV2SHyEyDRTdqmdSN3VRtVjGnIwxkzEahBrOFxxo8z00lu5Dlj
	usBEoxaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ7W-00000006tXG-48hf;
	Sun, 20 Dec 2026 23:15:14 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5j-00000006sWN-0TbL
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:24 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso295149f8f.3
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 15:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808401; x=1798413201; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=imsJABp54EGYdOuLy+dADR3vlBQa/KPEPH1f7Wnus5wpv3GbPG76DaZZomsGNoyRVX
         w3MtC2DQGsbG/blYyw0b4dlY9pjakHOaGd9t+JYRVL5QnLkSxVAoZAqpIpBF/Kcg0Nm8
         z2on2w233RBzEh9H+zItQHuF0+VJd2pebYT8/pH3Q1TbepWs4BhcEVNU2YpLNe/0lwsP
         Ka5piSQkCHHynj4OKL65wPhUyhaEO8MUrLWIB5NAm8tnaZGLExWelMAZ3jUFXU6zEM9k
         xToGdkPpMvTjJu/bvzSwv4sGFLwRSxglPpoH1bffJxWodSPAINXbZdgEFY8sG7fwPC9i
         YjJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808401; x=1798413201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=g4UFyj+THMj6rmrdy9HayTOXEacwCiPjG1iprrrxbwPw1Haj1JMCBVJwKpZANLnvC+
         pNYtCVrWdR+lUW9cDFHgsHj0NWV76IF9BzXetzBZa/vNx5S1xjqZId5FKa+SvYNfj//2
         CaBIg3II5/ffwUsVK0uXgLrna2f5PFXh3dPJDjNa0Owy6txw179trrQYxr2J62T2QTqH
         ztFzZHBWX1AN2C5+BqwHvV38dUhAJ3cUteuAZaQbS0k7wLp8L+v4H3rWWVp28MMa+cXi
         /BMCw7o+96xzRdYbBMF4Q0g3kuO/5kcr7zLr6Oh7RO97yXrivF3mgIo+YN9/M8J2oJ8c
         RhYg==
X-Forwarded-Encrypted: i=1; AL+hErEb5WH2HDqBKiWFwhr4GvOqHnr7WIFpobiuYwhwW+S6iKjKU/E7GlSZ+iSfcJqrhhBmjCM6j4rh+qN8wv14Ow==@lists.infradead.org
X-Gm-Message-State: AB4q+uH+aYOozGH2qwXjmhlh7f7qPYdLqPi0q/H8QFFKGkEXN2t4c51I
	XqggQ0i+AK7n/elgJq6PsTaZqCDTPDW7zDkucJvvowa4+QS2BQ47OPQ6
X-Gm-Gg: AZFdTZcqtLjS9EC9Q85F/LWa7Ut3Ca36ewIUTVUbJALqkCxkj1SsWb1CDMdfTONPVpZ
	jhT31IzH04oLsTz+HHnIc1DEnSW9Sq7ujzEtFpcyQlCjnAK5HNgEvgl1lsEvskQb0JPzu0iPc6u
	WPG4G5IHgc9iYUCgVMN7iU+JNUv0xqOVEo6gE0bsetpt4oTyjJ5bY2h0jZ7KLfBKK4smn1ASs/N
	nc+ZPhS6auKRqoDyIK3FsN1qeq8SsF//xQ61NjBR3XJMRt4Kh87IbhYskJXrRS8+SPB0ih/9jQo
	+0B43ewzgGbRyTYE/VKSYd+Ng9L2IQGfhyqzNJnHQZc4OYYkc2Hh4WzVEM6PY4icm7+JMPz3Q0x
	WMV/HVeQAlgQmDhlv3NnZosIWKb9JueNaEDlREoYmxebqLYQ5emVsRmiVgQl6yVdrMiN2beKY/w
	D5ez10uUmy+0NzpNLQ1weqCUQi5wPZgW8gR1RDpDFtNoGYdEJGc9lbtwhAWpBZm4gtLXBmZC2RZ
	lJpslUhEbjELEd55fkmWMH5hO4ppGRbWRvyVty5v8736jAwHH5nSineqKJZJZy0KwJ8fIf6eDoG
	94aBa1RSc9TpvsM1Slvq3RoJfcvPVwsJrCA+ZGa+zdq4v0ADtwytwVFD1+eVxshiRr8EM39na1N
	C/+OPu6PBDL/aE9klJMXvd1ueEQ4rreVMG/u6yX3CJI7NBw==
X-Received: by 2002:a05:6000:491e:b0:4ef:d993:2441 with SMTP id ffacd0b85a97d-4efd99324b9mr1696094f8f.38.1797808401431;
        Sun, 20 Dec 2026 15:13:21 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:20 -0800 (PST)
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
Subject: [PATCH v9 13/13] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 00:13:08 +0100
Message-Id: <20261220231308.40951-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151323_190871_5857C028 
X-CRM114-Status: GOOD (  15.54  )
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
