Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66DE606A6AF
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 13:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kEX0tIa2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocF0IgZ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H4Wxy8pPsh5aL9MJxwJdvnkXtYZ49M4g/TnxWpjb5JM=; b=kEX0tIa2gep+KwEEQKVHejH1pw
	QigB12SbQY7qP5F377VjL/YhCseXEj16qHEJDk0/Wwa5Um1X3xAS0sJaB849I/dyGS+RBiWri8aya
	Y+HYXXGvv2LQATnJ880TftYLs/H9oLHZpj8xU9tE8ooEq5wfK98VMov8DbuSAaBonD1npL/5CNYT6
	jOH7+MQlXqgYFfDU1kHXEcIfgKNimMiY3Yn84kWoafnfrImNpAdaghjc3kZ6EJcd3z3MTr9njKsi4
	5cHd3HKLGf8xxYKkUdGO+NcRDPyU9NH7cLGlVYwT2S/PpZ37Dj55opQoFaZtbxS8QqQWHIfcNHbtv
	4IEX23Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWX-0000000DwqM-1dYN;
	Wed, 16 Dec 2026 13:58:29 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWT-0000000DwnY-2ezu
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 13:58:27 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38a4e434818so51097eec.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 05:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429505; x=1798034305; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
        b=ocF0IgZ7gnu8hHm0mT1c87jDqMA2BGwf/fXAjGH1SWA5YWUuqUeQux/+hWzI+E/54A
         VSoDW7tYhfrm8KBPPIfja0JwX+vJzQQBiop6wSeV9Jl05h1ZniySBXZvHFQ6VQoo1Hf2
         f8YaDuJ2GGjVBu/w+JbXCt0HmrPe6ymsJWsM10uuIVq4KFPX8nS+LrlHagcVpa2ITQIF
         INa6U+7eJgP/ibUhrxiIULk3H6e9dOXZXp7fbMDSxYa9PgJJDh3X1dr3czxZlb0UH/BV
         3j5dyIiZwmVV/x8B8YTf5UHq3VylRcLqtJtGZ16Ry5iDmMt0DZ9vSt+XmyIDgdb7O2oz
         TsFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429505; x=1798034305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
        b=0nOK4k2qWqKq8OIU4ysey6PSKsLygwF9d+ob+QvCDAlpNiZYnQtfDNPvtIvubJ258C
         lVvD4MytFQApjiAcWmbt4mnTlhMdCRz4+RrZihaXf2ZPncBHdJi6iI+zzNoE5kTaz5OD
         RE+wkhn2Z4SC6uoiHUTbgbchK6+ltZYckW4XVGfFojE8D4Hj6+3mTWPbXNQsvF1fj4QM
         fQAxFQh7YuKkg8mmqES5iaxXWFdEye4U62l8HgHFi2UdYU6kNROa0nhrfdaxotWyBv9a
         qHNJZ1NCBGkiqkLCXmMeWLCfwFu2/CIHnVgtaIriYbXLZVlwtZ5zihWiwJE3jdx2IZ62
         lgUA==
X-Forwarded-Encrypted: i=1; AL+hErHlUH3lnc7/tfMzrJttxea3l4m48uQjvIjnAoRJsoMFimBKOuplDEK7e+7E/EFo12WBshKztxZjUsGfTOdEow==@lists.infradead.org
X-Gm-Message-State: AB4q+uEr1vUtGK+a47UYMeHOEpkl+WFRou+j9LBFntlmMcUBfXW4Kwwo
	WJqgFSPZ1xrij2GQN8RSLhmDciWxVThrqmGYXQaAHLIRz8NNQRusrvka
X-Gm-Gg: AZFdTZfgbYXWEz8M0NXIANMoWtOQTQnpMckQA6urbR4HgF3YYyjT4Jnl+qErorEn5eM
	avIfOmsJPdh1HLl5jzthxuXgM5Zx3xZwSmil/CtH5kIytyUYJXdNzpVuqsSE8lXwD5+dTLfOJmT
	K1UD+rqMA9wqPatHjpQuRR3Cut8q23/pqtJfWRAmh2Fcggf2u8+uR/MBO6KJcDTQ2jZu+QQa7lL
	mwLrVHLM6eb+Vg9Lu2mR5Prk7Xfgn3F+hZvJbzEOmhxVGD5XRBkQg5FPwFjG9SkKjLh1Qu0hfZZ
	EcNH+dUWqEXyjyjkP5r+VAk51Ci1TiMjHnultWaENvtY1l3fiChu80biSGPNp75sTuVi89Ac0sz
	fV++kDY+6yUNGufv8prqg1G1E8xldSH/krWnrqoBBTLh6pYst53ahzxtRdSPZM+VlH6Ruf+uaH5
	TyAFD9Omwv0TMasOkXu25OqFgfAS+f1c7ynbay0kJ/pB35BSMhT1TAEj44w9zI45zxy2G4qUWA4
	zhqrIG7u8l0Ud04Akrzok3I4PWsTmkuYgbOdV24le4b0+jn83tjJ5LUNFY4Wm/hmKdjNMhTBNVi
	rWatxvC5bOqSjm7SP8EbgItIGQya307NAWs7Jd5QcOMUDKsKRA2oweeOOECRuB29KScx3MgqDC+
	ngQhCIjfpAFj474EV3Nkq
X-Received: by 2002:a05:693c:2298:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-38a6578d116mr134459eec.3.1797429504483;
        Wed, 16 Dec 2026 05:58:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 0/4] Add the YourLand CodeBook
Date: Wed, 16 Dec 2026 13:57:53 +0000
Message-ID: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055825_742664_726081F7 
X-CRM114-Status: GOOD (  11.50  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The YourLand CodeBook is a 14-inch RK3588 laptop. This series adds the
YourLand vendor prefix, the board's binding, a compatible for the
Bluetooth part of its BCM43752 (AP6275S module) and the board's
devicetree. GEDU Tech, the company behind YourLand, agreed to the prefix
and to the board going upstream; Zhang Yinkui of GEDU Tech is on Cc.

The BCM43752 compatible takes over Hugo Osvaldo Barrera's posting from
June, which wasn't followed up: per Conor's review there, a binding
entry with a fallback compatible and no driver change. Hugo is on Cc.

Tested on the machine with a 7.4-rc6 based kernel, booted with this
devicetree built on for-next: the eDP panel and backlight, HDMI0 (a
monitor's EDID and ELD, page flips, audio), NVMe, eMMC, SPI NOR, Wi-Fi
and Bluetooth (on the fallback compatible), the keyboard, touchpad and
both USB-A ports (USB storage), the USB camera, the GPU (panthor; Mesa
Panfrost GLES 3.1 and PanVK), the NPU (Rocket, Teflon), video decoding
(a conformance vector each for H.264 on Hantro and HEVC on rkvdec), CPU
DVFS, audio playback and recording, the RTC, the lid switch and the
charge LEDs.

Besides the usual Rockchip options, the board needs
CONFIG_DRM_DISPLAY_CONNECTOR (HDMI0's 5 V supply),
CONFIG_SND_SOC_SIMPLE_AMPLIFIER and CONFIG_SND_SOC_ES8326; arm64
defconfig has the first two as modules, not the codec.

Left for a later series: the SC8886 battery charger (waiting for its
binding), the CW2017 fuel gauge, the USB-C PD controller and suspend.

The devicetree was written with the help of an AI coding assistant
(Claude); I reviewed every line and ran the tests above on the hardware.

Weihong Guan (4):
  dt-bindings: vendor-prefixes: Add YourLand
  dt-bindings: arm: rockchip: Add YourLand CodeBook
  Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
  arm64: dts: rockchip: Add YourLand CodeBook

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../net/bluetooth/brcm,bluetooth.yaml         |    1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 arch/arm64/boot/dts/rockchip/Makefile         |    1 +
 .../dts/rockchip/rk3588-yourland-codebook.dts | 1394 +++++++++++++++++
 5 files changed, 1403 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts


base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
