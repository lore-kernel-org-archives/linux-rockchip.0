Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BAB606A68C
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qlILI8vJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wlm2oDeU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8b0Mrk7+lfcD2i14anJbP8FU3Pgsu4aOf2b6cRgXlEw=; b=qlILI8vJ298q08QeaKaKiJXGu5
	eCb1Et+3ivod0g0Cazw4ISsT+bLHo9uBOv4KyHCKEzLj7YAmy89nEig6AueOxQnQx2yze5QAvPVq3
	ZrW0X/j3FFX8RYnyThOhvrHbE2i2Q32hCGn63Nvcwfum5IRBcNcAFjtXvQVRl30LvzOXNTB96++fp
	0J441oQtGlgKVq2wiuZ3GgKbSaOpV/9MlmjdHmXZslXteuXPvClvn+O0p0txNCVXjz3lryO48Buxs
	Mjua24che1e3p4qkoYZNfc9gmWUTL7stRgqqYBH6Rrh3Zy9CH1ZiAilz/SyKiC7lSpLBg39gTIuu+
	NN0ACFlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JP-00000005uzL-0ZzS;
	Mon, 30 Nov 2026 21:53:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9JN-00000005uxu-3wrB
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 21:53:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 656A962322;
	Mon, 30 Nov 2026 21:53:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075605;
	b=sFRM7e2ME3pbeIML+PtmNCaM/ADgVUFtcp2gDn6nrqGbp9vPnlhtl6uO45qTQWy0Qjzy
	 bK/FvwUDHpTwz3GLJ2zqj7FnOHbxRfqWrPPR75X15LHUlhzhUcPISwza2oMiir5mlQ0hq
	 OJVyvXlCdityFT4iT4SmXKCIblZaOcv7fuibXcbTEN+gKI56O6J9Bw3RyRdBzzR7z1+dC
	 iBIoUi33wJZGxkIDdkkppMTvl+djI7ABzzMo6ISHqFkab8t+ZAkyDfaIXaqQGUOEFyGmy
	 vO0r2dbZrdQNbSH26tCooK/mEi2L6//dd8iVZ9IDwvRMmXlPshVSYixm33EmDGm4M9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075605;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mubsse5vbp2qV/7bzDshu/H7FcLnj/8VIe0nOYfRQhE=;
	b=gpppjDilWNtBzFzfo9EMjPBUFjr/ZTdPXF76jLt9L7QrpvjpwtpDYuWZvvU+xdHQx3+v
	 unAxNCDL/JvaQ7+RNwHx6kSGjmp2+b87kFMR0c1GbZnRRyTrkWeC0349+6gqDEs2w6yIC
	 tz+lHbmSbISnJKnkK99fO6bViwO07gOzjPMVfBcdMblzWbmPK+uCTKd1f+aeqpfr2/MhN
	 15ubfUPJheZJrI+2W3VHcQQTpVMxTdn4yGCtvltrEQoAd6a65/3WnJII0/WW7YLhnYJjp
	 RGHavQDIj7t7nrxIgwY1z65Yfj5dxIZfMavPT6Qu329ylmIGv1B/uH6Tda7sleSmThg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A0221F0089A;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075605;
	bh=mubsse5vbp2qV/7bzDshu/H7FcLnj/8VIe0nOYfRQhE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Wlm2oDeUgp7LqzrAyUPyp1JY8ypfrTS2m4b0f4h3/8zWNyh6rJgywMn/mzuPc2RyI
	 smSLGBw6TwsbobnpLIEz0pJvvB9CtfRX3bcf9fcPuy5e4GJEK/vx+dwiPBbkVvTyrb
	 14kiw15eOgvQxUxVkFF0WTax5mbu4ROdwOlgE0wRcyLjS65oIzse8btIjrNSU3T166
	 eVYHBgqpGyXtOLYRHF3OpZDoX4hXDirn+yJ+8ppasDiWHIqEfb/d+E6iNbhBvlJk8W
	 G/jFKpEW++1kM5nCtL8w8Dfeq3h3xh9eqVKpfOv39HiJpRpOTFwDthl2SnmfH+HwCr
	 MoDQjVKI9ATKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BE774EA2D;
	Mon, 30 Nov 2026 21:53:03 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v3 0/5] media: verisilicon: Keep the CAPTURE format in line
 with the decoder
Date: Mon, 30 Nov 2026 21:53:01 +0000
Message-Id: <20261130-hantro-fixes-v3-0-5324f239c22e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12Nyw7CIBBFf6WZtRigz7jyP4wLoNN2jBUDlWia/
 rtQY1Jd3jv3nJnBoyP0cMhmcBjIk73FkO8yMIO69ciojRkkl5UQImexnJxlHT3RM6UM8qItZdV
 oiMjd4XqIxOn8yf6hL2im5EiLgfxk3Wv9F0TafdXFrzoIxpnSum5kVTRc4LEfFV33xo6Q1EFu4
 fIPlhHWHZpO81rlWG/hZVnePWb33vcAAAA=
X-Change-ID: 20261113-hantro-fixes-aace04d5268b
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075583; l=2122;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=ZSZqlRrcrWKzhSHLWQqhgG8qM+NB2mvuAkeICBMFquY=;
 b=dn8KNBMuOljMpVLQ+KjG+OLGgPBZKxvq5XetNDwlw4JcFtWguaB0Dn0Nu4Bqf2PJHhkoPwaWq
 4re5ByZkl1mAFIiHIROClY6yLC14VIKRKVZxXPtiswgis7q6Q8ZPCfO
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for cases where the decoder writes past the CAPTURE format or an
auxiliary buffer, found by Sashiko on hantro-dec-size-check v1 [1].

Tested with AV1 on an Orange Pi 5 (RK3588S): CAPTURE format checks for
patches 2, 4 and 5; 64 10-bit vectors to NV12 bit-exact with libdav1d
for patch 3. VP8 and AV1 fluster on v2: no new failures. The overrun in
patch 1 was not reproduced. HEVC and VP9 (G2) are untested.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

[1] https://lore.kernel.org/r/20261112-hantro-dec-size-check-v1-1-e5f1180b625f@gmail.com

---
Changes in v3:
- New 3/5: size reference frames by the stream bit depth (Sashiko on v2 3/4)
- 5/5: drop the NULL check, v4l2_ctrl_new() now sets the handler error
- Reviewed-by from Benjamin on 1/5 and 2/5
- Rebased on media-committers next
- Link to v2: https://patch.msgid.link/20261115-hantro-fixes-v2-0-bfecfb07a3e7@gmail.com

Changes in v2:
- 3/4: also replace a native format when post-processing; second Fixes tag (Sashiko)
- 4/4: check the control returned by v4l2_ctrl_new_custom() (Sashiko)
- Shorter commit messages, fewer code comments
- Link to v1: https://patch.msgid.link/20261114-hantro-fixes-v1-0-abb78264801e@gmail.com

---
Arun Iyengar (5):
      media: verisilicon: Size the VP8 segment map for the largest frame
      media: verisilicon: Set need_postproc before resetting the CAPTURE format
      media: verisilicon: Size reference frames by the stream bit depth
      media: verisilicon: Keep the CAPTURE format at the stream's bit depth
      media: verisilicon: Set the bit depth again when its control is rewritten

 drivers/media/platform/verisilicon/hantro_drv.c  | 11 +++++++++--
 drivers/media/platform/verisilicon/hantro_v4l2.c | 23 ++++++++++++++++++-----
 drivers/media/platform/verisilicon/hantro_vp8.c  |  4 ++--
 3 files changed, 29 insertions(+), 9 deletions(-)
---
base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
change-id: 20261113-hantro-fixes-aace04d5268b

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
