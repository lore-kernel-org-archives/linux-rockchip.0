Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DED2606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uw/aApDo;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=o+D7B9+c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jP7XCx86
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9gypR+X0wOOfHHBdgBArSLC6evF30D+N0njy4HeundY=; b=uw/aApDoAq10vNpqQWTrbAOx1r
	/genITr8SIOClGsAKalFThaS3GChApq19XPudAlW+FYIP4ZnEaVz484u8N10AD0IgGdeg83H1CfN1
	DYehwzpQAYDGuqMjVrYBKwDnmEVz6uHfVHxnjdW8jIFvrO+cOTjhfRvGKV2gN9ytDA2Wx4R+Yeh9k
	7caTW9j5R9aqk5UiggPXW4grTdl30V5Zwh2PEXhmL/fkKOyxqKv9AjP5ldbzkJz6tQa1a1pY3SIwZ
	ItDYIHCLFld3g6LAfvIYPfGD/GAqI12uI1d81HH2LZI/Dx+RYVgH3ZDsyQwFQNY4nYyA7uJ8cr2QN
	KXrf0yWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdljC-0000000DF4E-24vH;
	Wed, 16 Dec 2026 09:55:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhx-0000000DDdl-2r33
	for linux-rockchip@bombadil.infradead.org;
	Wed, 16 Dec 2026 09:54:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=Yec566VkzuacjpDoKIjB74XXutoqbJ+QctFiTIIm8pc=; b=o+D7B9+c5NWhihrDXOOfbS/lJl
	EYe1I8NIQyjH9IWGiNyh2jvehHmQNbVA+LrwiU5iQfQwuntZbyKBCKFWd72Fzv7/kNdfg8EXjfrYI
	ecd1YOZWVIWi3UGnrguj6k9yXV3Dj7i/PDPWt85jU21EnJ9NRynBPRnZjQmAMNqZXhbyskj9CVvsr
	F0uxEXktOZQjMZM6w+DB45E7IPS0KJhm2lr5v5EuRfnBcvkaPjVJOxgEbaFs4HvSxAMGuz9G6+2ZK
	liR9DWNoKjSaSJA312gS5KF/in11qH8+wQhU8prU74jK3tZsgL87wS30+cGj7f2937QCu4bmSFXRt
	383TxpzQ==;
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhp-00000006ODa-2OFs
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:57 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so15447525e9.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 01:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414831; x=1798019631; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yec566VkzuacjpDoKIjB74XXutoqbJ+QctFiTIIm8pc=;
        b=jP7XCx86kEGdVbWL7ATiqWyDA+PFOWA/Xc071TA7oT5/0CqDsyL0GV6jldqAk6vZhL
         wexBQ3ZG+/wru7mUDCqcr9zceu5GN7IkxAGtGqYZtG0bHznr/eA0VsbEAMb+p8rKdJTt
         +Zf7opc1XqbHpKiBh1vVrJSeNYDFkX/WT/B5y62n1mnN/GY8z1l+vvVq4eFR9IL4J/jW
         AzsQQ/HXwEzgNn8ulipzaFBv2jYthkSP7m0UCMIkpwhB/Uh+UZM+DRYJc6bjejm/+Q1P
         QVvYTbMt56Ia8atFvncIWTjWcyBwHBKNcP1mGXv6l/babjq4NYqmoHhCF53edIUIniJH
         JrJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414831; x=1798019631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yec566VkzuacjpDoKIjB74XXutoqbJ+QctFiTIIm8pc=;
        b=jx+k8gE73OvlK6G9HLJGyIpifuZaNebz2iXMGhZiyk5Ph/+YTjhMA3XYe6Fxo/w5Rk
         qjRptyL1RFnUxnZcBY29O+gRSgorXrPcbXbFQOypxbD3mmPj28KPy2eeG7+MUJ0iEJFA
         1/ceCs1y5joa7VxiLA2z7YpjwBYJmQiRMRdDpp8GMNe/4oja+Zt/biW8HCPmwKwOv+ZN
         nQCWK2uArmOJEf1yk/zwn4+UoEsfBw57ki2Vu84X57+FFXZcsaG4FrohhdWZ7l9Pnlmx
         9VdRYAXZWlEBNIstjkH+T9p/A47Z2X8Tj0VcuJTXH/9jIl1sD39rJRumQTiL/vGLwVbL
         y81g==
X-Forwarded-Encrypted: i=1; AL+hErFcGCu6W3dhOCda1xPPiNNRSnZvVbpRMJjl4r+CvzYlw3NVfAAmWe5DYWJuAfZ73XKvyh7Db9pEBMABGHcqCg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHP8s10s0F3DRte1CNpFXXqcJZupwhghJ8KpF4JBnHeNI0KyFa+
	85+ve5S3ID3y4lXIzEy0XCxw2O5pWuWgzU2zltohf6i7V55/NbQMGdYc
X-Gm-Gg: AZFdTZd9laGy4ztOAMCx6Xgqbl+/XENd9mqErMoqDGLQs2VCTMQx7gqRQoZ+tq6EM9g
	tPPiALHlgOtrtl6MmkBpc3v4/WrUDhS+jtGDKvBWJTExkY72qGD3XxobrUOSosDJRdJu+XWaZWd
	syqhguSaT43UPpRN1kZ+6upwljMRkfJQKjJ9Z73BgHFpwtZt/ZEnuggspwsFOS/53ibD9JUl2b9
	2lYDrVQvm3tQ8j33hb28wmzFGnNVY9d6yY53QOOH+a0tLPCCi50eTqrlckhcDihNcFvwV6Np0uQ
	OsZcOZUD4Zrcsf+YNTUHcj8Q+mOKuTQJbcCFv3qhOgelTk/OMnT7nSnJ7Lg6SzsBQMlvewwIZac
	gP4Tr9JKgYLfiFgkxoxsiMBrwbXPRn7ENrBhqkOxI6tdl9+4Kc+Ro+yZyur9tE2pTSfF0p2J96W
	Lrg2yV8a88FJPH10MdkCI5oKMD/xQSjUQkFcwyOAbS8KYd4N8zIEFZZcN9PKflMWq5xin90oPNw
	PcPNUBwuCILvuTHlZa2SzLVbLgTrHH5Vu+0nmlJk6JaWl5YQSCafutzcuLH25jwg7EYJc9K0ktX
	NuWMDouG3gj2jQDQhw+7X4hz+3b8TiNg95dt5BD0Bp4YNBr3TzJFTqn9NpZwYwRg3rnuEDBoRRX
	+G9NGsLS/7Yo/LcApgoiI
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr32991765e9.10.1797414830805;
        Wed, 16 Dec 2026 01:53:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:50 -0800 (PST)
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
Subject: [PATCH 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Wed, 16 Dec 2026 10:53:40 +0100
Message-Id: <20261216095343.2504526-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_095356_373904_F14F7A1D 
X-CRM114-Status: GOOD (  20.06  )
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
index 3754cb30c..c4d1e815f 100644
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
index 76d7c7d75..0e818ba14 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -268,11 +268,13 @@ static void rocket_remove(struct platform_device *pdev)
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
index 79570bdac..d37a235e6 100644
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
