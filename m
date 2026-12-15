Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37DC606A6AA
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gi1wm5L1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egiy0J5z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zDcvroNmyKAG6Kl7OeeJngKxXFYfjOriIz2RP/RtEao=; b=Gi1wm5L1NbBYY+1uB1h6HgrtUQ
	3lMMhUHo7C1sSnA3Gk0jbwsgLTItkc3cb7gmsXkyC8O26WGOEI8U3iSt5+xIIEVOul4HSX/Z+j0WL
	sLftBDniKCAGHgDMCzcJx/YZJU7Q7l70NPMgs5ZRXnQVXAcCJEWCvdgGnRW+gvJR58QN48uLrpyp8
	XC890Ovz/+EKOseS0QVfI1k1Fie/hZTmhisTXD2Yj7nI8AD99ZQZM0AOEWIgMfeguzAC6vBgluLC1
	5ast3mM1HwfWP+QO8KkL3XwIiO6rx5ZXzJngJAAjmwCI+FRz6lNVV32lCMH7GpvfpjHsYLXq9E6z/
	3jekY11Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0h-0000000ACni-1ZME;
	Tue, 15 Dec 2026 10:43:55 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0U-0000000ACVq-1lru
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:45 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-492690dd5daso466051f8f.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331421; x=1797936221; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QcvEVYzRgpz3bd6gA0+mIfJgDBj45351KZNem5akkIc=;
        b=egiy0J5zii4vHYVzzW8ey0z5SOqWqHoxdUH8jHjEDyTrFPGiBrZi+g4WNE2nvlfLj3
         pnX1ooPDhoWjzO1Xhe5DvH6WbtaM39XboC1F98U47D7d2vG+4z5VVkCX7SYNoQDjW3KK
         LpIAQPY67FoyNC6HVCpzTj+Z/Zs0NHNx4T7f/pqRKCvao97GYVHBAyBVsyUxYvbjfGDY
         YL9u5jobySrd8MXzfQGzo6xGLA5khjrvmSi29GJPlFGqAkSGFQqs08c3df6IBLX+RReQ
         0kbirPU6bsQUizbfFLNwk9eTobdEAhu6SD+SF4QHD/zAUKw5f4YXKGQBDe+NbPbHMell
         jvfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331421; x=1797936221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QcvEVYzRgpz3bd6gA0+mIfJgDBj45351KZNem5akkIc=;
        b=mNSaYfjf7K6f5gZSWBF7K/T8DYUUNkvT6Vl7mTiXL9kAF3oem6vm0DSd9un0yVKmF0
         zk/NaNqsbVvef4Rut8yxNKtPB7X5/Y37+uOrtpN2YHW+vpAgN1J5KAnWiAG4IBB5dWit
         cLsLM8va+m18Cv8a4pZB9KGZoZ2yQw+3Ivf+HlH1Jws5IHQaNfpNu35q7Ookio6iNPZC
         IHTleRBPjkNvxBPhr+QONW48YM9yA7J42X2uOKM0Fty3g1IIYzAvBglCLJa3RNhoqldL
         /ZMtUKKLWgArj/iE0PA6r+v1zRJ9JGYXZ6EFHohWq+5LY/tNN9fJ8TjQY5YIeqNP+Ct1
         E/EQ==
X-Forwarded-Encrypted: i=1; AL+hErFbB+orZe3WMK6XtbTTdhmp8Ftvw/wvUIYGJMKclFT2V1tocBiXrYvuzzzS4bgGFhAtGomAR9c5VBCYqRgrsQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFMzrFbZig966wD1N1PnFefp0BOctydI7EiGuTzGb1XcAxiU58q
	9s7ZdcHE9D2rK/bo4fiL+HIdfIBk1pYiLp94sSSaGULwce6HJapesVf5
X-Gm-Gg: AZFdTZcbYKGPHVNptD/R7GSFz8XlG4S6OeAR/t1Cf0ZFWw3UJHBl473dBD6t1aNr9H3
	4+279otdfu3OLYymWOkGPmmN7iMrRn5qXzBEqusGqNKBwFeqlgxRF8glJLz3BnVKQfVm3kmm1K2
	FDqQ0D15WhdXzOHDxlskTC+e8RBMtEZvz2zSZlxxNIoMiLlEXMc1GHMYwhsfiX0cDEye/TA9dZb
	tc4gbWgA92N/6sdHvAdQKh31DE5YEM5b2jJYHHkYTs4khqMmH9V4um9fsnjxWa/FsQQ7riN63HE
	/8O6l5CiefzMYXpWXOirDMIW9myVKeBX9vMtUa1Reb1AjdpC2QSZ1ocs5OvWn94wtvwvZvJDdIt
	ahNMnG0MqwdQYULEtQJPY1177WQGrLeZauDgz5iw0yQW8pAKC0PXuLao4vEf+f6yd2kh8+F6Wx6
	ggiPpJXqpWwvFsWg6zxX73oaW/8Ed7BWD9rzdYpfo4wQ2hjdKrgMYnHAVPpFzXlZsM7cuarC1vX
	5HOpxByPnXZ9ptXWCiUJXIZp5ZsN73H3dV1XmUd+cCwG0DwDjVPGhLH4opzDgTYHqDiOIo3c0DL
	bt+rigwwmTboTI8wACqas7If/yBjEdvh/M2JF3Mj5IV1nc2aVgpHWQe0UGSA2mkCYnG/borlggk
	=
X-Received: by 2002:a5d:5f95:0:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4e5582403d7mr17875493f8f.9.1797331420684;
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 09/15] accel: rocket: Count the RK3568 command stream in single entries
Date: Tue, 15 Dec 2026 11:43:26 +0100
Message-Id: <20261215104332.1959585-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024342_546043_2EEF9325 
X-CRM114-Status: GOOD (  15.01  )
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

From: Midgy BALON <midgy971@gmail.com>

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
which keeps the existing SoCs unchanged.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h | 5 +++++
 drivers/accel/rocket/rocket_drv.c  | 2 ++
 drivers/accel/rocket/rocket_job.c  | 6 ++++--
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 5a600bec2..f3062ae0a 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -25,6 +25,11 @@ struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
 	int (*noc_init)(struct rocket_core *core);
+	/*
+	 * PC_DATA_AMOUNT counts the command stream in units of this many
+	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.
+	 */
+	unsigned int pc_data_amount_scale;
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index cb1e16bc9..9f567082c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -279,11 +279,13 @@ static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
 	.noc_init = rk3568_noc_init,
+	.pc_data_amount_scale = 1,
 };
 
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index ccd46ad59..8c4d04880 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -135,7 +135,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -161,8 +161,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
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
