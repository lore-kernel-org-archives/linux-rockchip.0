Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B36C606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 06:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BO6/ygsD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foBGc45w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x4ATBETlWZ/ItCpO9Fckd9jnYJPhAj+Bnsg62re50Uw=; b=BO6/ygsDoC1vQOhJL98MMJvP9z
	CXXsH8hgw3SrjrdrUWnvqWeMyDwXZgFPDeV1g3KZkL5vx8O0sipCjCytJRmUp4rH44ls11iLj97iT
	KzfAUqNUhjZWPUW67mr5lxMKIKESkxdARZ66XcEzJ9OBXTz9OADgohi/5PIbSwZT+w0jHG4XDdJgt
	pdfKNUmWDSx1ZyFbnFoi9smp0vKRHFSXpIui6YXBMacnR15Rgv+K8dREyfyuxr/bgwzAEM0n9t1dT
	3CEg3exskyACAE0a6tYegbF5Ih6VVTMsYntEcgJ0qEq6ck81JyUfA0Cb+QXN1rx9yeyRNgCvfFwyq
	KmcUDJDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMvp-0000000GpJA-1Iuw;
	Fri, 04 Dec 2026 06:38:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMvQ-0000000GpEw-3Roa
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 06:37:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7AC3E45723;
	Fri,  4 Dec 2026 06:37:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366264;
	b=eGpcc4iiIFo6YC5ggX2SxS2oXJQvfIWalZhsu7Mnazz0+cWTjFQhsmYGwQXmxvykllKK
	 aiRBQioGv8SmE2fsoBQE55My4DaLbYieQL33CpdVbGhHMLAy/o6H/vghaYUrWmFIQuknS
	 uM3lnpeXOsEzFR/5p4ENWKgyulmu9ofzPuHxPeLt92yF0+Wb1jaLJNSjVUiOKEvo9C62b
	 kYp6gH7vhmwzQ4j6ZkKZdp9fZkrjHK4W+cgfywbf6Y68O4HarfNAUGdHBSrSJxo+rZ3Tn
	 6VC/Zh4xV2Mgd9+Hn1EtOO6hVg7tYzIDEL2bhjPYOGhZdswe7LVlx1Xu32v3SM7Zw9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366264;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=miqAOtYt7nUsLKfuyouQIA3YqZJ6ncQRnH9sOjPLJTU=;
	b=W1Vw2vxFvI3uIU7NpsKFr2hAIvrY8/6LSJ+u5K5PD1uHI82TJtWs26HZdjWOc8mZtmFW
	 IgJrnBw0xbB6epNTJ+SJAFYd9O/Blr+CnmUnMbKVBAXAb7N7Gu+EQ+ANZU5Dp2bCDMviz
	 3NYW772qzNV2Wws5J3Rdn86nTql9ZNNsK8YqQVAtEmus9KXfaMs79QKNoxfy92NyTcCGQ
	 9Idd5ug8LM3E/4Wo2eASbD6Fmmwh6ivCrKfbmRtG5Ac0qo2u6P0JI1yOHMF6jEqzIHU+c
	 qSuL/bsolWDU6xAPbgB0rBHbv67uGa2zW0lA6MkK2SsvuPgMDTz1VGvwCZEaEZQYYcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD6BB1F00931;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366264;
	bh=miqAOtYt7nUsLKfuyouQIA3YqZJ6ncQRnH9sOjPLJTU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=foBGc45wmDZCjHaKFguQg3GuXRTmttKkbZNpLNaIT44XbNblAR21XLPn/GHEXXpDM
	 mwMaJrJE/Jnuq2IHS1H0YJCobhH3z6aXXv0qHqrIX5wM2h4j7nVD0jcAuZPiw+4Yuc
	 aZxqnhN0py796Lo2HajvTzGefQq7HPlmgWkOJfmbbGjrvRNZ6tmvxMCDPa5rtuHp2+
	 aMYi4pjbrkBWkm4qU8PdNcLMEtjJL4aDTws5fNEGIOG0s8DZNAlnTBQVg2Sxnu8Gul
	 V5CzImG2puVkRjo/6y52PaZSYiNTSpolE0g/aq5+v1WHZ8KBkzwtfvl1ybAPQ+8OHe
	 QnTVEhMXsCJbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A3564D980;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:37:43 +0000
Subject: [PATCH v3 3/4] media: verisilicon: g1: vp8: Use the decoder buffer
 for missing references
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-hantro-dec-size-check-v3-3-06a758c784e7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366261; l=2026;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=XQbjPN9CsXXUA9ljz8c1AJSRq79mG7waPJnIxkq+o64=;
 b=V6QtWBR6DoGb1hcOZDDeHdu1HZlQVk/Gqp279Z/T31KuBgdiejteelB5qNyLYpytBprz9x7nn
 Of/SRbDM7fzBktGoi5TmAr1DNcyEVQNok5D8XD3QYxWLGSXF4BTAdBu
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
index 6db06aca4511..4e50ec804397 100644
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
