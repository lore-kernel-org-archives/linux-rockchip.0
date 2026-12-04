Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CFF606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 06:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MYcWkgNX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qd/7+1EO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UEUcfHhBvUEen1F+wwM7tZ9lCFxoOhcCu/HRIp3nfLw=; b=MYcWkgNXu0BxNGLkTBME5nR5Ny
	ER2adniCyuPhbOnkIyseN0iucmbqyNdFcKkHR1Iv3YOQt7IqgPcxyG54FcsvyJtR6AIkb84OlT74n
	/W2JDefPL01w83Y84LhHiFTgjaMH7oFhDm99MGcodfwmZ1RbD31KyelURk/u9c2QInjUcHu2fjMzx
	NQECAdoQR/f8fhWP6BzfIXl6CBU/ryQxituz/EhZ0odmxWPOCi69fruPYjMm/KD3qIgci3OOQyOuQ
	kv8zKep0+2J/EUUv43ccXm5iwr6xCe01lUWw7qHP7PBFVe/yiMfa7iQ+K7gj/TX7CV+bn6L0iYsQB
	zszayswA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMvp-0000000GpI3-08Cf;
	Fri, 04 Dec 2026 06:38:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMvQ-0000000GpEr-14Eq
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 06:37:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 05292456C2;
	Fri,  4 Dec 2026 06:37:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366263;
	b=ZIcLw+L1LnW5hxZ5G6II1OznK8JposbFjG1eT6Vo4IkYCPlBC21CTgZRZ85hOYWWbYeR
	 uqnU2BFPu67nf3tm/PdiiDFnySZ0iJdueqTyiVC5D2ZQMxpeW4+y9vl087HFAhHRKeD1d
	 W55yJr8Q+iP0immnnlHgEMEmbY8nWVHEo4x7tadVaJzUyDNyXy6nHXxl/AZLAQ4xA23LI
	 +dAnl6DDH2D28cQYcZCgS2P6l13jYOIsp0/2EqC2fLBoSvPIbpChILhhfXLfp/i+ZnQxx
	 oULFG/uCmNNwjQlxzxLCQJk1zfOsQqEwzIjKRHmrJhLOQpMHq2KlxwWg+v7hiuRK2MQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366263;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WCFvBRrj8a8HSiHQdXe8+fqttxUTi44JjHH6k0htsm4=;
	b=BiqZ56mc73nFARSFgSVYAgr4mfcUtC6zG6vFWZf2ByNJYzQUiltWOXiSEQBwUFijNTly
	 u9XepBDXrpis3lK/bIWAnxjRwQ4kG0BgOOAVaPinGbLOk21DKXznHuLKNHhMzwGm/nDP1
	 IvnZtqbQnJEvUagjmEQaZyEle/A9HrB8K2q0i84CnenGhgfzlsMVqOQ0nQMMamgZDAvkc
	 ZK79gdd+5kW7aeUTuXGIYTaq3VQpxeSpGUrX+IDFOdeNIdxi0vdPCzNM1gyFR010h6UJF
	 bN8WePrziQzFMlbQD5W4sCFtRec8+oF8sXTnKraxhn7Svx0PStlJ9Cz324cDpecPV3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D36401F00933;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366263;
	bh=WCFvBRrj8a8HSiHQdXe8+fqttxUTi44JjHH6k0htsm4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qd/7+1EO8dSaBz4b3YYIxSdCM5gPkkrqMfmu40gSLgBZrgP8GOyH9tcYA89WPz4xL
	 tH89v8sualOxA4gs2VExNtkuFXspl3EqtWEsjwG5fGKWQHV2yQVsofwdCd1QsOL3eV
	 G65RgKOy89TU7sAXurirp5UeIibQES9ZtrPnubphGHfG6suC5hexQXQvskxKjr7K1n
	 xc/yVabUr0cAJfTrMBRJzD4EWZQD9MID3ScrIbrPNgve9220owSHwNFZ2xURI5i6ln
	 tDJIbJ2wKvz3DtvVZSNP5RvZPNflCob5Krmq85+OCewd1gYtsg4kal0tZmndsC52NG
	 IOnIUuZUkACew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 605AB4D984;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:37:44 +0000
Subject: [PATCH v3 4/4] media: verisilicon: Fail the job if the decoder
 buffer can't be allocated
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-hantro-dec-size-check-v3-4-06a758c784e7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366261; l=1704;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Vi1t4idhv9DIH5hqO8lI3K7m3s+QBHKnjrtFAuMLRuk=;
 b=3fNl5ZiXKIfJQ72ogWxLZIAs1ZykBoDu20R2yQ+YDaVe1CzlZCnTI+vcfmDu8kFw2gZeknrDd
 7G9q5kNv6hqAbBCk+BmbKHoocXPa44NKCMJE6e2DmRbMP5ywKSTvMld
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
