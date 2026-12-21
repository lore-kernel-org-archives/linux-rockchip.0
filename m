Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0BD606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TGpznVsu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MHKmJqSB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9gjpsW5ZHEON0xtJHP477NUNQ9dc03YhcjpndyyF/SY=; b=TGpznVsurVMC4ay8xb9L7kU/gM
	VjetUU8Y68Tk2Dv2lrL5DpkVws9iTzKIkeAOEHpbPFgscvmJ47q9C+iVA8Y11OY+chzZ/XKFv31MV
	LXFmXd3kt9StidsS7TbL79dhBnZ/QeVu3/FfZBiyZwBeHW20cf06DDeH+LNGAHLAU0sDe+Mu+Hgqg
	8Omo8dQ6qSHQlpW61w1B294Jp88WpqLJP2Z3mR5rmBBsufytJRKB/T2Bh3Qp8R4y9PRXt/KGAcm1n
	parDt5CvsZyP217WZnyLCmq5ctHGWg3gZ4KRPYMFpzzd2PBA3tUwNzK5nu25KdU7y1fpCyfTuUeVx
	G6q290RA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZW8-00000007Zxh-3WX5;
	Mon, 21 Dec 2026 09:17:16 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUf-00000007YdF-2O2Q
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:16:01 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so3005483f8f.0
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844544; x=1798449344; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=MHKmJqSBiK9HGWhQQagHefg3se3vu2gMtCJD5kL3BF8q0cOL8RIYTSU1Nsv2V/d/a1
         wlRReKmr78RF6CTtHsxiWUoUe0G8JlGFEFTISbKm/buuwX+32R2ryB5pA5NtGelJyOcW
         ltQq8ZPkxXlrBVaihssweSrZ605kSoUU6d6tTVGFnjTDr8ZrD+U/PBE+t7837vDWvsQG
         0mYswrGS1oyaq5YyuE8Jt60hygeBlkuLHmSgIx7J/F5RaHndI+vvxzy89UOb60qmOAyH
         bzOf47Bm4Y4a/n7C4+kVhjI4Bs8p+XQ4uYV601f+r2kA6k5fyo2CexOX81wls+fKVJ8P
         6I4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844544; x=1798449344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=GYW9GnjPAehCSN74noItsS9xN1UwuibZBmvWIcXWYomA3bi4Dx+uf9prcd5+5LHTCg
         j252W5FTpNm2Ei6695EL/0IFgacQfA/lAwDBtHrRsC5mFd/2br61FcSAwl+k4yfbh9hr
         AFyk7XjIj/4mkBYJNGRD7YYWjhBqoV7Lezy+ju30xGn7FMu1t4/E42ObEtoWHOcOrJlC
         cBUgmKXL5MBB3EXMSR7hzivfpX//jzqmZMh95csKdsEAtKa5nsDkNov1vSNArB4jJToR
         NulJEVL5oM/wTMXM5EfgWJCjJJi7tsiGG+ksKy7W4jL0iM5+UWdnR0iWWwlOtkUmVIRR
         auhA==
X-Forwarded-Encrypted: i=1; AL+hErEcqHkNgbTnfg9ZQAkdLHpIvv9meFlGUmj76UuOnV1MHvjyyyFTh1lTPBRb8g2CV4+r+0zUyIYtDS47p/zoSA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHchVSyXpgGHSmZMqA3+8Tbe9OWdiqpLgjhT0R1hWrowVgFJXUh
	5LuHucHnqXlgz/GeffC8AGlKPC/qWhXZvBcE+I0C1C0Wc3oWYFZKgzsw
X-Gm-Gg: AZFdTZdYUq1VVJu7TSklQE6J/rCanKV9PJRaiVkEpr866Zq9b7bsOjuZb+1dt91fIEz
	svv9V4hVPdIanAx+lTXm8iw0ep/5OiQwFc798XIC40BdHamxjSZEL2wf2sBhMirH6Ow5R+N5Qyu
	mcUaVLPIFd6hBPZc9Jz+JLhm6w3zJrJIwp0LxEiZv91V3oBNb6d0JDE1Hlxaeks9AGV6IgFeLrd
	XsDcWNCCk+WQ8VzulbOCRXhm1fUgKsTdBi4GuX4TSOibbR0ZhGLB8RVxaAwL8FLoV5E+zmFn/qj
	784qpOZ2En1QQ0Gd249b0wZZ0UjRrC1tll0aXDDu1tFvKeB7O//8M2xP54Zdp5kt4TpbOakSYVe
	cc+7e56+NYBa89pewo51XN5pOwWQcELI2zlAoNMiSO5bisfTF6hzQUwvCJ8A+fLqgSnqVOTjViE
	nzdR9Hgr1n5ok06fF8UtmZbr7zcqKzFPk79A51LrISu26UrQ55sEKupZ4HM5yLFXOj0wEn4Ad8U
	akpGJ07pzdH7CKSSEeirUsYbmGOiWtslj36X3Gcen8khGWGhHiwLwNAKJDVtOEQfMK9lz4K2sZy
	LG8VNKoVhZjUoKxR8Ip6rZ4uZuYYuy9sIN/TWWgZxfzJ0aqxhI94rQE0ZHeyPpcwMq51bkPveCU
	IGSQOYp8xBRSY3f7e45Hl9REWN7AWBdLv5sH9meSPEA==
X-Received: by 2002:a05:6000:2005:b0:4ef:a36f:ce5b with SMTP id ffacd0b85a97d-4efa36fd4edmr7165815f8f.15.1797844543830;
        Mon, 21 Dec 2026 01:15:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:43 -0800 (PST)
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
Subject: [PATCH v10 06/09] accel: rocket: Count the RK3568 command stream in single entries
Date: Mon, 21 Dec 2026 10:15:35 +0100
Message-Id: <20261221091538.17135-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011545_729860_4C8EEF30 
X-CRM114-Status: GOOD (  19.52  )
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
index 39c5f43d8..64efd74a5 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -287,11 +287,13 @@ static void rocket_remove(struct platform_device *pdev)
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
index 83b74aff2..851166af4 100644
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
