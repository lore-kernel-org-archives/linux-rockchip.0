Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE83606A322
	for <linux-rockchip@archiver.kernel.org>; Sat,  5 Dec 2026 02:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VJ/oM5ze;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HSxCQ43d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bx/Nvkh/n4yFQaE/sPwIU/VJOiIeukHmc/ie/NzAxBA=; b=VJ/oM5ze7T5541t6ouHZj0rj99
	fNz0VZl8FZv2SQyliE077QoGnas1vw5vlwa2GrEnKNeFxkgjGZIFtwBpGKUJHfXbvow0D+qybjB6b
	kQPI5ah7/NukFke2FaxdKxjud/lvjh2dcIWwoS+HidvwbbaPPUC/g7dHgWqFQr524Ph0svM+SP1eO
	+YsOE2s30LfdPYzSA0p13x6DV4ej/feqmub2tJNtGmW93u50Voo9eVHBH7QMGRWedps0nw6VlGh6H
	zDYFqmktzH7ju2WqpgFsZ5Q8pCxlQfoUGidVYg1KhvD08Jc47xZp0wb2wOjnO7ocxmCVW1EAGVA3Z
	Tlgd1LJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfOn-00000001tyk-39Lm;
	Sat, 05 Dec 2026 02:21:17 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfOZ-00000001twv-1H66
	for linux-rockchip@lists.infradead.org;
	Sat, 05 Dec 2026 02:21:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kh
	TcOaW3mVrksg6kqn9/Z3+BY/1TpTFzsIP9raWn0gY=; b=HSxCQ43doQLboYxwQd
	vEDy+L2yB1xbfL00RM5kAqF5Bod9GKDYcGQSTIiuNQe1VoYCEfBwiLAtwiWIVylO
	5C8B51RijPyWjsZVN9aHqdwRwRtyUaMd+dfn/+HUSYKzBxI/g2o7V7zRgClUCwF5
	LBh23N5SbF41DWOyz3iswLY3M=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wC3LqIGdRNrF+XIMA--.455S2;
	Sat, 05 Dec 2026 10:20:55 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Sandy Huang <hjc@rock-chips.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/rockchip: avoid division by zero in the scaler factor helpers
Date: Sat,  5 Dec 2026 10:20:53 +0800
Message-ID: <20261205022053.19-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wC3LqIGdRNrF+XIMA--.455S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWxZF1fXr4rGry8Jw15twb_yoW8CrWrpw
	s7CrWYyrWqkFWjvwsrXwn3ZrW5C3Z2kayakFnrAwnIgF1IqwsFgFW3Ka4FgrsIqF129F45
	ArZ0q34DCF42yrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMWlvbUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7Qf9PGsTdQfL1AAA3+
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_182112_357778_B0ADE8CD 
X-CRM114-Status: UNSURE (   9.41  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

scl_cal_scale2() is called unconditionally on the non-ext VOP path
(including when src == dst) and scl_cal_scale() on the scale-up/-down
path, both dividing by (dst - 1) where dst is the plane destination
size.  Two reachable cases hit a zero divisor:

 - dst == 1 is a legal one-pixel destination, so (dst - 1) is 0.  This
   is the extreme down-scale; saturate to 0xffff, the maximum 16-bit
   factor, like vop2_scale_factor() does for dst < 2.

 - scl_cal_scale2() also runs when src == dst.  The original formula then
   evaluates to 1 << 12, the fixed-point 1.0 factor for this register
   (scl_vop_cal_scale() uses 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT as the
   no-scale default).  Return that value explicitly so a 1x1 plane no
   longer computes 0 / 0.

Note the VOP2 driver encodes 1:1 differently (scale factor 0 together
with a separate SCALE_NONE mode register), so its "return 0" for
src == dst is not the value to use here; the non-ext VOP has no such mode
register and represents 1:1 with 1 << 12.

Fixes: 4c156c21c794 ("drm/rockchip: vop: support plane scale")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
index f04c973..785d28b 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
@@ -355,11 +355,17 @@ enum vop_pol {
 
 static inline uint16_t scl_cal_scale(int src, int dst, int shift)
 {
+	if (dst < 2)
+		return 0xffff;
 	return ((src * 2 - 3) << (shift - 1)) / (dst - 1);
 }
 
 static inline uint16_t scl_cal_scale2(int src, int dst)
 {
+	if (src == dst)
+		return 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT;
+	if (dst < 2)
+		return 0xffff;
 	return ((src - 1) << 12) / (dst - 1);
 }
 
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
