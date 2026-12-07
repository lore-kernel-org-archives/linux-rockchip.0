Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2D5606A31C
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 21:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UhoTLg1b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=D81R4qmC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ev+acUUd5XX6V0RhKHzqPxhWviUat00E4iM1rzdBoi0=; b=UhoTLg1b+9QM5znhA2t9cSRUwF
	9oO2pKxrLvEMM7KNa9drEt1NOchV8rrYEBtGifIzKKTT+IZjGVHziak6o0EYlLdVIrMR0Y1TMRslY
	E6m430aDf/vx0CM5GoAQblmzgx9ePrzzPuvs8tooPFxe/VrtoIlSljKpFbEDdSqi3aSX9wt8orFMo
	+VraUgedFo1Gf4XvvXH3ldpn8QY6GzoZf+o5na7yR8oD31GXkHJDj/ph4SsJ9RdD3Zqv/297E+n17
	84NRq2aOqolRydbEr5b7k1TXCmvf31e7lJS9bTzX40pYgMipcH3OUdcPTYx5hL/LPB1Vv+ScdYTSU
	4vhjSGlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagZF-00000007WXD-1pRc;
	Mon, 07 Dec 2026 21:48:17 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagZ4-00000007WOG-3Va8;
	Mon, 07 Dec 2026 21:48:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=2xUmAwNjHfmkK5xiTpbqcS7CG9AshPa1RO12miNDs+8=; b=D81R4qmCiPbsnatWmLbvWD7v1z
	ogYjSftLXJ/P/+xQ3vI4yCfbv2IIwpRWsEpQ6SZMs5c8726+dMKb7bgoKPn0g5HNv4o12n/mMk5hY
	G65PIrbffNXB9tJ+nNDO1idOZ+VCtWIVd77+GXxICIHZFZKFI1/WasW9JJ8Em9m6xAuAcZf6u84I3
	OUOiNyO6hAqC6dNmyYacznRskWOSah4RdZkmE2mZAokh7Pxaa2LlKUeR2PY55/yDhMiTeTyqeUQv/
	glx6ETcastVS0Ru4GuIyeVBBKP62mq74V0WOMzokyJPLTGb6lhZ38O7GI6EEmCjreWyVaCDYKRebT
	12Ck/StA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 Christopher Hoover <ch@murgatroid.com>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Christopher Hoover <ch@murgatroid.com>
Subject: Re: [PATCH 1/4] dt-bindings: rockchip-thermal: Add RK3308 compatible
Date: Mon, 07 Dec 2026 22:48:00 +0100
Message-ID: <2F69UdpSRsKrUL-DAcDrYQ@sntech.de>
In-Reply-To: <20261130060147.4048953-2-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
 <20261130060147.4048953-2-ch@murgatroid.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134806_896449_3984A377 
X-CRM114-Status: UNSURE (   6.94  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gTW9udGFnLCAzMC4gTm92ZW1iZXIgMjAyNiwgMDc6MDE6NDQgTWl0dGVsZXVyb3DDpGlzY2hl
IE5vcm1hbHplaXQgc2NocmllYiBDaHJpc3RvcGhlciBIb292ZXI6Cj4gVGhlIFJLMzMwOCBoYXMg
YSBUU0FEQyB3aXRoIHR3byBjaGFubmVscywgY29tcGF0aWJsZSB3aXRoIHRoZSBSSzMzMjgKPiBU
U0FEQyBhcGFydCBmcm9tIHRoZSBjaGFubmVsIGNvdW50LiAgSXQgbmVlZHMgbm8gR1JGLgo+IAo+
IEFkZCB0aGUgcm9ja2NoaXAscmszMzA4LXRzYWRjIGNvbXBhdGlibGUuCj4gCj4gU2lnbmVkLW9m
Zi1ieTogQ2hyaXN0b3BoZXIgSG9vdmVyIDxjaEBtdXJnYXRyb2lkLmNvbT4KClJldmlld2VkLWJ5
OiBIZWlrbyBTdHVlYm5lciA8aGVpa29Ac250ZWNoLmRlPgoKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QK
TGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
