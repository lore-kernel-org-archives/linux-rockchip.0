Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE4F606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=caGXRQ9M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvXkb6FM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4WPYYcqacLqtZ7rNyzCQBgm55eR458fpNpDWw1iPk3Y=; b=caGXRQ9M/FIAOZ7+h4Jb2+YI8s
	+MkaqFRn/CxBJFTT93ax4r3E713yg+gObI4dL/8oDDc530RIGl1V9bcpgY09VLTCdlVGOp49fsOH/
	e92I1bSeaF8FzN813SH7Yx3OD32RA6K97nLJHv1CRYx/A7OQSElCvmmWRIl+035sqz2kZ1tz+xiDv
	b29xIckALV2QOrf5StlH9aCH9PL/VH0iz32h8ySe6ksqKNiDz9WM8k/wtWDioMV+5NX/9Er83dxDm
	rQ1hKkwK3jt2gpTlIqUHbIfAg/Zu8V0Qb+Y3I4z6ejwspinIztkTcJa/4uk3bxXjK+Z+nHPJ8txyq
	go8ZCadA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL2G-0000000D649-3cGh;
	Wed, 23 Dec 2026 12:01:36 +0000
Received: from mail-pj2-x0b.google.com ([2607:f8b0:4864:39::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL2E-0000000D63K-3aha
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 12:01:36 +0000
Received: by mail-pj2-x0b.google.com with SMTP id d9443c01a7336-2f752328eb4so6139485ad.1
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 04:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027294; x=1798632094; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=coR8929OMK0vs12ZQRD37M0zfH25T29Oje9Iejs3YYM=;
        b=IvXkb6FMRqVt+F8ENi7MIdfExsWoMtJx/TWma+KjpAAaoCYTmlRLjo5lCxAh3T588H
         APDvgaIY6O6kPW2246KYIeHS3RIeQjHfvg96ixmKZjTxfEL33IXK7Q2zAF8AwWkVSwj9
         XSc41NSOyfrbevE0865KsxY3GzhPBsoYgK090wB8EvaRSiSryaEeRp3nUttxYvwsOO/x
         lK2N843hocTYOnJESPgCsarasAKcmhjSyFJPXrqWuR+zuBhNZfbdL/joXdoyEVvXN97o
         tXPux26gUdKWZh+VDBBARhXc1ltUbZke0dNLSzNnD52hNa1FXfchNxPKuPtJ85vH8gqV
         eaEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027294; x=1798632094;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=coR8929OMK0vs12ZQRD37M0zfH25T29Oje9Iejs3YYM=;
        b=pzJDw7kx3LjT6vbWf74hFAssPoyRgz7ZuP1CERU+6cEtWudh+8wFCzRof6aMehv/Xc
         huaQ+7/DEdheywg6AGGx7vNCW5P49+MZNKKwF5WWu/UyPOjqltGM5m95h3sIz/OvFmLk
         oixIzKtlpWXELz7BOHRV3rnMISIq5Y6bjUtFbkMuGczgE7JILZEzcYoOGdlC63VxxrXS
         b3K6vLmBykRThrTad2jsfUm3RdLJiip42TYkkoS0Eoteb+kF6/TmFuU6gFhUKOoSSrj6
         hT7/Pl/KP2CYLom9tfTmB/dLttzpeNgAokTOSxiWj0saHxmrrYBr+eLGMWxHLapWRK0X
         IhxA==
X-Forwarded-Encrypted: i=1; AL+hErHKgAxoKHfpHVeoo5RCIS1ga0l/RCYxWvPOodwe3pj7FcLCjBOWiNw1DdV7MkohI6W0TAq13VBlcF9RLGFYDg==@lists.infradead.org
X-Gm-Message-State: AB4q+uH6us2iePE74Xz7bTNF5Ze3zTsBxbsPx0UzJI9NMHBgFr3hbsWo
	vMmO6mEUqTB6DDaBXG3Nk4BLGC1BREBO/19+5No24E1s3WdQ3Mk87oVz
X-Gm-Gg: AZFdTZeAhOB0lRvT5Kanm4ls53GHg2E9nzo0Chl13+nPLHIOFi5HdJR+EQKanTO5XGo
	bBc1jDeeR241LsQwEhz4KGcUGeN97I2JuV0JOfybaAcRgIN51ODLxGvoBiPcz/rhDq29mwWKJMa
	g0x59eBdCJwQl/utazqVVWl6L8dI75k4n6w195UesiLfGZ6tDc8l2N9yliNN4bAkTdGjvcJNDyL
	oy3ZF5YnE2KasgxWi4RygBRCl3Edrexh58iwAdro25irQs9tH3Sn/KMPcrh95JL7NAWnCkbUkel
	sx9MFPCYJNCaa0RpmokdFEShLc7iLpsDBdofbhvBi5BNrLsQf0UsLOJqumoNzis60VcGsa3g6n4
	1bZtYNNyz02szjbV2BJUrk5M3zTAd17wBVXUvY984DbWtqd0UNdPWnvXEztUtCswFUqVV7QQ10c
	c0sNlUSVm8fO0uW+JmIjpZQ5HhRpshOkSdyajZ4b3ewczZuPE73y+2hd7zuBjAS5JYVxu5QcOdu
	xJj3EiRIp8Ojn7JE9jj3d8nklYN321L/rJQbqUeK6pcCKXJF6O56UvWC0lMzbtewa1jLQ2TYirQ
	ef9IHh4ppilSzbFXVEvHNvGdm0Fb8LISGhXjAslbiadl5h5q7MnPxApuE/GrSxX3A3pQgD+1P1K
	2QPdtHXDEXSpR
X-Received: by 2002:a17:902:f651:b0:2f5:a149:efed with SMTP id d9443c01a7336-2f772300d4bmr43631945ad.55.1798027293609;
        Wed, 23 Dec 2026 04:01:33 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm92737215ad.22.2026.12.23.04.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:01:33 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wendi Mao <maowendi230@gmail.com>
Subject: [PATCH 0/2] spi: rockchip: Preset mode polarity before asserting chip select
Date: Wed, 23 Dec 2026 20:01:14 +0800
Message-ID: <20261223120116.607-1-maowendi230@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_040134_899736_0E834283 
X-CRM114-Status: UNSURE (   8.63  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series ensures CPOL/CPHA and native SPI_CS_HIGH
(CR0_SOI) are programmed into ROCKCHIP_SPI_CTRLR0 before chip select
is asserted in both the normal and atomic host transfer paths of
drivers/spi/spi-rockchip.c:

1. Implement ->prepare_message() in host mode only to preset CPOL/CPHA
   and native SPI_CS_HIGH before the SPI core asserts chip select
   (after auto_runtime_pm resumes the controller), closing the gap left
   by commit 3a4bf922d42e when switching between devices with different
   clock polarity on a shared bus or after system suspend/resume.
   Skip the register write when CTRLR0 is unchanged and read back
   CTRLR0 after writel_relaxed() so the update lands before asserting
   a GPIO CS. rockchip_spi_setup() is left intact to minimize risk.

2. Call the same helper before spi_set_cs(spi, true, false) in
   rockchip_spi_transfer_atomic(), which bypasses ->prepare_message().

Both patches were compile-tested on arm and arm64 with W=1 and no
warnings.

I tested an equivalent backport of patch 1 on an RK3562 running a
5.10.160 vendor kernel. A temporary module sampled CTRLR0 and SER
around the SPI controller callbacks while alternating between a
mode 3 touchscreen on CS0 and a dummy mode 0 device on CS1. CS1 was
not muxed to a pin.

With ->prepare_message() enabled, CTRLR0[7:6] matched the target mode
before SER selected the device on all 10 transitions (five in each
direction). When the module bypassed ->prepare_message() for the
dummy device only, CTRLR0 still indicated mode 3 at transfer_one()
entry on all five switches to mode 0, with SER already selecting CS1.

The test covered register ordering. I did not measure pin waveforms
or test GPIO CS, active-high CS, suspend/resume or atomic transfers
on hardware.

Wendi Mao (2):
  spi: rockchip: Preset mode polarity in prepare_message before CS
  spi: rockchip: Preset mode polarity before CS in atomic transfers

 drivers/spi/spi-rockchip.c | 42 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

-- 
2.17.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
