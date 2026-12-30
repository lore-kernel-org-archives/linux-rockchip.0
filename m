Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA0E60A260C
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WMjm8Uwf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PI/ZURM2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SGvNCHAyNtKAEqPwh9NXgO8v306j5ADs8+2SDluhJd0=; b=WMjm8UwfSF4yPGbQpHvr5OcI0B
	qFKoVZPPDLuAnGlSFmI//GJcdCrB53tufy9/wOcpUZofzsYlXTOig/MsmjZ90zbbDffzFuEkKYRwd
	sqpgACsgixpWCNMSYEpv55KubvhsDyUkAHIBl9+ypygTvPFkNXa4yp0kmQBKrUiV29YArHZWTmUqy
	Ic0ZwXJPZUxgrCv7iyFl70V0Itqim5sbh1FYHRj48zKw7JAXnScTw+JkDBt/aimfMCGvhB9ABx64e
	WcFgotQCcUCnk0zGOd2GxWYwAux/jJfoN+hXy5F8HWc46wEPOEqozJnmzZpkVFOVizm1oOvAOHl6e
	IJP9cwUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzV-00000005W20-2Jjf;
	Wed, 30 Dec 2026 11:37:13 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzS-00000005VvT-1jaP
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:11 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so49353875e9.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 03:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630628; x=1799235428; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymBbmC/KD4/P/ZmFeWTW4sxJEScaWd+GeRij5a0rTLY=;
        b=PI/ZURM27MuQKtHDQ/65lv46rdeM1YrHgUXCkP9wXzMiKg5OniTVo5kEkQ9wyN7Ncz
         3SnugpRrfZmbMoh274Lh31jpL3dQQKjxFam6ZimT6hwp97hTCA8QiekMyYjCV/EJa0LG
         2BHTFzjXd7gd2kQ/3n9eypxbL8ZwFm9vljocP8BF3w+QDqICRAhrzBJTjGwWne0LJS7E
         kX5vnnjgbbLVmsu98lC1igiCFSwwdgMWPOylbnZBkKxnV/qMYUfiWJvOAKOISkePOmX0
         Tmfgc7HMyU9U3T8pkyyqmUrbVSAI/oARaUGrpMRq/pG38dPsW6vHYB33xSiEKWe/SL1Q
         6gXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630628; x=1799235428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ymBbmC/KD4/P/ZmFeWTW4sxJEScaWd+GeRij5a0rTLY=;
        b=IvwDUuIfwy7usVl2BgZV4DorEz9TV5R+4/yFbgFTc99Knwdc/Q2P7kv4aMpGBae1Cp
         EiBSlqQKLqnNYAPIHXt5LDWMZ/vhKFiVUxO0juNO+wb+XveWfVc29HsF//gxu0cMnxds
         IvWIZjICITuOggRRVF2/ISeK6P5llFtdiwBuGfnHTCWkrZ45OC/oRVBh29e3ysrwspVx
         zzEer79t2YT2MGbFR591eFmPZDo6C1ZT9qTAongTnDun34joHKDuSISO77I57bf6BIwg
         zZcgyv2iafvHyUYjgFwV/fjFeHsIgMv8mYVFzWp/dWGOoL7HvPWLYTbXB7tsfYfoeedi
         lLEQ==
X-Forwarded-Encrypted: i=1; AL+hErFkAqTrYJ1p+qb9PxXZc2NbL6OKibgMr2GaN7dM6YTW62kuYbnbLTaVTaJhwz2M5NuZmv/VjKvoB/yALyjH+Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGhKV7yoHI6UUq80Tmpa0dF4r3KOtqPbF4QOReJER+e5gdnbp07
	E/gWpg8eQs7Li3ofNh9uw6GpIG88LyOpLeJU4zGuuqynCY33KSjjMQ/7
X-Gm-Gg: AZFdTZf1UAdXJQ8P6oxaNa4LkMDUK+n6Eo8AnyXxRxi/3vh46zUlOiuMkPjq/f9PUuk
	bKE7+l0Gvut5XvuOd24DxgwhQhy3Jc88HJGhfzC5588sYyF3hfDTJDWj8yUB1AUbF434/2cvpS+
	swV78Su8vc50OeKgaIHbFuab5OHh1890BgMsjTvK3tBq7KkfwyYNxvBK0sTMm3lcQo209T/MqGx
	zkpdbsgEjRPEsU4GTAIoEdQcF9ZDo5nyp46FmY4WduX0yqGrWK9Vv1067gb1gPee1F56WjVqS4d
	1E56W7595zD/3OXAaE6Toa0cZvir88CxV2lS0CKLAbXMUV4DF8CeaAp0tIPalSqlLaoJT4RN92F
	SwqEY/WnHogrrJ7Zz6e6Ow0TcXpv1alaPzRVCGYRsOVtISDffmLfmu6Vpf4FD0aNqyOgWYNHTut
	FQqPNhsu+B8tGCnGxAtg61qcU+2U4n3tF433N9tENmP3effqBtekn3w1v4l9vxV+gSBRmjkmg7V
	msCt4SF8fTVbSHyCw/1zpgzLjvRjI5xGEwmdXcHvK/MauR1qecgPUMjdHlNv9kJwRPM93mQ7f/o
	7GW9uVO7Z2NdysxRCVmRbjBWUkBFUZN6qXyLxAlMkb1ZHBUAJXhKo7pUUzSwQWYYLb8TP+CZ3nQ
	MIQnBfw/azLsb+SUJho39Cw/bQYiAG7qUoS6DlpsEN7BUFE5M9Sg=
X-Received: by 2002:a05:600c:4e02:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bdcf8bfbb0mr439472955e9.16.1798630628487;
        Wed, 30 Dec 2026 03:37:08 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:07 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/5] media: rockchip: rkvenc: Add the repeated header control and constrained baseline
Date: Wed, 30 Dec 2026 12:37:01 +0100
Message-ID: <20261230113702.1817047-5-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
References: <cover.1794666330.git.daniel@makrotopia.org>
 <20261230113702.1817047-1-b2rancourt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033710_477574_A735FA65 
X-CRM114-Status: GOOD (  10.17  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applications written for other stateful encoders ask for the parameter
sets in front of each IDR picture with
V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER, and use the constrained baseline
profile, which the stream writer already handles.

Accept both.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index ab72dc0..f0a565a 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -124,7 +124,8 @@ static void rkvenc_apply_ctrls(struct rkvenc_ctx *ctx)
 	c->i_period = rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_H264_I_PERIOD);
 	c->header_mode = rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_HEADER_MODE);
 	c->prepend_spspps =
-		rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR);
+		rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR) ||
+		rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER);
 
 	if (h264) {
 		c->profile = rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_H264_PROFILE);
@@ -617,11 +618,15 @@ static int rkvenc_init_ctrls(struct rkvenc_ctx *ctx)
 	v4l2_ctrl_new_std(hdl, &rkvenc_ctrl_ops,
 			  V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR,
 			  0, 1, 1, 0);
+	v4l2_ctrl_new_std(hdl, &rkvenc_ctrl_ops,
+			  V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER,
+			  0, 1, 1, 0);
 
 	v4l2_ctrl_new_std_menu(hdl, &rkvenc_ctrl_ops,
 			       V4L2_CID_MPEG_VIDEO_H264_PROFILE,
 			       V4L2_MPEG_VIDEO_H264_PROFILE_HIGH,
 			       ~((1 << V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE) |
+				 (1 << V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE) |
 				 (1 << V4L2_MPEG_VIDEO_H264_PROFILE_MAIN) |
 				 (1 << V4L2_MPEG_VIDEO_H264_PROFILE_HIGH)),
 			       V4L2_MPEG_VIDEO_H264_PROFILE_HIGH);
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
