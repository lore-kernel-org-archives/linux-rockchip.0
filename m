Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A05B606A32F
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 06:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MRemjOB5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADFLH3If
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DvYUD0t2RnjaY2+RZ4Gs00Sz4LMY/NQeN6cMDJvnkC0=; b=MRemjOB5RA0n2SNtEW8qfH4Pxe
	1TJZAjY+O+BrZrOFciecdB2j++rUWrcOlmN1CvbuRB+bZcRQf4vb2d84zW4Rt+P1JSnTTrzQuku+9
	oFj9yX8TufTLd1O2yspyN77Am4PkLGeOdd6uhu2UQPbMJ8CN6GOqmH5zhMO3/CaGn561uJjFRkkRI
	go0Zg0SCOctVLZx6owWN7CjcBNuJC3VU2h5VJEspukPdU816vKQrclZ1+iBcgKuktJupnYD/hTQAE
	TDmeiAyEFOfwBRD7MnZWTExUJ5GuZL4VDs+GYEWmdjOHBRAcWUEksTqPNm3GUoZSeXHg2Ah8zsVJf
	wKcLifAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMvp-0000000GpJh-2MER;
	Fri, 04 Dec 2026 06:38:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMvQ-0000000GpEt-2flf
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 06:37:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E677E61D63;
	Fri,  4 Dec 2026 06:37:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366263;
	b=fvpEQE7Yj0gXcRULqpbMOXHrnjxzCqtJ4khPF28EfLrqGE2Z9dKhVeL4XMIp73xeEyoA
	 bAzwHGki8KoStCtpYBPMcL57TysRXp4Ep8LLX4SIsfpCRx7fxU15ScAYlLVwJelsxIa9g
	 9IwhNCWYgkH79g4YhCjmWLrjO4Lg63E4fJjEc+lUYKBtb8Xty5d8Y6Ey3t+gaAJwTdfF6
	 U8mpMc4KQ7V/MyoBmjDL7NQKygIauFF6ymigE2S4PECF8NsPFBmg/epKC5XMOOujogqsc
	 6PgQuz9a18yM+MuH38dOl0n6S0TaecYezKnTCRCGN6LzNFOgwOcNUtvhF3OChQdj9dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366263;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MRxvF+jCHGy48vn9S5QmIcVH6cwClp1ANIvt9EiWHas=;
	b=xdne6bAz+iAXWDQJ3iC6OJeG+mNFh39yMFrf4lz5Z0yUl0ZO2Jr6iIXfup0c4PP74KL/
	 kj1XQBwYSDympJh13+R4G+PyERv2gE4GmJwdGh49mfHPCysBAURLzTUpI5Mf1FHKx3P6N
	 prlQC1V8YyNoZLk3iw0pttdb3s2mCEmDDKicBUmu1EIiVMgEihegyDQI39WzQY8mOp57G
	 DLundxd+fnoLG8rdvDo/oPQoce2PO2IvMs+hspOTfBnm2011rFUHZxqp3aNj3XaUckwl2
	 YFEUGJXJX+fV3xEfh8ojCM+V9dkK8CMcZtpCjZpcFwYVZIOnf7iPcc6Ecv25aveEP9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E5C81F00897;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366263;
	bh=MRxvF+jCHGy48vn9S5QmIcVH6cwClp1ANIvt9EiWHas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ADFLH3IfakNfI4NmvoLl1VSonTVjaj7i+9zdAgjmPprAHqDPLYwHVvq5qOXE3M1k5
	 4KU9wPI3jVfqoSd2L3XICYheyC9qrJ5VAO/d6YgxpqN85TSi6OC1E3als6U38a6oQY
	 kVAHYSv/HaCE5M7WoQ/skEYMkzKETTHHqBbX6f9sp0131O7dF5XwTX57H3LqoNeaen
	 Wtgu1Bd9oMFqVRKxCoGYB9+8eDo/+KP0cfWI5iupkHAMGUckfcXlHsUQFRnJu/fV2i
	 +q/TbcSpTnDiRhvjeZVq0GOcy00sQddqyB7OLh00LxfP4dDCckFquOHaeuDo0QHsHZ
	 u3WNytsyllG3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE55A4D97B;
	Fri,  4 Dec 2026 06:37:41 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:37:41 +0000
Subject: [PATCH v3 1/4] media: verisilicon: Check the CAPTURE buffer size
 when a decode job starts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-hantro-dec-size-check-v3-1-06a758c784e7@gmail.com>
References: <20261204-hantro-dec-size-check-v3-0-06a758c784e7@gmail.com>
In-Reply-To: <20261204-hantro-dec-size-check-v3-0-06a758c784e7@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>, 
 Tharit Tangkijwanichakul <tharitt97@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366261; l=10441;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=9IwzP5InMHyh2WDNhvG+l0yokaUWov7h3uJnDdqnRPw=;
 b=XztWK1eFFysFwnu21ML+wjrFqbFU7J0Dcf30tz3NHDoUSBmgET0d8NY1ilU115ioWq9BVDod0
 i/LlDQDW1/9CTNdRL/0k5bfx+8al/YekaF3f2CYopCilN04pV3iYjgf
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

Since commit bbd267daf4fc ("media: verisilicon: vp9: Allow to change
resolution while streaming") the CAPTURE format of a decoder can grow
while CAPTURE buffers are queued: by S_FMT on either queue, or when the
HEVC, VP9 or AV1 controls of a request change the bit depth (AV1: also
film grain). hantro_buf_prepare() checked those buffers against the old
format, so the decoder or the post-processor is started on a buffer that
is too small.

Check the CAPTURE buffer against the format again in
hantro_start_prepare_run(), after the request controls are applied, and
fail the job if it does not fit. The VP8 decoders read the picture
size before that call; read it after.

Fixes: bbd267daf4fc ("media: verisilicon: vp9: Allow to change resolution while streaming")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c    | 28 +++++++++++++++++++++-
 .../platform/verisilicon/hantro_g1_mpeg2_dec.c     |  7 +++++-
 .../media/platform/verisilicon/hantro_g1_vp8_dec.c | 13 +++++++---
 .../media/platform/verisilicon/hantro_g2_vp9_dec.c |  5 +++-
 drivers/media/platform/verisilicon/hantro_h264.c   |  5 +++-
 drivers/media/platform/verisilicon/hantro_hevc.c   |  4 +++-
 drivers/media/platform/verisilicon/hantro_hw.h     |  2 +-
 .../verisilicon/rockchip_vpu2_hw_mpeg2_dec.c       |  7 +++++-
 .../verisilicon/rockchip_vpu2_hw_vp8_dec.c         | 13 +++++++---
 .../verisilicon/rockchip_vpu981_hw_av1_dec.c       |  4 +++-
 10 files changed, 74 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 5c962847fdf5..6e2a90dfc639 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -44,6 +44,22 @@ void *hantro_get_ctrl(struct hantro_ctx *ctx, u32 id)
 	return ctrl ? ctrl->p_cur.p : NULL;
 }
 
+/*
+ * The CAPTURE buffers of a decoder are checked against the CAPTURE format when
+ * they are queued, but the format can change while they are queued.
+ */
+static bool hantro_dec_buf_fits(struct hantro_ctx *ctx, struct vb2_buffer *buf)
+{
+	unsigned int i;
+
+	for (i = 0; i < ctx->dst_fmt.num_planes; i++) {
+		if (vb2_plane_size(buf, i) < ctx->dst_fmt.plane_fmt[i].sizeimage)
+			return false;
+	}
+
+	return true;
+}
+
 dma_addr_t hantro_get_ref(struct hantro_ctx *ctx, u64 ts)
 {
 	struct vb2_queue *q = v4l2_m2m_get_dst_vq(ctx->fh.m2m_ctx);
@@ -128,7 +144,11 @@ void hantro_watchdog(struct work_struct *work)
 	}
 }
 
-void hantro_start_prepare_run(struct hantro_ctx *ctx)
+/*
+ * Fails when the CAPTURE buffer is too small for the format that the controls
+ * of the request set; the caller then calls hantro_abort_prepare_run().
+ */
+int hantro_start_prepare_run(struct hantro_ctx *ctx)
 {
 	struct vb2_v4l2_buffer *src_buf;
 
@@ -136,12 +156,18 @@ void hantro_start_prepare_run(struct hantro_ctx *ctx)
 	v4l2_ctrl_request_setup(src_buf->vb2_buf.req_obj.req,
 				&ctx->ctrl_handler);
 
+	if (!ctx->is_encoder &&
+	    !hantro_dec_buf_fits(ctx, &hantro_get_dst_buf(ctx)->vb2_buf))
+		return -EINVAL;
+
 	if (!ctx->is_encoder && !ctx->dev->variant->late_postproc) {
 		if (hantro_needs_postproc(ctx, ctx->vpu_dst_fmt))
 			hantro_postproc_enable(ctx);
 		else
 			hantro_postproc_disable(ctx);
 	}
+
+	return 0;
 }
 
 /**
diff --git a/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c b/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
index 5f1ce21fa6e3..0f4724c6dee7 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
@@ -152,12 +152,17 @@ int hantro_g1_mpeg2_dec_run(struct hantro_ctx *ctx)
 	const struct v4l2_ctrl_mpeg2_sequence *seq;
 	const struct v4l2_ctrl_mpeg2_picture *pic;
 	u32 reg;
+	int ret;
 
 	src_buf = hantro_get_src_buf(ctx);
 	dst_buf = hantro_get_dst_buf(ctx);
 
 	/* Apply request controls if any */
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret) {
+		hantro_abort_prepare_run(ctx);
+		return ret;
+	}
 
 	seq = hantro_get_ctrl(ctx,
 			      V4L2_CID_STATELESS_MPEG2_SEQUENCE);
diff --git a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
index e866ff86019a..6db06aca4511 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
@@ -434,12 +434,19 @@ int hantro_g1_vp8_dec_run(struct hantro_ctx *ctx)
 	const struct v4l2_ctrl_vp8_frame *hdr;
 	struct hantro_dev *vpu = ctx->dev;
 	struct vb2_v4l2_buffer *vb2_dst;
-	size_t height = ctx->dst_fmt.height;
-	size_t width = ctx->dst_fmt.width;
+	size_t height, width;
 	u32 mb_width, mb_height;
 	u32 reg;
+	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret) {
+		hantro_abort_prepare_run(ctx);
+		return ret;
+	}
+
+	height = ctx->dst_fmt.height;
+	width = ctx->dst_fmt.width;
 
 	hdr = hantro_get_ctrl(ctx, V4L2_CID_STATELESS_VP8_FRAME);
 	if (WARN_ON(!hdr)) {
diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 78100d1c7e85..f161fd0c626d 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -30,9 +30,12 @@ static int start_prepare_run(struct hantro_ctx *ctx, const struct v4l2_ctrl_vp9_
 	struct hantro_vp9_dec_hw_ctx *vp9_ctx = &ctx->vp9_dec;
 	struct v4l2_ctrl *ctrl;
 	unsigned int fctx_idx;
+	int ret;
 
 	/* v4l2-specific stuff */
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret)
+		return ret;
 
 	ctrl = v4l2_ctrl_find(&ctx->ctrl_handler, V4L2_CID_STATELESS_VP9_FRAME);
 	if (WARN_ON(!ctrl))
diff --git a/drivers/media/platform/verisilicon/hantro_h264.c b/drivers/media/platform/verisilicon/hantro_h264.c
index 3da3083182fb..2c37d32addc6 100644
--- a/drivers/media/platform/verisilicon/hantro_h264.c
+++ b/drivers/media/platform/verisilicon/hantro_h264.c
@@ -440,8 +440,11 @@ int hantro_h264_dec_prepare_run(struct hantro_ctx *ctx)
 	struct hantro_h264_dec_hw_ctx *h264_ctx = &ctx->h264_dec;
 	struct hantro_h264_dec_ctrls *ctrls = &h264_ctx->ctrls;
 	struct v4l2_h264_reflist_builder reflist_builder;
+	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret)
+		return ret;
 
 	ctrls->scaling =
 		hantro_get_ctrl(ctx, V4L2_CID_STATELESS_H264_SCALING_MATRIX);
diff --git a/drivers/media/platform/verisilicon/hantro_hevc.c b/drivers/media/platform/verisilicon/hantro_hevc.c
index 951ecc27ca0f..ef39d42cef1e 100644
--- a/drivers/media/platform/verisilicon/hantro_hevc.c
+++ b/drivers/media/platform/verisilicon/hantro_hevc.c
@@ -147,7 +147,9 @@ int hantro_hevc_dec_prepare_run(struct hantro_ctx *ctx)
 	struct hantro_hevc_dec_ctrls *ctrls = &hevc_ctx->ctrls;
 	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret)
+		return ret;
 
 	ctrls->decode_params =
 		hantro_get_ctrl(ctx, V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
diff --git a/drivers/media/platform/verisilicon/hantro_hw.h b/drivers/media/platform/verisilicon/hantro_hw.h
index 2d12e605cb55..38a9d38af134 100644
--- a/drivers/media/platform/verisilicon/hantro_hw.h
+++ b/drivers/media/platform/verisilicon/hantro_hw.h
@@ -433,7 +433,7 @@ extern const u32 hantro_vp8_dec_mc_filter[8][6];
 void hantro_watchdog(struct work_struct *work);
 void hantro_irq_done(struct hantro_dev *vpu,
 		     enum vb2_buffer_state result);
-void hantro_start_prepare_run(struct hantro_ctx *ctx);
+int hantro_start_prepare_run(struct hantro_ctx *ctx);
 void hantro_end_prepare_run(struct hantro_ctx *ctx);
 void hantro_abort_prepare_run(struct hantro_ctx *ctx);
 
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c
index 57907dd5ea9c..1799f84b6519 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c
@@ -155,11 +155,16 @@ int rockchip_vpu2_mpeg2_dec_run(struct hantro_ctx *ctx)
 	const struct v4l2_ctrl_mpeg2_sequence *seq;
 	const struct v4l2_ctrl_mpeg2_picture *pic;
 	u32 reg;
+	int ret;
 
 	src_buf = hantro_get_src_buf(ctx);
 	dst_buf = hantro_get_dst_buf(ctx);
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret) {
+		hantro_abort_prepare_run(ctx);
+		return ret;
+	}
 
 	seq = hantro_get_ctrl(ctx,
 			      V4L2_CID_STATELESS_MPEG2_SEQUENCE);
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
index 15f4872dd2bd..60bff3ff8cd1 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
@@ -511,12 +511,19 @@ int rockchip_vpu2_vp8_dec_run(struct hantro_ctx *ctx)
 	const struct v4l2_ctrl_vp8_frame *hdr;
 	struct hantro_dev *vpu = ctx->dev;
 	struct vb2_v4l2_buffer *vb2_dst;
-	size_t height = ctx->dst_fmt.height;
-	size_t width = ctx->dst_fmt.width;
+	size_t height, width;
 	u32 mb_width, mb_height;
 	u32 reg;
+	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret) {
+		hantro_abort_prepare_run(ctx);
+		return ret;
+	}
+
+	height = ctx->dst_fmt.height;
+	width = ctx->dst_fmt.width;
 
 	hdr = hantro_get_ctrl(ctx, V4L2_CID_STATELESS_VP8_FRAME);
 	if (WARN_ON(!hdr)) {
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
index f143df99cdb5..8c5c2418de17 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
@@ -1379,7 +1379,9 @@ int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
 	struct vb2_v4l2_buffer *vb2_src;
 	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret)
+		goto prepare_error;
 
 	ret = hantro_av1_prepare_run(ctx);
 	if (ret)

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
