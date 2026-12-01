Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2E8606A686
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 16:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xt7lhfdE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qogltZc0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0c3VQwbdP5YLwY0V8hs+FVbLcfw+fnj1iLB+aebdSU=; b=Xt7lhfdET03U2oi36oeiS8puCo
	boSuMx8NLPejDuxFK+yKbz3/tb1BVa+3Tismzfzzpd7qurYYAio2905O5GQdKJMkjQm94qrLgdAuO
	ZSqX5uJgDTrP7p09OUK+wzUI1TIf0C51rVD8IZySTiPFoJHovvcUEo9kMGL0ilVnX3HF0fPz1R7MZ
	uFMHRwnMbSmWejVzi+SemvbihsHbe+IAZLX+tDX7Ik7/XnoVfD73PH/TtwSXbIcQRjIpU/W77bgBT
	jch+P6WulLNVjM8NO6Jj5dzJ/uM76Uq6/6Nw1FdSJIXH1lrgCgkcI1SvvZc2xxw69i+ju97tyVRqH
	XdGBczvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR83-00000008nwf-11sV;
	Tue, 01 Dec 2026 16:54:55 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR7z-00000008nrM-01wm;
	Tue, 01 Dec 2026 16:54:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796144088;
	bh=aD9qWAYD8OExjTsEgizf98LVzfqoM+PuIJPfDlYOQuI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qogltZc0pS9Zm2DuY1FfxA7MmVbGqyPgc91FFWsXMBYI/0LfbHWkTnUQP27DI69Xn
	 EbkiISmn5pixkRHjG1jjp1BMm0rfCpf3zlPDoXhn+iPQp+JSD0yh79RjmPotS0GDap
	 Hq5MUT/bWxj0cJR6eq1HbszY4ZVEkLJL+XP5Q9Sl45mGOt2whZJCzMVql4ffi5KwN9
	 a/6SrDGyxwBOoTPrkPiHNn3NPlWyPTLDrfOTkZ5r3+g230/ZhW4stoejpDAn3HZV9J
	 4g12GPHyiS1ojh3psC7p9YfY+8nvrwAokta//TbW8D1TiSqZFAjLmzzJmRoFo//kp9
	 q7EDPukY6IiPw==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 604A017E0192;
	Tue, 01 Dec 2026 17:54:48 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	heiko@sntech.de
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v1 1/2] media: verisilicon: Get ride of hantro_av1_decoded_buffer_info structure
Date: Tue,  1 Dec 2026 17:54:41 +0100
Message-ID: <20261201165442.235578-2-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201165442.235578-1-benjamin.gaignard@collabora.com>
References: <20261201165442.235578-1-benjamin.gaignard@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_085451_207937_ECB3407C 
X-CRM114-Status: GOOD (  12.20  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove hantro_av1_decoded_buffer_info structure to simplify driver code.
Only compute one luma, chroma and motion vectors addresses to avoid code
duplication.

Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
 drivers/media/platform/verisilicon/hantro.h   | 11 ++----
 .../verisilicon/rockchip_vpu981_hw_av1_dec.c  | 34 ++++++-------------
 2 files changed, 13 insertions(+), 32 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro.h b/drivers/media/platform/verisilicon/hantro.h
index 1efa032506e1..bf99187ba7c6 100644
--- a/drivers/media/platform/verisilicon/hantro.h
+++ b/drivers/media/platform/verisilicon/hantro.h
@@ -332,19 +332,14 @@ struct hantro_vp9_decoded_buffer_info {
 	u32 bit_depth : 4;
 };
 
-struct hantro_av1_decoded_buffer_info {
-	/* Info needed when the decoded frame serves as a reference frame. */
-	size_t chroma_offset;
-	size_t mv_offset;
-};
-
 struct hantro_decoded_buffer {
 	/* Must be the first field in this struct. */
 	struct v4l2_m2m_buffer base;
-
+	dma_addr_t luma_addr;
+	dma_addr_t chroma_addr;
+	dma_addr_t mv_addr;
 	union {
 		struct hantro_vp9_decoded_buffer_info vp9;
-		struct hantro_av1_decoded_buffer_info av1;
 	};
 };
 
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
index f143df99cdb5..aea67c881ccf 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
@@ -74,7 +74,6 @@ rockchip_vpu981_av1_dec_set_ref(struct hantro_ctx *ctx, int ref, int idx,
 	const struct v4l2_ctrl_av1_frame *frame = ctrls->frame;
 	struct hantro_dev *vpu = ctx->dev;
 	struct hantro_decoded_buffer *dst;
-	dma_addr_t luma_addr, chroma_addr, mv_addr = 0;
 	int cur_width = frame->frame_width_minus_1 + 1;
 	int cur_height = frame->frame_height_minus_1 + 1;
 	int scale_width =
@@ -130,13 +129,9 @@ rockchip_vpu981_av1_dec_set_ref(struct hantro_ctx *ctx, int ref, int idx,
 	}
 
 	dst = vb2_to_hantro_decoded_buf(&av1_dec->frame_refs[idx].vb2_ref->vb2_buf);
-	luma_addr = hantro_get_dec_buf_addr(ctx, &dst->base.vb.vb2_buf);
-	chroma_addr = luma_addr + dst->av1.chroma_offset;
-	mv_addr = luma_addr + dst->av1.mv_offset;
-
-	hantro_write_addr(vpu, AV1_REFERENCE_Y(ref), luma_addr);
-	hantro_write_addr(vpu, AV1_REFERENCE_CB(ref), chroma_addr);
-	hantro_write_addr(vpu, AV1_REFERENCE_MV(ref), mv_addr);
+	hantro_write_addr(vpu, AV1_REFERENCE_Y(ref), dst->luma_addr);
+	hantro_write_addr(vpu, AV1_REFERENCE_CB(ref), dst->chroma_addr);
+	hantro_write_addr(vpu, AV1_REFERENCE_MV(ref), dst->mv_addr);
 
 	return (scale_width != (1 << AV1_REF_SCALE_SHIFT)) ||
 		(scale_height != (1 << AV1_REF_SCALE_SHIFT));
@@ -190,15 +185,10 @@ static void rockchip_vpu981_av1_dec_set_segmentation(struct hantro_ctx *ctx)
 		int idx = hantro_av1_get_frame_index(ctx, frame->primary_ref_frame);
 
 		if (idx != AV1_INVALID_IDX) {
-			dma_addr_t luma_addr, mv_addr = 0;
 			struct hantro_decoded_buffer *seg;
-			size_t mv_offset = hantro_av1_chroma_size(ctx);
 
 			seg = vb2_to_hantro_decoded_buf(&av1_dec->frame_refs[idx].vb2_ref->vb2_buf);
-			luma_addr = hantro_get_dec_buf_addr(ctx, &seg->base.vb.vb2_buf);
-			mv_addr = luma_addr + mv_offset;
-
-			hantro_write_addr(vpu, AV1_SEGMENTATION, mv_addr);
+			hantro_write_addr(vpu, AV1_SEGMENTATION, seg->mv_addr);
 			hantro_reg_write(vpu, &av1_use_temporal3_mvs, 1);
 		}
 	}
@@ -1355,22 +1345,18 @@ rockchip_vpu981_av1_dec_set_output_buffer(struct hantro_ctx *ctx)
 	struct hantro_dev *vpu = ctx->dev;
 	struct hantro_decoded_buffer *dst;
 	struct vb2_v4l2_buffer *vb2_dst;
-	dma_addr_t luma_addr, chroma_addr, mv_addr = 0;
 	size_t cr_offset = hantro_av1_luma_size(ctx);
 	size_t mv_offset = hantro_av1_chroma_size(ctx);
 
 	vb2_dst = av1_dec->frame_refs[av1_dec->current_frame_index].vb2_ref;
 	dst = vb2_to_hantro_decoded_buf(&vb2_dst->vb2_buf);
-	luma_addr = hantro_get_dec_buf_addr(ctx, &dst->base.vb.vb2_buf);
-	chroma_addr = luma_addr + cr_offset;
-	mv_addr = luma_addr + mv_offset;
-
-	dst->av1.chroma_offset = cr_offset;
-	dst->av1.mv_offset = mv_offset;
+	dst->luma_addr = hantro_get_dec_buf_addr(ctx, &dst->base.vb.vb2_buf);
+	dst->chroma_addr = dst->luma_addr + cr_offset;
+	dst->mv_addr = dst->luma_addr + mv_offset;
 
-	hantro_write_addr(vpu, AV1_TILE_OUT_LU, luma_addr);
-	hantro_write_addr(vpu, AV1_TILE_OUT_CH, chroma_addr);
-	hantro_write_addr(vpu, AV1_TILE_OUT_MV, mv_addr);
+	hantro_write_addr(vpu, AV1_TILE_OUT_LU, dst->luma_addr);
+	hantro_write_addr(vpu, AV1_TILE_OUT_CH, dst->chroma_addr);
+	hantro_write_addr(vpu, AV1_TILE_OUT_MV, dst->mv_addr);
 }
 
 int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
