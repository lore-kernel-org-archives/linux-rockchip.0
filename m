Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9E0606A684
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aPTUSAHL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZuaNicEH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ketbwaLLk8Mkd9mwNmmzLodSqNoY718Qrx4zS8IB5eQ=; b=aPTUSAHLtgGp6gW9MYErvGvU97
	duIx0M8ainD9vnF6wC12gHX/ga7m+p3hdnLWgtEUisr4YbKqbqT7IW0zCDgBxbia1TrFU7lB4mIXE
	6qnQ42YM7j5NdcRvR6NplHtdY2XJRfvf7XhOuRIgCU3c2h1zq0A9Nztv6CjJa7kEFKd+9Tp3sXRzF
	PhkW+b3MXKZxs9LRiRWjAieHOD/Cx81ZT4nnvbTD8uq68kgbdzLUb4QdlXW/+LK7ZCWiWR6kA9KTy
	5YhOnAANq+EMrUEiZS2axgVXKzjFgTrE1U5fncrho+GtCmIzqLN8VLg9c1Ga/I7Pl7/xxrxo9eIzv
	Lbc9zPiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzj-00000005WGa-1zMi;
	Wed, 30 Dec 2026 11:37:27 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzU-00000005VzV-403V
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:15 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso50382885e9.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 03:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630631; x=1799235431; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=;
        b=ZuaNicEHebaHeMcBQaAsm1ypAaAHqHz+wab0TwRtxLHqzIjKYC3oDxGGaJVhUG613v
         DnMBMGdodF3LJ102oA6MMU9oDRv8R+bnQq4+4lYuyWk6eyfEG3hWr1V/3Rjw5eDh3yiI
         zi1Un+1ZEGRMLEacLkKIHcBJRkBE53VSW3dhm5uQMWDYgmjj89NzLu2jWqBfcQ3Rdkmq
         VK9VIoM36u1qyvSqKbJmQ5ywuqFFRZTDEq+MhtnOdgEEjax3ON1CuOHPTWgRgZa/NfQW
         7dz9CKYvMAAAlhrLVIR1DwnBiB+0i9gwAmBVhkczwnQSRPcYq6JX+KYAgUSQzntzqsjS
         m19Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630631; x=1799235431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=;
        b=bUw0W9/5WEQ/6et4UiwN5C3j1BzIJoajUtwmx/gJw7XR5vdZFPrYl5y+xo/XbDkwOa
         UyqL4jsyI1iJMfJcIVoeGy12yibphPBjmtYP6fVyLGgF6Ip1B41Xy+v5gj+fRpt13t2c
         8IwBAwoWHqdeyv94Afg9Oic0ubMN7ucE9O2nP5FsuGeCUeNp+vCiCgeWjffhDCPkxt4j
         GHMqrb9MiSDKKaom6gqI/r6Z9egld0Vne1XslW12ap95wJcsdh7oxSc1a5JWmYL/a/ES
         VCiiZLn7v6Znmus0NJRN15FQhLbQLo/1mhcFIuBdZ6zSwFz6MmvZk2a55gtioHb71qnk
         EeGQ==
X-Forwarded-Encrypted: i=1; AL+hErFo+WFBq+R3bEu0pz0dpduwL1Mj/ISpyg466M0IpnEH7MmBAqfjmDtn0UpQhoM9SfR394lrYj1ymhcaIkSFzA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFvfbyxDElV6V8ANbDz4g9cuIuYqr7stE62K2aPIDiGzUlotiuU
	2trV3YuKeJcAaRl71cLL1u9dHiQGVQPLgoqw8jzYcjucyYs/UW30hYGX
X-Gm-Gg: AZFdTZfJLBLLYECwnkwZ4kz7X1EUD2xLh5GpWt4RFlfuB5O20gr+GD4G/v0c/c+f5n/
	LVe0VvV3mU+J/XYGnwO1dCY0NTWb/QDjzlqlqasOE+WAgYIMKCj+XD6EQD7Qgek6osTqK+5wyu7
	kCw8Fl8ocyZ4srM5hErpUDZwNn5fipdpYt+IWl4Lnz2ov03P1gE5cvb80OTsZ/yggxpS3Kmoznc
	q+KsDvKAEyzaCBhhWvLcBTQ+LscnECPSsdeXlB+opEgtvIZhpfEarJj6In4YPT7j6W/tCXbSsMq
	3VXOE0RlNKgKpATZZp89Ey9+XFsVbpePsIljKc4G3DumG2s7lA61QQRmbtLQ+cmgx4ICf2oyYb8
	EHnXYTS8uwZel7GRsmQ4rTZyL1aY5T18O05n/g57jVERkDKVs1jAXHXjjdwPcVORm0rBeJjrRMF
	/4z7cAgAT0Xjgv22KdBLuv7AnDfc8K+Tn4x+u9Yx9D8fXbK7v0xe4ZThd6L+1cZcbbo8OdxgZyO
	8g5TutjztHBAf0D9kedALkcPsS5we+uFZs9br/22p69/JBw/VtjejNYUiKX6y4ISGOtNeCBHAaT
	XJ5vRahbmJlpzUYcVFLZ3Li+dD0xTYS64K/fCXUsuspCkcLyqYYMrgStYwdggKwF09dBMv01CO9
	W+Qu0gqciI3LVTONPm4s7Aijh2x6xSHyDB4iT5AVuKuM+/AwmMCg=
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr417416625e9.16.1798630631034;
        Wed, 30 Dec 2026 03:37:11 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm863584605e9.5.2026.12.30.03.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:10 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media: rockchip: rkcif: Fix RGB888 geometry and byte order
Date: Wed, 30 Dec 2026 12:37:07 +0100
Message-ID: <20261230113709.1817123-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033713_014138_DB0A266A 
X-CRM114-Status: GOOD (  13.23  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael, Mehdi,

With a TC358743 HDMI bridge feeding the RK3566 VICAP at 1280x720p60,
the last nonzero column in an RGB888 test pattern was 426. In addition,
the driver advertised RGB24 for a stream that arrived in BGR byte order.

Patch 1 converts the width and horizontal crop offset to bytes on the
RK3568 capture path shared by the RK3566. Patch 2 fixes the CSI-2 format
mapping. Applications that already compensate for the byte order can
still request the old format. The driver warns once and leaves the bytes
unchanged.

This series applies to media-next independently of the packed YUV422
fix. Both touch the horizontal geometry in rkcif-capture-mipi.c.

I tested on a BigTreeTech CB2 (RK3566) with a Geekworm X630 and two
CSI-2 lanes. I built rkcif against the board's Linux 7.4 kernel with
local TC358743 and CSI-2 receiver fixes.

For capture tests I used a local version of the runtime suspend fix
proposed by Mehdi Djait [1]. It skips the CIF reset shared with the
VICAP IOMMU. Full-frame capture, cropping and three 100-frame runs at
60 fps completed. I repeated these tests successfully with just a
different workaround in rkcif_isr(): use pm_runtime_get_if_active()
to guard register access on the shared IRQ.

Without either change the board hung during the first full-frame
capture. Both changes are confined to rkcif-dev.c and are separate
from this series.

On the board kernel with its local line resynchronization code adjusted
to preserve the horizontal offset, the 640x720 crop at (160,0) matched
the corresponding part of the full frame byte for byte. I checked the
component order with colour bars on RGB888_1X24. For BGR888_1X24 I
checked enumeration only.

I also tested the horizontal geometry with the alignment checks
temporarily disabled. The crop origin needs four-pixel alignment,
while the packed line width needs eight-pixel alignment. Patch 1
describes the measurements for each constraint.

[1] https://lore.kernel.org/linux-media/20261112183208.2688580-1-mehdi.djait@linux.intel.com/

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

Benoit DE RANCOURT (2):
  media: rockchip: rkcif: Fix RGB888 capture width and crop on RK3568
  media: rockchip: rkcif: Fix RGB888 format mapping on CSI-2

 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 47 ++++++++++++++++++++--
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c       | 15 +++++++
 2 files changed, 58 insertions(+), 4 deletions(-)

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
