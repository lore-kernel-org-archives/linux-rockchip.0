Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC62606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 03:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AN9A9hpt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H1FL4JOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SqpKb48XPzv29C3aZy0aBmxr97WvFcUyWajH0twY6Ik=; b=AN9A9hptffqGkzfCqin0FNvCYG
	j5R2OHWRFZSfnm/Ulud5+yuGzjflKFp4sOcioRD/4T8hoy4B3uNolgnTftWn4+aAAAV9baReWgNkx
	sIVpEF7zT7pa3cVdxvT74AC1Nij8C1aMUFi+0p06U60PjaFeuYBkLmezoKgTqlgGCbkRysemdhQn2
	tuORUR/fCuEZG6DXnzFOJKk4vGB21QHS+ncDp0kxDdW576jn4W3g6P+KH8XqEW0rTYd8Vxvp/pXgI
	WPWCFQv65XTuanQQV/qHO8G0V5VicFFpK7v0KUjuWvEogiaS0q4lO6NF5TZi8FMSybM2TGy2yKfMZ
	S5frClAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8H9-0000000Amiw-1Ulm;
	Wed, 09 Dec 2026 03:23:27 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8H3-0000000AmfU-1qZg
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 03:23:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=iE
	32vv/xwd+TlVZKb1MgS8ysIJvNiZOaF2NXL0TrCUQ=; b=H1FL4JOTx45ca4j3ya
	K5S0Wdk3RZfaGAkv1C5JkdmmzEZaOHxgJB0RtQ5mh+KmEp42XoA0MEsfw2LXORi9
	4T/P2F3NvVuZf6N6jsdJDZ+DFtrZm7xvXxgsOxEGqMXrnFtPl0QaF9HzWbB49ueQ
	jwiC6B0P9IDO1BgibVuSeU9YE=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wB3ZjiOyRhrPdp6Ng--.62185S2;
	Wed, 09 Dec 2026 11:22:55 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>
Cc: linux-rockchip@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] drm/rockchip: vop: avoid divide-by-zero and shift UB in scaler helpers
Date: Wed,  9 Dec 2026 11:22:52 +0800
Message-ID: <20261209032252.36-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wB3ZjiOyRhrPdp6Ng--.62185S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrykZrykArykCw1xJF1kZrb_yoW5Kr4kp3
	ykCrZ0yryqkF4jvws7C3W3Ar45uwnIyw42krn7tws7Zrsagan0kr12g3yFgrs0vr129F43
	trWDtF1DCFWjya7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pitCzDUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RF3tWsYyZGaNgAA35
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_192321_853393_AAC9F5AA 
X-CRM114-Status: GOOD (  13.30  )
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

scl_cal_scale() and scl_cal_scale2() divide by (dst - 1) without
validating dst, and shift a value that can be negative left without
validating src.  Both helpers are fed userspace-controlled plane sizes.

Divide by zero:

 - scl_cal_scale2() is called unconditionally on the non-ext VOP path,
   even when the plane is not scaled.  A plane with dst_w or dst_h == 1
   therefore divides by zero, and a 1x1 plane (src == dst == 1) computes
   0 / 0.

 - On the ext path, scl_cal_scale() divides by zero when a plane is
   scaled down to dst == 1.

Negative left shift:

 - scl_cal_scale() with src == 1 (a one-pixel source being scaled up)
   evaluates (2 * 1 - 3) << (shift - 1), i.e. -1 << 15.

 - scl_cal_scale2() with src == 0 evaluates (0 - 1) << 12.  This can
   happen on the chroma planes, where cbcr_src_w = src_w / hsub
   becomes 0 if a YUV plane with a one-pixel-wide source and hsub == 2
   reaches this code.

Both shifts are undefined behaviour and the truncated result is a
meaningless scale factor.  (scl_cal_scale2() with src == 1 is fine: it
evaluates to 0.)

Handle both sizes in the helpers:

 - In scl_cal_scale2(), return 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT when
   src == dst.  This is the fixed-point 1.0 factor for this register, and
   the original formula already produces exactly this value
   ((n - 1) << 12) / (n - 1) for every src == dst >= 2.  The test must
   come before the dst < 2 test so that a 1x1 plane stays 1:1.

 - Saturate dst < 2 to 0xffff, the largest 16-bit factor, as
   vop2_scale_factor() does.  This is a saturation value rather than a
   real scale ratio: with a one-pixel destination the factor only
   affects the position of a single sample.

 - Return 0 for src < 2, as vop2_scale_factor() does, i.e. replicate the
   single source sample.

 - Do the shift on u32 and clamp the result to 16 bits.  The clamp is
   defensive: with the current atomic-check scaling limits the result
   stays below 0xffff.

Fixes: 4c156c21c794 ("drm/rockchip: vop: support plane scale")
Fixes: 1194fffbb102 ("drm/rockchip: vop: spilt scale regsters")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - add Fixes: tag for scl_cal_scale2() (Sashiko)
 - also handle src < 2 (negative left shift) in both helpers
 - do the shift in u32 and clamp the result to 16 bits
 - comment on why the src == dst test must come first in scl_cal_scale2()
 - v1: https://lore.kernel.org/all/20261205022053.19-1-shxzhaosr@163.com/

Compile-tested only (allmodconfig, W=1, rockchip_drm_vop.o and
rockchip_vop_reg.o rebuilt without new warnings).

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
index f04c973..679777f 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
@@ -355,12 +355,31 @@ enum vop_pol {
 
 static inline uint16_t scl_cal_scale(int src, int dst, int shift)
 {
-	return ((src * 2 - 3) << (shift - 1)) / (dst - 1);
+	u32 fac;
+
+	if (dst < 2)
+		return 0xffff;
+	if (src < 2)
+		return 0;
+
+	fac = ((u32)(src * 2 - 3) << (shift - 1)) / (dst - 1);
+	return fac > 0xffff ? 0xffff : fac;
 }
 
 static inline uint16_t scl_cal_scale2(int src, int dst)
 {
-	return ((src - 1) << 12) / (dst - 1);
+	u32 fac;
+
+	/* must precede the dst < 2 test: a 1x1 plane is a 1:1 scale */
+	if (src == dst)
+		return 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT;
+	if (dst < 2)
+		return 0xffff;
+	if (src < 2)
+		return 0;
+
+	fac = ((u32)(src - 1) << 12) / (dst - 1);
+	return fac > 0xffff ? 0xffff : fac;
 }
 
 #define GET_SCL_FT_BILI_DN(src, dst)	scl_cal_scale(src, dst, 12)
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
