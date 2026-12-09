Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EF5606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 07:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L0NTYB8x;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=oaBbW8zn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DDFafEVxJbl13BOGWXe5CEVgalzp5zi37hVSueaHihA=; b=L0NTYB8x1aCib1myEkWXVRXzfL
	yHRlYXBWWxuaQ0swF3nkhRPNkWXXIxx4AA1pDWgeu2f2BiFyNg9sUy+kJ0XOhpB/SClp+y+m/8Od3
	WhYQ+aLoMGbph7On06xk5r2uxSvvu/dH4N8X1XtBC2WUuHkWhwmHTOBO1sM3SL2JaYUN49cDMD4h9
	gKeQ/+Z3jmSRcb22XG0cirSQ77EwOcjQg/Yje4A8VMHGJa/xUVUBCRJ6zXYXjAxOPaXNLmUDQh0ar
	LMpA/jjjupS0oeWgJCY9kMnBquulIhoPiwXrSQPozzyCl4f1zFZ/B3N6i875rlGY4bmeiOcztmfjs
	UkuwxMbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCWD-0000000B9b1-3kf9;
	Wed, 09 Dec 2026 07:55:17 +0000
Received: from carlos2.mail.rambler.ru ([81.19.78.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCVv-0000000B9YZ-1faB
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 07:55:14 +0000
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos2.mail.rambler.ru (Postfix) with ESMTPA id 293EE1754298;
	Wed,  9 Dec 2026 10:54:56 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1796802896; bh=SPz4+RyhjYDHWUJLkopMRjqM35+InuySks0cFY0brvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oaBbW8zn46yz8H/dhs1HXr9rhDCKAcx9EiZaoY/xeYFoZYGqg15aIEuBttahPlJaa
	 geIl3sylj+U2l+8HqOPx1gQTelBzmAkxvJV5i25bbdb6TyfhMbB8P1gG7ivP/4WIgB
	 z9/myz93j2j2tPoU0WBHLQa9WCJ7VvzHKGnBWn4c=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	"Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 1/2] media: rockchip: rkcif: remove unused subdev state lock in rkcif_mipi_stop_streaming()
Date: Wed,  9 Dec 2026 10:52:09 +0300
Message-ID: <20261209075211.77450-2-minimumlaw@rambler.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209075211.77450-1-minimumlaw@rambler.ru>
References: <20261209075211.77450-1-minimumlaw@rambler.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam: yes
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_235504_483785_AFFA6351 
X-CRM114-Status: UNSURE (   8.24  )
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

rkcif_mipi_stop_streaming() is called directly from the hard IRQ handler rkcif_mipi_isr().
Calling v4l2_subdev_lock_and_get_active_state() inside it acquires a mutex in interrupt
context, causing a deadlock on stream stop. Remove the unused state lock.

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index bc9518f8db5..7619a0405d3 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -779,11 +779,8 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 {
 	struct rkcif_interface *interface = stream->interface;
-	struct v4l2_subdev_state *state;
 	u32 int_temp = 0, int_mask = 0;
 
-	state = v4l2_subdev_lock_and_get_active_state(&interface->sd);
-
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL0, 0);
 
 	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
@@ -798,8 +795,6 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 	rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, int_temp);
 
 	stream->stopping = false;
-
-	v4l2_subdev_unlock_state(state);
 }
 
 static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
