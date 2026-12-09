Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58D1606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 04:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w0SB5rZ/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=msC5OLAw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8YOFgM2MsPEikA6gZKwhYBYAy9kQ39kvXtIQzo0D+1Q=; b=w0SB5rZ/mxqgT6XIqFyENmzNcK
	Vv/I53kmXNZwP85ZubmcNxvGzhuHneHJQBmfQpFFSPwXCe4x/YeavHVkk3IXifl34ORbwT8vrE/jr
	0spSRpg1dyi6o62Jgot58wbRQEPZ8ibCCCjDIDhiPZregcUFPa0VO+4+wuz9lnaXYcmbhBAm6ybJh
	r0yw+28nln9ELQojITgGwD7rOtXdevnxYzd622NEqFDLnHgv6hu3rQ87vbcttAOotLnOFsEf7qZzE
	6mAei1iecpi8tF4StYhETsGk7rLc85vBKvmcT6araf88gy0lJjDgsWvuyCqshQ0kLm03W6cnbgMUw
	WYvTGHXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8xX-0000000Aovd-2nGx;
	Wed, 09 Dec 2026 04:07:15 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8xQ-0000000AovH-3BWv
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 04:07:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=yI
	8aahQ6ZAEBjX5k5Gx/jATjXzn94nCKEeKbzNcimhs=; b=msC5OLAwlxDaOdjBgt
	yUNC4VZfLUfj8ve0qs52Y6nW2i1rqE7MKKt4Bw0dh6400byMmKHfUn5AucOcdUzo
	1YscG+apZvUeEHTKnAl0sMjlKFHBgTVBzkQ35JqB6HzbnvOzQQFyDdeKr4zzFp0f
	DtPtOqY2zuGaThw0MZkVWB9vo=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H5PT0xhrV_qdNg--.58374S2;
	Wed, 09 Dec 2026 12:06:44 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>
Cc: linux-rockchip@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3] drm/rockchip: vop: avoid divide-by-zero and shift UB in scaler helpers
Date: Wed,  9 Dec 2026 12:06:41 +0800
Message-ID: <20261209040642.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3H5PT0xhrV_qdNg--.58374S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GFyfXw4kCr4rAr13CrWUCFg_yoW7CryUp3
	95CryYvrWDKF4Ivws7G3W3ZrW5Cwnakay7Krn3twnIvF4Fgr4vyr12g3yYvwsFvr129r43
	trZ8t34UCF4jy37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piwF4PUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RcLSWsY09cL9AAA3w
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_200709_326806_703EAF4C 
X-CRM114-Status: GOOD (  15.82  )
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

scl_cal_scale() and scl_cal_scale2() compute fixed-point scale factors
from userspace-controlled plane sizes without validating them.  Several
degenerate sizes lead to undefined behaviour.

Divide by zero:

 - scl_cal_scale2() runs unconditionally on the non-ext VOP path, even
   for an unscaled plane.  A plane clipped against the CRTC edge can
   leave a one-pixel destination, so dst_w or dst_h is 1 and the helper
   divides by (dst - 1).  A 1x1 plane (src == dst == 1) computes 0 / 0.

 - On the ext scaler path, scl_cal_scale() divides by zero for a plane
   scaled down to dst == 1.  Both cases need DRM master, but clipping to
   the screen edge is a normal operation for a compositor.

Negative left shift:

 - scl_cal_scale() with src == 1 (a one-pixel source being scaled up)
   evaluates (2 * 1 - 3) << (shift - 1), i.e. -1 << 15.

 - src == 0 shifts a negative value left in both helpers.  A sub-pixel
   source width gives src == 0 after the 16.16 conversion, and the chroma
   width src_w / hsub is 0 when a YUV plane has src_w == 1 and hsub == 2.

Both shifts are undefined behaviour and the truncated result is a
meaningless scale factor.  (scl_cal_scale2() with src == 1 is fine: the
original formula already evaluates to 0 there.)

Handle the degenerate sizes explicitly:

 - In scl_cal_scale2(), src == dst returns
   1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT, the fixed-point 1.0 factor for
   this register.  The original formula produces exactly this value for
   every src == dst >= 2, so only the 1x1 case changes.  The test must
   come before the dst < 2 test, or a 1x1 plane would be treated as an
   overflow instead of a 1:1 scale.

 - dst < 2 returns 0xffff, the largest 16-bit factor, matching
   vop2_scale_factor().  This is a saturation value, not a real ratio:
   with a one-pixel destination the factor only affects the position of
   a single sample.  For dst == 0 the old formula wrapped (0xf000 for
   src == 2); it now returns 0xffff.  Neither value is meaningful.

 - src < 2 returns 0, which for src == 1 is what the original formula
   already produced, i.e. every output pixel samples the single source
   pixel.

The arithmetic now uses u32 and the result is clamped to 0xffff.  For
valid inputs the clamp changes nothing; it replaces the previous silent
truncation and is defensive.

The new 0xffff result also reaches vop2_post_config(), which shifts it:

	val = scl_cal_scale2(vdisplay, vsize) << 16;

uint16_t is promoted to int before the shift, so a factor with bit 15
set shifts into the sign bit, which is undefined behaviour.  This was
not reachable before: vsize is rounddown(vdisplay * 200 / 200, 2), so
the quotient used to stay below 0x8000.  With the saturation above,
vdisplay == 1 gives vsize == 0 and the helper returns 0xffff.  Cast the
result to u32 before the shift.  The horizontal factor is OR-ed in
without a shift and needs no cast.

Fixes: 4c156c21c794 ("drm/rockchip: vop: support plane scale")
Fixes: 1194fffbb102 ("drm/rockchip: vop: spilt scale regsters")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-257975@kernel.org/
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Cast the scl_cal_scale2() result to u32 before the << 16 in
   vop2_post_config().  The new dst < 2 saturation can return 0xffff,
   which a promoted signed int shifts into the sign bit (Sashiko).
 - Clamp the factor to 16 bits and mention that it replaces silent
   truncation.
v2: https://lore.kernel.org/all/20261209032252.36-1-shxzhaosr@163.com/
v1: https://lore.kernel.org/all/20261205022053.19-1-shxzhaosr@163.com/

 drivers/gpu/drm/rockchip/rockchip_drm_vop.h  | 23 +++++++++++++++++++++--
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c |  2 +-
 2 files changed, 22 insertions(+), 3 deletions(-)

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
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index bfb3841..bf5e842 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -1718,7 +1718,7 @@ static void vop2_post_config(struct drm_crtc *crtc, bool force,
 	val = vact_st << 16;
 	val |= vact_end;
 	vop2_vp_write(vp, RK3568_VP_POST_DSP_VACT_INFO, val);
-	val = scl_cal_scale2(vdisplay, vsize) << 16;
+	val = (u32)scl_cal_scale2(vdisplay, vsize) << 16;
 	val |= scl_cal_scale2(hdisplay, hsize);
 	vop2_vp_write(vp, RK3568_VP_POST_SCL_FACTOR_YRGB, val);
 
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
