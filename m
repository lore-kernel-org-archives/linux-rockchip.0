Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A14606A335
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 03:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UrtTa2sF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/7yRuHd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fhQAPvNIGlhMhMaeVNgg6nn73SiCGn3hADTKMFQH+Ag=; b=UrtTa2sF0rOWug19qmsgOZIi0O
	OQlbZnaILSPY/m28pUJ0nbrGiyyDtuCNxuHmplzm7gKSRFjANrc+c58giuejgGcgMDhNojJwCpS4/
	dlHInFbqIQmy2D0gpd3kaO15yT8eMihwSpqGMGfTU3fjHiLm+dphRyMaINO9iRdt0usOHXx32cYMz
	f6HpjD/1/vxXGjGqsOw4H4uZx+jlFb3M9Vd7RpAJfX1zeH6qrAY+enN1F2sPiWLhuIG/undjTZOn5
	mO7ub0Yi8xrYI6zwuwnGBIWHTDhnAVb0/pT4WZCN7Nk3IsEPzse9E5XRr1w0Q0zaE5DF9ujRN4tPs
	dub4IKCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CJ-00000003CEm-089k;
	Sun, 06 Dec 2026 03:45:59 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CF-00000003CE3-1FRz
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 03:45:57 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1b5d60183f9so2755958c88.1
        for <linux-rockchip@lists.infradead.org>; Sat, 05 Dec 2026 19:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528754; x=1797133554; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=;
        b=m/7yRuHdtMihiC2p18QfA7A74o1BZYkGkxT+wtg0ABxpTsIhLGfxTX2qZikqHHa3B8
         NtEgvRXg/xy0E4HLlLjLovWiv3llZttx/1+RrEptgTJtmDwhrsnkq9thN6rdeJPTVTzG
         Q05UHqpdTFp5nI49Bq7wUREIWCO/DFdKLocOZLR2EfzFrVCVR8hD3DEvPdXttNR/n5NX
         fBazM8iBcJSiPXxD+htVOfhuGnVkDl5WQQ+zi/rMW5kKX/5zejm1+B69eXGIT1CUzjT4
         F6dTrpYdYbTBnZ+Mo9DNT/u5w98vnlYWj/bFbA602wGxB/4AwjleCLKOh/Ol98UDwiK7
         AhsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528754; x=1797133554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=;
        b=SoQEPDdCbP/fQa8ISrkWtlcWhBxrT9yRz/a9zpr6vm+yPUPuZXCC3GMnXa92J3glI0
         VCbBYVieKZW/cK2ml1PQGfuZqzFlYqfqqPBVfd7Oe+dyDLv+qhHlDkhiEj/gVfeESoGR
         4GUb+BYoeGS1iBlDsI/Avj4Wad0z5wjvwsSrvwtKwCYTlDJXiY2vAbYOSw70CF6baypx
         n3F81uVu2Ez+xoyPj8XInytVHfJdd3GrzgT407yvZguPgEebL54jvDAS3TOD9uKycqLf
         ltUhgDAtVWrFxql+brdkDxtu7IHbTLoBt766z7sEeP53D0J0fuTseZ6yPDTjKrDjQr7S
         FnpA==
X-Forwarded-Encrypted: i=1; AL+hErEB0cGQVgF74yoASqv4j+NT+LD6hcmFmMRWsup1Tn5SH+tODzwBHKJItSBHh/NRfD8gWh5YZaWnCEVL4ft+Uw==@lists.infradead.org
X-Gm-Message-State: APuU4Z87DgKpdCCJGRw97+H3sSFkFr1Wmq7iQ/BoJJiji6dMlJUrWFnR
	53/zSkgWdbKEmwZnC2AFSkQhaWa3r7dGpwKv7AEiA9d7b/oR9a86Y5uB
X-Gm-Gg: AZFdTZfufBC+NkXQa+1K32TS02wlctISEvNoKEGE80m8UwzVdXInUJqSrMcA9H/1yGe
	tNdT2ylBuFbFs326PYfQIGJYr9DRM349v4kVJNRbeaD9EmRo3/CfxJL2qpgpYdwHfl6X8A5d0Hs
	GsIG4pdBgTA7tfdHz1EFVIsGj5jahw8GnLKvxPg8aDzaeykeMI7saLH+X+BkDoNRXWPF29M7Ouh
	/1xpnsnjqQU5/BiVqbkwJ0hYaugop0m0ph68Y+lWBRLK51qGro4ysdxVgusHbtGt3H69XqqLv6t
	WjBHj0kmupUvBxVhW1gUYXyPSnfwHUTrq9D/CVhnBjazHl3itRHyzvmlG5NKL620N2hr8DNpBS8
	XYF/iT+SMX20qgpmFEq8VJUQC55nC4gl6mKZY0L4Spq4ricGusuihmGa/nK+eXjt5WpWyUBfCtk
	XVBZwfh/xj0/d7U5JIFIzQFxigZXTlODoKn7mPNyHr6uZh+dbMvPAw+e9TwKalE7FbmLlf6ngO5
	tsUhoLEaRsWz4e1/sNwHWT6LARaKatr1FwJQ3E57TegiurnxDDSw2hcSWYmdoQKCWAMO8SyHjKN
	jc6Xi/OHd8FqdovXlmBArdOVM3y+Ua1fhN1dPAg=
X-Received: by 2002:a05:701a:ccd5:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1b5d724773bmr5484924c88.29.1796528754132;
        Sat, 05 Dec 2026 19:45:54 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:45:53 -0800 (PST)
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
Subject: [PATCH v2 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sun,  6 Dec 2026 11:45:42 +0800
Message-ID: <20261206034545.183825-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_194555_376351_9E663219 
X-CRM114-Status: GOOD (  10.73  )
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
