Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86D9606A336
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 03:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tgc/FD1B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEvGjPol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cg/kEEhniUOw+xxLpyBLBGn1yd4mBW8lMycJg6GyXUY=; b=tgc/FD1BqEj+lYd8+ddOUylX2O
	+9nsuUIml/7UaAYD0J3hk8aQU5mwL3buMJmzdFe8yyWDBTvlJ9cEYPvsAoyj6SdmiMrcLMPWP4eGU
	GNCs+DeaCmbs6YIRGC1wVaQUW5jwyZ99ivjcQaIPX8YxXI9YiXN9Dvno2D9+PLP+Q8QaUS00ICJp5
	4vs4Y/i8YgRcVTNSzOLTYEcdvPyF9PSvZQHU7gspwQ9Av72uHSeYqeEjAbE5oEmA5wKk3s9JTJtxQ
	SuxhSLkBzLEtD/9rgQ/xIrugHtTmmtwsBiulndOiWrr25h2l9Ap28lqkkBskdTAvQrztzoOI4/Fu3
	A2GrpLTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpk-0000000GUeK-0HJL;
	Fri, 04 Dec 2026 03:19:40 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpH-0000000GUOH-2WrH
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:30 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ce1280d1c5eso13917a12.2
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 19:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354351; x=1796959151; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GdqQ/1stdbLe7LW/q2pTltSdWQOOet/MTXZ5U6MTyic=;
        b=sEvGjPoll7Nkbs85iTazqS3j8ZYCAZreKV/l49zmdJQgBkN/fBAZN8yGC52ea0/yi0
         dBHoiIDSeSuzSZycULesdSAzajXP6K5iwC7x/UjQxdyfyxx/QV4FN1NGEbJXkFcCdR+J
         MxhVOU6KACd1zxRIJa5XoKq5MAZc9MzyadnvSo7DoUNcEqmFMnsuxU4hu2F4UDDBiNDX
         Qyok3d9+x8yJzQ/16/l56FlZTfvO8001vPhydD0iBTRQ/yGtvSOtektsjveZj/n5XgVd
         0ZgwHLb0kpYmdsovdrBn/x/5fYkbh/gM1gW8r6qVOEW1W/NYBg2u480NScwmSisKeLJX
         IhBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354351; x=1796959151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GdqQ/1stdbLe7LW/q2pTltSdWQOOet/MTXZ5U6MTyic=;
        b=NLq30xKOIQzu7OCX/xYsJTQ2f0Eb/WL3HyN/cFUy6Xd4nhI4o8e/Rq4h3pWbZ6nRy+
         EstJkyHFHHt8gNUa+wP1kFXsSh6LOfqhn81822u1jEsXy3K4BRHrvJdsf4BkEHqBT5uf
         kILywjMnQWTjOFgzBQ5+h08x6Ow7Ypa9QigR/r7lQUpjcf1NS8XdLgiqRLHwk/CFr85c
         UIrKvF3sEet6QFiQtR+FKvozxtlRVCANSMP668C54Md0F/5JSVlkuPIoLel+psTmX/sQ
         9momwvFMrGSW6W3NHFMa8rS3p7KeAypWFB0C1mMyQvuNL0ut3un5ipi5H8yhOda3rLzO
         p5xw==
X-Forwarded-Encrypted: i=1; AL+hErE6N6dHTBez1+sH0/uekFHWZ2Eyrg8g8OefycVSmbrIzdnnBcMD3n3qcNlIDnRbTmXP8KoSyzMmYqZRTP7jcQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/NrjEWoJMRafOYrJEQz73wtbXirTsP0NRNL+zoPlmYQzjRzr+T
	wiH3RPqUVLBw4YahBOd5QSW9f+vfno5UhyjAcWQ60QHkB31DG4PR7Dk1
X-Gm-Gg: AZFdTZfGgoZji2iNOXfxNbGEHBSp3R/BRxAlR/U2Fcnp1JobUjnlusZX4BvvYwBhQp9
	RgMYorlxFB/uArklp65dGacr52+ALufx5mS/ZnETbdzPdwq8zzlmHx8cSGenyxvF20S2mk0UC3/
	R3cDazE7L+mI2/oU4Z6DHNGppkU4wep5VGHaGUmo5yLly9QrPe0Vgxu6XADgLWDvGZyeK0BQZ7r
	fJ7M9HPWft+s7Ge5e+XUa3hqzwWz3cp5v6heFpbpDjCftcfF7wbj55W24pH57Qy19YrCHi2BmCn
	z6GbIQY2sEfJ3SVqK/nwqWBwzGZrbgjQP7VFz6maX1IjvfF9UVBsugddl1YDZNpeVO3bt2h3lsx
	0+uX0AddLYnOPU7kdo9Nv7Ul2w35OWkaQsMM99yPVNyyp03uuikd5lg//9aIlVMTNz6heMgNaZf
	FkgcxWNnIxU0czF4vaqclIMxf4KNOJYtF6Xoy4HTI5jN3Kro60iT+rtFEwGWXxvMPI23DfeEVhH
	OiJ2e+7O5udG3xRUOfIZb4ZqurOrGMISMygQbNYzuSRfj7Z2JrSjYPtA0PIEa5qoLhfCDvUMs3r
	weFNhjbtxY4DC8LFS12kc7tbiGc5VFFc1kz9i7qUW23ay4hZecHOKTZsywtTXq5ICbpHPtjdRCT
	JG7Tp2QLYP1Kcfe1SLRlc
X-Received: by 2002:a17:903:2a8b:b0:2e9:5c29:9955 with SMTP id d9443c01a7336-2f1ba157394mr9708265ad.4.1796354350051;
        Thu, 03 Dec 2026 19:19:10 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:09 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:52 +0800
Subject: [PATCH v9 02/10] dt-bindings: phy: rockchip,rk3588-mipi-dcphy:
 Select TX or RX, add phy-type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-2-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=3039;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=7rrdQlfrdWzd6vh0XG1BVzWjWRFX5AHNt9d46Qfby9k=;
 b=qJMxhU7xjrnEl8ERXl8bmKHYrSDLB2KwDlv+Ad8yh36E2EIv55g3s8nvzjAGwm16IkscriVz8
 0js47H6JzbfDuIJN66n8dgWZreM0bX7kYveiTjXtd2la8DqNe+4igXI
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191928_173002_5F54EA47 
X-CRM114-Status: GOOD (  11.71  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Samsung MIPI D-/C-PHY block on RK3588 and RK3576 has a transmitter
for DSI and a receiver for CSI-2, and the DSI host and the CSI-2 host
can use the transmitter and the receiver at the same time. The single
cell of this binding selects the mode and refers to the transmitter, so
the receiver cannot be described.

Change the cell to select the transmitter or the receiver. The
transmitter and the receiver cannot operate in different modes [1], so
the optional phy-type property of the PHY node sets the mode for the
whole block, D-PHY by default:

	/* the MIPI DSI host, driving the transmitter */
	phys = <&mipidcphy0 PHY_DIRECTION_TX>;

	/* the MIPI CSI-2 host, driving the receiver */
	phys = <&mipidcphy0 PHY_DIRECTION_RX>;

For C-PHY the consumers stay the same and the PHY node gets:

	phy-type = <PHY_TYPE_CPHY>;

Existing DTs on a newer kernel: PHY_TYPE_DPHY and PHY_TYPE_CPHY remain
valid as deprecated values. They select the transmitter and imply
phy-type = <PHY_TYPE_DPHY> or <PHY_TYPE_CPHY> respectively, so nothing
changes for them.

New DTs on an older kernel: an ABI break. The older kernel ignores
phy-type and takes any cell value as the mode of the block. A DSI node
with PHY_DIRECTION_TX therefore gets no display, and a CSI-2 node with
PHY_DIRECTION_RX gets no camera.

[1] RK3588 TRM: section 22.1 (overview): "The TX and RX only support
    operate in the same PHY mode."

Suggested-by: Michael Riesch <michael.riesch@collabora.com>
Link: https://lore.kernel.org/r/94d47cab-10c6-4ec3-84a0-3bddc9d67f5f@collabora.com
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
---
 .../bindings/phy/rockchip,rk3588-mipi-dcphy.yaml       | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml b/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
index c8ff5ba22a86..1ea21ab203ba 100644
--- a/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
+++ b/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
@@ -22,11 +22,23 @@ properties:
   "#phy-cells":
     const: 1
     description: |
-      Argument is mode to operate in. Supported modes are:
-        - PHY_TYPE_DPHY
-        - PHY_TYPE_CPHY
+      Argument defines whether receiver or transmitter PHY is used.
+        - PHY_DIRECTION_TX
+        - PHY_DIRECTION_RX
+
+      PHY_TYPE_DPHY and PHY_TYPE_CPHY are deprecated. They select the
+      transmitter and imply phy-type = <PHY_TYPE_DPHY> or <PHY_TYPE_CPHY>
+      respectively. Use PHY_DIRECTION_TX and phy-type instead.
+
       See include/dt-bindings/phy/phy.h for constants.
 
+  phy-type:
+    description: D-PHY (default) or C-PHY mode
+    enum:
+      - 10 # PHY_TYPE_DPHY
+      - 11 # PHY_TYPE_CPHY
+    default: 10
+
   clocks:
     maxItems: 2
 

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
