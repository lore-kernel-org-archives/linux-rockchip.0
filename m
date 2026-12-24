Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E18606A682
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 08:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pk44Qi2U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaypxDx0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i5RGDmlllQx+aCdlP0tBpnpOfX5+iInRBXxPiYIXYHM=; b=pk44Qi2UTcJMD3ZXFTntzset/h
	3JDK6q9vVacsLAMjOFdxjOxg7y44b5wbXZ0r9ezbeq0nEjvSmMX0UxLIGIQnhc8/OsysEhiOaxZgc
	1Ir0jubFrOLAzIicte8Nl9Bv/d3NG1V0UdQIZRP9t6lCRRNcQsebylubXl8+qPX5z9susbV3URN2f
	m8oX5NaEXd0uM7LDRB7kXbmzsMz75V/RrBR2BnQbs0Z3iOZmvl5KYCiXckIhmicod1RWxbF4aea/4
	lWU7e5coaTipi8LSBEuxl5NKV7Jo++taad54cpwVQLpxyUC8KZDkM/CibvbGDRW8tmeKC3p31j1Md
	wn+6r5mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeCN-0000000EgLm-0Wft;
	Thu, 24 Dec 2026 08:29:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeCL-0000000EgL4-0xdr;
	Thu, 24 Dec 2026 08:29:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 637FD61937;
	Thu, 24 Dec 2026 08:29:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3B31F000D9;
	Thu, 24 Dec 2026 08:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100956;
	bh=SvmFomuUNs5cZE1yvlWskDvVkmxKIDPFqbsTgEL4PHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BaypxDx0I0nhjTijnItH5bFcSygLz7YElp49sbV+kZLPyBLhTYDSJbguJO+9PX5DU
	 KICbHpF8483tP8zRcgtM/g0cEfNWwZUeDlPG/1PDbp9OTRw7mJ29JMzCGRmD2XBs4a
	 ePUVY1w6P82AbRgL3V+qnDUgaK7x71YRGE8x6NcF3EK/qH0+K/ubktyoKN9W06aunx
	 nxCza7jEcg48Vu5YI6XvAUdErRA1VgbZEZwBxWEIiVueCgF+OvtJJ2RzknNvmE/Prl
	 Y0hZULNerJoNndkHK5rN5PCyhyXGwm1RuHKFH8lftsQJo4Zsb9Ysi+f4Xs9lsW2eBP
	 mID77cRLDQv3Q==
Date: Thu, 24 Dec 2026 13:59:05 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
Message-ID: <ayzXPgvd-Vvy4P5V@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
 <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
 <ayzJz1ROTuDeNhDG@debian>
 <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMjQsIDIwMjYgYXQgMDQ6MDI6MjNQTSArMDgwMCwg5qWK5pm65oiQIHdyb3Rl
Ogo+IEhpIE1hbmksCj4gCj4gT24gVGh1LCBEZWMgMjQsIDIwMjYgYXQgMDE6MDA6NDRQTSArMDUz
MCwgTWFuaXZhbm5hbiBTYWRoYXNpdmFtIHdyb3RlOgo+ID4gJ2xlZ2FjeScgZG9lc24ndCBnaXZl
IGNvbnRleHQgYWJvdXQgJ2xlZ2FjeSBEVCcuIFNvIHVzZSAnbGVnYWN5X2R0X3BoeV90eXBlJwo+
ID4gbWF5YmU/Cj4gCj4gQnV0IHRoZSBmbGFnIGlzIG9ubHkgc2V0IHdoZW4gdGhlIGxlZ2FjeSBj
ZWxsIGRvZXMgbm90IG1hdGNoIHBoeS10eXBlLgoKQWgsIEkgcmVhZCBpdCBvdGhlcndpc2UuCgo+
IFRoZSBleGlzdGluZyBEVHMgd2l0aCB0aGUgbGVnYWN5IGNlbGwgUEhZX1RZUEVfRFBIWSBkbyBu
b3Qgc2V0IGl0LCBzbwo+ICJtaXNtYXRjaCIgc2VlbXMgd29ydGgga2VlcGluZz8KPiAKCkJ1dCAn
bWlzbWF0Y2gnIGRvZXNuJ3QgY29udmV5IHdoeSB0aGUgbWlzbWF0Y2ggaGFzIG9jY3VyZWQuIEhv
dyBhYm91dAonbGVnYWN5X3BoeXNfbWlzbWF0Y2gnIG9yICdsZWdhY3lfZHRfcGh5c19taXNtYXRj
aCc/IEhlcmUsICdwaHlzJyByZXByZXNlbnRzIHRoZQpEVCAncGh5cycgcHJvcGVydHkuCgotIE1h
bmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqngr40g4K6a4K6k4K6+4K6a4K6/4K614K6u
4K+NCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tj
aGlwCg==
