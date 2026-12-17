Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34974606A329
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 04:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E9cwUWOC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzxIDpx4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XQ70k/Z5kend3fAVXVeo+I6ufq7Xm9puAgwn/KjWgMw=; b=E9cwUWOCBdhFoM3LT3iULnBvA5
	FayaJrrUdRLJowl5c0gigdVALeWR4ZdSpU4+yEZohq84YSDuUmBxfxuvFSiaNcoOKPW/lBucqeJ8v
	Q+G25IcxKmTnyKtVg765zhQzLCMQlnD86OTVi4FBhi+IlUNF7g+vroSrAhjM1L47EgRNuNa276yg9
	A6SP5aw9NeQpyeTG+f6jpJ+5cT948PTjdyDZtMRJwRHRBoFd6bsCU+fW62F4zqDP5R9lbQ8ctiARs
	oo7ZHSFHd6rrBa+DbmINUMGGGTgYgpGraOtBO+oBnoQYZBHrdL6GJ8k04aJrPbrf5s1VcKEcUDv7W
	Q2QUv7Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2tC-0000000Ff25-3Alf;
	Thu, 17 Dec 2026 04:14:46 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2t9-0000000Ff1L-2u2O
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 04:14:45 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-386bd881d39so595128eec.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 20:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480882; x=1798085682; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=;
        b=SzxIDpx4C8oFbPKaB/X1nyNf+wswGwg06kk2tQz5e3fsT4bOKvcWYQhU3P4Nt2nrjN
         cY5Csw39MKX9+BKFtC64DLCt3ZSyBgV725Vt2kzUksCC9fcboB6NaZXYM3MPVSjGsxZC
         jmsCtmVAPDcpjwNgwNoAEwzIgJ5iNxxWDYgXHe4MmSk8eftAWYciaVSeUmachmhEhXsa
         weqAaYVLQB0K9hrP53CjkdworejooEVIvMXbRgNAH9rKQqo5Ur4FJ06xOPWgtT4frGRW
         eqiacppaU7viy5pcZc4RsMcTqNS2GnZsb6b22qnDygz+YHIU9VIuIl+A+Hq3oGvcE0k9
         vRSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480882; x=1798085682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=;
        b=k42zlrU4Bfg/bsGcp7jguU0Qo5ahCtXf9HptUtIk8Ff5RHBGlxedV5Gtk0v7GyJcfZ
         urtFfqgjdntiWirqgJQMiKpiwQipcrDWs954S3ipDbTsG+zdMBPXvPmSfA4LIbeG81Nt
         AXpUxTmn+p2/XsGzGcxwOpSTEVs85coiAeYvtjbc8isUML5rpSbeqotldoq0XnaPLQT3
         o09rvaK7fxnhII0DvlUXPGgmWDsDpR9EaabkP3+wz0NYxrK736A/iambu/AKY31OibIE
         ig4tSzNmMM/40AS9K9kZJT3wjfw486b02qlUJdx7y5o72I7lkeVI6/4fEhMtrnIasQ8+
         4Zlw==
X-Forwarded-Encrypted: i=1; AL+hErGMk4bbI43xgFpaVkaQcWupRxfIgKxE/aLDIVszFjF9YOL8TWwk2ITERUpAAJi2cCvmZ93Nlrvn+vwOIa8JoA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGTnMb9vUAjVB3p1qobssMicw67GSnN2UjWIT2oszs2B6riT5VP
	9oNFYjy0djG2CCs3B+oMWasJ1H+b0ZE3+klCc6Diw4Gu1bpWTBDQ/+Ab
X-Gm-Gg: AZFdTZf14u7GZfiJgYP4IkqMM7iLmePlWEul+stLHkcZlra1Bvk5e2iE0CiBgEpJJrZ
	l9bDN1129JRKw/SsywgNj9bQxLv58oshIxEVphd9ETfvXr7BJkalbXNf5wrm53IMSzfqcLCdxxe
	5TxlCq1JMt3EqMRSi1kA870/7elsTysscF+G2UHR3LwQyk+BeK4wcBtjW6FOQkKFQ9919F4i8EA
	vQAYGk4TBft/ATAtcOmZTOVXY49Y0ObBqDk2wu+9KD1TV9RPNANIcUYBgM1u0Eob8QzTizKGYvV
	/Pvp0MYXrNAPsAUIX2FxQzzNEF1Xa/XCGZaVkCpqoyDntLhRtly7ApWtBI3Ey41i3aWx6dPkUNJ
	fo2YJDVQlJcy4NfWp8xffciCsRhBhrxTffLGeTCpNAISmHnQTvuN5kzqjhiDJjlkTHekdDucTHf
	OPOMDnpjx6lJq18gOw6O0aGh+pamAHqKaE93U94USttQCsdNKP2M1cBvAZYluvjqZ7kcNtt+oRK
	xszDGQhbaJO7OZqtm/yB4NXuNLcIY1l4tXjgiCM77VDAkOS/2ud6sr6k80cdyMmN+ng/EW0Ftk+
	FWdF+ulLHQeXiUJz4tGpt7l2Ll8nw2geXDlHO9kQtZfp8JoSkb+vN5D2dN8Wp2QQ+CIKdNcCs5Z
	qJ+PaGws1g/GYaA==
X-Received: by 2002:a05:7300:2146:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38a7258570emr706282eec.5.1797480881734;
        Wed, 16 Dec 2026 20:14:41 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:41 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] Fix poweroff restarting the board on Firefly-RK3399
Date: Thu, 17 Dec 2026 12:14:23 +0800
Message-ID: <20261217041427.926-1-yaozhonguwl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_201443_738421_D2CE0BDF 
X-CRM114-Status: GOOD (  14.15  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Firefly-RK3399, poweroff can bring the board straight back up.
U-Boot reports a power-on reset. The vendor kernel drives GPIO1_D0
high during normal operation and drops it before requesting shutdown
from the RK808. This series describes that line and the vendor's
200 ms settling time in the device tree.

GPIO1_D0 must stay asserted while the board runs. Releasing it
prepares the board for the RK808 shutdown write. The PMIC still
performs the power-off. A gpio-poweroff handler would pulse the
line and expect that sequence itself to turn the board off.
Keeping the GPIOs with the system power controller lets the driver
acquire them at probe and release them in order before the write.
The 200 ms delay follows the BSP. I have not measured the minimum.

The vendor also releases GPIO1_B5. Mainline assigns that line to
pwm-backlight, which deasserts it in device_shutdown() when bound.
This series leaves that assignment alone.

Changes since v6
----------------

* As Heiko pointed out, the final power-off callback runs with
  interrupts disabled. Move the GPIO operations and settling delay
  to SYS_OFF_MODE_POWER_OFF_PREPARE. Keep the PMIC register write
  in SYS_OFF_MODE_POWER_OFF.
* Shorten the comment in the probe path shared by I2C and SPI.
  Declare the loop counter outside the loop. Register the prepare
  handler only when the power controller has power-hold GPIOs.
* Carry Rob's Reviewed-by forward. The binding and board diffs
  are unchanged.

Testing
-------

I built the arm64 Image and Firefly DTB and compiled the RK8xx core,
I2C and SPI objects with W=1. I booted 7.4.0-rc3-firefly-v7-adb with
CONFIG_DEBUG_ATOMIC_SLEEP=y on a Firefly-RK3399 with an RK808.
I used a minimal initramfs and the installed Armbian DTB, which
already describes the GPIO and delay from patch 3.

With DC power connected and USB Type-C disconnected, the test
recorded the RK8xx driver bound and GPIO1_D0 held high by the
power-hold consumer immediately before requesting power-off.
The activity LED went out and stayed off. The board did not reappear
on the network during a two-minute observation window. This was one
power-off trial. The log ended before the power-off syscall, so I
could not check for atomic-sleep warnings during the final callbacks.

The v6 cover letter describes the earlier comparison with and without
the GPIO on a downstream kernel. The previous versions and review
history are linked there.

https://lore.kernel.org/all/20261101154053.3874-1-yaozhonguwl@gmail.com/

Claude Code and OpenAI Codex assisted with the original analysis,
patches and commit messages. For v7, Codex helped address the review
comments, build the kernel, prepare the test harness and summarize
the board results.

Yaozhong Li (3):
  dt-bindings: mfd: rk8xx: add board level power hold GPIOs
  mfd: rk8xx: Release power hold GPIOs in power-off prepare
  arm64: dts: rockchip: fix power-off on Firefly-RK3399

 .../bindings/mfd/rockchip,rk801.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk805.yaml          |  3 +-
 .../bindings/mfd/rockchip,rk806.yaml          |  1 +
 .../bindings/mfd/rockchip,rk808.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk816.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk817.yaml          |  4 ++
 .../bindings/mfd/rockchip,rk818.yaml          |  5 +-
 .../mfd/rockchip,rk8xx-power-hold.yaml        | 42 +++++++++++++++++
 .../boot/dts/rockchip/rk3399-firefly.dts      |  2 +
 drivers/mfd/rk8xx-core.c                      | 46 ++++++++++++++++++-
 include/linux/mfd/rk808.h                     |  4 ++
 11 files changed, 115 insertions(+), 7 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml


base-commit: 65e4fd942f72a9dba0e4e257290c4fa1aa756854

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
