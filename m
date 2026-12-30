Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217C7606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G+RtNJaC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atuZzN2k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/SdW6vypVJfUQtM8CpnbNyHwAiwJMl7r7B56URXRXak=; b=G+RtNJaCalXaEiXZTOr3+4M2r7
	myXSKodfxEbzGKQ2PMmucQrhXs16zpYsYWmz3/rtmIElpQmchsnC457pDDCHBJlDyUgmfk4vXANEL
	ya6PO2zq/UhZa6QI+7dlFtsGQrlWYoSALZ1wWl4BKJ4tNtihXWTOevxMZInc0oqTv8C7gMbB+u2Ei
	Rr8DqdlrHuMpHjkySdPHBrKuWLf32XIriEDfXAJ6N5HBrJkRZwXhWOp66y4oY7OygmoqyfMd0taYX
	EFOa3CGGnifsA13z53h9rQaFh1o1kLH+ahQbSCB9JSZKzLRTuWxVmPNx5hJBERy8qaiggtn80ylCM
	3QaWqbEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirBt-00000005SJr-0lXW;
	Wed, 30 Dec 2026 10:45:57 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirBq-00000005SJ2-36cU
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 10:45:56 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1c00498b978so4021542c88.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 02:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627553; x=1799232353; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=opnA31L4ZjYYnNfUrvnYPxksnCTiTkGbT88t8DnBiaU=;
        b=atuZzN2kaR0WxQIqq5KBNpWwQ1syxUjBXHMMBv3Kax8V0rLwW7m9UxtZoiox4VCqYc
         cX/g7lXrKetwZQMDWnShhhq2uf2b71BuW6Zexu3m807YVtbP6wFEfmGwsbSnPJqMLMOA
         /EWtQi0yd4FrnFpUgDYsGXObICte8iyQF7nAxKE2mTTZHVLSrva3IKazJwyuQHXd0Oxe
         +fZcom2zKk1N+gGHaeIJr8orWBk+tv9bF2so6X095e1hqmkGK8SfNLEVCgAorz0ztHAP
         JjPsFkAj6eiBQTAWw8xL9ZPgIPuLD9NjthWoFRXAozx8y18pOe7d/jbAl/TTkBXBKn3z
         NAvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627553; x=1799232353;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=opnA31L4ZjYYnNfUrvnYPxksnCTiTkGbT88t8DnBiaU=;
        b=YMgOllhUfsfXRO8/yrmn4jkGOmlGB8/Wkc6tG9+pcEfsQ5TjTd18LInieUy+9QRmLi
         J2Q6CiSElMQdJrJhANVSam3FMEw+oXtZF5bqO37xyNIs4VJzQVUnK/pxjFqIDx14+l30
         pNJa6SjQqIWQCYLTySXS7g2EBKoPUaCW3gG9kIeJEK9ZTrSdpXDFbZMeQQk6pIzcFre+
         XuSND6oFzgFXhKr+6JGeYTJLOHzodblLqkq34Ai45pYeVWuREGg/+ZGPTJwQUQUq/IYb
         5uDvOAOsBmhscCjtJML0uQx/YDtFASz33QVuFg5TFyZJnSUFn0ulJ5hK2hdYqeBydMSe
         /uyw==
X-Forwarded-Encrypted: i=1; AL+hErHYprnNUzgaqEbrNJbA8Nwh1gERZX6ukcpCTZbjiwM+b68fh38wfm3Xl1pUeLH33txlUTK2Um6aYURqTOoCCA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF+75bemBk7BE249qzsw4TREiqKnqzTlcqdGQsgV74dm6FkGXYC
	9FJ75Baq3hsvf15i1wJchPlz3NZa0Moo5h/fvkpn3zaX0SHCvOBlrZzi
X-Gm-Gg: AZFdTZetEBeL63/5inFOwx0Uqc3PT0/4ivPwkNNT2pi5nTSgt6Wt+MKQEaE4djhHTBP
	2MCwuRNbWYFqC6/KX6gTWKoFgTUpaXbjYgx9Xaj4g7CeqFMdMPw8GqK3yhfmAjOco3bjcIuzNl4
	iNZRbLfLfWaRCelfeVAKwZqz0LfiQ+EpqeFXiQYmBkNkNa2cnHpu3Nludc1ubDZPi0CISqJf/5h
	L7NVZ+3li9bEyBmCsua2V0JBhFPqmWrZo71oJ8suC9+64U+uiXhAAJRTGWtC+xSS3QwhCLtlsJy
	LV0bH4cxxHVA31HGhrwbDgszdPJiiE9JFLO+lvYxfC4SCKU7MftiatTDdpfA+5fjqJPSCMShyow
	TsI+rYH++Dwt0bs57XBwjR52R353al9iuZ30SlmpXJa7mdgqoIKrbq54eKcAf8EBoy2Z5nWoecC
	bkose0o0rx6L8bK7xfMVkY9u9QZsjLA5xRveaxFGzkL2L0La9AuJtDiWxlmDGkK/39Rb5WyZ5ob
	TpMG34A6LritQPfTyHma6OpjHPpV8Hv5geME6SsH+GdYXH6SoOh/I/8Hu8Go1mHGGWXie9JNo2P
	zpqIuK9lLSxTMC9dd8Gs3wiJYyNBTInXy6KH1zo3znoGI8nufz8n6FzIPDLO2zyYCTmkcvCHcpK
	0qL1jCeecWTG7ycBq
X-Received: by 2002:a05:701a:cc85:20b0:1be:6443:787c with SMTP id a92af1059eb24-1c9b581540fmr20368936c88.2.1798627553174;
        Wed, 30 Dec 2026 02:45:53 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm98868292c88.6.2026.12.30.02.45.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:45:52 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Weihong Guan <weihong.guan@gmail.com>,
	Alex Bee <knaerzche@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/7] media: rkvdec: Fix the HEVC reference picture set handling
Date: Wed, 30 Dec 2026 16:15:45 +0530
Message-ID: <20261230104539.7ba549ebbc8e-utsavbalar1231@gmail.com>
In-Reply-To: <cover.1795217229.git.daniel@makrotopia.org>
References: <cover.1795217229.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024554_793194_1C9F66F4 
X-CRM114-Status: GOOD (  25.31  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

I use this series on an RK3576 board (v7.4). It fixes what it says, but
there is one more way past the array.

rkvdec_hevc_prepare_hw_st_rps() reads num_short_term_ref_pic_sets twice,
once for the allocation and once for the loop, without the control lock.
If another thread sets a bigger SPS with VIDIOC_S_EXT_CTRLS in between,
the loop writes past the end. Growing the RPS array at the wrong moment
is a use after free for the same reason.

With v7.4, your v2 and KASAN I get this on the board:

  BUG: KASAN: slab-out-of-bounds in rkvdec_hevc_assemble_hw_rps
  Write of size 1 by task replay
   rkvdec_hevc_run
   rkvdec_device_run
   v4l2_m2m_try_run

The patch below holds the lock while the job is prepared. With the same
change for H.264 and VP9 in my tree, 43606 jobs ran clean. I could not
try RK3588 or RK3399.

It applies on top of v2. Feel free to fold it into v3, or I can send it
separately. I can share the reproducer in private.

Thanks,
Utsav

---8<---
Subject: [PATCH] media: rkvdec: hevc: Hold the control lock while the controls
 are in use

The HEVC backends prepare a job from the current values of the controls.
Another thread can change these at any time with VIDIOC_S_EXT_CTRLS:

- rkvdec_hevc_prepare_hw_st_rps() allocates an array for as many
  short-term reference picture sets as the SPS has, and then reads that
  number again to fill the array. If it grew in between, the driver writes
  past the end of the array.

- The reference picture sets and the slice parameters are dynamic arrays.
  When userspace sets more elements than before, the control framework
  moves the array and frees the old one, which the driver may still read.

Take the lock of the control handler before the first value is read, and
release it when the job is prepared. The control framework checks and
stores all values under this lock.

Reproduced on a PC with the code of the driver, a second thread and the
address sanitizer: a write past the array and a use after free. Both are
gone with this patch.

Fixes: 3595375c2301 ("media: rkvdec: Add HEVC backend")
Fixes: c9a59dc2acc7 ("media: rkvdec: Add HEVC support for the VDPU381 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../rockchip/rkvdec/rkvdec-hevc-common.c      | 68 +++++++++++--------
 .../rockchip/rkvdec/rkvdec-hevc-common.h      |  1 +
 .../platform/rockchip/rkvdec/rkvdec-hevc.c    |  6 +-
 .../rockchip/rkvdec/rkvdec-vdpu381-hevc.c     |  6 +-
 .../rockchip/rkvdec/rkvdec-vdpu383-hevc.c     |  6 +-
 5 files changed, 49 insertions(+), 38 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.c
index 80df05bacaeb..8026d1ac2444 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.c
@@ -442,42 +442,52 @@ enum rkvdec_image_fmt rkvdec_hevc_get_image_fmt(struct rkvdec_ctx *ctx,
 	return RKVDEC_IMG_FMT_ANY;
 }
 
+/*
+ * Returns with the lock of the control handler held. Without it, userspace can
+ * change a control or have the array of a dynamic one freed while the job is
+ * prepared. Ends with rkvdec_hevc_run_postamble().
+ */
 void rkvdec_hevc_run_preamble(struct rkvdec_ctx *ctx,
 			      struct rkvdec_hevc_run *run)
 {
-	struct v4l2_ctrl *ctrl;
+	struct v4l2_ctrl *decode_params, *slice_params, *sps, *pps, *scaling_matrix;
+	struct v4l2_ctrl_handler *hdl = &ctx->ctrl_hdl;
+	struct v4l2_ctrl *st_rps, *lt_rps;
 
 	rkvdec_run_preamble(ctx, &run->base);
 
-	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-			      V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
-	run->decode_params = ctrl ? ctrl->p_cur.p : NULL;
-	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-			      V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
-	run->slices_params = ctrl ? ctrl->p_cur.p : NULL;
-	run->num_slices = ctrl ? ctrl->new_elems : 0;
-	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-			      V4L2_CID_STATELESS_HEVC_SPS);
-	run->sps = ctrl ? ctrl->p_cur.p : NULL;
-	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-			      V4L2_CID_STATELESS_HEVC_PPS);
-	run->pps = ctrl ? ctrl->p_cur.p : NULL;
-	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-			      V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
-	run->scaling_matrix = ctrl ? ctrl->p_cur.p : NULL;
+	/* v4l2_ctrl_find() takes the lock, too. */
+	decode_params = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
+	slice_params = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
+	sps = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_SPS);
+	pps = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_PPS);
+	scaling_matrix = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
+	st_rps = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_EXT_SPS_ST_RPS);
+	lt_rps = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_EXT_SPS_LT_RPS);
+
+	mutex_lock(hdl->lock);
+
+	run->decode_params = decode_params ? decode_params->p_cur.p : NULL;
+	run->slices_params = slice_params ? slice_params->p_cur.p : NULL;
+	run->num_slices = slice_params ? slice_params->new_elems : 0;
+	run->sps = sps ? sps->p_cur.p : NULL;
+	run->pps = pps ? pps->p_cur.p : NULL;
+	run->scaling_matrix = scaling_matrix ? scaling_matrix->p_cur.p : NULL;
 
 	run->ext_sps_st_rps = NULL;
-	if (ctx->has_sps_st_rps) {
-		ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-				      V4L2_CID_STATELESS_HEVC_EXT_SPS_ST_RPS);
-		if (ctrl && ctrl->elems >= run->sps->num_short_term_ref_pic_sets)
-			run->ext_sps_st_rps = ctrl->p_cur.p;
-	}
+	if (ctx->has_sps_st_rps && st_rps &&
+	    st_rps->elems >= run->sps->num_short_term_ref_pic_sets)
+		run->ext_sps_st_rps = st_rps->p_cur.p;
 	run->ext_sps_lt_rps = NULL;
-	if (ctx->has_sps_lt_rps) {
-		ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-				      V4L2_CID_STATELESS_HEVC_EXT_SPS_LT_RPS);
-		if (ctrl && ctrl->elems >= run->sps->num_long_term_ref_pics_sps)
-			run->ext_sps_lt_rps = ctrl->p_cur.p;
-	}
+	if (ctx->has_sps_lt_rps && lt_rps &&
+	    lt_rps->elems >= run->sps->num_long_term_ref_pics_sps)
+		run->ext_sps_lt_rps = lt_rps->p_cur.p;
+}
+
+void rkvdec_hevc_run_postamble(struct rkvdec_ctx *ctx,
+			       struct rkvdec_hevc_run *run)
+{
+	mutex_unlock(ctx->ctrl_hdl.lock);
+
+	rkvdec_run_postamble(ctx, &run->base);
 }
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.h b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.h
index 32f192743c8c..1c0627e7dcb3 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.h
@@ -83,3 +83,4 @@ struct vb2_buffer *get_ref_buf(struct rkvdec_ctx *ctx,
 int rkvdec_hevc_adjust_fmt(struct rkvdec_ctx *ctx, struct v4l2_format *f);
 enum rkvdec_image_fmt rkvdec_hevc_get_image_fmt(struct rkvdec_ctx *ctx, struct v4l2_ctrl *ctrl);
 void rkvdec_hevc_run_preamble(struct rkvdec_ctx *ctx, struct rkvdec_hevc_run *run);
+void rkvdec_hevc_run_postamble(struct rkvdec_ctx *ctx, struct rkvdec_hevc_run *run);
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
index 88e90c438eb9..e11c7b1b7e1c 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
@@ -555,8 +555,10 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 	assemble_hw_pps(ctx, &run);
 	assemble_sw_rps(ctx, &run);
 	config_registers(ctx, &run);
+	reg = (run.pps->flags & V4L2_HEVC_PPS_FLAG_TILES_ENABLED) ?
+		0 : RKVDEC_WR_DDR_ALIGN_EN;
 
-	rkvdec_run_postamble(ctx, &run.base);
+	rkvdec_hevc_run_postamble(ctx, &run);
 
 	schedule_delayed_work(&rkvdec->watchdog_work, msecs_to_jiffies(2000));
 
@@ -567,8 +569,6 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 		rkvdec_quirks_disable_qos(ctx);
 
 	/* Start decoding! */
-	reg = (run.pps->flags & V4L2_HEVC_PPS_FLAG_TILES_ENABLED) ?
-		0 : RKVDEC_WR_DDR_ALIGN_EN;
 	writel(RKVDEC_INTERRUPT_DEC_E | RKVDEC_CONFIG_DEC_CLK_GATE_E |
 	       RKVDEC_TIMEOUT_E | RKVDEC_BUF_EMPTY_E | reg,
 	       rkvdec->regs + RKVDEC_REG_INTERRUPT);
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c
index 2a239114759a..8327a70e248c 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c
@@ -600,7 +600,7 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 	if ((!run.ext_sps_lt_rps && run.sps->num_long_term_ref_pics_sps) ||
 	    (!run.ext_sps_st_rps && run.sps->num_short_term_ref_pic_sets)) {
 		dev_err_ratelimited(rkvdec->dev, "Long and short term RPS not set\n");
-		rkvdec_run_postamble(ctx, &run.base);
+		rkvdec_hevc_run_postamble(ctx, &run);
 		return -EINVAL;
 	}
 
@@ -609,13 +609,13 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 	assemble_hw_pps(ctx, &run);
 	ret = rkvdec_hevc_assemble_hw_rps(&run, &tbl->rps, &hevc_ctx->st_cache);
 	if (ret) {
-		rkvdec_run_postamble(ctx, &run.base);
+		rkvdec_hevc_run_postamble(ctx, &run);
 		return ret;
 	}
 
 	config_registers(ctx, &run);
 
-	rkvdec_run_postamble(ctx, &run.base);
+	rkvdec_hevc_run_postamble(ctx, &run);
 
 	rkvdec_schedule_watchdog(rkvdec, hevc_ctx->regs.common.reg032_timeout_threshold);
 
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
index e7ce73f94b48..d597bf61bec8 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
@@ -557,7 +557,7 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 	if ((!run.ext_sps_lt_rps && run.sps->num_long_term_ref_pics_sps) ||
 	    (!run.ext_sps_st_rps && run.sps->num_short_term_ref_pic_sets)) {
 		dev_err_ratelimited(rkvdec->dev, "Long and short term RPS not set\n");
-		rkvdec_run_postamble(ctx, &run.base);
+		rkvdec_hevc_run_postamble(ctx, &run);
 		return -EINVAL;
 	}
 
@@ -566,13 +566,13 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 	assemble_hw_pps(ctx, &run);
 	ret = rkvdec_hevc_assemble_hw_rps(&run, &tbl->rps, &hevc_ctx->st_cache);
 	if (ret) {
-		rkvdec_run_postamble(ctx, &run.base);
+		rkvdec_hevc_run_postamble(ctx, &run);
 		return ret;
 	}
 
 	config_registers(ctx, &run);
 
-	rkvdec_run_postamble(ctx, &run.base);
+	rkvdec_hevc_run_postamble(ctx, &run);
 
 	timeout_threshold = hevc_ctx->regs.common.reg013_core_timeout_threshold;
 	rkvdec_schedule_watchdog(rkvdec, timeout_threshold);
-- 
2.98.0

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
