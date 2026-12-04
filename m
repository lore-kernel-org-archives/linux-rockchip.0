Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0779606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 10:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hOwiHwNO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=qa5gm/63
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ORI8vPi1G2N9st5dWjHXjd1ND54JFZEd+AKGlIfzmz0=; b=hOwiHwNOu9hpnbIhuMT0Qw8rAc
	E47IdjO1Uh8/HNLmwh5mz6jqL5D3cLXyZoGHOe6Ahn2CKaI32XGhzo/ZBsnc8Ruk/yRsf2um+cJsv
	ntUxCdyRJxqwsD1/U+lI/dNQ39Ybd3wtK4qvvipOEUe3duq/25FoYYOpvshLxD6v2zdj2jGvTLjgI
	jLAy05bBAxCTfyH+q9KWL0vW4xqOkzl6C5EowOv1vrQy+AO6fQMv5mJD3b1fmQuDXG3LUFbs55Mvj
	H2mZ/80iFdD8/FwpqaMIS7s5okvMwDu/e5ez/OaCxkx+Rbwov2/tAIAQUMdqbWZOgm3GGUvKacOY5
	Q4TWMNDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQJN-0000000HV74-1C4V;
	Fri, 04 Dec 2026 10:14:41 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQJ6-0000000HV1h-3eph;
	Fri, 04 Dec 2026 10:14:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=eKzf+r9zPwFfm/hNdAAfADxKBFoPZPEqlFdF7apl4PQ=; b=qa5gm/63mhXoByWMNEEq/jpEqN
	N0RpcpiQdqzYTVTCRjfzgMd/Fn8Wv9n7awAmIW+R296HqrIXhBlBHlkGYeAEXH1l5+2cvM+rG7RqO
	knCfMG5tdnC8zfpgyWfz4funa7OQzolJOrzfqh0smu9lan+mTXp613i5Kq65jJPFceV7eclChZ2fq
	nnnZzP+eFANUbRACTAPVYTw4w829s8xZrrTa9uI9o44bv/ybiWBXs3bFx0cmdNBRQpeZ0AkU/4KK1
	JEmHaYL+nQ56+cnpaU72RMyf1WG5jHE2+wq7zNW3DLGu4AAjK3hWjdKQnXgNDdiLgfxommjI6iglR
	9jkTBrYg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Lee Jones <lee@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Thomas Abraham <thomas.ab@samsung.com>,
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Jerome Brunet <jbrunet@baylibre.com>
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before registering
 notifier
Date: Fri, 04 Dec 2026 11:14:10 +0100
Message-ID: <010ICbrATgGeRZaQVEZmbA@sntech.de>
In-Reply-To: <179623822878.3767986.14190863098513127419.b4-reply@b4>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261130145138.GB90630@joneslee-mac.roam.internal>
 <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_021424_949697_5143099A 
X-CRM114-Status: GOOD (  13.82  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmVyb21lLAoKQW0gTWl0dHdvY2gsIDIuIERlemVtYmVyIDIwMjYsIDIwOjAzOjQ4IE1pdHRl
bGV1cm9ww6Rpc2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgSmVyb21lIEJydW5ldDoKPiBPbiAyMDI2
LTExLTMwIDE0OjUxOjM4KzAwOjAwLCBMZWUgSm9uZXMgd3JvdGU6Cj4gPiBPbiBTdW4sIDI5IE5v
diAyMDI2LCBIZWlrbyBTdHVlYm5lciB3cm90ZToKPiA+IAo+ID4gPiBBbSBGcmVpdGFnLCAyNy4g
Tm92ZW1iZXIgMjAyNiwgMjA6MjU6MjkgTWl0dGVsZXVyb3DDpGlzY2hlIE5vcm1hbHplaXQgc2No
cmllYiBMZWUgSm9uZXM6Cj4gPiA+IAo+ID4gPiBub3RoaW5nIGFnYWluc3QgdGhpcyBwYXRjaCwg
YnV0IGl0J3MgaW50ZXJlc3RpbmcgdGhhdCBzYXNoaWtvIGRpZCBub3QKPiA+ID4gbm90aWNlIHRo
YXQgcm9ja2NoaXBfY2xrX3JlZ2lzdGVyX2NwdWNsa19tdWx0aV9wbGwoKSBoYXMgYSBzaW1pbGFy
Cj4gPiA+IHBhdHRlcm4/Cj4gCj4gVGhvc2UgYW5kIHRoZSBvdGhlciBwcmUtZXhpc3RpbmcgaXNz
dWVzIGNhbiBhZGRyZXNzZWQgd2l0aCBmb2xsb3d1cHMuCj4gVGhlIHJvY2tjaGlwIGNoYW5nZXMg
YXJlIHRoZSBvbmx5IG9uZSB0aGF0IHdvdWxkIG5vcm1hbGx5IGdvIHRocm91Z2ggYSBzdWJ0cmVl
Lgo+IAo+IEhlaWtvIGRvIHlvdSBwcmVmZXIgdG8gaGFuZGxlIHRoZXNlIDIgY2hhbmdlcyB5b3Vy
c2VsZiA/IGl0IG1pZ2h0IGJlIGJlc3QgaWYgeW91Cj4gaGF2ZSBvdGhlciBjaGFuZ2VzIGZvciB1
cyBpbiB0aGlzIGN5Y2xlLiBPdGhlcndpc2UgSSBjYW4gcGljayB0aGlzIHVwIGRpcmVjdGx5LgoK
WWVhaCwgSSBhZ3JlZSB3aXRoIHRoYXQgKGZvbGxvdyB1cCBwYXRjaGVzKSBhbmQgZG8gcGxhbiB0
byBhcHBseSB0aGlzCnBhdGNoIG15c2VsZiwgYXMgdGhlcmUgYXJlIG1vcmUgY2xvY2sgY2hhbmdl
cyBwZW5kaW5nIHRvby4KCgpIZWlrbwoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2No
aXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
