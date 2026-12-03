Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510D5606A335
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 05:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCspPlu1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7iNbgiw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vatp3OUqxk4YcdYVf6URr8N4Ye0kwhKZLLzlcNO5qLk=; b=QCspPlu1wBszIvDPrHW97XIjt7
	myX5LgQeKN3qRRdg0IUlUR5t4ztYTvx46ExrzCAzYLS1kDelpkP1jjvdoQ5YYs/ckIdTKDNs/ur19
	gqiP8IkeaQFHU446F7eqn0JHzof2xI1ZEg1f3d2+BbZG9BNUiUrmq6qq+8fE9I/ZcYJq/caZlxcU+
	lx5TLg5amLD8oyHk5uHceR5ntDpESv9MiyeVK2LJTZKZIMN4lsrIE8rsYkGMqjOvptsDkPQ7Vyfk2
	8ctsLYjTT0FDvvdECs0t+lYnwoYpWVUJsyMkIaVGIoxhuUiDjTCZACqN9sOXD253N4g1BeRSEGClv
	0e9t5LPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzTE-0000000DbX9-1fYC;
	Thu, 03 Dec 2026 05:35:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzTD-0000000DbWW-1Wwk
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 05:35:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB25C4565B;
	Thu,  3 Dec 2026 05:35:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796276102;
	b=kfxE5Wjoj/Utlgu5kG1N+DwhiDCYX0JU1C5ET3c7EqHHxGwsoUlVbeCBWf8unbIUblLs
	 k5i1Xh4uL0FrniNlYgXvbPhn13uuACE6Dd/oaFq6HqUJXzSR2+ijrXtLXr8Q05dg1DIVy
	 hfJhW+yJadYXECf5pmCc2TDbomPmbho3tj/YtVBxHjQeCGGECsSGinDLYV3F5td7m9sFY
	 6txAEZ44I4jwrrvq4hRuxDIiKap0x7v/cNm5YYVHPszTFjHllFcREsRp1/Ltb9cb02CYQ
	 Z0t7BaPAv4c71rjRIcJtA0zCYaMpg4yXxg1De3GV0zSRu1qPH3OQtK/6jipmNH1n7hA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796276102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F7bxjD7lSpPX76n/LmHNrDrrtydR7HRdIHbcbzKz1SI=;
	b=K3Dl2ILQzZUadqBKueVurws8RkksOLT3Ko6X9Chwt6TeKx2oQDRroNYItq4NWt2zWzQ0
	 L7UWncUKuTZ2q/KtnRl3Hz+ONUpEo6Dv8oM4L6VDdV3Zt5sKNofLHAu7NJxurQQxWTFQT
	 J9Dj46Buviva8dB4cBYNIVpookty6OGD1x5EC22/R03I7vSv200R1PCMR/R7dz1ROhXaG
	 FzrSRyyIipyFeiPI37+5N8exoTQJSz2l/MCT1XYmlqJQ3/oYXOOfZKgzv1e2TCfbOPfuj
	 ZwM8XGrIpcQygvGVmjAxh5C9sgNV6TwYLR7cVXOgU94h6dV2UdK0xF2LZfpsgnmdvhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9249E1F0089B;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796276102;
	bh=F7bxjD7lSpPX76n/LmHNrDrrtydR7HRdIHbcbzKz1SI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m7iNbgiwG71TG0etB/AbszPQMOTM2NZ8S+mjZDaq3/ke2kyIKJixPVrR3sDRelBeK
	 zYiGCx+cfl/LsIg/gmT/NKm42PFza1my+7g75n0CDKT/kVLaJXY7BY7wH/d0FijcoY
	 OGkthBTT3zXyourjovNdcHwhgWCfyLzuWUgfvwkTlpbLDHW7WYPl3tTF1AmxiUCSTq
	 LIVi83CWoP5sDSpMY6wwh3vI2+2tUkQme6oKcyoqI36fOCWrBHQFfdhcDi+t/DeuiY
	 95aWc4EMuFdjQrVF6GHF07/rKtib9jD1Y1jxHlyCFHl9zNzPmlb7yJZqGTJE3WXu+D
	 WIksscRB9K+dA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1EB814F803;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 05:35:01 +0000
Subject: [PATCH v2 3/4] media: verisilicon: g1: vp8: Use the decoder buffer
 for missing references
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-hantro-dec-size-check-v2-3-94b63c6251a4@gmail.com>
References: <20261203-hantro-dec-size-check-v2-0-94b63c6251a4@gmail.com>
In-Reply-To: <20261203-hantro-dec-size-check-v2-0-94b63c6251a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276100; l=2026;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=yBXkH7SYnNnlLetWfy1eT8USz2jviGFYkC91nFCCI1A=;
 b=o1iYQNbuAb+VpIL+7VOUFqfPBx8lrtcnAOsAcmlq5f+ko7Pv8Ps78M77vWBvUQ7Vuy1+jGl8R
 aBaikpDYbUwD+u8S6SoNrf5gENvGPoIYChV8CWnLzvaHhVfJG+w4N9W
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

A missing reference falls back to the CAPTURE buffer. With the
post-processor on, that is the post-processor output, not a decoded
picture in the decoder's layout.

Use the decoder buffer, as the output setup does.

Fixes: 8c2d66b036c7 ("media: hantro: Support color conversion via post-processing")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
index 041723fd4c91..d344e8dadadd 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
@@ -378,7 +378,7 @@ static void cfg_ref(struct hantro_ctx *ctx,
 	if (!ref) {
 		vpu_debug(0, "failed to find last frame ts=%llu\n",
 			  hdr->last_frame_ts);
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		ref = hantro_get_dec_buf_addr(ctx, &vb2_dst->vb2_buf);
 	}
 	vdpu_write_relaxed(vpu, ref, G1_REG_ADDR_REF(0));
 
@@ -387,7 +387,7 @@ static void cfg_ref(struct hantro_ctx *ctx,
 		vpu_debug(0, "failed to find golden frame ts=%llu\n",
 			  hdr->golden_frame_ts);
 	if (!ref)
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		ref = hantro_get_dec_buf_addr(ctx, &vb2_dst->vb2_buf);
 	if (hdr->flags & V4L2_VP8_FRAME_FLAG_SIGN_BIAS_GOLDEN)
 		ref |= G1_REG_ADDR_REF_TOPC_E;
 	vdpu_write_relaxed(vpu, ref, G1_REG_ADDR_REF(4));
@@ -397,7 +397,7 @@ static void cfg_ref(struct hantro_ctx *ctx,
 		vpu_debug(0, "failed to find alt frame ts=%llu\n",
 			  hdr->alt_frame_ts);
 	if (!ref)
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		ref = hantro_get_dec_buf_addr(ctx, &vb2_dst->vb2_buf);
 	if (hdr->flags & V4L2_VP8_FRAME_FLAG_SIGN_BIAS_ALT)
 		ref |= G1_REG_ADDR_REF_TOPC_E;
 	vdpu_write_relaxed(vpu, ref, G1_REG_ADDR_REF(5));

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
