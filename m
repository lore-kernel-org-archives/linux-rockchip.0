Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E790660A5BCA
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0TLdjxuR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrzfrefm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yg2nDA3+db/jyANAVm4GUZyjzdgjdv8DbKXfxtrA36M=; b=0TLdjxuRw+tYM4eQ7uiVXqEPoF
	IRZzzZtvx9k0hg0vSyCBt4wXM2cVE2NXLIJZ1iCbzGMsRdzhSX+HOxtWpvzLCy4l0lsjc2p+9Sw6Z
	2IPAVeIxcqbrOR9Swm88nVLEHkQWOn9aH17tlG+EiZRhQteRFaGqfO9yDgQGLSgsK5uSJLgLsa6we
	KFszRl/9NtUAcsiOf2SoK459UJZzAs4jOdM6VqnWWHbzoTYi2HvwWSpCkq6m9NNy8FPFS1GeTQkyk
	sPCxC+TxgfAfFjPFg58Cq1Zl9lJfKQ7TSJDayomrONeSazaQmud7uNqy+vk/3tonhZ9/a+dsHkYs0
	qZHqmpNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzR-00000005Vvr-2oy2;
	Wed, 30 Dec 2026 11:37:09 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzO-00000005Vtl-2nwt
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:07 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso58560295e9.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 03:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630625; x=1799235425; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iv/M4HWiUvVa/kJTRsO/N7fXdcSKdRrGwsW60ExLrhU=;
        b=yrzfrefmo/aZXwUNbZB+REGKKztPqPvZN8dMNnpvejMo9e1yZQf52g4vxCB0t0vISX
         5d7xJ52vHVILwqzET0xyoFfqtNCJtX5sIqmFEJrhGnTuqFJ4gQEEIAZbwLHGVjEgep1+
         jKNAypV65JoluUAcjxZ9cDACyCnYr3Dk4bmPst/mxlFNYirq3oGFoYYDm0ECTRoJ53Le
         KvMBYZvXQIssksZZMxFz+08kC0gWWI/BlwiTzDGYPJa/tqGpJGRLQ99Ek4eEqO5ZMede
         drvk//DwLb3n288a1ktoIzUodaI6/fdo4t/xsONiA4K5kFDoVm5msOaGdkoZK4pttik7
         q/DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630625; x=1799235425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iv/M4HWiUvVa/kJTRsO/N7fXdcSKdRrGwsW60ExLrhU=;
        b=XyA14ZqrfuSODVCsX7I49U0YnvkvJ4Y0gFVwGMNiYSWYPNtuu0MLb7BIFHq4rFsPxd
         dmVjiI6q1lfwIR9NSMiri0nz+zX48mwvmMpVExJfA0JysougMkw8YcFZcLGpoFQdVBzR
         cOiw70YbrvSPazK01e/XC4PtRAe1I44JyoML24XRMi/fFdREkw1nx/DWjI3Fc3MgofFg
         D2v+Uq3E3Lsh5au7Kr48G4BvAtTU/IDP/TWSkb7VZnKlDB+SAzsxLdqRUyGBhK9WdKLS
         V1V5EL+Vp9KviIkkIzrF9kJyiBgkh1f5VSv6VY24P7cCfrWHXnrB6LM3jXrv7teXn6S6
         m1vw==
X-Forwarded-Encrypted: i=1; AL+hErFs831ZY1BI3k78Pv9YOccCRn1BFT4SCDOzR9DsLLW0+pVjRElpm/0FLBzRm9SEiDXAhsfS5iDz4wZlnUff/g==@lists.infradead.org
X-Gm-Message-State: AB4q+uH4wB0RO8aB1bapBGujU1qbc5KQDvi+/VzTSmQ2HtMaGu6esZjs
	GFH2vUe21lIgNKyNcRg42MeMMSskwJ7lGbHuIkgdrVikFF3omEpdvk4c
X-Gm-Gg: AZFdTZfK8eh/fyXmIvaC8RVlgTXe58NEHr/sVoHQVo1eWdRdqC8AH08owyR3X0RAxOR
	ls6OIEl2Z3xF5j+3gvwJbPFNcKFlxUdyCnD0+iMbljRj6CltQ7fRglAm8e1JSDcU3FiXeD1KsoH
	npwcLPoAeYkcqgtdpwVjGLgbc4KP1eqE47DB1UvcSilP5yNO6LCe9AhhsPpwneMt75qsieCpuAj
	dd0P6xFM1Zrw+m9ZRSl+cTATzCeYaCoB8gZl0ozyui0Llw7kLGrXHD2zLMj9WSjXhhWfJG7wwSM
	uhooXG0IEtCBkKJyqA8fadp8eH82so4UawHOuBI7KJ8cIpIcaGmH2qpjnb0BzKI0d1YqdS/c1AW
	0Wh79oDs65d75+28/dfJmnZw0kscXrfidO/d2rUsNO61Hx6zEPcvp2sC3a0FX9qNWskynwopLPh
	uesZifivs58vyRUSfldXLWdx353Wu5HB7db71TUmKWs+NIEx31Ht98E02eNotri0uNxx1jINqYe
	bjwPH/xiyoGE7AwqisLWVoLheZB91yLf1Ut/I1Uh22jVWzhYl+0/FeIFYvsREVKWyBcb8H+3ru3
	fHIFa/63lQfrwqn8r1ZjLNbLk2OW9L93HR6JNy+tPPDbdtKBZE/B2gk+gaau36EoDG8W2SFBPG9
	Zh4CwcY7GMTVleRvciBBq4WURZ4gyn5RGXrS3peMT+gP5TCMyCY8zPPtt2z/5K4gVrU9hrhOG
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr424650765e9.1.1798630624802;
        Wed, 30 Dec 2026 03:37:04 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:04 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/5] media: rockchip: rkvenc: Encode H.264 slices of several rows correctly
Date: Wed, 30 Dec 2026 12:36:58 +0100
Message-ID: <20261230113702.1817047-2-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
References: <cover.1794666330.git.daniel@makrotopia.org>
 <20261230113702.1817047-1-b2rancourt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033706_744389_B07776F3 
X-CRM114-Status: GOOD (  17.74  )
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

A slice made of several rows of macroblocks needs the "cross lines" bit.
Without it, the encoder predicts every row but the first from memory
that it never wrote. The pictures do not match what was encoded. Up to
1920 pixels wide, the stream still decodes without any error; wider
pictures can also give decoding errors.

Set the bit. The vepu540 only supports it up to 1920 pixels, so use one
slice per row for wider pictures. This is what Rockchip's MPP does: it
sets the bit on both the vepu540 and the vepu541.

On an RK3566, with test patterns of 8 to 10 frames at a fixed QP, the
mean luma PSNR goes from 9-14 dB to 46 dB at 640x480, 1280x720 and
1920x1080, and from 16 dB to 47 dB at 2560x1440. Not tested on the
RV1126.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    |  1 +
 .../rockchip/rkvenc/rkvenc-vepu541-h264.c     | 28 +++++++++++++++++++
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  8 ++++++
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h |  1 +
 4 files changed, 38 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index 4ff17e1..0bc4196 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -424,6 +424,7 @@ static void rkvenc_device_run(void *priv)
 	ctx->cur_prepend = hdr_len;
 
 	f.codec = ctx->codec;
+	f.vepu540 = dev->variant->vepu540;
 	f.intra = idr;
 	f.referenced = true;
 	f.src.width = ctx->width;
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
index 2023916..8f3f248 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
@@ -13,6 +13,8 @@
 #define H264_SLICE_P		0
 #define H264_SLICE_I		2
 
+#define H264_VEPU540_MAX_CRS_WIDTH	1920
+
 /* Coarse-ME RAM height by MB-aligned width */
 static const u16 h264_rama_h_width[] = {
 	3584, 3136, 2816, 2560, 2368, 2176, 2048, 1856, 1792,
@@ -60,6 +62,31 @@ static void h264_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h));
 }
 
+/*
+ * A slice made of several rows of macroblocks needs the "cross lines" bit:
+ * without it the encoder predicts every row but the first from memory that it
+ * never wrote, and the stream does not decode to what was encoded.
+ *
+ * The vepu540 only supports it up to 1920 pixels, so wider pictures get one
+ * slice per row.
+ */
+static void h264_slice_build(const struct rkvenc_frame *f,
+			     struct rkvenc_img *img)
+{
+	u32 mbw = DIV_ROUND_UP(f->src.width, 16);
+
+	if (!f->vepu540 || f->src.width <= H264_VEPU540_MAX_CRS_WIDTH) {
+		rkvenc_img_l1(img, RKVENC_SLI_CFG, RKVENC_H264_SLI_CFG_CRS_EN);
+		return;
+	}
+
+	rkvenc_img_l1(img, RKVENC_SLI_SPLT,
+		      RKVENC_SLI_SPLT_EN | RKVENC_SLI_SPLT_MODE_CTU |
+		      FIELD_PREP(RKVENC_SLI_SPLT_MAX_NUM_M1, 500) |
+		      RKVENC_SLI_SPLT_FLSH |
+		      FIELD_PREP(RKVENC_SLI_SPLT_CNUM_M1, mbw - 1));
+}
+
 static void h264_syntax_build(const struct rkvenc_frame *f,
 			      struct rkvenc_img *img)
 {
@@ -201,6 +228,7 @@ void rkvenc_vepu541_h264_build(const struct rkvenc_frame *f,
 		rkvenc_img_l1(img, RKVENC_KLUT_WGT(i), rkvenc_h264_klut[i]);
 
 	h264_me_build(f, img);
+	h264_slice_build(f, img);
 	h264_syntax_build(f, img);
 	h264_l2_build(f, img);
 }
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
index 9abe662..cb44f13 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
@@ -67,6 +67,9 @@
 #define RKVENC_SRC_PROC				0x058
 #define   RKVENC_SRC_PROC_TXA_EN		BIT(29)
 
+#define RKVENC_SLI_CFG				0x05c
+#define   RKVENC_H264_SLI_CFG_CRS_EN		BIT(31)
+
 #define RKVENC_KLUT_OFST			0x064
 #define RKVENC_KLUT_WGT(n)			(0x068 + 4 * (n))
 #define   RKVENC_KLUT_WORDS			24
@@ -117,6 +120,11 @@
 #define RKVENC_ADR_BSBS				0x158
 
 #define RKVENC_SLI_SPLT				0x15c
+#define   RKVENC_SLI_SPLT_EN			BIT(0)
+#define   RKVENC_SLI_SPLT_MODE_CTU		BIT(1)
+#define   RKVENC_SLI_SPLT_MAX_NUM_M1		GENMASK(12, 3)
+#define   RKVENC_SLI_SPLT_FLSH			BIT(13)
+#define   RKVENC_SLI_SPLT_CNUM_M1		GENMASK(31, 16)
 #define RKVENC_SLI_BYTE				0x160
 
 #define RKVENC_ME_RNGE				0x164
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
index 33a1340..16fa1f3 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
@@ -101,6 +101,7 @@ struct rkvenc_rc {
 
 struct rkvenc_frame {
 	enum rkvenc_codec codec;
+	bool vepu540;
 	bool intra;
 	bool referenced;
 	struct rkvenc_src src;
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
