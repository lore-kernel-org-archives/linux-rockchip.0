Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF74E606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4N1UThjS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=aD/2oyIu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YqT/fQu7ZVecnAZEVsFZ7mQO/YvUfAov4iW9eCjAyYQ=; b=4N1UThjS+vrIVC0yE4DxsvxcPk
	6aeTN4w/i0dWStUin81olKtFABbm0JoYUP5Xkl+g3Vh/cb8jmqskYirbt5Tdy6vyQn/mlrEolXKcq
	/09hL6cw7eEhKe5aWMVzeVWP5Ka8sJmSF5PrH735j3goa8A3Pdyqphupsu4g00I6X5Wbr0a4WkcKs
	WJXHGH9llKXxfTQLQCruz6jDSHv6zK7pNmAbmakjfjL95UKy5GTJ7XwbRHjJDbzGarwwBOY5T97MT
	/B+TE3daXAQTpeULylQ2CBNzbMcKmJaR4NykT02mD/vgrRfhUf5F9/cVW8B4CFQrDLYBc7MaSvSow
	fH+7LRHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiX7-0000000FADU-0oBV;
	Thu, 24 Dec 2026 13:07:01 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiX4-0000000FACG-1mvg
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 13:06:59 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so1853729f8f.1
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 05:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117616; x=1798722416; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9DA/IWCO/qlshMsJuv55GQGkuOukPTXTzJcA+6uyTgY=;
        b=aD/2oyIuwqj/KQ+A4zZSmBSPGVk/OTj1ZwWVaUAum4mhzDek5bnp7uByc2yzI5jUTR
         GfOB+DNpNSA8vK6yMHVLvduBxPcSgBK3w4cqcuE3hKLwO3GjwuTdesBSWxGhNVq7Qgbo
         bdLgu0PSeZthpWYJK0E/qA5x7A5q32kE801RUcqpe8x53Uw6dUBghs+YSlE+flqsXI46
         sJnkRhdmL9SA0GVECNRFSv18xmu9+rxvof6NyQw7++l8p0WNLQCdAdUVVlaJYO4DEphl
         HlpvswhNKagjhTKL5CEeaYxNSZdM4cYm2jQvMmbggDdMN+SULrgPlbeLvtNTWQqx6n6s
         ATDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117616; x=1798722416;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9DA/IWCO/qlshMsJuv55GQGkuOukPTXTzJcA+6uyTgY=;
        b=IJcwRXVVMtUY5FXDR0NoCDHsnWd2sCicUbEosH/1Bk84xAyiO2JoosAlgbu52GvIr9
         zRuHhH/XCvrGOkeP9fODtxbKWR55n/mZPZvmbywbdeEkGlIQHZEYz8dBgvo51P6qK367
         C2BpOI2+2BQVLU03lpdJOpaAsjJlpnFQNrqkg9IlVFeGe7jm8//sDc/RNkYt0crHVEWb
         gJH6GRQAbBIgljBc9WwplsrXF6UaJxert4MahJttI5VpZO3Fo74vBcliK//g3mrPhuF4
         UOwjO1LNA1YuVbnhJ9ClYZphoY3M4sLJiJvPTYtwM7p+G/D44se2686CP9C08iTqXEGW
         Eh4g==
X-Forwarded-Encrypted: i=1; AL+hErHsJrYWT/Dv5F++6C9M9iAEYtPfE70KJfvgCqO7hpr7hNoI6YAz+Rq4FuQfaE14XdNvevPeJlowk5TjKvzO5g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEhiWqz35uA4UGhvR35wezgKQVWTxcvyGUYSIpHWBexNwarEwAC
	5bOJvvdA6uy6LEwRIYBuPAPMirGuKdVOwt9CjfsdiPgE4Nou7cvFue9Tg6J4ebDH/O4=
X-Gm-Gg: AZFdTZcAh6wbfDbxCpO+SaLTXqgtnSdW3CbLgS+9CKFrRvcS/XcZgO31T2HOi/wcAMc
	AsrlKQCUEbC2wNbAcj22Ic1/ws3iglrpTobGvo93/T2zy7aa0FiRKmUf2Y6jTWzzaoOAFsB/6k3
	EeS4/EoaU8ERXcwqATJcRWqa4W19eEcKbF/WchBn3ecScZYdhO2Re24RXL9Aw8O2gt85WdGCXfH
	Oo1LIgOiab95FDwVQenMYSYzC89Iyq+tB5e/ct/fh07bQ1gHCmApv1ASJ2I19qwXVeTtq21AslK
	vJtIE9sR3i4yb+Nm2Fyjl22ZeHpDNKgLch/Li/ZKpwgEr74YCTwzA9Ejl7VEnmtUN78KHIfhRZ9
	JPgSu0hojgKMk4M8ccMkS4TEKFfQp5K9qUOmrf+i93R7uzWGFzT8LXNU84b79YVJwK5eHI5Jl/O
	UazVE0vtAddjYrG9xbs5BY9NtcHlo5uShL2ubk05CLorf17ZwAZaJASx6IxVetemNEbeKtsd7Cg
	CGsO4DiAy2WrQUDBZsiwqDialcwSvmGfUvO1NuI2S3x+cMJ/V7LhcCd5CPjRdOYAtuYPlS6cxl6
	//o+XIpBHIcffywBFP0el1n5o89X1+tjRYdjKq4ip2/OVD3R4FfGbBUEebXIIGfF/mo=
X-Received: by 2002:a05:6000:4283:b0:4f1:5210:8d0a with SMTP id ffacd0b85a97d-4f152108ea2mr2161513f8f.2.1798117616304;
        Thu, 24 Dec 2026 05:06:56 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:06:56 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 0/6] phy: rockchip: samsung-hdptx: Describe and manage the
 PHY supplies
Date: Thu, 24 Dec 2026 17:06:45 +0400
Message-Id: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTNJO9gavQphAWWUUcCmY40J4
 e5WXb7F/xsoJ2GFc7VB4peoPNYCW1cQpn69MspYDGTIW6IDpnvjjh6ncRHUHONcamzMifzALvT
 WQElj4ou8f9u2+1vzcOPw/L5g3z9rRNTCeAAAAA==
X-Change-ID: 20261224-rk3576-hdmi-supplies-30926be5ca10
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2915; i=alchark@flipper.net;
 h=from:subject:message-id; bh=G8iBAw8wb4LFGWgBymDzVhW5ZOAcn+oYV64XduN+hww=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSryWTC/4YW6UGLo7+oyJ7f2oLVl2ay79FpOcFdL+7
 Kv5HcuGjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY6l5GR4dlTHQmFyRsbH0/6a//Mc55v4A+mNRvuegm98n3z0y8yQI+Rocvtxbz
 Tix2/xSxcd8vypV7Twpe1G6P1uL13TtydNaf4CgsA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050658_494641_E716122F 
X-CRM114-Status: GOOD (  13.84  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HDMI/eDP TX PHY on RK3588 and RK3576 is powered from a 0.75V and a
1.8V rail, which neither the binding nor the driver know about. The rails
have only stayed on because most boards mark them as always-on, or, on the
remaining ones, because the RK806 regulator driver always reports its LDOs
as disabled, so they escape the cleanup of unused regulators.

Three boards depend on the latter: RK3576 EVB1, RK3576 EVB2 and Khadas
Edge 2L. Their 0.75V rail is not marked as always-on and has no consumer.
Once the regulator driver reads the LDO state correctly, the cleanup
switches the rail off under an active HDMI link. On RK3576 EVB1 the
display then loses its signal for good, and the system locks up once the
display gets switched off.

Describe the supplies, make the PHY driver request them, keep them enabled
for as long as the HDMI controller is bound, as its registers and DDC
depend on them too, and add them to the three affected boards.

All other RK3576 and RK3588 boards with an RK806 PMIC mark these rails as
always-on, so they are not affected.

The patches do not depend on each other at build time, and nothing changes
for boards without the new properties. The RK806 regulator fix will be
sent separately once these changes have landed.

Tested on RK3576 EVB1 on top of next-20261221 with the regulator fix
applied: the 0.75V rail stays on through the cleanup of unused regulators
and while the display is off, the EDID remains readable with the PHY
suspended, and the picture returns after hotplug and after switching the
display off and on. Unbinding and rebinding the display and PHY drivers
works too. With the supplies removed from the device tree, the same kernel
fails as described above. The RK3576 EVB2 and Khadas Edge 2L changes are
only build-tested.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Alexey Charkov (6):
      dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add supplies
      phy: rockchip: samsung-hdptx: Manage the PHY supplies
      drm/rockchip: dw_hdmi_qp: Keep the PHY initialized while bound
      arm64: dts: rockchip: Add HDMI PHY supplies to RK3576 EVB1
      arm64: dts: rockchip: Add HDMI PHY supplies to RK3576 EVB2
      arm64: dts: rockchip: Add HDMI PHY supplies to Khadas Edge 2L

 .../bindings/phy/rockchip,rk3588-hdptx-phy.yaml    | 13 ++++++
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts   |  2 +
 arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts   |  2 +
 .../boot/dts/rockchip/rk3576-khadas-edge-2l.dts    |  2 +
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c     | 21 ++++++++++
 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c  | 47 +++++++++++++++++++++-
 6 files changed, 86 insertions(+), 1 deletion(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-rk3576-hdmi-supplies-30926be5ca10

Best regards,
--  
Alexey Charkov <alchark@flipper.net>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
