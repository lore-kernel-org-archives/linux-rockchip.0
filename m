Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D95606A32A
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MdBcpoRA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpDpU6KH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m0FlDLu9N/2YsQAVOB0vaaD/KmVHDS9rtoN02BV4rA8=; b=MdBcpoRAQuvc8PQwUIhWVQfEip
	Twy/gj8AqGj6RM7WhxEu/hajYdNddtsVniegEDxoOGJlgLb5hOvNcaNUyPL+ith6iI5FaesNqI2b+
	KDX6DHgPBvpHb2vx5/fSW2zMhORHF6cwt0k0dg2gKhOKCVpPK1aewKdExRqtb1ELgYU7mmAtvsO2U
	lPZaTo+1EZ58T537ZJuGi9gdimAm8E99C1cbpZkU4rByU7QMG52TCmXwnMYz7zY7yXG6ubJnw3gUO
	HaM2UOMd1CY5EPlNImfIKr38S7ylc6wwVi3Ttg8Z6TPewbOSke8rod8D32WlJRw+9/ZmACx5aULxq
	4mW7Mqzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JF-00000005ury-2LUi;
	Mon, 30 Nov 2026 21:53:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JD-00000005urI-10oX
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 21:53:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F248400FB;
	Mon, 30 Nov 2026 21:53:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075594;
	b=RdUW6R/9sZk88IPoqPJUNWSfBN6vqsF51sGfpBONXV2dta9G/J/DEFEvOmwNJnQozycl
	 d7zYTqQQKRKM+YV0Yl/ksKd0LS9jHNHuVHROQERkBA3DiSWAq9+tIH+YNg8ZOdKnc2C70
	 941/oYwTs92nKhGr7xw9jh3VDgiC9yebI6yXCxQi5Al0eaQXz+5M1n7m45tXmSUWLK4LG
	 QKuHjQkQ6s3KTg7Z+zMhV7UjpqzZe2rvGk+OAXCSxYENfB0C+iIV2GRlpMwEP8+vlYpN+
	 WfPy4rO1JX0pAz0dVgRA7C+NOIcz6qaM8IaQuXBO/jrscmA9rt0dCcvveJNpvjcQaWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075594;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ifNX5tfB18+0g8IsBO1OnjyZGXe4gTUt1fxr4lBWLnA=;
	b=xjhs/vtSvwxzzaeJAG1d0X2UkZAeQ9Oobfj0Lcu3DGtZw8IuGsZt3Dke1tYUjHAkjIqj
	 YRD53u0i4EFHGlEX7XB5aZclO5+wnxpYtajbyp+7r1ggF59ymn4dEew8huT+ivbDZmuTA
	 uaIsaI6VFA05qzjhmKGNr+L+dinp0PlWCf7sKDVmJl+i+jjbB2PNDZ971TvJ7ARiylAnw
	 5XVoJ4gXBBv8y8Nv8mAVzMIHUATJJojdn3Uc0F9qLz3SWKN9h8SaAPg3ALYvk4KsVkJbT
	 jEeBgg+FHJTX6sV6a4yPWzUmHasRuZ+tlDo2UJilfALRpph9Yebk232NvUUNT0LAqkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5152D1F00919;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075594;
	bh=ifNX5tfB18+0g8IsBO1OnjyZGXe4gTUt1fxr4lBWLnA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DpDpU6KHbON+VeO5m2QFkmH63vIGNRLBVsSfNGQSfgWxpXMnCPa0VH3M69Lw1UvN8
	 LhT5cx2MIfTuvyBrj6ycIKbsizl+mqBjvW09b8wdcl4IToDLPLhU6uEb5LrsEVvF95
	 +R/6yCqWFNV/5rJ8EhxF2tLv7cGxTzZLkiNGZUpoQ1MUnwMd7ZHyjeUd0nV4s++hYa
	 uv5WVCAPw2yrGc/Geg70mycuHZIFrObd1h3b3NrPxyyt191NPLHkHBS9yiAdwRuuUd
	 jEaBrDLvxjhqHW+vamo3J6gG/MXlxt7aXCfdGb6IeG74q1QaCwKuBslKQZ5EPh2ulW
	 OLFI6B8zzkUPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CBCC04EA0E;
	Mon, 30 Nov 2026 21:53:03 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:53:02 +0000
Subject: [PATCH v3 1/5] media: verisilicon: Size the VP8 segment map for
 the largest frame
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-hantro-fixes-v3-1-5324f239c22e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075583; l=1244;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=jhIjKz1M8/YCrd0xprl/cX9blsCjlQoYFwPm6x3MKEw=;
 b=NZBDc346ppQRr8bPCj8rZ8sqGEJaIeN22cNF5rLAsXcBEQsu+UoC4MmwavX38ikaPLKw44hqC
 /zmOrqXsoHnAyxBdaa3vTI7wc4q8XN6yJJGT+FnfavgY7mubKkBHqpm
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

The segment map is sized at STREAMON, but the CAPTURE format can grow
while streaming and overrun it. Size it for the largest frame, as VP9
does.

Fixes: bbd267daf4fc ("media: verisilicon: vp9: Allow to change resolution while streaming")
Cc: stable@vger.kernel.org
Reviewed-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_vp8.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_vp8.c b/drivers/media/platform/verisilicon/hantro_vp8.c
index 65648c017e76..19a89722bf05 100644
--- a/drivers/media/platform/verisilicon/hantro_vp8.c
+++ b/drivers/media/platform/verisilicon/hantro_vp8.c
@@ -150,8 +150,8 @@ int hantro_vp8_dec_init(struct hantro_ctx *ctx)
 	int ret;
 
 	/* segment map table size calculation */
-	mb_width = DIV_ROUND_UP(ctx->dst_fmt.width, 16);
-	mb_height = DIV_ROUND_UP(ctx->dst_fmt.height, 16);
+	mb_width = DIV_ROUND_UP(ctx->vpu_src_fmt->frmsize.max_width, 16);
+	mb_height = DIV_ROUND_UP(ctx->vpu_src_fmt->frmsize.max_height, 16);
 	segment_map_size = round_up(DIV_ROUND_UP(mb_width * mb_height, 4), 64);
 
 	/*

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
