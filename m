Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA12606A6A0
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 16:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ovakCUCh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWKv9SD0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wEDCuCbpz1qo0a6SA4QYti9Qd1joI0+ukPPCXQcoPNw=; b=ovakCUChzvyVnvPkP14+INwqFh
	GUuxfFemyyBdstqqrL+jpiQ3BL+CVKtWc0/sJ35AI+qxCYmJ8YpoBNZrX4tf6KoZrCL9+WJ5lPOlA
	tGJfDAARrascbnW6IKIj7kHloPpn1GD+QpeW2Q1fvxNDz4BoYMkdWKLJZViZRwFIo+rsr/kGYrVqL
	DkFXSYZqZ+UdRxEhX3S304E00EUmXsXu7sq/7SEqwpY6xY+WwVBTOqebnWEdOeRuhCVYCT5X6Ty7y
	GriWosLxXuUUXBgmCyMkiuZIzt/7f07P7vIGfzx4qJDSupcIl5Yfn0YKvRkGFTjVkq3BA6UMBIDky
	EnfAgMLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEit-0000000HS36-0vxG;
	Thu, 17 Dec 2026 16:52:55 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEip-0000000HS0y-3Vvr
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 16:52:54 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-33fb4680717so12636eec.1
        for <linux-rockchip@lists.infradead.org>; Thu, 17 Dec 2026 08:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526371; x=1798131171; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=;
        b=zWKv9SD0gcGAC+3/+hMP1AK5eSblMp3xjEflUH8Xrcvthnsu6GvCee3PXe5fG1IkMe
         B7VF2A9/4ooblmWBu+OwQmmvRAN4pvgzw9f1uRw/uduAT/QUi1GoCzx40P2AXYEWCVyI
         kEzhD++K06Jb4JYiCIxDY/EnKRy0xHGtpV2PgrKXCdyfpeSkQbSE0pGvHMp3W0xj+eL6
         Fmt7qd4ejQ+NDbUBP+n1o9hLQDGiVJjV2vLnCA4J/IPHwz8nWWganwuIU9wdRuifSM6X
         UCHVXg1RMZDqlipOLyuVloYUQfaIVr48U7v3CsoXrq98WdKoI1pquG5uFi2tFqdyFenU
         TNDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526371; x=1798131171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=;
        b=BPlRoEV/7I7MNFcuAkvPjes7UgsrkxWl652k2QudbBqHbQh0rNskIKrfjsAPA5uabv
         HovMsYgIAGWS7/YW8y5pMc2Tv6dE7CZCltYuQ+y7/5820k20xKGD9/61FxSPoNrtxDiD
         XInkGnL1qVt3KdS4M06Or9w1NvIJbubWjqK/daUskt0tVio6rjUNUt5TWrbaO3c4kFTW
         LhVeGZUsVnf5EWN43rTcVfSQysTGEzro2KyplrS74g4KMTgIChJUhN8+7klUBWuT/i6k
         Fmu4hnEBgtOUpdttSVP5FXx1heIkGeezQM85MRZwtUZdEohk1d/Wy+yWtgyh2HOVhecb
         emsw==
X-Forwarded-Encrypted: i=1; AL+hErFtChUmoKw5xMMSahh67t2h65uGpE1AHm2ch/FsshO1S8Ckbg+fWH94O8+1W8gzqD7djklHehb1HlAWqNuUFg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGkmfAz21TZ2AAsimdLNjG1mtJiKu2K8Tihlikw7har0c/QMwY3
	yfikUIwgD3qbDcZPrx3PYyXD6tvx+V1ZzwzxZYtaYI9bNd++K761aLLd
X-Gm-Gg: AZFdTZdy4o2cMpuSlWpzHfxgSSFZQLVn2DVSdIrgcVMJ8Y0kF2OepiCC/5nD/POsjUI
	eGf4GYIBKn9e58lYSN1ieqZx5jrgaBuBJu2HBUBliJfY3FOWX+tgnzR/CNJxz1niMdkmMY8BgE7
	IycJHo0xJmSBGSuvTZM+2vWrafWlefxKZs6G44NF3ec8PqaIBGsnZwBWWx3DYDm5Y4y+TjoTol9
	sO3/JgCyD590QJfi7PP+HBrOynj0VOOnXJRIdrLlzDj5k243VIgSRke/DzX99lzXq+f0Hg3lcjG
	eZuveepkIFck+1VhXJVJBmyZ/B6cWIbIM83RCgXCIuAdJt+kUngqD5oNEaSC4FZhkLZ/RJWXEWX
	shLhivY/ZnmfrTr6vjQW13SRDuLtGuk1IDGY3nNTiiKfEyOo5kNMFkTKyvpFUx5so1wPl9JWAxS
	Ku4tNgb0S3yZJfTFVEzoMUjG7F37MAbuJFuZoAxRXbI6/4PTWvruTIVoCXvHuUbBtAGy8u1bWnE
	oQ5c7obJu7pJHhkACRhbVHJJOVFnijeA12xI+e/R08/MdIWblusnDL7lrLycudkItbJiLBkTEIL
	Axt8TqaT64YgBGfE0bpv1RyxD1s2XaVKIMha00BrWnHm5yD9iz/YEgiWVdA3jLcxbc4AaFzpCr4
	Qx7hFc0su3bZILkcDnCD6NG77trvW8zwKMFsJwqi5yg==
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr3160309eec.17.1797526370736;
        Thu, 17 Dec 2026 08:52:50 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:50 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 0/3] Add the YourLand CodeBook
Date: Thu, 17 Dec 2026 16:52:41 +0000
Message-ID: <20261217165244.2284702-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085252_428729_4B4B328E 
X-CRM114-Status: GOOD (  14.38  )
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

The YourLand CodeBook is a 14-inch RK3588 laptop made by Gedu
Information Technology (Shanghai) Ltd., whose brand YourLand is. This
series adds the company's vendor prefix, nanocode (after its website,
nanocode.cn), the board's binding and the board's devicetree. The
company agreed to the board going upstream; Zhang Yinkui of Gedu is on
Cc.

The board's Bluetooth node uses the BCM43752 compatible from a separate
binding patch, sent to the Bluetooth maintainers on its own:
https://lore.kernel.org/r/20261217165157.2284544-1-weihong.guan@gmail.com
The devicetree depends on it: until the binding is applied, dtbs_check
flags that compatible, so 3/3 should wait for it.

Tested on the machine: a 7.4-rc6 based kernel booted with this
devicetree, built from for-next (b26739a00150): the eDP panel and backlight, HDMI0 (a
monitor's EDID and ELD, page flips, audio), NVMe, eMMC, microSD, SPI
NOR, Wi-Fi and Bluetooth (on the fallback compatible), the keyboard,
touchpad and both USB-A ports (USB storage, each with its VBUS switch),
USB 3 on the left USB-C port, the USB camera, the GPU (panthor; Mesa
Panfrost GLES 3.1 and PanVK), the NPU (Rocket, Teflon), video decoding
(a conformance vector each for H.264 on Hantro and HEVC on rkvdec), CPU
DVFS, audio playback and recording (built-in microphone), the RTC, the
lid switch and the charge LEDs.

Besides the usual Rockchip options, the board needs
CONFIG_DRM_DISPLAY_CONNECTOR (HDMI0's 5 V supply),
CONFIG_SND_SOC_SIMPLE_AMPLIFIER and CONFIG_SND_SOC_ES8326; arm64
defconfig has the first two as modules, not the codec. brcmfmac looks
for the Wi-Fi NVRAM as brcmfmac43752-sdio.nanocode,codebook.txt.

Left for a later series: the SC8886 battery charger (waiting for its
binding), the CW2017 fuel gauge, the USB-C PD controller and suspend.

The devicetree was written with the help of an AI coding assistant
(Claude); I reviewed every line and ran the tests above on the hardware.

Changes in v2:
- vendor prefix nanocode for Gedu Information Technology (Shanghai)
  Ltd., instead of yourland (Conor); compatible nanocode,codebook, file
  rk3588-nanocode-codebook.dts
- the BCM43752 binding sent on its own (Heiko)
- devicetree: comments that only repeated the node dropped (Heiko); the
  two USB-A ports' VBUS switches added (v1 relied on the bootloader
  leaving them on); microSD at most 150 MHz (SDR104 at 200 MHz fails
  reads); GPU sram-supply, microSD supply no longer always-on, no
  cap-mmc-highspeed, nodes leds and charger (Sashiko); the commit
  message says why the left USB-C port is host-only and why the
  headset microphone isn't used yet
- Link to v1: https://lore.kernel.org/r/20261216135757.2179563-1-weihong.guan@gmail.com

Weihong Guan (3):
  dt-bindings: vendor-prefixes: Add Gedu Information Technology
  dt-bindings: arm: rockchip: Add YourLand CodeBook
  arm64: dts: rockchip: Add YourLand CodeBook

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 arch/arm64/boot/dts/rockchip/Makefile         |    1 +
 .../dts/rockchip/rk3588-nanocode-codebook.dts | 1418 +++++++++++++++++
 4 files changed, 1426 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dts


base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
