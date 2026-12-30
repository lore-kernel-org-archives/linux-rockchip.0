Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0B360A2624
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nlMwlEvo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPugrv3q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tsxy4i6NiYQVpgGL8PNfzKfm6gcVHsLevOyc1w6e4I4=; b=nlMwlEvoC/fhYyqJ5U+j1/sFRX
	5Vaf1hr6qXR0aSffeaUR58/XzU0603QwLffSE7j2Z2VeUemEHQsonZVpi3oFb6QBpvdvScxZE5TYl
	zhGHvGsRB9JWGJBrt31gS1ZhYpdMrfRyN0Grq/0z9qGD9g5Ms+mWtkZ9uU+fu42VDFxoAnwG+3O6C
	JWBcoavERStcNgd46FUy6X8f8WoH5DnD743kWZARRgQomtXfLc2fo2u0wE7zqREPsHq7A8xsQJTfA
	tLmQ/Bf+J82Rw+q8EA4sXzkNf4pPyOkWlg/twPkC7/fcomtl080iKJDN6NzfFC6sT/HVFvDAAQDv6
	8x4Hm7Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzV-00000005W2g-3TXc;
	Wed, 30 Dec 2026 11:37:13 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzT-00000005VwO-074V
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:12 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso66779995e9.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 03:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630629; x=1799235429; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2xnyyGPWVza5Z36picHLY/q+HIKx5/ZgIFgBDIj5Pfk=;
        b=uPugrv3qzee3SOGrVNXnL3GVjnq20u2T67Ehykm+SF2lVKNp/1yly9pC0y5jJyFQIX
         mbYqBtl6O70K9LFkxA5BC7cIY8/DDRzMFLxgFwXGu9V5xkLIJpoipwURoCgyd08mGH8A
         E4lADm7HYrbZkeGOf9Q2X0gDqw38KyQg8OvWDS2ppqlLH1Gg52W1Qft5UxF2JmfZ3mxC
         0yk1V0Sn4PBMn/Q3PQCYoGeDGlWaBYHu0KKkhuX9XwA9HeStOrOCGPjpD1G2ewTPUPg+
         H+e4K3MGycnvoq/RGkz36dd9bDAasHXYTCxMM74K71JG8K5QnUQh1UraWsUZFG9ev9qw
         BZxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630629; x=1799235429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2xnyyGPWVza5Z36picHLY/q+HIKx5/ZgIFgBDIj5Pfk=;
        b=u9nWOTaIcBWQuHjBY7uxoo/wZF56vA3m6zHVeBaUPb65hzlZvSSlTk8WG56oguBg8h
         sANYNHPgSKAx/zn9xaERSA31lmn+CcrXBUWm8n7FXCbCLs/Ytmmog2dRasKiGYnAU3uh
         EsBUuvFZhWfv8VhMB1poFHNK0zuYIpit5jAurQVCj5fT4Ifc3+HKntphYsEDRZezpjR+
         ATWpXWmlTxgRZ1+Pjlkxz0kI0m+93anNF49SNsf03YOGZjZDO8PKAWj0r/wbDzZT2CS0
         3mOxI+FjhLG0GTRtrfbZzbHrjdEfJUXGUKYTqUFpciO+E/r89GG81UmJfBQmS9Yp9+N9
         E+Qw==
X-Forwarded-Encrypted: i=1; AL+hErGr1ppaR8zA8R0rHDq0xJyxIvhGJTrm0tJ3oMG2829xwPDjkUQ+QGzRhnNLtt5vI1MnqAS1uWt2/1mm6l8J0A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFEfPj01lg5bx06nU+4iF9CMW/eB4Ujm11ImQ9ZmRHPgXWw1a6K
	URvlyZt2cqpON2qnxRyMM72jTGyhiDGJlYsbZlPRMl17cAg05YFITV7u
X-Gm-Gg: AZFdTZfGVMOMq5qP038UtGeXJuWl1Zl7knoK+30usLON4x0cbwQV0yA9Vde72IxtR0K
	EJMav1DlO8UzBkI6uKgunW6c/yOUM3OVGR3avnKtKYqdyiQWppGyBpY172LK+G1xWjcWvWe3/AH
	XXwcwAYbZd1Nl1t0SQtfl72H+pwIKYNI/KkB/xpd1acqtuJP7kWadTMWFsvOQvnalXKFcKkftq8
	ImAkONB0+X56tdCVCS07WEOdqE5mWPKdeOZ2uNfCyXSuj/+xV87dzK5728nrf1E8h+Px2kCq3dh
	lKyTEPvDpvRsr2MEbnAZIsFYZyT1jJ8Eo6IjKzcLxdyMbFGulqEGif7RCL5of0IUZaOYrzJf7oW
	FRG/hJUEHQuYxQ+fOckMSuK+WymAs+iUeksH+zmISyZZ2m2gRHrf4XfDk9MIo5XcxD4yFpUaXnR
	mYjyAEP7Wnfzz4myV8ht+GpgIwKYwTIF+56GiJtZTwkCU8Lrp1u6qnFL3F4tCDQBL6NeHkxrt5T
	Yi4Lp9QMSdIpQwT+QctNl211R9ulDrsRubyuW/l6J5dI22jtm3/nK/DHBnN5Pm8qQzcWmrtU/lY
	cB8xtFt6OUfe8IEebni+KwopBOp8tqyem1eDjpkSn3cT7I9as3Z4kqE/p7LaZrNoghhAa5v7OJo
	HnszNsS5Y7lEuO0bhnWrpRxUG6PqgsU8HEsd0iFZ1tcYrErfsxfY=
X-Received: by 2002:a05:600c:4e54:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdcf8b9323mr423096005e9.6.1798630629360;
        Wed, 30 Dec 2026 03:37:09 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:08 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/5] media: rockchip: rkvenc: Honour the requested size of the coded buffers
Date: Wed, 30 Dec 2026 12:37:02 +0100
Message-ID: <20261230113702.1817047-6-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
References: <cover.1794666330.git.daniel@makrotopia.org>
 <20261230113702.1817047-1-b2rancourt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033711_125373_34D9135C 
X-CRM114-Status: GOOD (  16.65  )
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

The driver ignores the sizeimage of the CAPTURE format. A picture that
does not fit at the highest QP allowed by the application is lost,
although the application asked for a larger buffer: at 1920x1080 in
H.264, with a highest QP of 32, an I frame of noise takes 1.19 MB and
the buffer has 1.04 MB.

Use the requested size, clamped between the current default and the size
of a raw picture. Both depend on the OUTPUT format, which is set after
the CAPTURE format in the stateful encoder interface, so keep the
request as is.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    | 42 +++++++++++--------
 .../media/platform/rockchip/rkvenc/rkvenc.h   |  1 +
 2 files changed, 25 insertions(+), 18 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index f0a565a..b2f0d36 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -244,16 +244,28 @@ static u32 rkvenc_output_plane_size(struct rkvenc_ctx *ctx, unsigned int plane)
 	return plane == 0 ? bpl * h : bpl * h / 2;
 }
 
-static u32 rkvenc_capture_size(struct rkvenc_ctx *ctx)
+/*
+ * User space may ask for larger buffers, up to the size of a raw frame, so that
+ * a complex picture fits without going over its highest QP.
+ */
+static u32 rkvenc_coded_size(u32 fourcc, u32 width, u32 height, u32 requested)
 {
-	if (ctx->codec == RKVENC_CODEC_H264) {
-		u32 mbw = ALIGN(ctx->width, 16) / 16;
-		u32 mbh = ALIGN(ctx->height, 16) / 16;
+	u32 size = width * height / 2;
 
-		return min(mbw * mbh * 400, ctx->width * ctx->height / 2) +
-		       RKVENC_HDR_MAX;
+	if (rkvenc_is_h264(fourcc)) {
+		u32 mbw = ALIGN(width, 16) / 16;
+		u32 mbh = ALIGN(height, 16) / 16;
+
+		size = min(mbw * mbh * 400, size);
 	}
-	return ctx->width * ctx->height / 2 + RKVENC_HDR_MAX;
+	return clamp(requested, size + RKVENC_HDR_MAX,
+		     width * height * 3 / 2 + RKVENC_HDR_MAX);
+}
+
+static u32 rkvenc_capture_size(struct rkvenc_ctx *ctx)
+{
+	return rkvenc_coded_size(ctx->coded_fourcc, ctx->width, ctx->height,
+				 ctx->coded_size);
 }
 
 static int rkvenc_queue_setup(struct vb2_queue *vq, unsigned int *num_buffers,
@@ -815,17 +827,9 @@ static void rkvenc_try_fmt_vid_cap(struct rkvenc_ctx *ctx, struct v4l2_format *f
 	pix->num_planes = 1;
 	pix->plane_fmt[0].bytesperline = 0;
 
-	if (fmt->fourcc == V4L2_PIX_FMT_H264) {
-		u32 mbw = ALIGN(pix->width, 16) / 16;
-		u32 mbh = ALIGN(pix->height, 16) / 16;
-
-		pix->plane_fmt[0].sizeimage =
-			min(mbw * mbh * 400, pix->width * pix->height / 2) +
-			RKVENC_HDR_MAX;
-	} else {
-		pix->plane_fmt[0].sizeimage =
-			pix->width * pix->height / 2 + RKVENC_HDR_MAX;
-	}
+	pix->plane_fmt[0].sizeimage =
+		rkvenc_coded_size(fmt->fourcc, pix->width, pix->height,
+				  pix->plane_fmt[0].sizeimage);
 }
 
 static int rkvenc_try_fmt_vid_out_ioctl(struct file *file, void *priv,
@@ -876,6 +880,8 @@ static int rkvenc_s_fmt_vid_cap(struct file *file, void *priv,
 	if (vb2_is_busy(vq))
 		return -EBUSY;
 
+	/* The limits depend on the OUTPUT format, which may be set later */
+	ctx->coded_size = f->fmt.pix_mp.plane_fmt[0].sizeimage;
 	rkvenc_try_fmt_vid_cap(ctx, f);
 	ctx->coded_fourcc = f->fmt.pix_mp.pixelformat;
 	ctx->codec = rkvenc_is_h264(f->fmt.pix_mp.pixelformat) ?
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc.h b/drivers/media/platform/rockchip/rkvenc/rkvenc.h
index e99246a..9d027d8 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc.h
@@ -162,6 +162,7 @@ struct rkvenc_ctx {
 
 	u32 src_fourcc;
 	u32 coded_fourcc;
+	u32 coded_size; /* requested by user space */
 	enum rkvenc_codec codec;
 	u32 width;
 	u32 height;
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
