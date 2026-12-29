Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74FD606A69D
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 20:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e1Zn/9ed;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4alKhc+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rKeDB4jSj8c1AFooGHDiJgRQOIWae1nmKVpLOVbB4KM=; b=e1Zn/9edqbo5bnAG+jEY/prFn5
	GC1MS/WVFA3J39FlQuSayvg0k+j346m4UXRQskW/jwTEctMKKUJDL/+xTDcsSTqgIDqQ25ZZ58GMi
	upOsU/bgiJr1JqJCjW+Ua4PwSU8HLrg/rfyA7zlIUVsq2EpwiPlce9/WrmYmpgUKHlE21AGHurQh8
	uqE2Yhho4hFB8HqaIL6D2oQ9nGz80ZbZIANCLLtpTLKWOqfz/gU4r1zduIjOKhJjHMXF2L/YTCw/8
	mcr/bWd1JlsL+cOb3uq1yWJZB6iUE/O9iVLgWr2yT2/8hriFlge1KhJf0yQjCNUltfi/7/dktt81t
	+D4OS00A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xida4-00000004WKN-1gyX;
	Tue, 29 Dec 2026 20:14:00 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xida1-00000004WJX-48aX
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 20:13:59 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3bc1dff4e12so917672a91.0
        for <linux-rockchip@lists.infradead.org>; Tue, 29 Dec 2026 12:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575237; x=1799180037; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=;
        b=V4alKhc+79JoBHwmq7Ris9qE7oCGZH8HvWYOay6D0P6v7C4OpTg872kIAXGyvzKn61
         9y+ScW4Sdxe8MjgYcbadkuHmRLxEuvyg3dAE1fyhrCWsMx7L4Hbxc2skQPFtV4l08zil
         Rra3r2foF3XwPtwkEWSpmz6qhG2f91c5ULHnE4ZEqQzGEbihzu/TM0zDAYXsJXIZDri/
         HjDthph1r4QOf8T7u1n/t6a5pXbpS3GQbwuRjK8BQzJ7+3apjgUvwa+RJ9TYsehZromE
         Q7+EPZS3mmZz9uBz+6WhvuhshczeZ7n/hAceZwvG4pN5c6eplH9B2mHQdUV3M0LCbHe4
         0i2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575237; x=1799180037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=;
        b=jQf72BTzP2fygG68fGVQtCirsHloSW80NPnMnvECHy3MQN4cjdvPzQdm5S+5kn0o8p
         XO4+lp19niBVz0pDEMWLkh8EzveycGKD4vfURHk7OALqClwyyxNX21QPRSvmPMQKl8GO
         gtSxQPToso19YI+1qiELXElRzz5uT6xjE0nn7v0AGJTfw0LOQsQTCNyHFqd8APUXQsdw
         1hv/rAn+KniTJVjxHqL/+cHI/ugKk6BYrK2ff24t10akSrqJgauYTBgqqDxKJhYj3QVz
         sNR/9wsVQUUp1ydlpW8e53QZN+yvmFOfFElhZLvS/mK/bxDgGl1TuA6sH9+LSzkBIOHg
         OaLA==
X-Forwarded-Encrypted: i=1; AL+hErEPhfn8+LD26dq7As80IJE98UkicbQyilsrTuxrKf1uKJ7/n23MidgeiXQbRc7s38P4tUE/x8d3+M21flkjoQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGGIDTI315avphCFlTO1h98kzJxQBmmbVTDksBcUf+UTFq8cGEz
	N9Di3p6RmKHTUq3B0iMfL1ctotlF/nvfQZ1H7Ut+3+ulOt+zO0eJjRQ9
X-Gm-Gg: AZFdTZdtDcHi5vWUQxx1II0ZTrsbSRbDceGljtp8jYZ6ymMpbclUwXGyrhWctlYpK/T
	KGmfJbtateseCt45chegcv9X8ph5nfOYcViGEgWg160ygWiTxKDSHYXMPLr7Sc9RJf3CPq3VV2o
	C0+9aiq9FjC5j4z+WqmM4w746uqnrP+GiPsSuZDy3ztfNOMg8ud4LOYoFMLp92wJxfdzJhbwJYz
	Bu89AP4TxYbAUHzHl4eBEVl+8VPR9g8paE+71QPCRcN+cTf9O9C+x5tn6Q0jUt96fw4I2FCKU0t
	zlXWlo5niSqDOo7RwwaxDQE4FUsw18BqTfk8PZQD8UVH2ZgnwiMMHOJp+/QILuyrG2NB59oC6FM
	5iMBCHxSKvbRKaG2l3Kb5HSiWX74A/oI/UiPJl8FD/jUd5MWLoKz1adMAk/fij0tlLmAJKLE24p
	aEMVVc74gZJ3kcO3xcryCv++YhwaZiTpYAmAWQjpiPl1WHnSEGxIdnLvy5Tjz5NKL4Xsn4zvuzH
	FCQ1cTHaWabJqNTNHf8D8tc6CK3AU6ZljWrm+dpTVSADPRKAObSRROBRqtZZgxJ6Z1jeGIrHSja
	oV43bqbyOZQov9uUCM4bBrd5L5kIANfAvj3ZPn87szqNZb/I/kx+IisgT/rVDdsolO3e32fJB6f
	oZmkcqWc=
X-Received: by 2002:a17:90b:1c86:b0:3bb:98ef:916c with SMTP id 98e67ed59e1d1-3bbbae4f6a8mr31821211a91.0.1798575236607;
        Tue, 29 Dec 2026 12:13:56 -0800 (PST)
Received: from FAIZEL-KB.. ([2001:569:52f5:4b00:be8f:1611:d40d:b485])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm48067088a91.5.2026.12.29.12.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:13:56 -0800 (PST)
From: Faizel K B <faizel.kb@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Robert Mader <robert.mader@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	libcamera-devel@lists.libcamera.org,
	linux-kernel@vger.kernel.org,
	Faizel K B <faizel.kb@gmail.com>
Subject: [PATCH v3 0/2] media: rockchip: rkcif: Honour the requested bytesperline
Date: Tue, 29 Dec 2026 13:13:33 -0700
Message-ID: <20261229201335.583822-1-faizel.kb@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_121358_018361_1A28BCDE 
X-CRM114-Status: GOOD (  13.98  )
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

Hi all,

The rkcif driver replaces any bytesperline requested by userspace with
the minimum, and doesn't align it to the 8 bytes required by the DMA.
DMA-BUF importers that need a larger stride alignment, such as the
Panfrost GPU used by the libcamera GPU ISP, then can't import the
buffers directly.

- Patch 1 adds a 'max_bytesperline' argument to the v4l2 helper
  v4l2_fill_pixfmt_mp_aligned(). If it is not 0, a larger requested
  bytesperline is aligned and kept, up to that limit. Existing callers
  are updated to pass 0 and are unchanged.

- Patch 2 uses it in rkcif, with the limit of the line width register.

Tested on a Radxa ROCK 5B+ (RK3588) with an IMX415 sensor. With
SGBRG10 at 3864x2192, a requested bytesperline of 7936 is kept
instead of the minimum 7728. With libcamera, the GPU then imports
the buffers directly. That test also needed local changes that are
not part of this series.

Changes in v3:
- Patch 1/2 of v2 was merged as commit aeb54d6577bd
  ("media: rockchip: rkcif: Filter enumerated formats by media bus code")
  and is dropped.
- New patch 1/2: Extended the v4l2 helper to add new max_bytesperline
  parameter to v4l2_fill_pixfmt_mp_aligned(), as suggested by Michael.
- Patch 2/2: Use the modified helper and drop the logic from the driver.
  Only the plane 0 request is used now, the strides of the other planes
  are derived from it.
- Link to v2: https://lore.kernel.org/r/20261118203134.315591-1-faizel.kb@gmail.com

Faizel K B (2):
  media: v4l2-common: Add max_bytesperline to
    v4l2_fill_pixfmt_mp_aligned()
  media: rockchip: rkcif: Honour the requested bytesperline

 drivers/media/platform/rockchip/rga/rga.c     |   6 +-
 .../rockchip/rkcif/rkcif-capture-dvp.c        |   4 +
 .../rockchip/rkcif/rkcif-capture-mipi.c       |   3 +
 .../platform/rockchip/rkcif/rkcif-common.h    |   1 +
 .../platform/rockchip/rkcif/rkcif-stream.c    |   5 +-
 drivers/media/v4l2-core/v4l2-common.c         | 113 ++++++++++++++----
 include/media/v4l2-common.h                   |  14 ++-
 7 files changed, 120 insertions(+), 26 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
