Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1278606A68F
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 07:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mFbz5EAk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=XFPDZGXT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SkRlTM1tw08GkcbxsWBA9zntPIWjSUqHMKpvrInSCnI=; b=mFbz5EAkl0PFqVLHZryuYPZzuT
	1X/jLrrbk4MwIuxIqEaQwjlHS5A4KPrPwlTH+sfAh76Ma607S62B1IJ2DS9RBHoLimQI1fdVrpIR6
	qIjrti4tavYk8CGDMOPj79gL5Fw6SWKHZGHjiyaJ/8VB3MjL5idJxJFnxfD3v+ODy7o6RJFpVv3jf
	Yd2MbaJKey08FBtikLhwl6mmCUPLtaAMTouWH831tSzOFQnn3Jct4ehO6QIml/f8GJRxEQAVQZdyr
	UT1b5E7tkuKAb5hcIOQ3ZGSrN1Nkhgsk1o2WCPjPf7Dua6fvNZK9t/XLm2jifnw2DcDtBeh6X+OBC
	b1axBV+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCYC-0000000B9l4-2IIj;
	Wed, 09 Dec 2026 07:57:20 +0000
Received: from carlos2.mail.rambler.ru ([81.19.78.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCXz-0000000B9jf-0ubP
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 07:57:19 +0000
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos2.mail.rambler.ru (Postfix) with ESMTPA id E97FA175429B;
	Wed,  9 Dec 2026 10:57:04 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1796803025; bh=JJoU7s/Q6UlQwQtxq4PxTIxTjwqG4rqT5I4U23JXpDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XFPDZGXT/fSjTg+P79IestJKeU3gkyx1m+m6XtOJOJsBRvIEkSGCW9MtxWnHwJREJ
	 u9f3f4NMJ8j1d12lrYO7n6IWPBubLz0QJPjDa+AsYg5/dscZVsDzXGBa/7M1rsTqGB
	 EFpl4uf8DAp2QaacQDpOiCD2dqToxxu7AGAyckik=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	"Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 2/2] media: rockchip: rkcif: fix capture width for 16-bit RAW8 MIPI formats
Date: Wed,  9 Dec 2026 10:52:10 +0300
Message-ID: <20261209075211.77450-3-minimumlaw@rambler.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209075211.77450-1-minimumlaw@rambler.ru>
References: <20261209075211.77450-1-minimumlaw@rambler.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam: yes
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_235718_160414_2E844E1E 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Packed YUV422 formats on MIPI CSI-2 use RKCIF_MIPI_TYPE_RAW8 (WRDDR 0x0),
where the VICAP hardware counts crop width in bytes rather than pixels.
Scale the width by (depth / 8) for RAW8 formats so the full line is
captured instead of being truncated in half.

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 7619a0405d3..137d70689d2 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -741,7 +741,10 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	if (match_data->mipi_ctrl0)
 		ctrl0 = match_data->mipi_ctrl0(stream, active_out_fmt);
 
-	ctrl1 = RKCIF_XY_COORD(width, height);
+	if (active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RAW8)
+		ctrl1 = RKCIF_XY_COORD(width * (active_out_fmt->depth / 8), height);
+	else
+		ctrl1 = RKCIF_XY_COORD(width, height);
 
 	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
