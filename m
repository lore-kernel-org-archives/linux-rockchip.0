Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23439606A688
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pe2UffKq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DB3wzm1E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XVDNKDy3Z7pGMU4Cxkk06gJcdZRwoyVqGbj1499AOKg=; b=pe2UffKqrwgwwfUYGpUjQGuQ87
	2CWwq8J1BdFAe1mB9bi1NcLk6nOBVdU4VTgGacwv/Qr+5Hlfg2Mly0ZNBzSDYyeJC6lzsFBGUdHVV
	wY6yxPd9JxF2pCT9VuDFEzGL7OVYBxGjA4YcU4Hr/oBnimLMheDegIAResn7IuA9141mYLUFghwjT
	t8Rqb+XcmNPPVA8uzjghOM0c9s1EwHuO0Vn5Q3+Eqjsqo0u1WasZPnUJ/HyWaFswweNHthVckMsmW
	6icxHOhsHLejWT0LkISOF1SKojAFA9OQbG6u3vI0dOxJVJK/zBVmAHiW7XxM3+IiJMeoC6RJEGvdt
	qkrSt1hQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JW-00000005v2z-0w8v;
	Mon, 30 Nov 2026 21:53:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JS-00000005v1A-1HOM
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 21:53:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 15C06406EE;
	Mon, 30 Nov 2026 21:53:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075609;
	b=woI0+2gdp/vkLcXDw0XBvRLDoqHPkWbkzS7vMiPC6h7WbUnSPogKQ5Xk0f8yQBEyD2ur
	 cFTldbqekq0FoLDX4ly/RvR5nh32CRC0E3fh4ZMkPW7bMJ4XWkJTudWXAFOUf7t2gn+z7
	 XWsG5matLAq0/4xLiehwPnPxqxoJxBjOXKHDI4dE8GV2S/R09HmYgxr6tSLKzNAtmMQd4
	 ysY6Y7keXTQIg7+o25uYqYKyetqw8tpw22rxtcVywKoVpAJnXB1AYjUHyRxJREeLtj7D1
	 ji1kskyJed+15qOkFDe5tDAtzCUx67YJJ9m5egXItCxTc2yu2FuViV7w7qbyMeosgzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075609;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7ey7rzfoedf1tO9JhP3x3seuhl+Cs0Gp6nLEkHl29q4=;
	b=UnkkgnvhgmZu6zmTfXTNq/JtJdS5x3j+tOc4WPUVi34TkiKreNoQ0aZeIjXUHgRCG/yw
	 MO+ujMHjsHImKI59Zq9/uVtkdODv11hdKpmfV5FkzlO62FR+Ew3nVfEHqJOMQec/9xxEE
	 Ai4ti9PjlCMjuaNRjJGz8PXRA9UrzZlJYWT0PeRiJp4R0XmFuwjC5odchdbhcmjjF/5RI
	 5FTd/3wUVcBx82dGOdD9SaBDFTNwJHceptvozGvhvlDpHxfoi37Z1WZgrZGE9S6A/peWL
	 EUR7CmdtwQ7MIWAWz9JRwD2zDkwMPYT7lBnhKuupGXXs/kVZagiYsbacGuiIltNheOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E5E51F0089C;
	Mon, 30 Nov 2026 21:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075609;
	bh=7ey7rzfoedf1tO9JhP3x3seuhl+Cs0Gp6nLEkHl29q4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DB3wzm1EqEgowBAVZqd0TRjKOJqNVWdxeDEQ8dHs6gGEDWVcHI/NYwqu8OZEFieFN
	 DX3SZVFERqV9qo8CLkirYeaurJ8jJdW26FllEIr24PVoYfkoR5gGJcWCV7vOvBte0t
	 WgfRWLP+aYZ3a4uhe4Jcu/mumRl6eb8VJWXhA3qsHYR8jnv1I4oupA2kL+wOqkSy9B
	 PD/7uqxq/aXaLPiMhAZeI95KLOJUyjo16cUAxTE3AZIXtIeawrRF5yu7I6JJb3Kq0N
	 J00TKo8I3R6Z/LKOTjfSXFncy2BgEVEr0tarrP2RQssGPbRAFNmM8FMhnk3LC84RmE
	 +3ynuFZY7ozog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99F484EA3D;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:53:06 +0000
Subject: [PATCH v3 5/5] media: verisilicon: Set the bit depth again when
 its control is rewritten
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-hantro-fixes-v3-5-5324f239c22e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075583; l=2675;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=dPg4/hvuI49+W5jQ2fjJk+Bp4SwXHgVxIlOJ6mbe0t4=;
 b=CRqlnlH1Vz0G5qSXHFzJhrC09vFXnWfYipydzcM9Ill3hgtczUidF5qV7cxknXZSy/HZ0WX33
 cQMso3GvMXTDoCMabldnvDTvAN25iabHMOKagY3DiSNuXDesgCKXeJd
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

S_FMT on OUTPUT resets the CAPTURE format to 8 bits, but rewriting an
unchanged 10-bit HEVC SPS, VP9 frame or AV1 sequence control skips
s_ctrl, so the format stays 8-bit. Mark these controls EXECUTE_ON_WRITE;
every write of them then also sends a V4L2_EVENT_CTRL value change.

Fixes: 3c32d94c9c52 ("media: verisilicon: Do not change context bit depth before validating the format")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 5c962847fdf5..aaafe13585a5 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -564,6 +564,7 @@ static const struct hantro_ctrl controls[] = {
 		.cfg = {
 			.id = V4L2_CID_STATELESS_HEVC_SPS,
 			.ops = &hantro_hevc_ctrl_ops,
+			.flags = V4L2_CTRL_FLAG_EXECUTE_ON_WRITE,
 		},
 	}, {
 		.codec = HANTRO_HEVC_DECODER,
@@ -585,6 +586,7 @@ static const struct hantro_ctrl controls[] = {
 		.cfg = {
 			.id = V4L2_CID_STATELESS_VP9_FRAME,
 			.ops = &hantro_vp9_ctrl_ops,
+			.flags = V4L2_CTRL_FLAG_EXECUTE_ON_WRITE,
 		},
 	}, {
 		.codec = HANTRO_VP9_DECODER,
@@ -607,6 +609,7 @@ static const struct hantro_ctrl controls[] = {
 		.cfg = {
 			.id = V4L2_CID_STATELESS_AV1_SEQUENCE,
 			.ops = &hantro_av1_ctrl_ops,
+			.flags = V4L2_CTRL_FLAG_EXECUTE_ON_WRITE,
 		},
 	}, {
 		.codec = HANTRO_AV1_DECODER,
@@ -621,6 +624,7 @@ static int hantro_ctrls_setup(struct hantro_dev *vpu,
 			      int allowed_codecs)
 {
 	int i, num_ctrls = ARRAY_SIZE(controls);
+	struct v4l2_ctrl *ctrl;
 
 	v4l2_ctrl_handler_init(&ctx->ctrl_handler, num_ctrls);
 
@@ -628,8 +632,8 @@ static int hantro_ctrls_setup(struct hantro_dev *vpu,
 		if (!(allowed_codecs & controls[i].codec))
 			continue;
 
-		v4l2_ctrl_new_custom(&ctx->ctrl_handler,
-				     &controls[i].cfg, NULL);
+		ctrl = v4l2_ctrl_new_custom(&ctx->ctrl_handler,
+					    &controls[i].cfg, NULL);
 		if (ctx->ctrl_handler.error) {
 			vpu_err("Adding control (%d) failed %d\n",
 				controls[i].cfg.id,
@@ -637,6 +641,9 @@ static int hantro_ctrls_setup(struct hantro_dev *vpu,
 			v4l2_ctrl_handler_free(&ctx->ctrl_handler);
 			return ctx->ctrl_handler.error;
 		}
+
+		/* v4l2_ctrl_new_custom() drops cfg.flags of standard controls. */
+		ctrl->flags |= controls[i].cfg.flags & V4L2_CTRL_FLAG_EXECUTE_ON_WRITE;
 	}
 	return v4l2_ctrl_handler_setup(&ctx->ctrl_handler);
 }

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
