Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2FF606A692
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tAQIcOA/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+0zNuC7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fVPkrSIZZduXK3b5iVlbkm0eh7c9jycZILHJSuTwgno=; b=tAQIcOA/X43uHQ+Ht+IRlJVktq
	uAWdU2HYCLxhPFrM/KFn/Ri6lKCrZ7Mb86A50JvlU41HIEpb7KoWbPZPC6gyFg4o6RFSBOnFxZt7B
	Icwtb93+TLMDY7uImTKc8jmKQhtbFGA4n8Juus/hq2vGr47sLHOL0Dy4Klrlf4lwcc6HGgjc5tiJa
	hv4OBUr3rwulRiwW83su/p4xqjW+iGRKNhPlX+I2Ug3TEq4eqZtFeGv23FaDv/d9FqMU7IMRAEW5I
	4je2awWJAlguY5lNliYIPfD8onaTGu0UwuTGTJBb8RxHJkcYQxARSw87CqJVEwMlmoOINgHtMItQy
	JkgYM27g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JH-00000005ush-3WOn;
	Mon, 30 Nov 2026 21:53:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JF-00000005urt-1aUn
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 21:53:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27C45419C3;
	Mon, 30 Nov 2026 21:53:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075597;
	b=jh1KsxYL+lvhsVgyhhnB995J0lsHFzcN18yeSYLi6Geikp19t3rX3uKrQL42IO9cY95t
	 LEcKnwWnPrJMM2BU3enha5X+M23j6XvFuS73SGMqrj/Kgxx+Cyunx35UFuH4K/suD/Xc3
	 0gWxF56g2fYC0JF4q6zR7PnVwPzIlGEIbOuX+cYe7s9FzEv5pI7uRhCryGbzeUzeqzdMI
	 gkd8XXxmGpfhtfNvhdRBNMt+efECLtHmJE0P+Y9KQkxZhNJ20NHrEjVMifmJxYTWtAROV
	 KiuWeL/Idg9+ivBPbdzjD+HvCXAAwclh6g5QwGKsyPBPKrstaT+7SlYB2PjI10dCxMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075597;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ND92kB7QhzazyXwbdktO5nIDwNOJwhEoA1bBVwZdTwg=;
	b=WvPEDQDYnT1SQkWQtz/zXYFBsgtXNI+3pK54Le+lrDbvPIwjMz6T3iWvSDwR1Lo/ZJ2T
	 DoozQFvAYPDH34RiKYtl6cLEcaD5stG6NCr4dzy7VinkUHj53exa/kcN7eq2Zim4ZiIeA
	 uXomzSSRfA5llEt8yySZt1bGnGe1dR4s57zJlco5tN/fXqjIocSt5/np+tallYIVtMhtv
	 wh8LFhc9YCQ+Y5qvvIAqLsu0T+EGzaqy/8t4ANACOyxbSQJi3dUJWx0C+9dnRNThT+MUY
	 xrZj2XX3PiFOKfR3MLRrrWgf3sk60N871V0q4tBTvkAAHoUHBUWxTn2P8N39P1sNAXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FE361F00936;
	Mon, 30 Nov 2026 21:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075596;
	bh=ND92kB7QhzazyXwbdktO5nIDwNOJwhEoA1bBVwZdTwg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k+0zNuC7XEUEoBY2KzfwrTKtHtcLeRIm9mTEvZTQY9Dweor7QMQ7a5NUUK/AZ82qG
	 L3OEwd8Sf63MpET0c7TgFWgv/4F3lYBqG8xxTpW8lncDLZL0O4wRSfPdnDxom9xTm5
	 +ABHsJlzB9eY+nuo1V0Y6QOn0TsneKHBkDGRjFHo6vtel3msrUlJ0l6L7L5psebhCT
	 Jz9/xtgw2oVUS0IOBdyzkolwlnExHSnXdsn7LtzJ8MPqslORMIN1e4+r3gR/Wl8O8G
	 17OsgzD7A5AwXLdKfQms+4JCq9j9W6Cr7f3s6NNNGQ2SuSJSQXw0Vcw3s8V2HGBlbS
	 I2fwqhknAsVdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 692014EA39;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:53:05 +0000
Subject: [PATCH v3 4/5] media: verisilicon: Keep the CAPTURE format at the
 stream's bit depth
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-hantro-fixes-v3-4-5324f239c22e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075583; l=1385;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=z6wA5UhKRyhZLv1Z8+PKeHSgyEVM6nTgCwp/U4KkJxs=;
 b=VladG89h0uzUuslMw/zFBnzN8YLTcnbe0lT2OPH0o8CUrhC7e7ohmAeasdtBBz18SYUGX8fgC
 HaJVQIfpoN8CAfs93fs+Q6VROeEiNr0CCjNNJjk6scEgD1GGQGKTIAj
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

S_FMT and TRY_FMT on the decoder CAPTURE queue accept formats ENUM_FMT
hides: an 8-bit format for a 10-bit stream, which the decoder overruns,
or a native format while the post-processor is needed. Replace such a
format with the stream's default one.

Fixes: 8d03c2ab881b ("media: hantro: Support format filtering by depth")
Fixes: 80c7373a456e ("media: verisilicon: Conditionally ignore native formats")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_v4l2.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_v4l2.c b/drivers/media/platform/verisilicon/hantro_v4l2.c
index 315954e090f9..d7385bcf47f2 100644
--- a/drivers/media/platform/verisilicon/hantro_v4l2.c
+++ b/drivers/media/platform/verisilicon/hantro_v4l2.c
@@ -341,6 +341,15 @@ static int hantro_try_fmt(const struct hantro_ctx *ctx,
 		pix_mp->pixelformat = fmt->fourcc;
 	}
 
+	if (!coded && !ctx->is_encoder &&
+	    (!hantro_check_depth_match(fmt, ctx->bit_depth) ||
+	     (ctx->need_postproc && !fmt->postprocessed))) {
+		fmt = hantro_get_default_fmt(ctx, false, ctx->bit_depth, ctx->need_postproc);
+		if (!fmt)
+			return -EINVAL;
+		pix_mp->pixelformat = fmt->fourcc;
+	}
+
 	if (coded) {
 		pix_mp->num_planes = 1;
 		vpu_fmt = fmt;

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
