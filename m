Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D6E60A5BD2
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NFYbG8T8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKVCkH1q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LAc5SMJeqmiRpUtlmGkVWv9JsOb0YHVPkig9JSV/QDE=; b=NFYbG8T8kw7MbmNlQ9StiY1Zyv
	33vo82BvbQD4fDO98TVqtvVq71DKZsOv5i3XnlQonJL2yXFme/6+/DUNhTu/jhIIXXPPCoYtTrNiI
	hdVMEPJ5Uzwww7KzmbIKe5CH3+3LFe6tGitLGYrV79SmbbhpReonfxrOPDdvK0kH32Tpe4XoHMs+3
	7iSPWbBj18K9/sX6qqsheC3ss0WzPUlNB4N3SajijdCoSDkPBoePUbkuAy8gIQ7w08bzLWNk6nvV5
	xsgYWoqg5a0PRH/H3Lq3cOHdtE5a5wioereeWSCkBFq/PrVCnYARI4FNbx8u/bzd5yUQke2a/TRXr
	wU4awnNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzT-00000005Vxk-0QIi;
	Wed, 30 Dec 2026 11:37:11 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzQ-00000005VuS-20GY
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:09 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso21073505e9.3
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 03:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630627; x=1799235427; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNbSwPe+egNSJwA8bdNDfHTFRM6y/iOGD9C60zUg2Gg=;
        b=BKVCkH1qu6nsSeIfigGG67f7cmb8S31Q1B4wNKRLTmxGucfBTp6utwqbnqRa4lW63o
         ijXc5/JeBzHDCzj+gqOWkp5bh2+bW4qoVblNzuHeeT2212ZJcSQu4uZrPqaeD9JC6fFK
         NeQiw4lw5M3CniOdjvdWs4HQ3lTdurqsKdJtJBkkOCc1Epkuic2+grVsq15grjFp0SIb
         sxsZ1MKrC1L3J9ADXahSqGAZrMKL2kn5vc/q3/vwWbEkYeCxZWaYxbdI5oy4WVZm5dnC
         X/LZqG7snHfcxpfUJ59QD6bA5cAtRR2ejS1diBOGwSvb4S9f+znvujCtx5iinHAKuUAu
         UWsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630627; x=1799235427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNbSwPe+egNSJwA8bdNDfHTFRM6y/iOGD9C60zUg2Gg=;
        b=iU1IREUEYDVQ6KcMz386EHahMxgLGYxXCqivDwllxMOE8Z7BP7Klv4Xg8UGIVredHF
         OZfUjm7frlYv1oNGrhUSsCr490/syNp+2FQfWqr5kL21kT5qa9XcU3pp6G2mU7vl7esn
         hfSMJPSuBBJo7D4NdJtg1Qok/wJ/iT4lUT32cYxuKMr+70EdOHQBU2d3/SSLgltIGFN/
         8+YMUqH9GA5UmkIF00RRsLxOguu3783+gdN+SshMafO+xvRHzSxLmwxVbrUs+30Dogr8
         4bGpOy0egmdhFaj/o0YhwIyP8aSh977I8kaURQEufTSkrXDQkntxD9kD8loFOhcdVSZu
         lpkg==
X-Forwarded-Encrypted: i=1; AL+hErFz8Fp8vOlbQMIesP61EYBKndYo/g2yYQP8rzTpd4rQJL2garyNEI/7deo9gCBH40VNGr1ZI+ZECgzH3XWtpA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHevyHfZIuHQD2gRcT+wHU9PgPj70OhwP3bDnUNgYXpSjsdEae3
	zZIQcXOjzcwP1s7jtJA2psrkkbLEf2nTtOId0i+cqRayvQ4DQfYj3te0
X-Gm-Gg: AZFdTZelJ9i5RdSMMXD/nhwKZ6tY9bAZf/Mk97QZ0mwBI2Gp3C+IDpPS+X1P+Zel19E
	r38diNGDO1peQjhOKVUsPNd2tjwKul7vgkXarfsw15FwMmNu31UpQaSPkDetaYJ3gP84tAR9DUQ
	Q5AWrjY/X2N9dfn1w8uKXQFLEuKE2DIX2ITJteWIA1/Bs49LNsdsqTl2KygtaEp28nNamq1RYia
	me4JJmwxO4NwiOEdcB1M+V4qof0mVAxoDb9o0VN1ZN59emQgRHcq3inP92PFiW/aLg4G3VlJnwB
	KOzlo1EWF3uXNvOHfUOyhNRTOJ84uG2IAxuiht8Tq/09XeqtBvs+//zHCrSr+hG0A+TlFeJTHWJ
	bqpI7ljEP/yHPTkYhyaLc9iPH/hs5LCerp1/roQkAKxTzJWStqlwyk9oC8qIzVO0zBN/tc+6Okx
	nmCH2+xX3V230s3qw9zAbfnKZUSVKj8lseNFEfM5xUZeFLBLWKSZ/RkvfjFWLC60nSlUyGuJqwm
	AcrJT+fQVo42HXPlBoeZMpkanbkQTXhRspEnc27JOpVhNH+U0XHt19Q3py/0r9dNHebyuiSimCt
	FxrpZpyq7vlvQj+CvKlFs8O68i8HrMNVulJcqkEyB9wN/G1VJTk0HeCyWPbyxbzuP5zuqgcw1TW
	fYZwnpNgld+txUXU04HEbfFQcRy/wVyAuL4XZhwkb/cOYmvYPHVw=
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdcf85c8e6mr444510765e9.1.1798630626582;
        Wed, 30 Dec 2026 03:37:06 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:06 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/5] media: rockchip: rkvenc: Accept packed YUV 4:2:2 and RGB pictures
Date: Wed, 30 Dec 2026 12:37:00 +0100
Message-ID: <20261230113702.1817047-4-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
References: <cover.1794666330.git.daniel@makrotopia.org>
 <20261230113702.1817047-1-b2rancourt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033708_603386_E799DA40 
X-CRM114-Status: GOOD (  22.77  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The encoder reads packed YUV 4:2:2 and RGB natively, and converts RGB to
limited range BT.601. Offer YUYV, UYVY, RGB24, BGR24 and XBGR32 on the
OUTPUT queue, so that HDMI captures are encoded without a conversion.

The matrix used for RGB is fixed: the colorspace set by user space is
ignored, and the stream does not signal the matrix.

Tested on an RK3566 at 1280x720, in H.264 and in HEVC: the luma PSNR is
at least 42 dB on each frame with every format, as with NV12.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../media/platform/rockchip/rkvenc/Kconfig    |  5 +-
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    | 70 +++++++++++++++++--
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     | 17 +++++
 .../platform/rockchip/rkvenc/rkvenc-vepu541.c | 25 ++++++-
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h |  2 +
 .../media/platform/rockchip/rkvenc/rkvenc.h   |  4 +-
 6 files changed, 113 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/Kconfig b/drivers/media/platform/rockchip/rkvenc/Kconfig
index f4dd8d5..6539a3d 100644
--- a/drivers/media/platform/rockchip/rkvenc/Kconfig
+++ b/drivers/media/platform/rockchip/rkvenc/Kconfig
@@ -13,8 +13,9 @@ config VIDEO_ROCKCHIP_RKVENC
 	  Support for the Rockchip RKVENC v1 hardware video encoder found
 	  in the RV1109/RV1126 (vepu541) and RK3566/RK3568 (vepu540) SoCs.
 
-	  It encodes NV12 raw frames into H.264 (AVC) or HEVC (H.265)
-	  bitstreams using a stateful memory-to-memory V4L2 interface.
+	  It encodes NV12, packed YUV 4:2:2 and RGB raw frames into H.264 (AVC)
+	  or HEVC (H.265) bitstreams using a stateful memory-to-memory V4L2
+	  interface.
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called rockchip-rkvenc.
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index 0bc4196..ab72dc0 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -13,6 +13,7 @@
 #include <media/videobuf2-dma-contig.h>
 
 #include "rkvenc.h"
+#include "rkvenc-vepu541-regs.h"
 
 static inline struct rkvenc_ctx *fh_to_rkvenc_ctx(void *priv)
 {
@@ -22,11 +23,60 @@ static inline struct rkvenc_ctx *fh_to_rkvenc_ctx(void *priv)
 struct rkvenc_fmt {
 	u32 fourcc;
 	u8 num_planes;
+	u8 cpp; /* bytes per pixel in the first plane */
+	bool packed; /* no chroma plane */
+	bool rgb;
+	u32 hw_fmt; /* RKVENC_SRC_FMT register */
 };
 
+#define RKVENC_FMT(cfmt) \
+	FIELD_PREP_CONST(RKVENC_SRC_FMT_CFMT, RKVENC_SRC_FMT_CFMT_##cfmt)
+
 static const struct rkvenc_fmt rkvenc_output_fmts[] = {
-	{ V4L2_PIX_FMT_NV12, 1 },
-	{ V4L2_PIX_FMT_NV12M, 2 },
+	{
+		.fourcc = V4L2_PIX_FMT_NV12,
+		.num_planes = 1,
+		.cpp = 1,
+		.hw_fmt = RKVENC_FMT(NV12),
+	}, {
+		.fourcc = V4L2_PIX_FMT_NV12M,
+		.num_planes = 2,
+		.cpp = 1,
+		.hw_fmt = RKVENC_FMT(NV12),
+	}, {
+		.fourcc = V4L2_PIX_FMT_YUYV,
+		.num_planes = 1,
+		.cpp = 2,
+		.packed = true,
+		.hw_fmt = RKVENC_FMT(YUYV),
+	}, {
+		.fourcc = V4L2_PIX_FMT_UYVY,
+		.num_planes = 1,
+		.cpp = 2,
+		.packed = true,
+		.hw_fmt = RKVENC_FMT(UYVY),
+	}, {
+		.fourcc = V4L2_PIX_FMT_RGB24,
+		.num_planes = 1,
+		.cpp = 3,
+		.packed = true,
+		.rgb = true,
+		.hw_fmt = RKVENC_FMT(RGB888),
+	}, {
+		.fourcc = V4L2_PIX_FMT_BGR24,
+		.num_planes = 1,
+		.cpp = 3,
+		.packed = true,
+		.rgb = true,
+		.hw_fmt = RKVENC_FMT(RGB888) | RKVENC_SRC_FMT_RBUV_SWAP,
+	}, {
+		.fourcc = V4L2_PIX_FMT_XBGR32,
+		.num_planes = 1,
+		.cpp = 4,
+		.packed = true,
+		.rgb = true,
+		.hw_fmt = RKVENC_FMT(BGRX8888),
+	},
 };
 
 static const struct rkvenc_fmt rkvenc_capture_fmts[] = {
@@ -186,6 +236,8 @@ static u32 rkvenc_output_plane_size(struct rkvenc_ctx *ctx, unsigned int plane)
 	u32 bpl = ctx->bytesperline;
 	u32 h = ctx->height;
 
+	if (ctx->src_fmt->packed)
+		return bpl * h;
 	if (ctx->src_num_planes == 1)
 		return bpl * h * 3 / 2;
 	return plane == 0 ? bpl * h : bpl * h / 2;
@@ -427,13 +479,17 @@ static void rkvenc_device_run(void *priv)
 	f.vepu540 = dev->variant->vepu540;
 	f.intra = idr;
 	f.referenced = true;
+	f.src.fmt = ctx->src_fmt->hw_fmt;
+	f.src.rgb = ctx->src_fmt->rgb;
 	f.src.width = ctx->width;
 	f.src.height = ctx->height;
 	f.src.stride[0] = ctx->bytesperline;
 	f.src.stride[1] = ctx->bytesperline;
 	f.src.plane[0] = lower_32_bits(
 		vb2_dma_contig_plane_dma_addr(&src->vb2_buf, 0));
-	if (ctx->src_num_planes == 1)
+	if (ctx->src_fmt->packed)
+		f.src.plane[1] = f.src.plane[0];
+	else if (ctx->src_num_planes == 1)
 		f.src.plane[1] = f.src.plane[0] + ctx->bytesperline * ctx->height;
 	else
 		f.src.plane[1] = lower_32_bits(
@@ -722,12 +778,14 @@ static void rkvenc_try_fmt_vid_out(struct rkvenc_ctx *ctx, struct v4l2_format *f
 	pix->height = clamp(round_up(pix->height, 2), 16, ctx->dev->max_height);
 	pix->num_planes = fmt->num_planes;
 
-	bpl = ALIGN(pix->width, 16);
+	bpl = ALIGN(pix->width * fmt->cpp, 16);
 	pix->plane_fmt[0].bytesperline = bpl;
 	if (fmt->num_planes == 2) {
 		pix->plane_fmt[0].sizeimage = bpl * pix->height;
 		pix->plane_fmt[1].bytesperline = bpl;
 		pix->plane_fmt[1].sizeimage = bpl * pix->height / 2;
+	} else if (fmt->packed) {
+		pix->plane_fmt[0].sizeimage = bpl * pix->height;
 	} else {
 		pix->plane_fmt[0].sizeimage = bpl * pix->height * 3 / 2;
 	}
@@ -793,6 +851,9 @@ static int rkvenc_s_fmt_vid_out(struct file *file, void *priv,
 		return -EBUSY;
 
 	rkvenc_try_fmt_vid_out(ctx, f);
+	ctx->src_fmt = rkvenc_find_fmt(rkvenc_output_fmts,
+				       ARRAY_SIZE(rkvenc_output_fmts),
+				       f->fmt.pix_mp.pixelformat);
 	ctx->src_fourcc = f->fmt.pix_mp.pixelformat;
 	ctx->src_num_planes = f->fmt.pix_mp.num_planes;
 	ctx->width = f->fmt.pix_mp.width;
@@ -939,6 +1000,7 @@ static int rkvenc_open(struct file *filp)
 	ctx->codec = RKVENC_CODEC_H264;
 	ctx->coded_fourcc = V4L2_PIX_FMT_H264;
 	ctx->src_fourcc = V4L2_PIX_FMT_NV12;
+	ctx->src_fmt = &rkvenc_output_fmts[0];
 	ctx->src_num_planes = 1;
 	ctx->width = 1920;
 	ctx->height = 1080;
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
index c6fd3fb..4564e65 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
@@ -60,10 +60,27 @@
 #define   RKVENC_DTRNS_CFG_DSPR_OTSD		BIT(7)
 
 #define RKVENC_SRC_FMT				0x044
+#define   RKVENC_SRC_FMT_RBUV_SWAP		BIT(1)
 #define   RKVENC_SRC_FMT_CFMT			GENMASK(5, 2)
+#define   RKVENC_SRC_FMT_CFMT_BGRX8888		0
+#define   RKVENC_SRC_FMT_CFMT_RGB888		1
 #define   RKVENC_SRC_FMT_CFMT_NV12		6
+#define   RKVENC_SRC_FMT_CFMT_YUYV		8
+#define   RKVENC_SRC_FMT_CFMT_UYVY		9
 #define   RKVENC_SRC_FMT_RANGE			BIT(6)
 
+/* RGB to YUV conversion, signed weights in 1/256 units */
+#define RKVENC_SRC_UDFY				0x048
+#define RKVENC_SRC_UDFU				0x04c
+#define RKVENC_SRC_UDFV				0x050
+#define   RKVENC_SRC_UDF_WGT_B			GENMASK(8, 0)
+#define   RKVENC_SRC_UDF_WGT_G			GENMASK(17, 9)
+#define   RKVENC_SRC_UDF_WGT_R			GENMASK(26, 18)
+#define RKVENC_SRC_UDFO				0x054
+#define   RKVENC_SRC_UDFO_V			GENMASK(7, 0)
+#define   RKVENC_SRC_UDFO_U			GENMASK(15, 8)
+#define   RKVENC_SRC_UDFO_Y			GENMASK(20, 16)
+
 #define RKVENC_SRC_PROC				0x058
 #define   RKVENC_SRC_PROC_TXA_EN		BIT(29)
 
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.c
index 8bca4f6..80e464c 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.c
@@ -107,15 +107,34 @@ static void rkvenc_rc_build(const struct rkvenc_frame *f, u32 blocks,
 	rkvenc_img_l1(img, RKVENC_RC_ADJ1, adj1);
 }
 
+static u32 rkvenc_udf(s32 r, s32 g, s32 b)
+{
+	return FIELD_PREP(RKVENC_SRC_UDF_WGT_R, rkvenc_s2u(r, 9)) |
+	       FIELD_PREP(RKVENC_SRC_UDF_WGT_G, rkvenc_s2u(g, 9)) |
+	       FIELD_PREP(RKVENC_SRC_UDF_WGT_B, rkvenc_s2u(b, 9));
+}
+
+/* Full range RGB to limited range BT.601 */
+static void rkvenc_csc_build(struct rkvenc_img *img)
+{
+	rkvenc_img_l1(img, RKVENC_SRC_UDFY, rkvenc_udf(66, 129, 25));
+	rkvenc_img_l1(img, RKVENC_SRC_UDFU, rkvenc_udf(-38, -74, 112));
+	rkvenc_img_l1(img, RKVENC_SRC_UDFV, rkvenc_udf(112, -94, -18));
+	rkvenc_img_l1(img, RKVENC_SRC_UDFO,
+		      FIELD_PREP(RKVENC_SRC_UDFO_Y, 16) |
+		      FIELD_PREP(RKVENC_SRC_UDFO_U, 128) |
+		      FIELD_PREP(RKVENC_SRC_UDFO_V, 128));
+}
+
 static void rkvenc_buffers_build(const struct rkvenc_frame *f,
 				 struct rkvenc_img *img)
 {
 	const struct rkvenc_src *src = &f->src;
 	const struct rkvenc_bs *bs = &f->bs;
 
-	rkvenc_img_l1(img, RKVENC_SRC_FMT,
-		      FIELD_PREP(RKVENC_SRC_FMT_CFMT,
-				 RKVENC_SRC_FMT_CFMT_NV12));
+	rkvenc_img_l1(img, RKVENC_SRC_FMT, src->fmt);
+	if (src->rgb)
+		rkvenc_csc_build(img);
 	rkvenc_img_l1(img, RKVENC_SRC_PROC, RKVENC_SRC_PROC_TXA_EN);
 	rkvenc_img_l1(img, RKVENC_SRC_STRID,
 		      FIELD_PREP(RKVENC_SRC_STRID_STRD0, src->stride[0]) |
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
index 11765ca..024f543 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
@@ -20,6 +20,8 @@ enum rkvenc_codec {
 };
 
 struct rkvenc_src {
+	u32 fmt; /* RKVENC_SRC_FMT register */
+	bool rgb;
 	u32 plane[3];
 	u32 stride[2];
 	u32 width;
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc.h b/drivers/media/platform/rockchip/rkvenc/rkvenc.h
index 45b0c56..e99246a 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc.h
@@ -150,6 +150,8 @@ struct rkvenc_gop {
 	u16 poc_lsb;
 };
 
+struct rkvenc_fmt;
+
 struct rkvenc_ctx {
 	struct v4l2_fh fh;
 	struct rkvenc_dev *dev;
@@ -164,7 +166,7 @@ struct rkvenc_ctx {
 	u32 width;
 	u32 height;
 	u32 bytesperline;
-	u32 src_cfmt;
+	const struct rkvenc_fmt *src_fmt;
 
 	struct rkvenc_ctrls c;
 
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
