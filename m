Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A126606A330
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 06:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2LTwJXw3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZI+I47GG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yBteN449IsItATwLqDLA2MPRpH9xfoYt1dU4wfdh9xc=; b=2LTwJXw3Vrl1yGuNi+zN+n+BfV
	+x9scO2dFd42wDLZtL4fXCnFbM/ax+twcVcLCcfMwZnaU0iI48fyfW/t5WgNg1Rcv2h9k/766rwvu
	4S5mGF5VUkLyEQbTgR1lFwn/+3m+GXqd5uxJ82Euz0wACXBQFOlGf1aF4IEgBABsVfsUkNmqUF9Gv
	ECvpOBMZTwEgQZC0LvjljUBCfT3Fl7bd6NqKsTBL7Nioe4Ap6xtborTAzc7Li6qTcXfr/OHa9x3Yu
	PPOfKfAxKNDmhRo2xDqjfkaUCOY4AKGeu7gS3II4OYV+cgWCzL1YPnvvTAiKRotAgpv8M2Q3mgwde
	c3/ODHrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMvp-0000000GpJY-1rKb;
	Fri, 04 Dec 2026 06:38:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMvR-0000000GpEy-1g8s
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 06:37:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2A654458B5;
	Fri,  4 Dec 2026 06:37:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366265;
	b=Oy3qxFWYox3nNULTsou/+CxbINkj6iqk9kU26ibaYv+nhQ9FWfwWjvFHRFc60pnTX3f4
	 6fm4k6N11Lm6lHOmuQ0S1h5f9J2BhoKMhRpyGDApMfha2JJenP38K/2+ovfQrxkfe4+G1
	 fTAocGscDIpCuQXFicQzEUklylsiffDxvFBrPhILcVSSrRkYIi02yFgoLL5+lDJLi3bzX
	 U7MPvy5IzYf19zwiMKA/MiWPNp9l4xp3tdpvo6Rd6TA15PRKXlha6eB0Y6mZY4AoYs5c+
	 FM/kJUVR98ctjXvAZf/xc1yE9oOwlFCtlV8cC6XJcTI/kzho+PlxWUHNwY/UJTEsLxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366265;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RHGseqD8MkckILcr/9859m9v/3KlRKUQHk2VdeC9BbA=;
	b=ebgeK0R2FGH+EieZtkjgC/NHfddNMgc4g8pbKh8uQXhkUcHNpeC0MS05nHzIMoOn+T13
	 bN/mnpkl1wBcS0CBqMBfJMByJbvMb330ck/2vN+fqIRULEJOYFlKHNmo+GpbcPN9rStM7
	 8NKA5S0M5q/044O0YSzSU8ZQG5/vJyxnQw1afAqMomZ+OgpZbi0jvJwhbruel7A0320VW
	 e4v4cIf6f6QPKVPjzkptA8C4YLQbvkYPaWY203mx5KqTcoju7R1BxGwpNz29BCZj4hxfk
	 7cKb0K5jSw1u9LCBoJn0gNJC+X4gUqIU/GwOqfnOwYUuBioHfeEXB/3eMko+NNM5aTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 86AC51F0092C;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366265;
	bh=RHGseqD8MkckILcr/9859m9v/3KlRKUQHk2VdeC9BbA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZI+I47GGiXGx6zx+V/Rui+inT5sWBdFW/WJ6CTxYK3Hqg9ryqdZEw3cidUNxwSw6M
	 1eSNU3c6WyyNr5ZQd5OglJ5Sc4PzcHtlCIiJXiE603YxRIiJDechXKTxbn82ncxuUI
	 1OTovwckBA2gNsO00sufDnR1K7Nw1vHrxDMkXNtt95+Iwhf4/S1f4EvkegrF2aQYHT
	 XAucVNL0fuKZ55nxM48PfxHSaTcxczFKtkIdHlywBy1BERERM+JyIAQ9O/FlZ1CeNf
	 4TAVdsZlLXhw7TnT272vjDPb8Td3bcnJAeki3CvN96X1N2ecdJvBAtafmiw0k5iBbF
	 SdkjrUJMhVEXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13CC64D97C;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:37:42 +0000
Subject: [PATCH v3 2/4] media: verisilicon: Don't use a reference smaller
 than the CAPTURE format
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-hantro-dec-size-check-v3-2-06a758c784e7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366261; l=1164;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=p2N58lvm8YBSZKuoMO9/MnUsD+atc6ZQGsFyYv2JSIg=;
 b=Y7IBfdFPVnmamU9J4OkBHjTesnNlvrG5mieCcNEqH5lvCk4ZJzpOgn0HFP6Xfff/VTqDJVBlO
 db3JqrpYcqQD3PdeLI4yydMrRoWCKZ8KGsxwVGzrC1ln/P6LzYsPuQI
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

hantro_get_ref() returns a CAPTURE buffer by timestamp without checking
its size. A buffer decoded before the CAPTURE format grew, or one whose
job was refused for being too small, is then read as a reference at the
new size, past its end.

Treat such a buffer as a missing reference: the callers then use the
current picture.

Fixes: bbd267daf4fc ("media: verisilicon: vp9: Allow to change resolution while streaming")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 6e2a90dfc639..573818ecc9d8 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -66,7 +66,7 @@ dma_addr_t hantro_get_ref(struct hantro_ctx *ctx, u64 ts)
 	struct vb2_buffer *buf;
 
 	buf = vb2_find_buffer(q, ts);
-	if (!buf)
+	if (!buf || !hantro_dec_buf_fits(ctx, buf))
 		return 0;
 	return hantro_get_dec_buf_addr(ctx, buf);
 }

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
