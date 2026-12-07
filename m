Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E06606A9A6
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 12:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oqoJ7sZp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMtk/SEa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4myxJP5esoL/8JIGjMRc2beT3qu2ON+iFZTPtG/9ZHs=; b=oqoJ7sZpcTvpXTOgT6XDDBJmLT
	ahrGG/ptKTkJmeEWfR/MVegxBpzVV5NFoB2DCWb2tnEiACb9SbimYUg76ga9oUjkQlWtw78M+zi5m
	dSC+MIekf17JI4YMhKWoelZ/Z8GvKHMe7CtuID2Z+ZWYql8zg8b90fAetcTZWjlmo+xu2znI62f0i
	bvRb6K4eY3mxBF6ljqEVj2R6Y7pWyIm+m9F/fY7C7aok4u3JNmkQyd3M2A8eAUEFDn0StP5eXv1cf
	WtHTxI0Naredns7Nxdh+XPKJOb6EjytGt+ECAvuSEFNc3M1v1qdNmL930pTO/rdwL0lqMQbLnfHwh
	BiqHa9Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9C-00000005fws-08q3;
	Mon, 07 Dec 2026 12:48:50 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY99-00000005fwC-17wH
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 12:48:48 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso2517256a91.1
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 04:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647726; x=1797252526; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=;
        b=FMtk/SEal54nQ6wkAXGsCmbe9Y+ugm0jp7+0ovf+QnXzXKrUqDAbkQdEbJw3iBHHXa
         wlN+kkkKSahDW1j4nbg5n6Qvo2+E5YtS65ZUzxLr/dG7F9MnfLKqp+KqbZ21foh0M7b0
         NEIwftOhjkWK0KDWJrYS4ukekSPnbEgaUfvj0GJ2sg1n13k/PbcwY4E3kLGXSBICU1fy
         UtKCKkLELjL+mHWXEnYFN+neMFntxZ/MFmh6TwRg5/Z4nfr38f2Bxc1zKuAGDarrsTS/
         DvDkgxSeAL7t59Bb8LuTBnVaRK9gnU/D4wvrawt4HaROX+CoW+FUTcVlNKog7t9dWMZ4
         hI1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647726; x=1797252526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=;
        b=Mkkn8Pajkw26S9MpruIOnotuwwNCTzwKozO0Nckgwz+JWeg8IPMMV+wog8CdCl4M/0
         uhfwMjoDCeALbwYic6NSa4yuxrTPofL2Beqs4o2nRbHlPePPyjCiVTRpRCu7iJdMww3m
         SloYI0nbCtnaP2wCnyZ0Pgd9MVCIOexIF9vS6Dr0S62dillpJTL2RDiHlL9lzNTLUOqq
         4KB6lUlUJiDlgVd5nw7PV9s0MYaCyR9rKiZeW6V8d3EB2fHXm+LG+caE1urpxNN8VuPR
         LX8Kv/7YbbJL+ezNfR1IVa9W/cRsYdniHc57b+WdzAu8o1/lbIJcyohiWUZGUFdk7ytE
         VUuQ==
X-Forwarded-Encrypted: i=1; AL+hErEyzw+UePrfl0D70700cZ247MVEth1RynF9qX2x63a1c3NYaO4zJ+TCJFTApRF3c4LIDFUlQM++4KvhbfYiyQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGvfg3BekarjocnWjxJrGlt2j70CXRwfGIvuE3NTNE3/kbhAsn3
	RliiAp1mYOzLjecWi0n89QcPM3wEqjkiieWGeXFPFDFI1H57/m+a807E
X-Gm-Gg: AZFdTZd+5YdgCADFahVXRrc76P6kvuLH5eDT8aHqApnzKQJbRhls72VeG81CNieiIS6
	+86QOIAE/3sNd84lVKni7mQSj8mxawkueegRYZ0Di5XHe65ZScNNnbd98HNYPoeoxFUBqffVW8e
	GqfF5NkG3dMxu6KJxFedRMZaIz/GN9TyiJMhskZv39qHIDVG65x7qUIx9w0J6rQigrCIHM1wKof
	QF8cD1X1Ida7/EOY+z5RT5j/G0KiSLi+69XRf/zdJNlDt58ch32luudEbmG6ynrmkoT+lyPqgqS
	cI2MnnFuDo5RJpCWiHErljaACmYZ6ADarrkrq5gfxuuqcaZKvijy0D22PQs48IYHUkhnjOMLGKV
	z3ftNJUu5gHcLrKyy6gwyR44oLfeQVNgNeQyEXvuDoGR/q/QE/LCiotC4N8HvmrPLZaQi87tOr/
	zjCLjEKrOBUEabMYwU6cAPu3N/ehnB9YGxflXsE8ukdb/oViFcpj9Zrl9knvSKTXmJRe1VZgHYi
	SnTePdIn1ZDhjJ/drb2JJl74VjxISCAAWnqkgjvhN23V8dAeZQwJ6J3T0DNfuAeyGGHTtcRD5GQ
	9eOxqu9uY7VlNP506rK9xLFshuHNCfZrauCzzzs=
X-Received: by 2002:a17:90b:5190:b0:3a8:3f1:25db with SMTP id 98e67ed59e1d1-3b5cba76899mr9740622a91.16.1796647725769;
        Mon, 07 Dec 2026 04:48:45 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:44 -0800 (PST)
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
Subject: [PATCH v3 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Mon,  7 Dec 2026 20:48:35 +0800
Message-ID: <20261207124838.434594-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_044847_309509_06BCF87A 
X-CRM114-Status: GOOD (  11.78  )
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
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 258 ++++++++++++++++++
 4 files changed, 266 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
