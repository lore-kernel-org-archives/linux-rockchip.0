Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF62606A31F
	for <linux-rockchip@archiver.kernel.org>; Sat,  2 Jan 2027 11:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SnrvFRI8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd7scIDT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IU9W6fe3MZiaWogwkHNtQXDPhSEEs8qflOL7bLhLeg0=; b=SnrvFRI8nyxniyZ/4SKIZFrzO+
	0b7hUOv/uwEjK9Va7Jl5Y69M6QOaE2iELj4cnR/XSh8EslWwT/iOJjkgMJ90djfPUnXTfijo6J+ng
	DMHytBxQQQm6iIk/ju/Wny0U1ncan/p4cwmzK2JI8opY3CXJ9QfPShOrPYlx7wC50rNbZ90dGdPtz
	qix/ap9xJ9Oc0CDqLfgbufUJ4xEri8Yr5rYpPSBdtcesYRiPrEj4wycWpBi8v3q9lahBN9PklMC5s
	Pz4U8KiRj333yRjSH2XRdQy/i8iVBpfUDS2QUAE56k5w+nUI2ClMXwNzgD8Em06AvIs5e06xvMita
	k+d6xzNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwrd-00000002Qml-1Tcw;
	Sat, 02 Jan 2027 11:01:33 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwrZ-00000002QmO-1thh
	for linux-rockchip@lists.infradead.org;
	Sat, 02 Jan 2027 11:01:31 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-387486ad5abso17731581eec.0
        for <linux-rockchip@lists.infradead.org>; Sat, 02 Jan 2027 03:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798887688; x=1799492488; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+q/he4Oz/Y7IDCN8rs/7/KmyKb2wTJXcOEcxXD7ngdM=;
        b=qd7scIDT8GmyPKfziMnAMGqOHJXqBwIutRaRCzkKGwdG0j4GOWGIbZaRHhAfRJz9o0
         +Z4sgbCk7tLUVU04Nx9Y5KzKyL2U5+eDcxnEfc+ydj6RIWWjka3WHfWmHf+FBi2fjJn2
         jDQJGVPSAueOpTfhR1fPvPxnObUEGREzBscifABL7N/K1BuzmKD4ccEpKk3PL4hJI+NK
         WKq5/R4ae8iA4velsfwy0R+Cu3V9k2wNVdhIJMykylqiSZ1bqeKXeA50fpRVOHuT/9Qc
         1rlos52Oku2oR8UCIxUMI43yxz7MRqR+LHYWcMCIJgs+3DK4mAh3zfg5mwICAkqBbLU+
         D4SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887688; x=1799492488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+q/he4Oz/Y7IDCN8rs/7/KmyKb2wTJXcOEcxXD7ngdM=;
        b=zr24o0lhytqz0d91yMJrOF1Ic4MiwUe3SHgNRKkHyTMcRhpvBgrF9QEi0CtR6YvfAN
         iutxr3u/TVUPX6KPb+nz+QJHP4KtuFpPuvI0s+Yl/zTpTf+e/4fwQ5Sl/AYYQ5FoUF06
         5iMuBKDWhC7Hgcerasmy2spdNC0jYcPcC8//PNBZyBoStVdmdJBKrT4gqC0n31dCKVK0
         Aao+YErnfzBCG1WVGsaaO5kXkNIbxqQaFEFNJ2axJH7s/vbwSyhQDLtXeyMbDeCMr2XJ
         Ix2082rZQuCq0zDgdb/XrNphyhOXBmpK3kOGU6DTSdBfQ9AuLXeOes8O5B8kw7V2JI2Z
         rGBA==
X-Forwarded-Encrypted: i=1; AL+hErFtK1mz4sZ4nq0pHdzXttVndlAitJWkb8NNoXa3UlFanpijP4Jzl50BYetD62PegJplQKZXqLCeAGua4SVlQQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHtcR/Rqkl5YZ+oWjszhI+4ATiSmdiof5GT2K7FexLl/UEYk2Cn
	b2Oh7FtekC7QsNqSAbFwHbOreDYy+bhqPQg/MXLgUmFDv7fVdI52AYg7
X-Gm-Gg: AZFdTZfCSQEeEMlCtV2LjW2eIdPfjHlt2dYZ+IqTVtjPT+ETTaEL2t4dbO7phvlnBS0
	JhqUjKBoWERO87XmbHPmT/Tf2EK6ZVfEJanaV1HT6tR3U1+bIVX74jFVkEI97EnwwB8YKvLo6MA
	5ZUixgDWWpX6QuwtF4COr4+LROqwzmtHewPrUn6dQTUO0chEMxwKPtsiymWKqI66yKk9tHyQgaU
	9fd/kNHfZGrAnWqF/seIpIbrTzmzvc8IL/is34koNihT9NZBxOti8UAZlZ1xb8VLxmxcragjj7S
	fDfCGN3aYJtUxQw/cG1yMWT6dy9fDrQYBSuWoWvtOFzIZJ7tfGP7SmIpBThxwpTwlclpts/iQeE
	lSe/GXSYa/bz8YMhoIQm/3zOfUoovFVZ5NWhPPgt01MIPRMo3oQSe1IEnrmxsEpYwU5DorH5APo
	S3LbAXeqMUBLWdetH+3+yms4CPgLS0rTWrMesmC5yWa3rcKqA0fglDwvVUoLlMfnU6orG5ziaje
	4sWl828Z9qsxaAMzSf9Dw/6PjGnGMzqnE2x0ykP/2dyDpIHcLyPykwa9DJzLAA30AZK3lR93vlr
	jo1n9QIzoxFvM94fwuvyDf2STuGCpyAc4UUJ4m1x99r0VTLHMBjOiFIIU8vXRalvoxQw40pbwEM
	hhbNevzzLE9TgNHob
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr56584604eec.3.1798887688189;
        Sat, 02 Jan 2027 03:01:28 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm104554947eec.28.2027.01.02.03.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:01:27 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Artem Butusov <art.sormy@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rga: Fix swapped horizontal and vertical flip
Date: Sat,  2 Jan 2027 16:31:20 +0530
Message-ID: <20270102110112.158730729c893bbb@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_030129_560877_C3A69CF7 
X-CRM114-Status: GOOD (  13.61  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V4L2_CID_HFLIP turns the picture upside down and V4L2_CID_VFLIP mirrors
it left to right.

Mirror mode X exchanges left and right, mode Y top and bottom. The table
of start corners in rga_lookup_draw_pos() agrees with that: for mode X it
starts at the right top, for mode Y at the left bottom. But the driver
sets mode X for the vertical flip and mode Y for the horizontal one.

Exchange the two. Users who swapped the controls to work around this have
to swap them back.

Fixes: f7e7b48e6d79 ("[media] rockchip/rga: v4l2 m2m support")
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested on a PamirAI Lapis One (RK3576) with next-20261229 and two patches
that add the RK3576 to this driver, which I have not sent yet. A random
640x360 picture in RGB24 and NV12: without this patch each flip gives the
exact result of the other one, with it both are right.

I have no board with a chip that the driver supports today. A test on an
RK3288, RK3399, RK356x or RK3588 would be welcome:

  f=width=640,height=360,pixelformat=RGB3
  v4l2-ctl -d /dev/videoN --set-fmt-video-out $f --set-fmt-video $f \
    --set-ctrl horizontal_flip=1 --stream-mmap --stream-out-mmap \
    --stream-from in.rgb --stream-to out.rgb --stream-count 1

Artem Butusov found the same on an RK3528 and has the identical change in
his tree, a few days before mine. Artem, if you want to send yours, I am
happy to drop this one:
https://github.com/sormy/tvbian/blob/HEAD/patches/linux/tvbian/rockchip/media-rga-mirror-axes.patch

Based on media-committers next.

 drivers/media/platform/rockchip/rga/rga-hw.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/rockchip/rga/rga-hw.c b/drivers/media/platform/rockchip/rga/rga-hw.c
index 2e7ec8b7c20f..e6f6bd61dc4f 100644
--- a/drivers/media/platform/rockchip/rga/rga-hw.c
+++ b/drivers/media/platform/rockchip/rga/rga-hw.c
@@ -221,10 +221,10 @@ static void rga_cmd_set_trans_info(struct rga_ctx *ctx)
 		}
 	}
 
-	if (ctx->vflip)
+	if (ctx->hflip)
 		src_info.data.mir_mode |= RGA_SRC_MIRR_MODE_X;
 
-	if (ctx->hflip)
+	if (ctx->vflip)
 		src_info.data.mir_mode |= RGA_SRC_MIRR_MODE_Y;
 
 	switch (ctx->rotate) {
@@ -353,9 +353,9 @@ static void rga_cmd_set_dst_info(struct rga_ctx *ctx,
 	dst_x = ctx->out.crop.left;
 	dst_y = ctx->out.crop.top;
 
-	if (ctx->vflip)
-		mir_mode |= RGA_SRC_MIRR_MODE_X;
 	if (ctx->hflip)
+		mir_mode |= RGA_SRC_MIRR_MODE_X;
+	if (ctx->vflip)
 		mir_mode |= RGA_SRC_MIRR_MODE_Y;
 
 	switch (ctx->rotate) {
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
