Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC418606A335
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MODuTfCi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4HM/SMg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3NH+RNRNHXkzGxs/DCs5FTA2jrw0AJTkQjmyOdb+SBU=; b=MODuTfCi0gLc/HRzZdx49jNiMD
	JzbuGFVFMBu9b0UGRRfYwtEycKYS3fu2rpdO6aXxa9atDqln/OF4BUBlY6BuFu7iQkFI2rBh7Flsf
	KaqpGqP5r0D9rl5wA+STNmWZes4W6jxYu9Eoei8ghWjg75Btw8mM3BJ781rz+NEQRvNOP44ysZgoF
	FxRbLCDEUPMvjgyXc10TOCpwg+hhqjEJSsNbJXTNZG/6TD4c8sJ2blr0WCKFI6pDN42+f8UKdjEoa
	0NfCmPZ71VBDaO6SZXXwnjWSTIehwon8Vsb5SAsXIj4cMD/D1Mew3EJviNA+0rjNqNsDgC1znuI4B
	zXs+Wmcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xis01-00000005WQr-3jD9;
	Wed, 30 Dec 2026 11:37:45 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzV-00000005W0U-3Cb3
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:15 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso21074105e9.3
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 03:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630632; x=1799235432; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PZKQVCV7yjhEwE3l+F+hGjVlGFiaJbUNkJxvVyqsLvY=;
        b=j4HM/SMgq1q9BSzu1WZ5+T6KcFB0OS0yKn3D8EXiZrQoYK6u40viB6LMVYJWE8tPKE
         fMc0zzQnJYsd0vynPiTuxDUaIoagBWtCvbI7VukRt9lzBV8orp7xmg3uUTl0Kpj0h6s5
         zDn3RPLUBD2a2VLHqMsJRAf8kNRJj39F6JQU9OhbgOXr9z1Eiqyg8QdQw5p/G2NkQx8/
         cgFdoGXu6jOgY0WJey48hE6aK2j4bjUv0rZCw1nUHHz/4ZrW3xLnXxB0w74i22mIdd3j
         mLxbXKE+BwIrWJb2wv5CqbqWAM+RYrP1JFiiOOvoZ7P0DdSrFil7lRgpnVjbqmXMSZPt
         mJpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630632; x=1799235432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PZKQVCV7yjhEwE3l+F+hGjVlGFiaJbUNkJxvVyqsLvY=;
        b=1Hv0ICPzTXN6FSme/uOrc3fV9N0EKwVW753uteaeJ328BRMr+/AcUW+09uBaJ/OUlL
         gdIqHPchBUj0ISFafflZuZlSlNUH1fzHUtJgPqwbK29pmzQqW5KP5n1ZZ3nyI9lNK9Cn
         XVQX8RNVtIuRPZtXqFIqAUaGw1a+iCLDedZZK+mWxlnkJGlnr51XICh64cwGkQqmwpIk
         nPKD7HiRHgaTYzpOfl88nHPi66P2277KpEQG1nMW4FcrsEQHOi+11OQgWntMhkzZTakC
         laIJv1c6WOLUOec6yQQySjTqjEX3Dg6n3Bzax1+AHqTTvJhILSKr3xIfqluAGxS5+zXv
         1FgQ==
X-Forwarded-Encrypted: i=1; AL+hErEn9SWtaMHKOc6tlUNbVQaAlJkDKWTYI+3usmnQP+wL0hnXHJVfZFsaTeYkGqrvacg9dEzahb1nUPf61WUXOw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGhvTtrvKW4sJ8uFMEJ9DczIuA8ivdHvm5Mzg9YG/TsVlhOJTID
	XeoGkYJlYWt4h5AhF6Rxn81O49TYsJpgX6Kembr5Ct6JQw1HmW3FVFAP
X-Gm-Gg: AZFdTZcVRkGTTOZlgnZMxQuErTozuBA+kHY/ca+jAT/PswgcgbRi8cRSKI0FT+ma4Mu
	MY3cRGHIGzmo0gDO+kT87xeuVpXttQC0VjqKAKRQHxHKYTmlT/H+Boy5202o0+nsXgHYbvov6cq
	8TrBscnkKJFdgYxDKEIFjrxxCd8zqqcIZVHUgz9vcIg+MRjUcqtRZfP1nzzKHjzwZ1t91KIwvIj
	HQDMevnUbUzjJHyM8P8LZaS3kIw49ciHXE0WCgJjY57n5AJgKIvwnGfGVyvw8U7SYCMHKEp2xEO
	/GgFfyu2L+wayxz8gCA+wN+xNmBeEzWrVtXLzu6JqV7H6S+y0WyRCJcPimuas9MP3C5MMJitKbY
	kFez0hxZcRJAcHwjTu5fYW2dwLklf7zzp6d1DnWdGmXtwsHrRzJdS1c/zisyfI3B+uN9r8fCY3K
	OUmy4vkc/VfNKEdFRczKLJFJbakRb870x/zNliTew/9blEj0B/5NEr97nFbhV+SwfyXrru3kY7P
	/iJggaJgj5V6wcncwHZmuzDvsMt4chyp/Yr5W3AHWWsgVAmgtzsRdmXUQlBYg2xejfTgcHwordK
	Gtn2b5ZjLNvkB97wPjJMRvbe5QY8S5qrCB/3csmcl7u7KwbX6q3nmSay9ToPNXVcwTGJ+m053q9
	M/KSp62Dag0GML8ZLRQ9rBgBqqSqaHxNqSQ6tHoIWYFnQDpBPEfk=
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdcf8916bfmr408590795e9.5.1798630631950;
        Wed, 30 Dec 2026 03:37:11 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm863584605e9.5.2026.12.30.03.37.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:11 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: rockchip: rkcif: Fix RGB888 capture width and crop on RK3568
Date: Wed, 30 Dec 2026 12:37:08 +0100
Message-ID: <20261230113709.1817123-2-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113709.1817123-1-b2rancourt@gmail.com>
References: <20261230113709.1817123-1-b2rancourt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033713_867683_C9457496 
X-CRM114-Status: GOOD (  19.71  )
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

The RK3568 VICAP expects the RGB888 capture width and horizontal
crop origin in bytes. At 1280x720, programming the width in pixels
leaves the right part of each line unwritten. Programming the
horizontal origin in pixels can start the output inside a pixel.

Convert both horizontal values to bytes and check that they fit the
14-bit fields. At stream start, validate the RGB888 geometry and
program the crop origin under the same state lock. Packed YUV422
uses a different path: it is written in RAW8 mode, with two bytes
per pixel. RGB888 keeps its native write mode and needs separate
checks for the crop origin and the line width.

On an RK3566 with a TC358743 bridge at 1280x720p60, this restores the
full width and positions a 640x720 crop at (160,0).

With the software alignment checks temporarily disabled, a 640x720
crop at x=164 started at the requested pixel. x=165 gave the same
crop as x=164, and x=166 and x=167 started inside a pixel. This is
consistent with the hardware discarding the low two bits of the
byte offset. Require a four-pixel crop origin so that it is both
word-aligned and on a pixel boundary.

At x=160, widths 640 and 648 gave correctly aligned rows. Each
width from 641 through 647 corrupted the line layout with the
packed three-byte stride. Require an eight-pixel width, giving a
stride in multiples of 24 bytes.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../rockchip/rkcif/rkcif-capture-mipi.c       | 43 ++++++++++++++++++-
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 4e17236..d3e396a 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -29,6 +29,9 @@
 #define RK3568_MIPI_CTRL0_COMPACT_EN  BIT(6)
 #define RK3568_MIPI_CTRL0_CROP_EN     BIT(5)
 #define RK3568_MIPI_CTRL0_WRDDR(type) ((type) << 1)
+/* RGB888 uses 14-bit byte coordinates and 24-byte line alignment. */
+#define RK3568_MIPI_COORD_MAX          GENMASK(13, 0)
+#define RK3568_MIPI_RGB888_WIDTH_ALIGN     8
 
 #define RK3576_MIPI_CTRL0_HIGH_ALIGN  BIT(11)
 #define RK3576_MIPI_CTRL0_WRDDR(type) ((type) << 8)
@@ -897,6 +900,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	const struct rkcif_mipi_match_data *match_data;
 	struct v4l2_subdev_state *state;
 	u32 ctrl0 = 0, ctrl1 = 0, int_temp = 0, int_mask = 0, vlw = 0;
+	u32 crop_start = 0;
 	u16 height, width;
 	int ret = -EINVAL;
 
@@ -912,6 +916,24 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	vlw = stream->pix.plane_fmt[0].bytesperline;
 
 	match_data = stream->rkcif->match_data->mipi;
+	if (match_data == &rkcif_rk3568_vicap_mipi_match_data &&
+	    active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RGB888) {
+		const struct v4l2_rect *crop;
+
+		crop = v4l2_subdev_state_get_crop(state, RKCIF_IF_PAD_SRC,
+						  stream->id);
+		if (!crop || crop->left < 0 || crop->top < 0 ||
+		    crop->left > RK3568_MIPI_COORD_MAX / 3 ||
+		    crop->top > RK3568_MIPI_COORD_MAX ||
+		    width > RK3568_MIPI_COORD_MAX / 3 ||
+		    !IS_ALIGNED(crop->left, 4) ||
+		    !IS_ALIGNED(width, RK3568_MIPI_RGB888_WIDTH_ALIGN))
+			goto out;
+
+		width *= 3;
+		crop_start = RKCIF_XY_COORD(crop->left * 3, crop->top);
+	}
+
 	if (match_data->mipi_ctrl0)
 		ctrl0 = match_data->mipi_ctrl0(stream, active_out_fmt);
 
@@ -935,7 +957,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME1_VLW_Y, vlw);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME0_VLW_UV, vlw);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME1_VLW_UV, vlw);
-	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, 0x0);
+	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, crop_start);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_SET_SIZE,
 				RKCIF_XY_COORD(width, height));
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL1, ctrl1);
@@ -989,6 +1011,20 @@ static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, val);
 }
 
+static void rkcif_rk3568_mipi_set_crop(struct rkcif_stream *stream,
+				       u16 left, u16 top)
+{
+	const struct rkcif_output_fmt *active_out_fmt;
+
+	active_out_fmt = rkcif_stream_find_output_fmt(stream, false,
+						      stream->pix.pixelformat);
+	/* RGB888 crop coordinates are set when this stream starts. */
+	if (active_out_fmt && active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RGB888)
+		return;
+
+	rkcif_mipi_set_crop(stream, left, top);
+}
+
 irqreturn_t rkcif_mipi_isr(int irq, void *ctx)
 {
 	struct device *dev = ctx;
@@ -1039,7 +1075,10 @@ int rkcif_mipi_register(struct rkcif_device *rkcif)
 		interface->type = RKCIF_IF_MIPI;
 		interface->in_fmts = mipi_in_fmts;
 		interface->in_fmts_num = ARRAY_SIZE(mipi_in_fmts);
-		interface->set_crop = rkcif_mipi_set_crop;
+		if (rkcif->match_data->mipi == &rkcif_rk3568_vicap_mipi_match_data)
+			interface->set_crop = rkcif_rk3568_mipi_set_crop;
+		else
+			interface->set_crop = rkcif_mipi_set_crop;
 		interface->streams_num = 0;
 		ret = rkcif_interface_register(rkcif, interface);
 		if (ret)
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
