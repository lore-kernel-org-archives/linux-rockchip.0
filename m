Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B53B606A338
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 16:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ut6/fLlc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oN2dWBnv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=geX/gSxmkyVucGOT86MnaWoB1re5bsUNZp80fLFn9Es=; b=ut6/fLlc93ILKmkX2IY8gq7qwr
	1sepFoSPmLblxKIK4frbIBxzv+hifoFDHbsctYbXw+e1JO32+nvXJ0vP+i+61F4XDPCPMF9lYAyly
	taMD5BG/pKhW+XWWubw60zsS9raNDErirG7sGVQ7NDIgykG1TDG7uS5QRI+5v+c2i9s26gaVrF1j3
	a/v/wPFBnrBd3seXCNNKhkljveJCo3pF6ehDLivVCH1KNnpCHmSOnAJXif3hULbeSaDCFp8NxOQTa
	DQ6QYbgI+zEmFPk5XECWR0f4TZoEzTEiBRuZK3qge07Zc+8MCzH/0RXYu0MWwOfy3Itu0jUG2F8/D
	HVeumjhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayWK-00000009jPS-3UND;
	Tue, 08 Dec 2026 16:58:28 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayWG-00000009jM8-2zxK;
	Tue, 08 Dec 2026 16:58:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796749100;
	bh=Y4jIyZ5fWrhNDj0PhwardFIz+wPRRXk2KGbqlQwkSok=;
	h=From:To:Cc:Subject:Date:From;
	b=oN2dWBnv8KI9qKQIMFAT1qiJFMvjn7BPhaffRbFLHaPEKT7PzVXw8t8AGAnlNoULp
	 S3dLLFKNHWLwLyS+5uPKWaMbV912n+NN+WJELIDLxTPDkDUsap9wS6DOD53zAxCAKH
	 3ibHoaBWm6pwBYh9R10wXH8GU+Nnl4y1H1yoNdQtIMU3BV77XTVU/0JCmrbDTbDAZZ
	 Wqz1G0S3179GPpkYz5QAQZb6Lu1VBTquj1We35mTAt7we0N+v6bs2yCaS8bgBEDPU5
	 ePafJunGyhZfLnUYqKiwlC9m2Zkg1Sj/TuwVmWaesIFhwKktGsM0BSYf/YmetmA4Yr
	 tsltKhX9kV3PA==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7015117E0BDC;
	Tue, 08 Dec 2026 17:58:20 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kernel@collaboar.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v1 0/4] verisilicon: G1 rework coding style
Date: Tue,  8 Dec 2026 17:58:06 +0100
Message-ID: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085824_917792_7025D1CD 
X-CRM114-Status: UNSURE (   9.20  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The codecs implemented for G1 hardware do not use the `hantro_reg`
structure to describe registers bitflieds, unlike the codecs
developed later for G2.
The series changes how hardware bitfields are described to unify
the coding style across the Verisilicon driver.
It also introduces a new way of programming the hardware: all values
are first written to memory and then copied to the hardware in a
single operation.
This new approach will be used in the next generation of hardware
to improve performance.

This series depends on:
- Simplify mv and rfc buffer allocation
  https://patchwork.linuxtv.org/project/linux-media/list/?series=35887

Regards,
Benjamin

Benjamin Gaignard (4):
  media: verisilicon: g1: rework VP8 codec
  media: verisilicon: g1: rework h264 codec
  media: verisilicon: g1: rework mpeg2 codec
  media: verisilicon: g1: rework post-processor

 drivers/media/platform/verisilicon/hantro.h   |  38 +
 .../media/platform/verisilicon/hantro_drv.c   |   6 +
 .../media/platform/verisilicon/hantro_g1.c    |  76 ++
 .../platform/verisilicon/hantro_g1_h264_dec.c | 294 ++++---
 .../verisilicon/hantro_g1_mpeg2_dec.c         | 204 ++---
 .../platform/verisilicon/hantro_g1_regs.h     | 777 ++++++++++--------
 .../platform/verisilicon/hantro_g1_vp8_dec.c  | 406 ++++-----
 .../platform/verisilicon/hantro_postproc.c    |  96 ---
 .../media/platform/verisilicon/imx8m_vpu_hw.c |   1 +
 9 files changed, 962 insertions(+), 936 deletions(-)

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
