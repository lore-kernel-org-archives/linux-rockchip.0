Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C52D606A336
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mmVfmgaD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CV52Mr6L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1DSJ4eXUFidPIgaTtEo2/2PA8nFP88spKle2nE86/yU=; b=mmVfmgaD9GnOMpPzyXzUt1/9jq
	vogdaKCwo0dOwesiGoNQ531V7JKog38/b/07TDykgiDNzOrfrSZtHckwV9pjLhh6ms5dtn9GJqfUD
	NXPMb/nrRtvAHyXjhIG/kUJ87iTX56KMAZMpNLSsc1lqV+Q//2pqglJJNrHS6Jlk+6HLPCEwZuBBz
	CsruJdJQRwpUjc5gJCfvM7VpV30YbRXeTHEs9t7y24aCf4fYqFmHmg35ZM0qucUovrgXFCn4/YYUS
	D7GEjOc5+ivDUXy+yiksrCj4ScjqtLf1RP33LNyQue3MZGXCzYBsndr/Qr32wTyZgqgCX0UZCDI0T
	DLqxDYeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4I-0000000AdfD-367G;
	Tue, 22 Dec 2026 12:34:14 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3r-0000000AdFQ-3zYV
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:49 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so140842f8f.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 04:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942826; x=1798547626; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m3yHSX9aS+51ARYtxKLbsHetlhWTmIYN/S2Cdv0EQMc=;
        b=CV52Mr6LXUoU52sSOr7QvS0p+SMxvGpkXDaN370odKxoyvAd+byS0U74CTDFw/FDVD
         2xWFTDhwGb2IZj9gJaGIwLu7peU0oxlxUNPyT31F/pG2VE4RQPHU6ohhFg1xEYrP4gLh
         cq8TzL68i+1PXtingtKKdSo4oxg4H1qMBAOAEsQZgu9aqqmViFwupCo/mdHJ6eJbSr/U
         qyGAsQboau3IzLu2btaC/FhQmH7NJ8mNLAs7gfc+WZveT8Cfy4/kuwnq0JNnGdP8lMR2
         z8hIshbkJ6MtQwsscWi2dY0rgSZLB5AbLBznaqqPKnQUHHLDI3QE7kZLHbghdwXcxd7V
         9Eig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942826; x=1798547626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m3yHSX9aS+51ARYtxKLbsHetlhWTmIYN/S2Cdv0EQMc=;
        b=ZKPthWSuW/SDewjBD9BaEWTBxS5uvHfPyxMoymJO0eFrO2ZgxkUVooNtak/g4MRoRP
         1Pj3rxDZhYZbi8lKNpmkM5Vr1tdnac21UuJFcdOFwiOq3wCOltKTh2HZ2wYXA/SfBMMz
         rxsWi9obwxRByFarHxdGxb4m9dlYG+jjPNla5XMJtv92U9ow4UjUV24T99WUHfi0sRX7
         orH2PbhuVTavimierQRqY0NXv8PS9JckKE4i4NNa43/SEphh3GHOZHeOnjyqvZPPS2PE
         OzTgxWEOok/pyXGRrfVOAkp8p3yEcrvVFHMEmYXaXvAdeu58LQiZFLGKy2Ly+lhKagJW
         WXhQ==
X-Forwarded-Encrypted: i=1; AL+hErE5lKB1tfDXlKNrK2c2si624x4ENgpvnfewYChY0hLfsHXx7yku45i3fsIyKxDmzxrCDMKscw6HZ/svpeoXug==@lists.infradead.org
X-Gm-Message-State: AB4q+uEqzer32yGWjPn63hQtPFJPmayjFVrfj49Rzg2fdozAbDSBbe12
	+GQzX9YbwO0ZoNb+aDpZdG2w1ivSuCjMg0fPE51r9+eU1//lpTkp25Sp
X-Gm-Gg: AZFdTZeNypJi5qo5cOknTbn9K5a4Bb+kh8dI/Zt1RQrdKgJSCxqx72JFb3E+jC8+dff
	dXs5xwGzvFF0bnuiFnl1n5+LynzZs/wk6IMNDnxJHrvPRhbq52YJeYQdY/jMV9gtEGcCHDnS1Y8
	NJZR7j+XLHNuzTeYuECNwtzJKmV5HrH8zS6qtVs3KP4rDloI8UEGOyrcFv4Jegd4QWKRxvT5x+N
	34LcNPCDRQ+AvLLw9i7Hfr9gBUv80mCCXQ/BhuEVKuLy62xsEnFDj/Y/m0gQ2z5HtVOy8aQ5ZF4
	blQy5Jd/IZN+rizJZNaSt+/QjmL8pbneU3FGc1M3DSZZokmDAOp3/1sf/nxa7ftRGQM5GvsqKXr
	rMotVugS6B9Bhk7ZfrkCRjy677gpMwecI1hcGtSAlAnXuyOW4rTMLfhb+Qnn1QPG3zlsUntTP5t
	1M70KU20mPlMn2VO3bevBpkfbV3Mg+08bH7utAOCkSdxkhUv0Hna8w4PK5qULdxjK7Ds1URWJay
	C3nlyziAs6r3tsF8kkzoilNumJL3C33drbocHUzUxf8O8d/bqOg0zAQa8PbYn78pmlTf47gLNZ9
	WZbAuQrVD1xlS8ft6oZnQG5e164/ROWCoBpi+yI0d6txBjr3Z4/ONSlUHSvMoK/yZn+YUKXt1+l
	EBBJfn9F+2MXSzNfCcxnMOWFteD0=
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr31983125e9.33.1797942825774;
        Tue, 22 Dec 2026 04:33:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:45 -0800 (PST)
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
Subject: [PATCH v12 03/09] accel: rocket: Add RK3568 SoC support
Date: Tue, 22 Dec 2026 13:33:35 +0100
Message-Id: <20261222123341.89205-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043348_021495_CC4E6268 
X-CRM114-Status: GOOD (  21.45  )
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  |  7 +++++++
 drivers/accel/rocket/rocket_job.c  | 22 +++++++++++++++-------
 3 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..be83e6774 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -16,10 +16,13 @@
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @pc_data_amount_scale: Number of 64-bit register commands per PC_DATA_AMOUNT
+ *                       unit: 2 on RK3588/RK3576, 1 on RK3568.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	unsigned int pc_data_amount_scale;
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..9915e6db8 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,19 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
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
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..f77b484a4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -23,10 +23,13 @@
 #define JOB_TIMEOUT_MS 500
 
 /*
- * The PC unit fetches two 64-bit register commands per pc_data_amount unit,
- * and the field holds (regcmd_count + 1) / 2 - 1.
+ * The PC unit fetches pc_data_amount_scale 64-bit register commands per
+ * PC_DATA_AMOUNT unit, and the field holds
+ * (regcmd_count + scale - 1) / scale - 1, so regcmd_count may be at most
+ * (PC_DATA_AMOUNT field size) * scale.
  */
-#define ROCKET_MAX_REGCMDS	((PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT__MASK + 1) * 2U)
+#define ROCKET_MAX_REGCMDS(scale) \
+	((PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT__MASK + 1) * (scale))
 
 /* Bits 3:0 of PC_BASE_ADDRESS hold the mode selection bit and reserved bits */
 #define ROCKET_REGCMD_ALIGN	16
@@ -72,6 +75,8 @@ rocket_copy_tasks(struct drm_device *dev,
 		  struct drm_rocket_job *job,
 		  struct rocket_job *rjob)
 {
+	const struct rocket_soc_data *soc_data = to_rocket_device(dev)->soc_data;
+	unsigned int max_regcmds;
 	int ret = 0;
 
 	if (job->task_struct_size < sizeof(struct drm_rocket_task))
@@ -105,9 +110,10 @@ rocket_copy_tasks(struct drm_device *dev,
 			goto fail;
 		}
 
-		if (task.regcmd_count > ROCKET_MAX_REGCMDS) {
+		max_regcmds = ROCKET_MAX_REGCMDS(soc_data->pc_data_amount_scale);
+		if (task.regcmd_count > max_regcmds) {
 			drm_dbg(dev, "regcmd_count field in drm_rocket_task should be <= %u.\n",
-				ROCKET_MAX_REGCMDS);
+				max_regcmds);
 			ret = -EINVAL;
 			goto fail;
 		}
@@ -134,7 +140,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -160,8 +166,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
 					    extra_bit);
 
 	rocket_pc_writel(core, BASE_ADDRESS, task->regcmd);
+	scale = core->soc_data->pc_data_amount_scale;
 	rocket_pc_writel(core, REGISTER_AMOUNTS,
-			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + 1) / 2 - 1));
+			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + scale - 1) /
+							    scale - 1));
 
 	rocket_pc_writel(core, INTERRUPT_MASK, PC_INTERRUPT_MASK_DPU_0 | PC_INTERRUPT_MASK_DPU_1);
 	rocket_pc_writel(core, INTERRUPT_CLEAR, PC_INTERRUPT_CLEAR_DPU_0 | PC_INTERRUPT_CLEAR_DPU_1);
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
