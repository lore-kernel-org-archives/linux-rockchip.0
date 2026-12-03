Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFFB606A684
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 05:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yJL6FyIi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gT3K1JG5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/FUzbWlJeWWa6IWHcqAVoViisIwxuUggUw35hAe9kGU=; b=yJL6FyIiCbJ2VnxquSK1I7yWSI
	U2SA8hhTHTf0F0A9C4kSCGSVh/pkqb0RvVImZNEQ7N1ZAZ1a59LVSxuIkaSFSqxl0iD/mtQ76wIXg
	3dCv11xjctVmDAKtFm8L0k2yvkZCpqLhFpCH3rE/fwf2mOCiZt3/dHqctt/9m0JR28wIFDeZZgFAa
	zZNMwH4dBvCnKWD0oMeac0cCik5R5dsgpeglXFHWdjqtue1rmxZAwFM+K5kkq3DOaiVmmjxjXYVFV
	jWNOLxpYNkPjdNrjoBsSHFYsgH0JKdbl7HyrtKKIVKnfO8hVKKIIpcgWSxmD7s4GNd0B0Zll8FC1X
	CTGl1z6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzTG-0000000DbZG-2fOe;
	Thu, 03 Dec 2026 05:35:06 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzTE-0000000DbWl-0PTX
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 05:35:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7DDE262197;
	Thu,  3 Dec 2026 05:35:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796276103;
	b=rKZXYjNKQ5SaMWFWne9An0HHXqW7mSlawF4YTXPaoDW01jfcc4oTN7LXuQPz+dwfLciZ
	 t5H8+jRVwv6Io45eY+8DqAaUuz/kusIvfdedqEJL8Imom7IJPErvuGiZgY6YqSAZpEGKT
	 GTj+vmscW61QD1HlIBdu6XP8ilM9bBp0duKPdtgoyOfkie8EACPLiWoiVB86VuiYGV9ah
	 CZ8VXRau5FHflwn+r0yhMzUwozCTxw7n5qeenZrwAo/ZlkKQwPHnDS/mqx1463e6jxxdk
	 4mJaWv6JGaGfWAlOle5VqaRudnxVi0F5rsUj8J4ZrJ/2PeY3JJk6nzJYzRnXjoNc2Gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796276103;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qSFYSChcSZ7gS1L3NXcpLUeioW/LmTmWOLALr9Cj8O0=;
	b=wrkRHEDiTvKFZOmV8gR3lxfpyNBtbYwgbSHpdMoi0sMBZwzUFNe32XoKypbBsi3fmirv
	 CQ/udyZpM9MMt9AxD2up502hbQ1y3r6OVzyGpIh0dHiHuF8wvz1CpaKpXY/FL4nk9h5te
	 a8b4095ix1oVNWY7FAmsgnSV3xUKILVAqJzJ2iH6963UMYSimHKoYWf7bighn3SR4dHV/
	 AAeQjkgWUwI3D0bKtLd8qY70+vpNshZg4ERfJvpYWwKB9tMIV8xvW7OYSO7J3QknDKNnR
	 bMSIfZ02/Wjo5Vm017E+nylrcADQAyVyQvjclCqw6w9ymS3OOwHG0bREWtn3MwGHuvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4676D1F00893;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796276103;
	bh=qSFYSChcSZ7gS1L3NXcpLUeioW/LmTmWOLALr9Cj8O0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gT3K1JG50R+CiJrUJCTOp77cj4gB5xEWL9Wp6OWqL+p8UFFJHLlRwDS2AIz9eNwlO
	 5A3IjOQ1eW7fHnJl+S8+swcZz7veeEa+fsHyQ1HOr/hq7RxOiPE27AqS4uRSZlLVXa
	 Fpeb5KhquxZKHvtbQFN690nkvKII8flNnNn3cIafUCpq3bs1dKmpOst1L8bcEUnRcO
	 7hIoMO79Tl3NS8JKoMlVc9u9WOryumUcob/0acEWB+l/JBU3moe/ftuGnuGq3IQqQI
	 X5SS5lKV2e1NcKwnyS3CBuTxpEOCkzqzIYBZgD/iX6etwDFfsBjXo/Nbcvmk0IsVFL
	 b52RF8wPfNB1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C39D4F7FB;
	Thu,  3 Dec 2026 05:35:00 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v2 0/4] media: verisilicon: Check the CAPTURE buffer size
 when a decode job starts
Date: Thu, 03 Dec 2026 05:34:58 +0000
Message-Id: <20261203-hantro-dec-size-check-v2-0-94b63c6251a4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WPQQ6CMBBFr0K6dgzTSCWuvIdhAWUKo0K1LUQl3
 N0C7l2+yf//ZSbhyTF5cUom4Whkz7aPIHeJ0G3ZNwRcRxYylQoRJcRjcBZq0uD5Q6Bb0jcweXm
 oZH6UKlMidh+ODL/W3UuxsR+qK+mwjC2Jln2w7r2KR1xy/xwjAgJlBjFPKyUzc266ku97bTtRz
 JvE0XOIP4SfeZ6/+71bWeEAAAA=
X-Change-ID: 20261112-hantro-dec-size-check-f8a4b2872656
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276100; l=3386;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=veC4qO1VOswTNm3OAs2QhX7EItMLs1n/Cgxw8LxVfCU=;
 b=YZZ9+CaLfZJdoPIlC3PlxQLLL61e+KsFL+5UTYXtXyCiNr/xNusuU+UTF44ZIkXegS5YArqtv
 JUy2h5QwdH/AIEaM3KG4VKlWipJlFKsWLSWamY2eXjT7UcWDGUXZPsv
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CAPTURE format of a Hantro decoder can grow while CAPTURE buffers
are queued. Patch 1 refuses a job whose CAPTURE buffer is now too small,
patch 2 a reference that is. Patch 3 makes the G1 VP8 missing-reference
fallback use the decoder buffer, and patch 4 fails a job whose decoder
buffer could not be allocated instead of programming address 0.

AV1 reads the primary reference's segmentation map at the current
format's offset; "media: verisilicon: av1: Fix two reference reads"
fixes that [1]. HEVC (G2) references are not checked: I have no G2
hardware.

device_run() does not hold the queue lock, so S_FMT can still change the
format after the check.

Tested on an Orange Pi 5 (RK3588S) with the series ported to a 7.3-based
tree, where patches 1 and 4 check in device_run() as that tree lacks
Sascha's ->run() rework. A picture decoded into a 640x368 buffer, the
format grown to 1920x1088, then a request naming it as reference: H.264,
VP8 and MPEG-2 refuse the reference and complete the request, H.264 and
VP8 with no IOMMU fault. The zero-filled MPEG-2 test stream also hangs
VPU121 (buffer empty) in its first request, which has no reference and
does not reach the code patch 2 changes. A forced decoder buffer
allocation failure fails the job. fluster H.264, VP8 and AV1 results are
unchanged. Patch 3 is untested: no RK3588 path uses the G1 post-
processor.

[1] https://lore.kernel.org/r/20261119-b4-vpu981-av1-refs-v2-0-7c270158b20e@gmail.com

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Changes in v2:
- New patch 2: refuse references smaller than the CAPTURE format
  (Sashiko).
- Check in hantro_start_prepare_run() and use the ->run() error paths
  of Sascha Hauer's series, now in media next.
- New patch 3: G1 VP8 missing references use the decoder buffer.
- New patch 4: fail the job when the decoder buffer can't be allocated.
- Shorter commit message and notes.
- Link to v1: https://patch.msgid.link/20261112-hantro-dec-size-check-v1-1-e5f1180b625f@gmail.com

---
Arun Iyengar (4):
      media: verisilicon: Check the CAPTURE buffer size when a decode job starts
      media: verisilicon: Don't use a reference smaller than the CAPTURE format
      media: verisilicon: g1: vp8: Use the decoder buffer for missing references
      media: verisilicon: Fail the job if the decoder buffer can't be allocated

 drivers/media/platform/verisilicon/hantro_drv.c    | 35 ++++++++++++++++++++--
 .../platform/verisilicon/hantro_g1_mpeg2_dec.c     |  7 ++++-
 .../media/platform/verisilicon/hantro_g1_vp8_dec.c | 13 +++++---
 .../media/platform/verisilicon/hantro_g2_vp9_dec.c |  5 +++-
 drivers/media/platform/verisilicon/hantro_h264.c   |  5 +++-
 drivers/media/platform/verisilicon/hantro_hevc.c   |  4 ++-
 drivers/media/platform/verisilicon/hantro_hw.h     |  2 +-
 .../verisilicon/rockchip_vpu2_hw_mpeg2_dec.c       |  7 ++++-
 .../verisilicon/rockchip_vpu2_hw_vp8_dec.c         |  7 ++++-
 .../verisilicon/rockchip_vpu981_hw_av1_dec.c       |  4 ++-
 10 files changed, 75 insertions(+), 14 deletions(-)
---
base-commit: d99d0a5a82f54a169b45b81a5da8a0985008a205
change-id: 20261112-hantro-dec-size-check-f8a4b2872656

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
