Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0201460A262D
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mOrb5Tdf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVwjtchg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EGruK7mvOFtSPbrEoUKNqIczExNzo7WFnzOxtbqSPIc=; b=mOrb5Tdfz8XQRs0mjRc3uVFXCn
	iv/jg1WrilRILu4PSoadbh8LzYn95eFGk63uGIKIL9UxEe3HSQAgDkNv767AnN7Pf3DFFATYTDz1D
	cb9GPUvOdNuwVgans5Mp02ckeXlk2lCwnX8Tn08fW+UqD46DnGIVbbkygyUP+QxTNJ6VwNLNR/lBm
	G+WoL7EXnnAjX0rpBBJnTQWDCxj36x0I2WQC20V5Q45Pm+Npfau4Vlwtl+X1iPfzzEqK1/ihbpdeY
	Uxaxf/Oj+DRB6mQ89Q9R3pyJyPWpti4ws+JylqFu7sQvDfsn6jz3u1DyoxuMXpQqE4SK454A/MGUB
	ceD/AK0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzS-00000005VxW-42ZM;
	Wed, 30 Dec 2026 11:37:10 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzP-00000005Vu1-2WJZ
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:09 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso50846125e9.3
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 03:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630626; x=1799235426; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7XXhQJpZ2kPCpgPQknKEApGjhgVGwfAFw0FdWsJg3Dk=;
        b=IVwjtchgE4Ybr3E/JHXLSEij0C2T3tAS/SqWfHh12sp5C3lFN+zBeN9YSkNQiaFobA
         SOGHIYS3FvfnJMNj0M/e+ENn0uYvxsH9w4DH4PKjbrok50sLF43ywKw5HQA0jfyjLiM4
         ueLFlpBEyoB5IWMAQAymdCxVuA/g9IlKhfupIgLUIQEewC8Fd7Su1T5InoxJiPlwGNC0
         GkG/GV65WAkSlEtMiuvEZduNhyAeRP8WEenF9rF+sJUsk2JOwyS/PnHyYe3iKV5kxfsi
         SGIfJRHNfo5zAoPmxwSlt/T6xNBu7t4X/an8Sr13B2KfEt1uSTOwh2ErzLVHHWIYezNN
         dubw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630626; x=1799235426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7XXhQJpZ2kPCpgPQknKEApGjhgVGwfAFw0FdWsJg3Dk=;
        b=J0gKqQZx1KlJ50MWTw/qpl4PpM2KkXNGyYNOfTaBXaxV+5rGhX0fm0qUAzSzuPVa6X
         vrEpNBqMrh1iJ7Ocv+MPh8G6aCIuTzklbWIfETMZgbY1QtGGyxDRa8YRac/B8ojISlvz
         JMHyShfg8i05EduL9DbAoZD5IbJXjdvNZztzoklQ68JvjFV7jNoCH5KS6CtEf+68vxLB
         xF4lNAU3v78/veFJ8pmoco9fqzeXi0WymSpwMF9oYysWHMNNIJy/7fcIyb4lMrxsdN7q
         RovgUmq4463WjruNw1IR/I9MuiNFE2Wbw3xEthFUwQ6mNhjqFTgagArt9RhmzmmJkp5J
         VaBg==
X-Forwarded-Encrypted: i=1; AL+hErFJL8TWRgSnv4GM5OXVog+uB0BrSydW+IVuoX3Po/e2cMlZ8lWCP53WXxrvl/sPS7Vqjh/1zp9m6N7XaUW2qw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFCl5rvwznzJ0sw2EdvokDb4E7VQLIlVDjlclV0j9/ofv1OQdNT
	44CFi4A/PYaVrn8NxJ6g9alGhCxyQeQ+sFfb3IEdBcy3ggwsDvInaE74
X-Gm-Gg: AZFdTZeLeKUOkhyL969qU7bprOYkFA4ynkMkI9odmHM9/Vh2dbqMT2M/3e2EZkOUfWi
	ZTCCiV6lMG0KZBK8kjvrZrInbZLNRQSqcTA0Yy3Lr0DD1WsU+bwGcHkOEvBLAVbIfCTk40n74dN
	S/E8pGdhFOvfGPOwcfrU7f4WxywMHCqs34iMI365CP4TjV9jqsLCv+5cR6aJAwREB5Ma+nmIVHP
	0y1C5LWXi+hPa6VovwJfiTnhN29l7w3+YrQ34eH7nEjB5fMeRAUfTZa63GpC/XxpM2Fsqs5kn5C
	39GeAlcvGgBrO/I8vlN5Eog5CW8A7qMbJSsIPM+H50X4cQC71EjmQ+CXK2LX1G8WC9pGbl0EGZm
	sT4AaM7ZLm/YsFEAJklvZtGxRWHLdXrXd//qlLjiYcrSdUurrHNpW9zKyx9Rq7kstMiXt9ymc9j
	7YOHbUODZhgGDrFSROl0x+sGZHLj9y76T1H4FRq2PvgXZ70k7id3z0JbV6jh6bG0kAQqdunGoBD
	s4Q/olvZAP+bOkYnJxlekVnXHZgBCR4J0p0Le7SCTlTZYTkvQaQks5/fube8zUUm7Cdjte+N/Ai
	zgtNgFSiTUtOOw586MxHA86nZIQOpGRprUPO5Vqt31aU+1zaG+qpqB8o+/kKfRNZqSTBf+buHtp
	SEi4h7KVeO2EaCUO13QsB8DiOKqO8QwLCCJMQ++khIehurqDw6hyq
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id 5b1f17b1804b1-4bdd50f5b43mr491018835e9.15.1798630625653;
        Wed, 30 Dec 2026 03:37:05 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:05 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/5] media: rockchip: rkvenc: Size the motion search RAM of the vepu540
Date: Wed, 30 Dec 2026 12:36:59 +0100
Message-ID: <20261230113702.1817047-3-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
References: <cover.1794666330.git.daniel@makrotopia.org>
 <20261230113702.1817047-1-b2rancourt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033707_680889_2F9440FD 
X-CRM114-Status: GOOD (  19.55  )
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

The RK3566 and RK3568 encoder has a smaller coarse motion search RAM
than the RV1126, shared between the search window and the line buffer of
the down-sampled reference picture. The driver sizes the search window
as for the RV1126, and does not set the width of the line buffer.

The streams decode correctly, but the motion search is less efficient,
and at 1920x1080 its result changes from one run to the next. Compute
the height of the search window that fits, and program the width of the
line buffer, which only exists on the vepu540.

On an RK3566, with a scrolling test pattern at a fixed QP, the streams
get 5% to 7% smaller at 1280x720 and 10% smaller at 1920x1080, in H.264
and in HEVC, and are identical from one run to the next. For pictures
wider than 1920 pixels, they still change from one run to the next.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../rockchip/rkvenc/rkvenc-vepu541-h264.c     | 20 +++++++++++++------
 .../rockchip/rkvenc/rkvenc-vepu541-hevc.c     |  9 +++++++--
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  1 +
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h | 18 +++++++++++++++++
 4 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
index 8f3f248..87d5d92 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
@@ -47,19 +47,27 @@ static void h264_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_CNST_MV_LIMIT, 2) |
 		      FIELD_PREP(RKVENC_ME_CNST_PMV_NUM, 2));
 
-	rama_h = 17;
-	for (i = 0; i < ARRAY_SIZE(h264_rama_h_width); i++) {
-		if (w16 > h264_rama_h_width[i]) {
-			rama_h = 8 + i;
-			break;
+	if (f->vepu540) {
+		rama_h = rkvenc_vepu540_rama_h(w64, 1, 18);
+	} else {
+		rama_h = 17;
+		for (i = 0; i < ARRAY_SIZE(h264_rama_h_width); i++) {
+			if (w16 > h264_rama_h_width[i]) {
+				rama_h = 8 + i;
+				break;
+			}
 		}
 	}
 	v = 2 * srch_v + 1;
 	hc = (srch_h * 4 + 15) / 16 * 2 + 1;
+	if (f->vepu540 && w64 < hc)
+		hc = w64 * 2;
 	rkvenc_img_l1(img, RKVENC_ME_RAM,
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_MAX,
 				 (min(v, rama_h) - 1) * w64 + hc) |
-		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h));
+		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h) |
+		      FIELD_PREP(RKVENC_ME_RAM_CME_LINEBUF_W,
+				 f->vepu540 ? w64 : 0));
 }
 
 /*
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c
index 0a6dea9..fbf2072 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c
@@ -30,7 +30,10 @@ static void hevc_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_CNST_PMV_MDST_V, 5) |
 		      FIELD_PREP(RKVENC_ME_CNST_PMV_NUM, 2));
 
-	rama_h = w > 2688 ? 12 : w > 2048 ? 16 : 20;
+	if (f->vepu540)
+		rama_h = rkvenc_vepu540_rama_h(wc, 4, 24);
+	else
+		rama_h = w > 2688 ? 12 : w > 2048 ? 16 : 20;
 	s = 2 * ((srch_h + 4) / 4) + 1;
 	m = min(2 * ((srch_v + 3) / 4) + 1, rama_h / 4);
 	if (wc * 64 <= 512)
@@ -45,7 +48,9 @@ static void hevc_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_MAX,
 				 wc * (m - 1) + (wc >= s ? s : 2 * wc)) |
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h) |
-		      FIELD_PREP(RKVENC_ME_RAM_CACH_L2_MAP, l2map));
+		      FIELD_PREP(RKVENC_ME_RAM_CACH_L2_MAP, l2map) |
+		      FIELD_PREP(RKVENC_ME_RAM_CME_LINEBUF_W,
+				 f->vepu540 ? wc : 0));
 }
 
 static void hevc_syntax_build(const struct rkvenc_frame *f,
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
index cb44f13..c6fd3fb 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
@@ -144,6 +144,7 @@
 #define   RKVENC_ME_RAM_CME_RAMA_MAX		GENMASK(10, 0)
 #define   RKVENC_ME_RAM_CME_RAMA_H		GENMASK(15, 11)
 #define   RKVENC_ME_RAM_CACH_L2_MAP		GENMASK(17, 16)
+#define   RKVENC_ME_RAM_CME_LINEBUF_W		GENMASK(25, 18) /* vepu540 */
 
 #define RKVENC_IPRD_CSTS			0x194
 #define   RKVENC_IPRD_CSTS_VTHD_Y		GENMASK(11, 0)
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
index 16fa1f3..11765ca 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
@@ -122,6 +122,24 @@ struct rkvenc_frame {
 
 #define RKVENC_L1_CFG_WORDS		(RKVENC_L1_CFG_END / 4)
 
+/*
+ * On the vepu540, the coarse ME RAM (1296 words) is shared between the search
+ * window and the line buffer of the down-sampled reference. Return the window
+ * height, a multiple of @step, for a picture of @w64 units of 64 pixels. @max is
+ * the constant that Rockchip's MPP uses for the line buffer of each codec.
+ */
+static inline u32 rkvenc_vepu540_rama_h(u32 w64, u32 step, u32 max)
+{
+	u32 h = step;
+
+	while (h < 17 && 1296 > (h - step) * w64 * 4 + (max - h) * 4 * 7)
+		h += step;
+	if (1296 < (h - step) * w64 * 4 + (max - h) * 4 * 7)
+		h -= step;
+
+	return h;
+}
+
 struct rkvenc_img {
 	u32 l1[RKVENC_L1_CFG_WORDS];
 	u32 l2[RKVENC_L2_WORDS];
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
