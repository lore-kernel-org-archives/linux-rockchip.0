Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A8B606A329
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=06dZqmlW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQohX5BY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xiLUO5V4eCHyG/pdO7WzBreiJ35TeVHFFD6zlXIiZJU=; b=06dZqmlWMB2SUqRpp/h4QIws+1
	0WZhBSWcgj0iq06fogmOtJ9+Se9gqkVMa0cQ2k+A4cOi8oUxYJeqe2JdI8yus4FhCkmMcc0MH7B+6
	2FB9GlZZ5NBn7G7MHZUWouSzlbV8Yof+mmE+FGRjgMHC/TLnqvgcIz3StS/whP8iyULOmDZTlKFW5
	w8Tg1xJnFF15xkQ8DGH6AXh5o3I1p/5Rsy0SRvY8Y9GiLGK0ZPJwhf9uEa/2JDRKsDeFWRKPl7EUc
	OXh+cTyEoJPSibqymmaWf1i7HUs1GQ+Oe0IQWcSudf08q7Ad6v25xVhEYfuRIAsLpbBK/v+NoU/k5
	hAGa5mnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JH-00000005usb-2kbU;
	Mon, 30 Nov 2026 21:53:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JE-00000005urU-0VDB
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 21:53:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99E5A4009E;
	Mon, 30 Nov 2026 21:53:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075595;
	b=ABlG4e8EAbG+UBR6W/bWVpDZApn+dFXVEKzoFdTo9+xcnOLkHOdlG0yEFlsx/c7xpAu2
	 Of8nG2hWbNjJw6zUTja+MGQf982lwK9y9GZ8EdK+iKlE26nhWPB/vVPfb2m/qyKFBRDZv
	 ra+QLRWAwXjjKtr9Yu77lpkzEcJdnZZr6rBmrqDYmsTKdMVbRW8mFPLfRWqPhu4yioX77
	 jTMCWInBP9n7MUNp11P+r2vGYPVwU01goLGxONrDoysuVjvQqzIvfQipJcKvnI7JY5h8J
	 DNgA8cvxyaZWIebDFV6wyujTpAJDyTleBf7CcrZl7Pymd7J3Ja3s/VmKFCa157DxgNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075595;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sLCcqxZCQCfTlvx4K5sC51XLPPZay2r7AvD+5DuLu1k=;
	b=oOnFy7OGagXlKKOBWyY4eDwrzuRf3rE2nSMqaJm1uD48cgXc8g5YndotZQOWZl8NOvBZ
	 HKmuyssqcAB873p5a8ZFYkkDY/Z2wIH36N+fTWoCyGngRhzSrph0rsCVzdE3Y23rjxlJp
	 hvJoEg7c+/NCEKx23CK0MxAdUfhtc+478VR5WZLEEpAdMh47Azr/giUqsuV5Cp3HCB2ld
	 gcjXu7zPOlRDDYX0oTl9iUpHdpNKjC9XleUPbZEXGlCWGPbD/J3Vgv0+B02ob7q8nwBCN
	 bav2EBBhY2897+ng/CAZbJ9OZsw3GKc6kJIV11ylE+Eq8QN68cHO4O2SFErmzYUfc1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 816811F00924;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075595;
	bh=sLCcqxZCQCfTlvx4K5sC51XLPPZay2r7AvD+5DuLu1k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nQohX5BYdPoviu6BQXooBS8QH0rtDFrcRwI7R2+5UEO9cvrNH4YZSfuSd2RkdBZ/l
	 lmQwxnCTPYYsGCLpJqkot+I8N92txy7Hd/Chggba1ueslmaxZK4E8+Zq1l/xtmk3jS
	 BjRW7FXHrijkiN9Rj5GB603o8SYiJUncM4OHdc4mLGnKFZvHsCFfRPdGC20WLaGmhN
	 peDz89E/+HZr8OxlvM7reSazDDrP4JOmwmEVTdHt0e3BRfsoUude2TGo84KvZEI7UZ
	 eyBOCQQC2RJKVRMd1nPCrGjiX01/bRBaCaGSZX+FRxSUHSX+MFj7I97foPxEzU+t2q
	 R9/WEMj/7rpyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 087EB4EA31;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:53:03 +0000
Subject: [PATCH v3 2/5] media: verisilicon: Set need_postproc before
 resetting the CAPTURE format
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-hantro-fixes-v3-2-5324f239c22e@gmail.com>
References: <20261130-hantro-fixes-v3-0-5324f239c22e@gmail.com>
In-Reply-To: <20261130-hantro-fixes-v3-0-5324f239c22e@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075583; l=1943;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=mJbsEGfoGFudE5XICZ/fFq1aPhbQR8B+vDLhcqNk6N8=;
 b=b8d09seCMttg9k8ZP0Xzi/LYkOIt1RPJ49XOx75j8YGcAW1uKcoFkdlA5my2eKFcmUNmA7BXs
 DxcdfdIEsQZBhRCb9IFJje29f7HevaFTS1waY8nYBVmNLz5CBjJWm/A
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

hantro_reset_raw_fmt() sets bit_depth and need_postproc only after
hantro_set_fmt_cap(), so hantro_try_fmt() sizes the format with the old
values: after AV1 film grain is turned off, the CAPTURE buffers lack the
motion vector area. Set them first and restore them on error.

Fixes: 80c7373a456e ("media: verisilicon: Conditionally ignore native formats")
Cc: stable@vger.kernel.org
Reviewed-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_v4l2.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_v4l2.c b/drivers/media/platform/verisilicon/hantro_v4l2.c
index 8d9545423c65..bf5f608bdbe8 100644
--- a/drivers/media/platform/verisilicon/hantro_v4l2.c
+++ b/drivers/media/platform/verisilicon/hantro_v4l2.c
@@ -449,6 +449,8 @@ hantro_reset_raw_fmt(struct hantro_ctx *ctx, int bit_depth, bool need_postproc)
 {
 	const struct hantro_fmt *raw_vpu_fmt;
 	struct v4l2_pix_format_mplane raw_fmt, *encoded_fmt;
+	bool old_need_postproc = ctx->need_postproc;
+	int old_bit_depth = ctx->bit_depth;
 	int ret;
 
 	raw_vpu_fmt = hantro_get_default_fmt(ctx, false, bit_depth, need_postproc);
@@ -465,14 +467,17 @@ hantro_reset_raw_fmt(struct hantro_ctx *ctx, int bit_depth, bool need_postproc)
 	hantro_reset_fmt(&raw_fmt, raw_vpu_fmt);
 	raw_fmt.width = encoded_fmt->width;
 	raw_fmt.height = encoded_fmt->height;
+
+	ctx->bit_depth = bit_depth;
+	ctx->need_postproc = need_postproc;
 	if (ctx->is_encoder)
 		ret = hantro_set_fmt_out(ctx, &raw_fmt, need_postproc);
 	else
 		ret = hantro_set_fmt_cap(ctx, &raw_fmt);
 
-	if (!ret) {
-		ctx->bit_depth = bit_depth;
-		ctx->need_postproc = need_postproc;
+	if (ret) {
+		ctx->bit_depth = old_bit_depth;
+		ctx->need_postproc = old_need_postproc;
 	}
 
 	return ret;

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
