Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC212606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 14:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3/0hEBjd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Rt3W/i8x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WnqKVcB2cwSWlEU5ZuvV3+HgJFKMnBrRRB8m09lH2gU=; b=3/0hEBjdfhHo+hqkPHcLlH5f1J
	90NCKdVYi7u/e/fegu+Sd95vfVshaMO9JEcMazC2z7suLs6na7XJ+teFuEkPS5MYpzeJ7A5a4CRAZ
	+kicFRqfStrGi6Ng5GggetVixDajIUr3Qfd4mH6Q4nT3KU/SrNg/C59agJwPMhRDkyDCeAJ1AgmAv
	jmuPUJjP6ubjOdmghT+YUNnBv2QwYUsX8c6+QdTTkO4uhjrFrFhffCUY2MvG5bqa2ZSWCZ6LjL2fy
	zt97URWXXWtmgm6Dp3zoeqmqRB3DZis1TgdstmUMQvc95bCkr3UEe92nCcqgwyGQLHagnip+bH+vN
	MN86nAHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZNj-00000005uCt-36QZ;
	Mon, 07 Dec 2026 14:07:55 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZNg-00000005uAB-1WEb;
	Mon, 07 Dec 2026 14:07:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796652469;
	bh=gP/pXRfErE9CW8/oVJK3Vg8LzVk71cblnF5hiPOnvOQ=;
	h=From:To:Cc:Subject:Date:From;
	b=Rt3W/i8xLmVcoEvGfT8CFJecFxDq7EPFnJMY4oH/1pe4XSIclLqVN9KjGgscWuez5
	 wq84AlTc14cplQfT2FVMqc/7G8ESOp3ieDDy1oQBtO7iXoNgdwD6PxQb/fnGca2raB
	 iy/PFYoUy43s73v7GurTZsb7qIM9Tjy4PMlabw1I9DhdpoP/HdUucHdeKVQolEfPhg
	 aCFjPhtnhnn0eSOt0gZ6NicJ7tCKP1REFlHH0eK+aLzjNvM0AZnfF58+ADCqRpppTJ
	 B1mBkPLRU4eRKE+7BuB31N/FXHUpVhQU509R/l2yR9ja01vb98RJ813TiwRP8wV6HL
	 LWT4+5svcMZJQ==
Received: from benjamin-XPS-13-9310 (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9E7B917E097F;
	Mon, 07 Dec 2026 15:07:49 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	heiko@sntech.de
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v4 0/4] Simplify mv and rfc buffer allocation
Date: Mon,  7 Dec 2026 15:07:39 +0100
Message-ID: <20261207140744.63544-1-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_060752_554181_51114BF3 
X-CRM114-Status: GOOD (  10.44  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So far motion vectors and reference frame compression data are stored
in the same buffer after the raw YUV.
It was working fine but this design won't fit with secure data path
because all these componement of the buffer aren't secure.
This series aim to simplify where motion vector and reference frame
compression pointers are store by using a common structure.
This also fix a bug in HEVC motion vector size computation which is only
visible when we stop allocating everything at once.
Last it introduces reference frame compression for VP9 on G2.

This series depends of:
- verisilicon: Get ride of useless structures
  https://patchwork.linuxtv.org/project/linux-media/list/?series=35308
- [RFC] media: verisilicon: hevc: Find the reference buffers by timestamp
  https://patchwork.linuxtv.org/project/linux-media/patch/20261129-hantro-hevc-ref-ts-v1-1-e0ef7325d3f3@gmail.com/

Regards,
Benjamin

Benjamin Gaignard (4):
  media: verisilicon: Use hantro_decoded_buffer struct to store all
    buffer addresses
  media: verisilicon: hevc: Be more accurate about motion vectors
    storage size
  media: verisilicon: Stop allocate mv and rfc buffers inside frame
    buffers
  media: verisilicon: Add RFC support for VP9

 drivers/media/platform/verisilicon/Kconfig    |   8 +
 drivers/media/platform/verisilicon/hantro.h   |  17 +-
 .../media/platform/verisilicon/hantro_drv.c   |  10 +-
 .../platform/verisilicon/hantro_g1_h264_dec.c |  15 +-
 .../verisilicon/hantro_g1_mpeg2_dec.c         |  22 +-
 .../platform/verisilicon/hantro_g1_vp8_dec.c  |  34 +-
 .../media/platform/verisilicon/hantro_g2.c    |  36 --
 .../platform/verisilicon/hantro_g2_hevc_dec.c |  61 ++--
 .../platform/verisilicon/hantro_g2_vp9_dec.c  |  26 +-
 .../media/platform/verisilicon/hantro_h264.c  |  13 +-
 .../media/platform/verisilicon/hantro_hw.h    |  94 +-----
 .../platform/verisilicon/hantro_postproc.c    |  29 +-
 .../media/platform/verisilicon/hantro_v4l2.c  | 310 ++++++++++++++++--
 .../media/platform/verisilicon/hantro_vp9.c   |   8 +
 .../verisilicon/rockchip_vpu2_hw_mpeg2_dec.c  |  22 +-
 .../verisilicon/rockchip_vpu2_hw_vp8_dec.c    |  34 +-
 16 files changed, 465 insertions(+), 274 deletions(-)

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
