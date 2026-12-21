Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E6E606A338
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qDIqRNxx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSNzOtZG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PGjK1TDxBV1HoxOmb3QMTCWKkYFR/BbQ0+D805wUbrk=; b=qDIqRNxxTHmCwgR5O0vQvfV7/o
	k/m3uK9YpMvGH8kGRjAnuknk+ujiB59iT6pav5wnyFZ/maarBkZAQGPBd+5SMOVenj3OV0g2zm8mS
	tMcJP+3Eu1zDBeJrR2seVlol820dPL7F57+0rJa/F33tzGjzMFBnmmeVgHg3WbrKxJ+4EsqNHAw5k
	XV/st5CDrVqgQqj+DGU/A2cb4XPDlRB5RooZk6XNXLHYjEaJdzL0rUOwjyXURdEvvoxx1e26t560v
	PiMGPduWyA2xEcFgBbmb0PkWe1/00FWiUiYSfcFM9edmqc3pF7Lh8Z3gTrFxURXVT5f1mQ3cX4+tI
	djObTJBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4N-00000008LIM-1Zj4;
	Mon, 21 Dec 2026 15:12:59 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4K-00000008LHZ-1uW3
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 15:12:58 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1810601a12.0
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 07:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865975; x=1798470775; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=;
        b=LSNzOtZG6bSwd6uZep+NjIPcuwVQWkHv8VS31X61S+WBsySsmo2fwZSxlnLVI4+pSm
         +uAW9salssJ+teAAXGaO+uypHvyl9upWGuKp/4Dt15I19ypDEB/VHwdpTobZZZBQVbF/
         97HMI9oopsrxJrNQDCjtW1cLC0Xh983iQW23zafDRAk/KCP/wG3lUow5vpVFDNndPZTU
         Pf5DdIEH2BCUFRmIHJ4X8zFiDUFo+aVmNi1S+RkMDz602dKLCd8gH/gedUq6y+G+q4Q/
         cJRPyvN8Baz5/qDV+N4vVWBZUGyPRtuxqSL7nemaAQQ/1oRZ7q/x5nF9jnopB7VRNCno
         ocGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865975; x=1798470775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=;
        b=VbAY+qHspp4nOha4rhWC/TeXDYSQ0MgHs+SXPUXjYns+gtqZZ0pIuzDB2Jo95prZPI
         tNwOoBx0usDb3qg6tgJudJcGUzTvrU2LeT32Fxf9qF3xYFQuXR3OmksMGFRjvaShDUV/
         s67BuNC+QnygkVNiBuZ8A2CJpsCCctCp7cgXlcS1R74X47gjHcBux8nvmVFIsTC4gCyK
         0eGmQ2xpIA2SJI37Ww/ktW1HNXj2grch5jjNmTSWUrK44vGhYwaALn9wyUh2MXXAnx6v
         8qT/cVhR1AqQE1TgrkpUbE9Uy3wR0P9h+HTuhXXBBGj2aNhiK0lB3zWKujVYrHvOXQmz
         kO1A==
X-Forwarded-Encrypted: i=1; AL+hErGZLmzuz9KObZ/WBw8mYD4YNuhRIH5lQ6WHJU7FNxYlsdB2kRwf0Do5oS6buQRAlC9r9evF6jOlUfBZ43KYJA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEgFhYSNPbechGAWX6S7RGaMI6d50TsM/LKyVLZRmDuKZ/JjVHp
	qTM7/ZLGr1eAFkui/5VqtX2KsPDhzVB65sAewKE7lVJtQBp5YeXJO3gw
X-Gm-Gg: AZFdTZecdBDHoxVCU1cZ1BRw5PTmSf43z5SVEE6pH0bF3u0mDJ63Z5BDjcTiBdM0MW7
	wPktnfHvwKCx7wc75i17s5NfN2Wy5CGuZELBgto0TYfZzytsNVjDac43Drvrg7U0P3A8AXGNnQR
	QAui7SqwjeFkQPUcnKUBDGrLL+4Y7Fb0WKDAwzcjjEDQ/DdaXVziZxHZEyGfX+pjKgfTqG6b47k
	9ReA8lF2oLDV6/frnT8TyC+aKYLTj7Nxje9xwWzkeaUTbuGepyYTpTe/nA5Z8XIX/HuwoT9U9Je
	nvChC5P8VPZKoIvpgBt+a7RJ0quRFztSde2oQkJf1JEHpTCt3fiVgO2AukTFaCBhNzu335j80Ne
	wlXNuVM/g2nUgYE5lNsjcWW09ronY8QM0UhVHVYIs5wjMME/8trp7nNDxfMlBqea7CWU+oyH0KX
	mq01Bzeyd4Fj3MFusHvZCXAMiCQoQZoj3/ZsU6GTJ7WBT8Sz8Z+Mi6ied+mK/c9MCdRGlvyzLUh
	5od5MTKjQREn6HnghBGQu8I8M0U0EaDpFg7xj3Utzn0HYIA2UDBeAeQBPIhtcZ/1M6IRww5fJSU
	sDJknpejJvSdystgAXKMo1TETRC5yKeYMUZgTiNMhyb7SrJxWntww50tAlZ3XV/UZzoWBdzOZBJ
	a+P0oQOPoTlPCuPHnFZf4N+IL9SC84qhtrIkeo3uA+Z7oV8nyz1Aep2t0HUZt9xfYEE5GsMbf9B
	ADLqo=
X-Received: by 2002:a17:90b:1648:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bb72b124famr3725469a91.62.1797865975295;
        Mon, 21 Dec 2026 07:12:55 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:12:54 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v6 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Mon, 21 Dec 2026 23:12:44 +0800
Message-ID: <20261221151247.245950-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_071256_498537_C2831127 
X-CRM114-Status: GOOD (  11.75  )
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

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Changes in v6:
- Use phy-mode = "rgmii-id" and drop the MAC tx_delay/rx_delay
  properties.
Link to v5: https://lore.kernel.org/linux-rockchip/20261212082629.81478-1-jerrysteve1101@gmail.com

Changes in v5:
- Drop the snps,aal and snps,pbl properties from gmac2io.
Link to v4: https://lore.kernel.org/linux-rockchip/20261209142015.722249-1-jerrysteve1101@gmail.com/

Changes in v4:
- Fix the Acked-by tag of the vendor-prefix patch.
Link to v3: https://lore.kernel.org/linux-rockchip/20261207124838.434594-1-jerrysteve1101@gmail.com/

Changes in v3:
- Use generic node names for the vdd_arm and vdd_logic regulators.
Link to v2: https://lore.kernel.org/linux-rockchip/20261206034545.183825-1-jerrysteve1101@gmail.com/

Changes in v2:
- Add the new DTB to the Rockchip Makefile.
- Add the ethernet0 alias and drop the redundant serial2 alias.
- Use generic node names for the fixed clock and fixed regulators.
- Add vin-supply for vccio_1v8 and vccio_3v3.
- Drop regulator-ramp-delay from vdd_arm and vdd_logic, their settling
  times are already described by regulator-settling-time-up-us.
- Add compatible = "ethernet-phy-id001c.c916" to the PHY node.
Link to v1: https://lore.kernel.org/linux-rockchip/20261205121507.52434-1-jerrysteve1101@gmail.com/

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 253 ++++++++++++++++++
 4 files changed, 261 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
