Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12893606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 07:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1lXSAcHK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQv8FMgF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pygqOdwFWGzSNs5Twq00rSSPaXU8Fq6pcjH5pJopg1o=; b=1lXSAcHKSw1cG+q+kjcGvd3M0w
	IgSdB4o/uHi5kasLIu7DCl5sxEBhS/c2RVk936YAb1Peb/DRa7IUED+L3ZaO2HmBp5d9IEMLMVw4+
	+bB0MYrTSrtv2kyCe07cTrp9i1G9Ub8W6lURKo+455S0p/xn/LMAT6ZOAo5DQvcrlBaW0CfCaPW+P
	R+FETDy/XhZQrGFjIkS7SNwz3VGf02mtDIeDmGJ+dwKpPGVXQzcLsHb9rQaUk3PFanTugntA1xtXy
	F5Mz9kBIur6bY3rBRshdqFJHgbgS9jVSWRNXEm1J4nRxVIyyoh+noaYuX4+t0UrBCQHcy9aQeqtyJ
	W2leRcoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNUE-0000000GtWB-2k0W;
	Fri, 04 Dec 2026 07:13:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNT7-0000000GtNI-04UN;
	Fri, 04 Dec 2026 07:12:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4E5C96013A;
	Fri,  4 Dec 2026 07:12:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796368352;
	b=NDnRJhrUnwjRRz8zdFiLkx34mZwHsJDbb38+e7s6XP+Lwwv+gGfjpcuwpIJBq6O4IQ9c
	 lru3mzSy3V1FJj0VlM5mWQK080MTpx9NObDvwcJBDHwULAT79b5ggz5JhpXvQtWoB14+2
	 Tx59CEsocYASu5s20aYCd2GeGiGwFRqW5aR9RjY4vLldnfmbiqaZY5d9+84/bIhhS3ush
	 siT9i6zvSxD+OrLy8bFJYP+ZlDaarYdTjJvPMda2yki2lIubL3DhGxw2Pp+H5nQ2U5A7W
	 7yo2DgJCFxFJ0lgRImBcPKvPSbuGi8lAa7FVzpHO5B0g/zgQiLuEZYCroED8xpNuDGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796368352;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fsAqHpIkYak3RxIQHZRV05Ic0Wwj8M38KhKS09uTpyc=;
	b=gbVkMjkM+2Fdiz5HSqJmXMrAg4aaZ6FLEIyDd1FyjKrR1Bh/KdOmWxqg+Xp1X6xv1y8V
	 4iba8Zrxxj8kwi0f1SOxIhF6aOxUYSDTaMF2RMYFzfG1VMVCawH1DEJL6D9uCjfnswHWd
	 mKfW2LlSUqsaUazswTS07WE3pmb8Ls4xu6Nq7opOXDfxe/2cjSzLaELqT3CjPy+P0OVsS
	 Y2wXuwdHTb2VTXiUJrkiWJ0V6+HtWXasDHi0JoxifAzEHdEhZutORKDxOAEzkVpbvfhXv
	 BcAmLMmtQRhpCHOUelzPfA49WOwoRwXrX+nwBqLH8OhLp55kUs9p4GRoGBzSuMjDp0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69B261F000CE;
	Fri,  4 Dec 2026 07:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796368352;
	bh=fsAqHpIkYak3RxIQHZRV05Ic0Wwj8M38KhKS09uTpyc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nQv8FMgFPfo5ADrzWCH0wToTiByym0gmu2B8YGu/jI/e7LFlgHv95DRTKekA9HV9g
	 tPCFzLiEzSuqikCtY58beAmV5JzxXeOc4x4/wi2cjoIJkF40BfOl6g3GrvbST6iJwf
	 dUTEyAUAZOGYY6oU3/S298w5jVBOQVfJ0/Rsyn1cDpWke12ygVwwhU+bv3sD9FAEsy
	 TG34gyECnzlAa1mTjMRwHkyJS5SxXmIFuIbBqfmvVLU/gpE1adVjmPDLT1ynbLdnFR
	 ruadeUvoLZae+0CwUVXvLE5nYnMKTLkkqlAi7wKyE6hvXe1Nx74ICMWCKGPiA+1QUP
	 nhHIlwpz1JJlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8C684D99C;
	Fri,  4 Dec 2026 07:12:30 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH 0/2] media: verisilicon: Fix the VPU981 line stride and
 minimum size
Date: Fri, 04 Dec 2026 07:12:30 +0000
Message-Id: <20261204-av1-ref-stride-v1-0-5d86fb6d6858@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3cQyQ92i1DTd4pKizJRUXUszY9NEAyNzU7MUUyWgpgKgXGYF2MD
 oWAi/uDQpKzW5BGSKUm0tAJ9tWylyAAAA
X-Change-ID: 20261130-av1-ref-stride-9635a02756d5
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796368350; l=1249;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=A2K6caedaD4gKh4RqLR8qlx3gmpDk+nJD6jT0ErtWhU=;
 b=97JAkd3cydr2AFVDrfuRXv3U1FVKzA8EDlilhZGVm6V4MLXCmObnNzov3fFiWGdBaH2X55n5Q
 wf2+Aw3/9XGDesyQb0iTbWp6yNaIdiHc5sF1BBkljO9TdHQ42dMbtEL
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two cases where the format did not describe what the RK3588 AV1 decoder
writes: the 10-bit line stride, and frames narrower than 49 pixels.

Tested on an Orange Pi 5 (RK3588S), 7.3-based tree, under KASAN, against
libdav1d: 10-bit NV15_4L4 CAPTURE is bit-exact at widths 18, 36, 100,
200 and 328, with buffers of the reported sizeimage, and so is 10-bit
P010 through the post-processor at widths 200 and 328. No
AV1-TEST-VECTORS regression, av1-1-b10-23-film_grain-50 included.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

---
Arun Iyengar (2):
      media: verisilicon: Match the VPU981 line stride
      media: verisilicon: av1: Lower the VPU981 minimum size to 16x16

 drivers/media/platform/verisilicon/hantro.h          |  2 ++
 drivers/media/platform/verisilicon/hantro_av1.c      |  8 ++++----
 drivers/media/platform/verisilicon/hantro_v4l2.c     | 10 ++++++----
 drivers/media/platform/verisilicon/rockchip_vpu_hw.c | 10 ++++++----
 4 files changed, 18 insertions(+), 12 deletions(-)
---
base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
change-id: 20261130-av1-ref-stride-9635a02756d5

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
