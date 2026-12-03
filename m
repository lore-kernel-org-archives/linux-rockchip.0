Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95F0606A698
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 05:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BBect7tC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CV34mYWG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UEUcfHhBvUEen1F+wwM7tZ9lCFxoOhcCu/HRIp3nfLw=; b=BBect7tCEB7NHqcWpXgx5xwnbd
	FYqQJcYdwR8DdPhWVwAMczZvh7DX8UANRay1peoKsuOPTz0isX/1V6NIbWgGw5a4gh8Dtru5HWCTp
	zsKMNdFzqay1fvECt9HB3AADXAU7xCgTGKprRJcPOzSwvJUmP1IphRDMhZeAppNdlEqMGAtGZdzTm
	AggBfh3c6L5H3EOmnIRs2RhVJPbuZk37IPBFtt43i5V7bqNCz0AnbQr4vut10EdRp9rA8Ik5ONX8o
	ilQaN6mwi3J96/okmpKsk4mFoCddfjwWscEN02nuAnr+FjjNcg2xkwpCAmDh75iEERUf9XnV3gO0U
	haG8YJqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzTE-0000000DbXE-1xGU;
	Thu, 03 Dec 2026 05:35:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzTD-0000000DbWX-2mqM
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 05:35:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C207761CD4;
	Thu,  3 Dec 2026 05:35:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796276102;
	b=SPPqXQn/UY5Zq4+96cTQPkL3ymkMEt78pYZNG9Hjt6nd+hewuboZn/+Gfz2Y88WzAbXR
	 ogz3Dyd1hEkREYM4+JHmnIaJ3kz2yk5PKDI2cj+JZZ5X/aPIEVpzrEOYP2tc5AcNlotVD
	 DMBkl6MomykWs/xkE8RUvBG94oFtvIVyqCLULKW4oD67VQUYvM3ZuGCXImMiFP7zhpEin
	 e7EmnC/q8IuTXwteWFtdfjhyONy66fX/7TtvLhh24m/UzgU+EszlFt+vO3OPTauOVntJQ
	 WSJzjEfufAl/WOvunWhaXfKFTjpCG1GLBaeGGt9bQnSgjnvLhBigcp/BcxElotuBJPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796276102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WCFvBRrj8a8HSiHQdXe8+fqttxUTi44JjHH6k0htsm4=;
	b=Z45zpQ9fgypLbKJauQSrTFAz2t5N5t+t+1LzAzj9z4ACPay6aimS4mhbxOL5/goyfImz
	 krruHmppTKRTPun8KgP70Jwk/Vk2Ar9uzEf6aoZashbaGqZocYaJgNoa+9fUXwyVUh+6b
	 C4hN9QxK1SUs0SpCpRboYsQq29KWzvYvjmhfTCoJsRvksigxfmhG7RULJZb4dxWhnmtmY
	 TcDGRkvsktYNmWiwL+yCo51VwycJKzav9jayVMUJynvTRvyWKRXRZl4GLy45e7b12EwGs
	 +M6e8dSLJ6+PJg4L+E7AHTC/60VH/tZ60CPUVN86PKl3AUr0y1IlutabopR/rcdreug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1F821F000C1;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796276102;
	bh=WCFvBRrj8a8HSiHQdXe8+fqttxUTi44JjHH6k0htsm4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CV34mYWGkIG1lt9nubhjTVfAEzrEgHB46vaEq+9mZmP5OY9oyxX8tnEAkZepog/yb
	 S8NGgGPFpcGDpHthUEiMMsMXH9ztV1Eze2hQRlrNz6DyrkC8OamSKHaRccjEIm12pe
	 XhwWbj+2Bqz0q1HRA34wNMs1OM3R/EdoDB53H1vf5nQJEErlQ+fTiFmbx/5dzqOAku
	 N4PHnsSObuoHrKTzis+/DvceuM3R+IPjuPglCX57aT4Ml2Ta36l6AmNhk65yIS9pcj
	 dQbKYUMrCyEMDH0C7TMvq2wn9j+skImJepzsVdtxlxSha5Y/CYnHe8EFVMcRSzgrrC
	 vJq6QF8DkvzVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 424A54F808;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 05:35:02 +0000
Subject: [PATCH v2 4/4] media: verisilicon: Fail the job if the decoder
 buffer can't be allocated
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-hantro-dec-size-check-v2-4-94b63c6251a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276100; l=1704;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Vi1t4idhv9DIH5hqO8lI3K7m3s+QBHKnjrtFAuMLRuk=;
 b=5H7s+W+pVOfoNeHV1zsMtLSPaen9mUaZVt8L5kI36ZYtZlKZc7kIVw0Bvxyx10ptyKbKkSP3+
 0oTXWBv5YyxA729ODtr0ICH9KjdP63bwiFYJQIDgGZFZxThdkknrLi3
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

hantro_postproc_get_dec_buf_addr() allocates the decoder buffer of a
CAPTURE buffer on demand and returns 0 if that fails. The codecs then
program address 0 as the decode target.

Get the address when the job starts and fail the job if it is 0.

Fixes: 26711491a807 ("media: verisilicon: Refactor postprocessor to store more buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 573818ecc9d8..986c7c722ad9 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -146,7 +146,8 @@ void hantro_watchdog(struct work_struct *work)
 
 /*
  * Fails when the CAPTURE buffer is too small for the format that the controls
- * of the request set; the caller then calls hantro_abort_prepare_run().
+ * of the request set, or when the post-processor's decoder buffer cannot be
+ * allocated; the caller then calls hantro_abort_prepare_run().
  */
 int hantro_start_prepare_run(struct hantro_ctx *ctx)
 {
@@ -160,6 +161,10 @@ int hantro_start_prepare_run(struct hantro_ctx *ctx)
 	    !hantro_dec_buf_fits(ctx, &hantro_get_dst_buf(ctx)->vb2_buf))
 		return -EINVAL;
 
+	if (!ctx->is_encoder &&
+	    !hantro_get_dec_buf_addr(ctx, &hantro_get_dst_buf(ctx)->vb2_buf))
+		return -ENOMEM;
+
 	if (!ctx->is_encoder && !ctx->dev->variant->late_postproc) {
 		if (hantro_needs_postproc(ctx, ctx->vpu_dst_fmt))
 			hantro_postproc_enable(ctx);

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
