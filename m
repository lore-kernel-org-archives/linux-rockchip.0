Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FCF606A32D
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xYvglGSv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbMdLzYs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gTqhsNKkvTCIkbmORn3g726fOVFYm+EipJWVqoF3+AM=; b=xYvglGSvSXXWF2/PlZd6Vnxmfl
	Ex6UHtvFZ41vOLVP2fDuOE8I8lB6ZVcCcd8hgCCFRzjYthVQZXhokuuXHgy/ZS3PrtQTgC/R1vp+b
	2lzFe4vuLprQZNY/N3yMKT+ie9mRSUZOuxVSiCdr4pQJu6g+zD5Wa9kIndZ+4cHC9Sgbt2xTQ79oS
	0D/1fdRLEBwvQFeuK6bY9fUlVD/MxmCn1OAxLIMv6GGbR+9Ydq7CUZqNgCu6AHGMnG03IL92fEzqW
	H/LxNlUWebZ3e4rhiN2fzXZccN3tezL2hPJCgqg/EsyqnqXUq3y3v+uHRYa5valEKr/oReRnELU++
	LORfu1sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Ja-00000005v65-1Hy0;
	Mon, 30 Nov 2026 21:53:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JY-00000005v4l-2wzh
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 21:53:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76B3343946;
	Mon, 30 Nov 2026 21:53:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075616;
	b=cVMDEWe1AbwTY69bFtx1FCWvKFZ9k8EY4431sP7M7dlbTN2UYgyAxlMLZ75fEzuQyrZz
	 Vnt2+TQqOCwzXSf7tOhx2kuum+SA7dzqx3Vo4mQWcjoUSwrJZbJF1WqD515CMBSIP2ted
	 4kd9rm2Ay1eXgRD3mMJhkYUfOiCYNKiSJP9ns0PyG05cxDw25mHdQQuCD/90+z0CpDMXP
	 RoIkC9q/9rEx2//9CiYsLw1XPltXg1k8kY3h+UyfEOgBQ/eDRUCQ8WIc8NoZYJeGN+9jm
	 zWxIqFn5QjidelE3Ur2s9FGOlDbsbNuDcqfoobOfL+ABlTLiYDx06cRQjy8SGesEh6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075616;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AsBJ0luJ60ofbxCO49OhT0H1pYosSFbOotiPpZ1TbII=;
	b=N9olc2ujtmhy3vo4+jFzqLhqY3xsOF7TNcfmTUXXnt9DgYG3U+XP5R2rnH/Epf5M0dBc
	 iEXja7ahIRa7t0kIkuiQSh3tr5tsFcsBPAuO+mm9nPLfoMoJtwMjTj2gmS7J8rzpdkqOR
	 UsAvT5hx4gsyYteM9aBVcTAElo3mzmxFdE5e5yuz617OEZvy5U7ffXVaBtfwPBcolFR5B
	 9BjttmJVyea/gNaOJfmk9OGpB6PM/a6h+l+fg0KyhwD0lha5FFMIFsWc4SIKgU/o/P8Bq
	 /swtMe2dJ129BKWhcRZ5yk2wdreEjmWpa3wWnq1AxyqfJSkf2GNduvh1Ln5yzSa/KJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FDAB1F00935;
	Mon, 30 Nov 2026 21:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075616;
	bh=AsBJ0luJ60ofbxCO49OhT0H1pYosSFbOotiPpZ1TbII=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LbMdLzYsa18ZnQI3a+mlTXGyhs0TUbmk6gANIYvHzqHii7G72Zj+TViJ0qns9y7eJ
	 jzi0moQx+KuvhvDyjhPMdx9JGNc3YnOBzxtP15YkGr3m3Dou3v0GsuCx4GTG3f4CyB
	 6pZxyTDAdoZM9Kxp6/ujqtf4CwvmWQfDsLCNSuDPc7TAbsgouvgjGw5myXnudIGopT
	 23WKuTDwIoWdRYvSNGSLxNa0g/fMukpKxwAk+T6Qhm9ILUWOzPuFLAnzr6Q+DQugGn
	 BqvgD4yQK9G7h2vhr7jvnNVrYdrgt4TQaHdu2BJeNaxPy5oeiO6kirU7HNy5JKnBjR
	 FXX2rucqE9yCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 39EA14EA35;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:53:04 +0000
Subject: [PATCH v3 3/5] media: verisilicon: Size reference frames by the
 stream bit depth
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-hantro-fixes-v3-3-5324f239c22e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075583; l=1210;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=bPkJrTEXY1a6wMgz+Ze6RWJhGrht5F+GUKGnlOutmIA=;
 b=n068vJo7iSd98wiQKxqDqAURVA3E7tbBe4aKIfmAWO+BblvRybLiYFOhijrFecAKZKXi/rVGx
 /y1XuSFm9CgAVkiwAd6+At8tnJHMxXlmlnZkCTiROs5tAQfe/7bqr/5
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

The reference format takes its depth from the CAPTURE format. With an
8-bit post-processed CAPTURE format (NV12) on a 10-bit stream, the
reference buffers are sized for 8 bits and the decoder overruns them.
Use ctx->bit_depth instead.

Fixes: db300ab0e9d3 ("media: verisilicon: Store reference frames pixels format")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_v4l2.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_v4l2.c b/drivers/media/platform/verisilicon/hantro_v4l2.c
index bf5f608bdbe8..315954e090f9 100644
--- a/drivers/media/platform/verisilicon/hantro_v4l2.c
+++ b/drivers/media/platform/verisilicon/hantro_v4l2.c
@@ -131,9 +131,8 @@ static int
 hantro_set_reference_frames_format(struct hantro_ctx *ctx)
 {
 	const struct hantro_fmt *fmt;
-	int dst_bit_depth = hantro_get_format_depth(ctx->vpu_dst_fmt->fourcc);
 
-	fmt = hantro_get_default_fmt(ctx, false, dst_bit_depth, HANTRO_AUTO_POSTPROC);
+	fmt = hantro_get_default_fmt(ctx, false, ctx->bit_depth, HANTRO_AUTO_POSTPROC);
 	if (!fmt)
 		return -EINVAL;
 

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
