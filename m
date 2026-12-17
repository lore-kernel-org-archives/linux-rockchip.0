Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0F3606A320
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=07YJtRiY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=JpifnJKI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1TsWQvT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ntGKGKVm/qaOvB+VqCGwzFF8X6iKOX3PtFD8FwbdgzY=; b=07YJtRiYnKIDGTuXV+xZsinyLW
	xgVAB/70WnZDMQSOjSRjvcFWcJJ60AcRklgMdp8kphgSFM4WF/Zqs710/LSYzpPISGOuxZiCssPtO
	V0wuaqFOIKiy7sZqwuhNlDJd3pWQvrL3d6Qo9dEoUVyO8c1QYVfYdIVb3xpU/yz0U3y4u3DOyd2sz
	c/77k4auW0dYRN42ESz8yFv4Ur8POC0ghU72vE+dnvxmwtJQCvwJbJ5HbShogdgqJ1+y/PgEKa+ye
	kImPJWFTfOk6459d9sofpxUHYwOhqCRha/Zqllnuw6XoxLcRfrO+QvC/7rHDxja2PXjJgD6Uw6biQ
	7jKhHsKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzCm-0000000FOP9-4AyV;
	Thu, 17 Dec 2026 00:18:44 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBw-0000000FNYf-3Idz
	for linux-rockchip@bombadil.infradead.org;
	Thu, 17 Dec 2026 00:17:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=1SkUQe+qalNyRxO3/ytmhZELs83uyA2Z6283AwrGrsA=; b=JpifnJKI0N+i7ZvgwJ2HIT/Q5B
	Wl0+aTD0d6YyA2dpZ8y73WPrkvbcjBV90ooAiIfXHcldM47IqXs1zNk5CwyDCZCBU/4DQDkbN45Ie
	Yd1OvwFYybXzqbGlCLQPrVSQ2qKyH+a7DVCLmThO+QnDTLqg3pQd+jt3zE2AthoLVhzMfcFkInX7b
	BC7dss50sCbUzvR7p5+CeSgNE1KjnYYVt/d7ffe56TCtuoB0pca5s16sp+3hNt5cMgJOnaX7uV7cM
	HlBL2f9iUVyEu14iLr4cKcwTUv3dojaOZPmMwoo0jAII7mqnAmwFZQZ46Hwkq2A87uqvaYYHD4Si3
	FgnI6fEg==;
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBt-000000078Nk-2SQV
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:51 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so107885f8f.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466667; x=1798071467; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1SkUQe+qalNyRxO3/ytmhZELs83uyA2Z6283AwrGrsA=;
        b=L1TsWQvTavd9wypFTiqJh6jz2kL7yhF1myJ+6wDUnmvbTyuRbyINBpAj0PstJ/DmGI
         I6UfStn/xLZav8wbxC3T9vmjNJY8I41NShNnophnD0d+o4KiU1B9HIUK+8nPjCXT0Wdz
         pFMPTW1Re+bLaMyenpR508y62xQzcio7SVQ8Ww1GAr2G4SqThpxEelHe0nOzQ8l6YIzk
         b/z6q99N6g3NDIuBV6cSP1e8x7izhVtoLxQ0vdhmRETpJ6cdb1UkXSwTvr3iunPy+zOs
         Y1ISSz83l4jA9vTpo3D38s1Ri1ZP7zyGFmuHRTc/GSZ2EsvsallRT0PAfKc6RZw3V/AN
         ruvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466667; x=1798071467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1SkUQe+qalNyRxO3/ytmhZELs83uyA2Z6283AwrGrsA=;
        b=M+jPcLBFkEzcxEwzUd0HbU3ZWf37STEvbmPmADg7Z5wS1a6A+dxhDSRP4WhSXrwYXO
         JmHZKPc85VQlL0P1mw/D1hoKHRCxnOTt5v7yYBdj8ntfgv5YtIGJsU6RsXoP1UujalJk
         VUvp/55ed7g5gzh1LVuZX+qpmbAkbe7TFTzFOT0wqyXkGljvYRivANqtIySiqkSmXSZW
         ZngfQfmww4o4RsVZAnjsqFviJaqPAazFTfDlN0KJevriGk8vatFESwe6YCsvrP+ZfMiB
         NFD9B8fpJYamopr/nSgUVsYvPJo9KIFvREl1+XSh+vTIoNawtyW39Yz7Hsy8gJpXLDCa
         JiOg==
X-Forwarded-Encrypted: i=1; AL+hErGH74uBNQjhZ2xrc//s0MD82jzSleTVocyexlhHtJJrq+P/hpvk7IqUFOe+WJaouboMBo6j17pNaeGpZUqgTg==@lists.infradead.org
X-Gm-Message-State: AB4q+uF9bllNwdYjJHvabQFPiPBX9sHGTg/4R1Aw1CtWFOF9+jWjkaup
	Kny67tXykzq7XI9I6AiFdPvqN/xL9OQxwwXeA66M8AHPbv6vcvuPjYVy
X-Gm-Gg: AZFdTZfNGzsOBhNY66w1wAB5BCfHxqr2I8h7MvqYZfMSw6REd17MOSiglz8zSFevSq7
	nsLgMRzgvPCfABhX2pEfpmpkjnXmmJdwrRT7sWekHubbdVPJf5/kQdYRFbFo027hxo4BSq3aCwO
	aSKNRqwXRHFja6pmHkv9sb50lb5/x7/OytLX7sN4obxYJhtTnAXj4nrYgtWf/QJNuUuwnMT/5o2
	fLNagKdBUzA9iOIqn9d95LXkIadvUia1mPF+LqPtE4Qw8qTeVNZMIV3H+yPCqDLKApF7hIorHR9
	OB30XfC0TfX2g+b4olMI/8/CfPvJHJX+kQBRvPJwrXZy0njq461oCSHIMZoM7G+lkFwEPtqI5O3
	oW8pN8Vo658FKgyBSO0VKj1j4kOkxZ4dnUP1IuiTb/l7+HrQSJJA1MqPRbWITXfppfnlFw9HdEu
	d1vjPOIjxqbnEVcuDqf2xlVP/gsVJSRN3Co/o5qUOWz++veA7khwMItmXfaMSbrRuB1cOuL/lZ4
	BhuK/58cPKQ27BE498/vOIWquHVNmwXA1YZ8C3OX2payPHoKnKOifBPJGT/KUbwwrJLPXHzSi+D
	xAfVRxAgNNKY90DZGnUFyqVeUNyggEcSWpUomAXB/qXYaMSm18LcCWCIWYToNBoSH0T0i4pzpxL
	/HBbuxOIYoSlsSY6Uxv3Jdu9WlQ==
X-Received: by 2002:a5d:5946:0:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4ec1f58441dmr126170f8f.14.1797466667338;
        Wed, 16 Dec 2026 16:17:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:46 -0800 (PST)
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
Subject: [PATCH v8 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Thu, 17 Dec 2026 01:17:32 +0100
Message-Id: <20261217001735.3242899-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001749_706980_82AC4B67 
X-CRM114-Status: GOOD (  20.55  )
X-Spam-Score: 1.1 (+)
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

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
which keeps the existing SoCs unchanged, and use it for the regcmd_count
sanity check as well: the PC_DATA_AMOUNT field holds
(regcmd_count + scale - 1) / scale - 1, so on RK3568 (scale 1) the
count is limited to 16 bits rather than 17.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  |  2 ++
 drivers/accel/rocket/rocket_job.c  | 22 +++++++++++++++-------
 3 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 6ab62b08d..c0ac7afc6 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,10 +18,13 @@ struct rocket_vm;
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
index a90342fec..5a20b166c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -279,11 +279,13 @@ static void rocket_remove(struct platform_device *pdev)
 static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
 };
 
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 6a4cc1f58..570e536f8 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -24,10 +24,13 @@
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
@@ -73,6 +76,8 @@ rocket_copy_tasks(struct drm_device *dev,
 		  struct drm_rocket_job *job,
 		  struct rocket_job *rjob)
 {
+	const struct rocket_soc_data *soc_data = to_rocket_device(dev)->soc_data;
+	unsigned int max_regcmds;
 	int ret = 0;
 
 	if (job->task_struct_size < sizeof(struct drm_rocket_task))
@@ -106,9 +111,10 @@ rocket_copy_tasks(struct drm_device *dev,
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
@@ -135,7 +141,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -161,8 +167,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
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
