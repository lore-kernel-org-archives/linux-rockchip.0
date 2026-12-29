Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB96A606A69D
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 20:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CXRHJhSk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqyoT0NR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SbnGaRSXe8ZMePjBUXPYkt1/HAsHZ7UVHe6TAZEnfW0=; b=CXRHJhSkgrlzLAhyhkES+XiHfz
	gWKWVI2hTJITudeRbCDE9zjIJp+fZe55PaJ/3l1YDXVFq2eI1ySNgj8knWE+WHf5S53cqSc3s0WiU
	ovYh9HniLz2MINTGNrU6SsE88CHccB2qgvXQ609xbHW9Wnk7ji82KJ6v/zoC99ZmgypVEAoUesXOz
	byVHwE3GIZkKzXaaJWUSn7Sd1KpVjeij65mWHJUwTM7Mr/+AgLLJOaUm4jVuTJw/TJBOCgXeD4H1G
	vzJznLQopikX6cBAGYQprL47IwQHxr4Ueqc5PJsZaZMNItmHbcEAArelzCrtGgvgbmwMZV0GQ/mDf
	zyUX4lGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xida8-00000004WMZ-2inh;
	Tue, 29 Dec 2026 20:14:04 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xida6-00000004WKp-0VbX
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 20:14:03 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b9b6a8629eso1028273a91.2
        for <linux-rockchip@lists.infradead.org>; Tue, 29 Dec 2026 12:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575241; x=1799180041; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VkCzGiRamq1GtVk0/+uCJnykJwEMRNRIgJFOoPk+1k=;
        b=fqyoT0NRlw6fS2WIiyHbGcqdjqWD7vt65WjvkDMNX5HTrMWa4J7K8jY9EJMSic/T9h
         d/CiZ2Mj13SJCWC61/JkMzPMOy17wh6efqB/8rKEfmst4ohJ8q13CMPXLIXwQ2dGfuV7
         QV9fMZgJFLFfsKrBTDSAndFgY5lA9IYLnyHKtjsSnHFlyJ9M6lds7N0HWIsTs6KqdSim
         2Y0RGPIP+4z93cnabNc4IqiGA0G5CALJ1IDp2zVi/iJYM97Xd51LC+atwh2oDtsTHvLp
         wI999K3Nmem6k9M6eIBD0I+SPeDlmAY3bR6pL3QZaw+WNylIEp5ZctkCb6u4GQ6fhH5Y
         WdMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575241; x=1799180041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VkCzGiRamq1GtVk0/+uCJnykJwEMRNRIgJFOoPk+1k=;
        b=kqWodZtPt0xb4yOHHC9c2ienE6E+CmeVt/vb8E+Pt7UKWfgBi9VoU6fhflgTtOOQe3
         yM427jQXBfV9+qasCJa+JEDvC+MLIdBvsw0ptRwGZpjlC2FZTKWrHl0X75hfyWUw7j2J
         YJ2eXAoee5vcLhE6TGP+VOm2cIBfNbm/4ZV1qZg5hxWWBw95D9Zx3bfQ8tTLbIeCDpgN
         E9BcjZN44BODvq/07RBpiHgpfQyZRF60Au3gHSqhb6SIit4SV+jEIauK3vr0DD2oNlqT
         TDoyNoN6uzlHF0ul3E7dYnvqZFb3LtGWJ6ag0hyJ8o4kEayktufGjHnumzrJmr2veBWJ
         zaOA==
X-Forwarded-Encrypted: i=1; AL+hErE6mthKkHzho9PPEe+mn830hpnIJ7/G2gNRaTD6t0AgzkQ9pG85h3H/pT5k0I0TNCez1RodsMUfuDagXKBAYA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGao2TWgz70E2yIb4kGTySSJdxPGHDezsX7pPGhhLKz5eGHvYAz
	Wdl6qG89XQnvE7MAPIURQq1FYWudjj3UfuA9gkxiUmVE2WtI70COBHN3
X-Gm-Gg: AZFdTZennfSQqNUaZejmCiSfYwmb7PlwPO/Yy0yviqAeikHiwiW88vYdTGz72T7NPpL
	QLbt0rg6DBDYE5bxLYg6eTKCwYsHoY2G2kVGIMU6uf0dx1htanj0QpkVCU9gmZneSiGS2H67OlM
	33DVwANOt1QZkyT3r/6wdiCZzTWLAR4C3yP9pNEFaDrcIv0Uf1xtFbzV8PFWx8O3tJ2KIT2hzwM
	b3zzFiLnX386QDcIPtLFSccDSN4eQNLGk7kdvnXoykHpZHFWFPakFrhzyuPh6HPvIPRPitgi6f/
	v++y8Z/1+1hMhmY7elRBQotKHTKG85WvQEI0lpRqzIaFHaLhzmjIUCClYszRXGqQjv5qdgYeX2Y
	cFQV7L/2CH3ImuQW3qc2Npz+zb+dhrCfJxyFFGYRKEmWunRmtAyvzm3f+jrwl1+DhRjQqVGyCE8
	y7RKIhn29zLPgKYUcEby2WFo52gO3kGs5LuBQ0jEfCIpar5juEbtOon4xuJrQwIckSQDxCxnchb
	uq3xhbprrnGmSTo7+07AocgOdU/p0DyVB4mIDQnW/oMQYCI0Pt+77F+1Fwl6rql4TKc72+8ETWZ
	L2b7mxVQg8YtycB+PlxOxrgTmCikb8UGamfCYFstPWz2EcfwlLC7nHeuJ1RYE3tvcXGdOV0REt5
	v3tnwtoI=
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr32545817a91.1.1798575241150;
        Tue, 29 Dec 2026 12:14:01 -0800 (PST)
Received: from FAIZEL-KB.. ([2001:569:52f5:4b00:be8f:1611:d40d:b485])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm48067088a91.5.2026.12.29.12.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:14:00 -0800 (PST)
From: Faizel K B <faizel.kb@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Robert Mader <robert.mader@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	libcamera-devel@lists.libcamera.org,
	linux-kernel@vger.kernel.org,
	Faizel K B <faizel.kb@gmail.com>
Subject: [PATCH v3 1/2] media: v4l2-common: Add max_bytesperline to v4l2_fill_pixfmt_mp_aligned()
Date: Tue, 29 Dec 2026 13:13:34 -0700
Message-ID: <20261229201335.583822-2-faizel.kb@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201335.583822-1-faizel.kb@gmail.com>
References: <20261229201335.583822-1-faizel.kb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_121402_193933_957C5442 
X-CRM114-Status: GOOD (  28.37  )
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

v4l2_fill_pixfmt_mp_aligned() always sets bytesperline to the minimum
for the given width, so a larger bytesperline requested by userspace is
lost, and drivers that support it have to handle it themselves.

Add a max_bytesperline argument. If it is not 0, a larger bytesperline
requested for plane 0 is aligned and kept, up to that limit. The strides
of the other planes are derived from it, and sizeimage is updated.
Existing callers pass 0 and are unchanged.

Move the stride alignment multiplier from v4l2_format_plane_stride()
to a new v4l2_format_plane_alignment() function, so that it is also
used for the requested bytesperline.

Signed-off-by: Faizel K B <faizel.kb@gmail.com>
---
 drivers/media/platform/rockchip/rga/rga.c |   6 +-
 drivers/media/v4l2-core/v4l2-common.c     | 113 ++++++++++++++++++----
 include/media/v4l2-common.h               |  14 ++-
 3 files changed, 108 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/rockchip/rga/rga.c b/drivers/media/platform/rockchip/rga/rga.c
index 543a0da75572..0e84a1a72855 100644
--- a/drivers/media/platform/rockchip/rga/rga.c
+++ b/drivers/media/platform/rockchip/rga/rga.c
@@ -280,11 +280,11 @@ static int rga_open(struct file *file)
 
 	ctx->in.fmt = rga->hw->adjust_and_map_format(ctx, &ctx->in.pix, true);
 	v4l2_fill_pixfmt_mp_aligned(&ctx->in.pix, ctx->in.pix.pixelformat,
-				    def_width, def_height, rga->hw->stride_alignment);
+				    def_width, def_height, rga->hw->stride_alignment, 0);
 	ctx->out.fmt =
 		rga->hw->adjust_and_map_format(ctx, &ctx->out.pix, false);
 	v4l2_fill_pixfmt_mp_aligned(&ctx->out.pix, ctx->out.pix.pixelformat,
-				    def_width, def_height, rga->hw->stride_alignment);
+				    def_width, def_height, rga->hw->stride_alignment, 0);
 
 	if (mutex_lock_interruptible(&rga->mutex)) {
 		ret = -ERESTARTSYS;
@@ -438,7 +438,7 @@ static int vidioc_try_fmt(struct file *file, void *priv, struct v4l2_format *f)
 
 	v4l2_apply_frmsize_constraints(&pix_fmt->width, &pix_fmt->height, &frmsize);
 	v4l2_fill_pixfmt_mp_aligned(pix_fmt, pix_fmt->pixelformat,
-				    pix_fmt->width, pix_fmt->height, hw->stride_alignment);
+				    pix_fmt->width, pix_fmt->height, hw->stride_alignment, 0);
 	pix_fmt->field = V4L2_FIELD_NONE;
 
 	return 0;
diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-core/v4l2-common.c
index 8d5020e3d5e2..f4d4a3260119 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -433,6 +433,30 @@ static inline unsigned int v4l2_format_block_height(const struct v4l2_format_inf
 	return info->block_h[plane];
 }
 
+static inline unsigned int v4l2_format_plane_alignment(const struct v4l2_format_info *info,
+						       int plane, unsigned int byte_alignment)
+{
+	/*
+	 * Formats with a single memory plane derive the stride of the
+	 * other planes from the y stride. To avoid hardware or software
+	 * deriving a different stride for the composite plane,
+	 * multiply the alignment accordingly.
+	 *
+	 * It assumes the following format properties:
+	 * - bpp_div[0] == bpp_div[1]
+	 * - The multiplication factor doesn't differ between the non y planes
+	 * - The multiplication factor is a power of 2
+	 */
+	if (info->mem_planes == 1 && info->comp_planes > 1) {
+		if (plane == 0)
+			byte_alignment *= DIV_ROUND_UP(info->hdiv * info->bpp[0], info->bpp[1]);
+		else
+			byte_alignment *= DIV_ROUND_UP(info->bpp[1], info->hdiv * info->bpp[0]);
+	}
+
+	return byte_alignment;
+}
+
 static inline unsigned int v4l2_format_plane_stride(const struct v4l2_format_info *info, int plane,
 						    unsigned int width, unsigned int byte_alignment)
 {
@@ -440,27 +464,9 @@ static inline unsigned int v4l2_format_plane_stride(const struct v4l2_format_inf
 	unsigned int aligned_width =
 		ALIGN(width, v4l2_format_block_width(info, plane));
 
-	/*
-	 * Formats with a single memory plane derive the stride of the
-	 * other planes from the y stride. To avoid hardware or software
-	 * deriving a different stride for the composite plane,
-	 * multiply the alignment accordingly.
-	 *
-	 * It assumes the following format properties:
-	 * - bpp_div[0] == bpp_div[1]
-	 * - The multiplication factor doesn't differ between the non y planes
-	 * - The multiplication factor is a power of 2
-	 */
-	if (info->mem_planes == 1 && info->comp_planes > 1) {
-		if (plane == 0)
-			byte_alignment *= DIV_ROUND_UP(info->hdiv * info->bpp[0], info->bpp[1]);
-		else
-			byte_alignment *= DIV_ROUND_UP(info->bpp[1], info->hdiv * info->bpp[0]);
-	}
-
 	return ALIGN(DIV_ROUND_UP(aligned_width, hdiv) * info->bpp[plane] /
 			     info->bpp_div[plane],
-		     byte_alignment);
+		     v4l2_format_plane_alignment(info, plane, byte_alignment));
 }
 
 static inline unsigned int v4l2_format_plane_height(const struct v4l2_format_info *info, int plane,
@@ -498,18 +504,80 @@ void v4l2_apply_frmsize_constraints(u32 *width, u32 *height,
 }
 EXPORT_SYMBOL_GPL(v4l2_apply_frmsize_constraints);
 
+/*
+ * Keep the requested plane 0 bytesperline if it is larger than the minimum
+ * already filled in. The strides of the other planes are derived from it,
+ * and each stride is aligned as in v4l2_format_plane_stride(). If any stride
+ * is larger than max_bytesperline, or any sizeimage doesn't fit in 32 bits,
+ * the minimum is kept.
+ */
+static void v4l2_fill_requested_bytesperline(struct v4l2_pix_format_mplane *pixfmt,
+					     const struct v4l2_format_info *info,
+					     u32 height, u8 stride_alignment,
+					     u32 req_bpl, u32 max_bytesperline)
+{
+	u32 stride[4], size[4];
+	u64 bpl = 0, total = 0;
+	int i;
+
+	if (req_bpl <= pixfmt->plane_fmt[0].bytesperline ||
+	    v4l2_format_block_width(info, 0) > 1)
+		return;
+
+	for (i = 0; i < info->comp_planes; i++) {
+		u64 s, sz;
+
+		if (i == 0)
+			s = req_bpl;
+		else
+			s = div_u64(bpl * info->bpp[i],
+				    info->hdiv * info->bpp[0]);
+
+		s = ALIGN(s, v4l2_format_plane_alignment(info, i,
+							 stride_alignment));
+		if (i == 0)
+			bpl = s;
+
+		sz = s * v4l2_format_plane_height(info, i, height);
+
+		if (s > max_bytesperline || sz > U32_MAX)
+			return;
+
+		stride[i] = s;
+		size[i] = sz;
+		total += sz;
+	}
+
+	if (info->mem_planes == 1) {
+		if (total > U32_MAX)
+			return;
+		pixfmt->plane_fmt[0].bytesperline = stride[0];
+		pixfmt->plane_fmt[0].sizeimage = total;
+	} else {
+		for (i = 0; i < info->comp_planes; i++) {
+			pixfmt->plane_fmt[i].bytesperline = stride[i];
+			pixfmt->plane_fmt[i].sizeimage = size[i];
+		}
+	}
+}
+
 int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				u32 pixelformat, u32 width, u32 height,
-				u8 stride_alignment)
+				u8 stride_alignment, u32 max_bytesperline)
 {
 	const struct v4l2_format_info *info;
 	struct v4l2_plane_pix_format *plane;
+	u32 req_bpl = 0;
 	int i;
 
 	info = v4l2_format_info(pixelformat);
 	if (!info)
 		return -EINVAL;
 
+	/* Read the requested bytesperline before it is overwritten. */
+	if (max_bytesperline && pixfmt->num_planes)
+		req_bpl = pixfmt->plane_fmt[0].bytesperline;
+
 	pixfmt->width = width;
 	pixfmt->height = height;
 	pixfmt->pixelformat = pixelformat;
@@ -535,6 +603,11 @@ int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				v4l2_format_plane_height(info, i, height);
 		}
 	}
+
+	if (req_bpl)
+		v4l2_fill_requested_bytesperline(pixfmt, info, height,
+						 stride_alignment, req_bpl,
+						 max_bytesperline);
 	return 0;
 }
 EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_mp_aligned);
diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index 33f5713734cb..9beca133d083 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -600,6 +600,8 @@ static inline int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt,
  * @width: image width in pixels
  * @height: image height in pixels
  * @stride_alignment: stride alignment in bytes; must be a power of 2
+ * @max_bytesperline: largest bytesperline supported, or 0 to always use
+ *	the minimum
  *
  * Fills all fields of @pixfmt for the given pixel format, dimensions, and
  * stride alignment.
@@ -616,16 +618,24 @@ static inline int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt,
  * bytesperline is independently rounded up to @stride_alignment, and each
  * plane's sizeimage is set to bytesperline multiplied by the plane height.
  *
+ * If @max_bytesperline is not 0, @pixfmt->plane_fmt[0].bytesperline is read
+ * as the requested stride, so it must be initialised. If it is larger than
+ * the minimum, it is aligned and kept, and the strides of the other planes
+ * are derived from it. If any resulting stride is larger than
+ * @max_bytesperline, or any sizeimage doesn't fit in 32 bits, the minimum
+ * is used. Tiled formats always use the minimum.
+ *
  * Return: 0 on success, -EINVAL if @pixelformat is unknown.
  */
 int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				u32 pixelformat, u32 width, u32 height,
-				u8 stride_alignment);
+				u8 stride_alignment, u32 max_bytesperline);
 
 static inline int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt,
 				      u32 pixelformat, u32 width, u32 height)
 {
-	return v4l2_fill_pixfmt_mp_aligned(pixfmt, pixelformat, width, height, 1);
+	return v4l2_fill_pixfmt_mp_aligned(pixfmt, pixelformat, width, height,
+					   1, 0);
 }
 
 /**
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
