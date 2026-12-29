Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F18C606A335
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 20:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MbH3xMqU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yW3Jmsla
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q6aZwWo3hzHaZRcrg1Scpc0mYgpHgb4Mb/355JqOxbU=; b=MbH3xMqUIo9SUhU4BtwqKHu8dM
	+msDIGudi6BIvL9jflo5TL4hU++znKQswb5fM3Gc9n2fdvrhVhouwYqxIkr88KYmgB91UjiwSVbnQ
	5jNVwOGX3pjI/AJiJp6csMVi8rz8GMsF0J7xFOTw3XnVVZN2Kq9bod8ORHxB214Eox0j3FiRi5kUH
	H/3rUXtpcQJIY+jVbm/GkGB+ZRgivtwDAK/6RngL/5gjUTgnFqfQPj3PmIegD667PuOkM2yoqU40i
	ciEGJCJ+SZm13F2jfVaXU7lfCUfEf7Old1rS26YeWnVQHdnaucMGo8njqLJxFdLGVZm3aLmrAocFz
	q3Wcphyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidaF-00000004WQs-1gKE;
	Tue, 29 Dec 2026 20:14:11 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xida9-00000004WN9-1o87
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 20:14:07 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3bb6841cc91so1044427a91.3
        for <linux-rockchip@lists.infradead.org>; Tue, 29 Dec 2026 12:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575244; x=1799180044; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMEJ/ysC+gvr109c9lKJCa5inaguPL/2l82PJozvkH0=;
        b=yW3JmslaSW14UVVyn85wQxjlYsbOW6QJ4gJVMoQ05bL+W+h2lL+fFEb+ZN+j2CAm2H
         C19d6SmAUHIEe+q5gU7GVWsENi8JNIUhB6P8wyrpErDBYI6wgtQQasr24dyv4LC9Gu19
         II/JL/PLcHwb5i8k5m8CqAjpcU7E77aFvikm6AR84ikTi0XwPPKGXTvZEjUn0MFaKNrN
         EUAP5/37hibaka6wWMCll+7penZiaRFW9PW4jr7lh0TqujHA5xRi9nKNxCtFWXmp1sXR
         RXJWoHIVXLmMEeIN1tCjPiI2Rc+B475rc91t4TTi7EJajqNLk2w6whzys+Ew8ZOcwmC+
         Qjsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575244; x=1799180044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMEJ/ysC+gvr109c9lKJCa5inaguPL/2l82PJozvkH0=;
        b=tFbklINSYrovPGjEcwFIKeDG0D4qH0hhqMzCjKL9gw7NZ8vYOf3G0UKlbbGghBUZBc
         4SvRgkHgIH4GLgBbxe5DNRD4AoFKnDyBXyMck3A+MrCWo8Nze9j/V4HTF+94dplNu5Rw
         9H5xjXOrIGmb4lN9GswMyFMSojNI7aYeT66mmuwIGfnVOXGoRZ8J1fAwYv6Nzgqc+GbI
         xIYpDsfU12Se5cXlpTUlKvZrDQXBoZ9eRMUpMURYmsAM6M1jzU8OcWKtCF4LzAGIPMAj
         E34r/aHLwV7HamzMTqP8zdrQ9lvau8bckhaxtUD9TEYYsQan+/ZApQrlbo8CVEukxZon
         MQpw==
X-Forwarded-Encrypted: i=1; AL+hErG23fgPLwHRGOVlKg8jWrO1/cqRSOXcEmVp7SNiN2cPCV3Zf4KtjHq96Rkq4KGxBXPDHC06qnYK/xsAFYHmYg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEV2TdOzA+t4rj+6jbAX1rFVP4CLeMUbWQDaQ/8NnGNFklGljK/
	5wCr2U6n07PQsTZIxdn8Fc1AKmqyb8eO5TpnkyeT2kImQWsyjkL0sX+y
X-Gm-Gg: AZFdTZe23RHgODE49GMV5zYl6q5uA5091lMpC8WsKtGggjz/d9czJdblofuRQPwOOfP
	fNAnRBG2ZUuwQWHW5eMxu2p2vnIcJGbBqb7rzBjJEH7QWXi8KvcMsHbR9Yi/HeWZlaFgzhvqVEi
	O5CryBMv/F4xoq9QOte+AvDhEZynLQoTTJxNklHolVFE5n1+/3ygDYG4EWE0D0Pi2xH+6Z+R7p6
	4jLKJeXdZm4u9kjFl9HddGunywxo9WsAFBQsuwz61DxPZqZwT2SP9DTXMO1ioFfjf/KFywqqBfw
	B9kwC6CgTKYjk6kd9I4hqCk3GhaJQZegmYM+Onc/Hb4tBon3tmVTOyrU6VLZl06IzSTn+HAq0Ii
	1AOZXJylC7jxDP4iJO0GfsZAmHjSyccWYhCAYasbOhdJhSD7UljtLXWbH5kd5UwRYOVBtcRkHbx
	0fsTKtmD92hoAD96vZGI/XE5268qEn9Y5QlDivQ5o3B14IXU4XDWxO6IHU2575D6sBibnoyvEbw
	IAVq1WbeDZg6B34GNJttwKbgoCei8z6dnpWM5zHogMYrakpFGIq8tPxkxRVAE31PtBR8C9sQjzG
	NZlqdS+pgml9bqSf80yFTIvdapRX3tM3spanSNoiRoJ22vOMlDnFPk8iraCQInzQiqZcOnqssl9
	GDjDGtENHbrxj5iKAHMM014iUdY7/
X-Received: by 2002:a17:90a:c2c5:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3bbbb4a2391mr35072036a91.5.1798575244325;
        Tue, 29 Dec 2026 12:14:04 -0800 (PST)
Received: from FAIZEL-KB.. ([2001:569:52f5:4b00:be8f:1611:d40d:b485])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm48067088a91.5.2026.12.29.12.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:14:03 -0800 (PST)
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
Subject: [PATCH v3 2/2] media: rockchip: rkcif: Honour the requested bytesperline
Date: Tue, 29 Dec 2026 13:13:35 -0700
Message-ID: <20261229201335.583822-3-faizel.kb@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201335.583822-1-faizel.kb@gmail.com>
References: <20261229201335.583822-1-faizel.kb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_121405_478061_CCDE09C6 
X-CRM114-Status: GOOD (  19.22  )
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

The DMA uses bytesperline as the line stride, which must be a multiple
of 8 bytes, but the driver fills the format with v4l2_fill_pixfmt_mp(),
which doesn't align it. Any larger bytesperline requested by userspace
is also replaced with the minimum.

Use v4l2_fill_pixfmt_mp_aligned() to align bytesperline to 8 bytes and
keep a larger requested value, up to the limit of the line width
register. On the DVP, program the line width from bytesperline, keeping
the current value as the minimum.

This allows DMA-BUF importers that need a larger stride alignment to
use the buffers directly.

Signed-off-by: Faizel K B <faizel.kb@gmail.com>
---
 drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c  | 4 ++++
 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 3 +++
 drivers/media/platform/rockchip/rkcif/rkcif-common.h       | 1 +
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c       | 5 ++++-
 4 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c
index dbaf7636aeeb..64a37d6877e2 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c
@@ -20,6 +20,8 @@
 #include "rkcif-regs.h"
 #include "rkcif-stream.h"
 
+#define RKCIF_DVP_MAX_BYTESPERLINE 0x7ff8 /* VIR_LINE_WIDTH: 15 bits */
+
 static const struct rkcif_output_fmt dvp_out_fmts[] = {
 	{
 		.fourcc = V4L2_PIX_FMT_NV16,
@@ -689,6 +691,7 @@ static int rkcif_dvp_start_streaming(struct rkcif_stream *stream)
 	val = stream->pix.width;
 	if (active_in_fmt->fmt_type == RKCIF_FMT_TYPE_RAW)
 		val = stream->pix.width * 2;
+	val = max(val, stream->pix.plane_fmt[0].bytesperline);
 	rkcif_dvp_write(rkcif, RKCIF_DVP_VIR_LINE_WIDTH, val);
 
 	val = RKCIF_XY_COORD(stream->pix.width, stream->pix.height);
@@ -827,6 +830,7 @@ int rkcif_dvp_register(struct rkcif_device *rkcif)
 		stream->interface = interface;
 		stream->out_fmts = rkcif->match_data->dvp->out_fmts;
 		stream->out_fmts_num = rkcif->match_data->dvp->out_fmts_num;
+		stream->max_bytesperline = RKCIF_DVP_MAX_BYTESPERLINE;
 		stream->queue_buffer = rkcif_dvp_queue_buffer;
 		stream->start_streaming = rkcif_dvp_start_streaming;
 		stream->stop_streaming = rkcif_dvp_stop_streaming;
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 4e172366f258..796aee9aea95 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -24,6 +24,8 @@
 #include "rkcif-regs.h"
 #include "rkcif-stream.h"
 
+#define RKCIF_MIPI_MAX_BYTESPERLINE 0xffff8 /* VLW: 20 bits */
+
 #define RK3568_MIPI_CTRL0_HIGH_ALIGN  BIT(31)
 #define RK3568_MIPI_CTRL0_UV_SWAP_EN  BIT(7)
 #define RK3568_MIPI_CTRL0_COMPACT_EN  BIT(6)
@@ -1052,6 +1054,7 @@ int rkcif_mipi_register(struct rkcif_device *rkcif)
 			stream->interface = interface;
 			stream->out_fmts = mipi_out_fmts;
 			stream->out_fmts_num = ARRAY_SIZE(mipi_out_fmts);
+			stream->max_bytesperline = RKCIF_MIPI_MAX_BYTESPERLINE;
 			stream->queue_buffer = rkcif_mipi_queue_buffer;
 			stream->start_streaming = rkcif_mipi_start_streaming;
 			stream->stop_streaming = rkcif_mipi_stop_streaming;
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index 08a213438d34..63e5a221cd73 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -145,6 +145,7 @@ struct rkcif_stream {
 	struct rkcif_interface *interface;
 	const struct rkcif_output_fmt *out_fmts;
 	unsigned int out_fmts_num;
+	u32 max_bytesperline;
 
 	/* in ping-pong mode, two buffers can be provided to the HW */
 	struct rkcif_buffer *buffers[2];
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
index b117ba57bc75..64cb6246609d 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -23,6 +23,7 @@
 #define CIF_MIN_HEIGHT	 64
 #define CIF_MAX_WIDTH	 8192
 #define CIF_MAX_HEIGHT	 8192
+#define CIF_BYTESPERLINE_ALIGN 8
 
 static inline struct rkcif_buffer *to_rkcif_buffer(struct vb2_v4l2_buffer *vb)
 {
@@ -344,7 +345,9 @@ static int rkcif_stream_fill_format(struct rkcif_stream *stream,
 	fmt = rkcif_stream_find_output_fmt(stream, true, pix->pixelformat);
 	height = clamp_t(u32, pix->height, CIF_MIN_HEIGHT, CIF_MAX_HEIGHT);
 	width = clamp_t(u32, pix->width, CIF_MIN_WIDTH, CIF_MAX_WIDTH);
-	ret = v4l2_fill_pixfmt_mp(pix, fmt->fourcc, width, height);
+	ret = v4l2_fill_pixfmt_mp_aligned(pix, fmt->fourcc, width, height,
+					  CIF_BYTESPERLINE_ALIGN,
+					  stream->max_bytesperline);
 	if (ret)
 		return ret;
 
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
