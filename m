Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609B8606A6A2
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VE5zJZAM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArYdb1LP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1DEyfsP7z8aBxXj/72tTBHmyPQ5Pzle7r2pVkHB1vnQ=; b=VE5zJZAMj1LjmnQ/PKo9TGqcc2
	1NEUjnaywayb37qonYiVqBEGr/nzjPPokffo/hQzXx5KoK6iBQrvC7fX1Sgh0+TiDFw6/4TEbjrt1
	uc5mMD6DbwN0LjgJHrygJTTwtZUAy0s0cJYvdypZFRhidaQnJBETde4L1B15T91VLnxDGMx9/C5Wy
	QrDNe3wG02Py5smiulzYEndsrOTyCqeelaqktN3k0unrwDzSgDkEZRDT/IA0JnCVAKZzU1OpTXjmg
	pNdX7eCcFWu121GP/qOE+FkUv4lGfwAKlcxEbPwgW0i1kstBZYgqH64Rl+leaU2GxPlqWtMv2g0eN
	mYCErk3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0d-0000000ACfV-46Fz;
	Tue, 15 Dec 2026 10:43:51 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0P-0000000ACQx-34qh
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:41 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a358881793so358826f8f.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331416; x=1797936216; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
        b=ArYdb1LPALbofNXwYm1bQOeRc7BmpVdMzizRK1y+qj2OSAXv+CO7eVKrUmMqii1Foq
         dryNEf8SXdpj6ReyrWs/OD/CI23VDwHqcf7FcNA6Jxg9BhYNvH9R+H1k3cI0UAi4u/N/
         g5Ba34HDgA9IkmCfagFXqECAkIZdoJg93XO2vhOgpJ0DAVPCr51nEK12grGV0+fsrbdJ
         l+Ns3eJsuUZwGgREFIK5GXHDCgvb5If33Z/5AM9jbwxfzKdX3eIlIDHZbsF6njtNpggZ
         OJUSlSqLPBdTHhZNMDghtng6p3XU2E1oNjoMd4txwhz0bpFLIfVkBB3AF6iC+jgOMV6L
         oa3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331416; x=1797936216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
        b=pKEM1sxQrhjykV13nLggE45yvnBBc5fGcy3UkjRqerO+K2LnT03GeI0lg33xzFrGAk
         ZYBBVphSi2xlyU/mLZkm6bUW2p128Pxn4a6gnncB+nOeUGwA6decD3Ax168cXXDBSMUJ
         dXxqcis0kqHEJlHwFy3rl9RjQvTETK9i/VCqHDa8f12JiJUMEPmPxUhul6hv/7v/PsOM
         YLI9HRglI5U8EFrQQu3BC9SPBUV1Mj7bGrryBsCQ/Ye8fhXlDoFOyb2hR4p+MwOLKSO9
         p6ChMTHR5pwNtVZ0tSLv1qO8DNmJS7h6p+fdC0OvbfD/EyYSgGiXmP0rbDkxL5CSv8G/
         NTPw==
X-Forwarded-Encrypted: i=1; AL+hErG/Vmd8XiO+m7LK6xl2AvteDqQTzylHjQGiGhZCd211t22huAfEKiqq8hQlw7cq2mOFc2kvlsUiduYXTY7Z3A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFnFNkRl/Gc52HthCi6/mgwoHLkXX9H24kYx62YWPcE3h7gfX6U
	YYUabCBd22SINM9ZT2XY5hB6ldMr7uPf+AKxZ/+EVhL80CpD0BYtLqYr
X-Gm-Gg: AZFdTZfi/Og3Rg/Khzg2NxGx4ztVzTE7TZLEZwLvPRlFyFQ8jAUkRRbASxmTJDACG6a
	8eY7fV+oMmJlidSc0UyDQUxnkWK89xaxS9xqBfpSt6ZdswtQHC5hckG0kpI+hDwOQhF58/G2oiY
	U8xtJ3CANqvIO7A6SrN4cbXC7vF0sBgrJT2U6NGdeYzcoEdH0qAjzLkM5d8LRsq3Yvt6wAFPwhr
	J1L5mK6Rg/FaRRn+bgyoA/2RWXmqAie9vg16zAXcBe7Ujh8efQa/4N9274ik4G0pncBiB/8hYIO
	Ez3di6A5nBTvDkzi34Q+t6fHEqH8Vq8aWvPl++qB7tzgGibkiWmJVNN/Nesn6+nmhvnUM5w22BF
	1zsQYe0eZA9GZeZzCwsgClAG7G/zR2M0EFs0krz1kmkup2UDMA+wuTR97CZj4yFKx1rZ2LvpWzO
	wmgOuGCTDHZYn15gCIhwN8BkhNSS4/KUuTypNMq4C9MbGXqC3m+oF4hKreBaelMNuMB3JK8Y3bl
	ai3UEJoeFvLVUhofh1swEky+LxTEK+pSTP6WEQ3G16gymQ1jxiJaON3XmFnDUzFOV+l8+PGkBoz
	eG/vh+hn6NzjoTygG+/WDrZ4cJhItqGDj4BnoPOZBpOgDYKOeJeHge5jSZTroy6aSHjg0aMveVY
	=
X-Received: by 2002:a05:6000:248a:b0:4bf:4439:a67c with SMTP id ffacd0b85a97d-4e92363410bmr3106204f8f.15.1797331415681;
        Tue, 15 Dec 2026 02:43:35 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:35 -0800 (PST)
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
Subject: [PATCH 03/15] accel: rocket: Add RK3568 SoC support
Date: Tue, 15 Dec 2026 11:43:20 +0100
Message-Id: <20261215104332.1959585-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024337_803748_9EBD2F36 
X-CRM114-Status: GOOD (  17.73  )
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; start it from an noc_init callback with a real rate change
(an intermediate rate defeats the clock framework's unchanged-rate
shortcut).  Powering on and de-idling the NPU NoC are left to the power
domain (genpd), which performs them when the IOMMU supplier is resumed,
so the driver does not poke the PMU directly.

If noc_init fails, unwind through rocket_core_fini() so the core is torn
down completely rather than leaking the runtime-PM and IOMMU state.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  9 +++++++++
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  | 30 ++++++++++++++++++++++++++++++
 3 files changed, 42 insertions(+)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..336354524 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -92,6 +92,15 @@ int rocket_core_init(struct rocket_core *core)
 		return err;
 	}
 
+	if (core->soc_data->noc_init) {
+		err = core->soc_data->noc_init(core);
+		if (err) {
+			pm_runtime_put_sync(dev);
+			rocket_core_fini(core);
+			return err;
+		}
+	}
+
 	version = rocket_pc_readl(core, VERSION);
 	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index de71749db..db5f9a8a0 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,10 +18,13 @@ struct rocket_core;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @noc_init: Optional callback to bring up the NPU before it is reachable.
+ *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	int (*noc_init)(struct rocket_core *core);
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 62ca2b209..cb1e16bc9 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -10,6 +10,7 @@
 #include <linux/err.h>
 #include <linux/iommu.h>
 #include <linux/of.h>
+#include <linux/of_clk.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -252,12 +253,41 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+/*
+ * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
+ * with a real rate change (an intermediate rate defeats the clock
+ * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
+ * NoC are handled by the power domain (genpd) before the NPU is accessed.
+ */
+static int rk3568_noc_init(struct rocket_core *core)
+{
+	struct clk *npu_clk;
+
+	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
+	if (IS_ERR(npu_clk))
+		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
+				     "failed to get the NPU SCMI clock\n");
+
+	clk_set_rate(npu_clk, 600000000UL);
+	clk_set_rate(npu_clk, 1000000000UL);
+	clk_put(npu_clk);
+
+	return 0;
+}
+
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+	.noc_init = rk3568_noc_init,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
