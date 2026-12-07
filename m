Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132AA606A336
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 16:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=loHtRVUl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=x09LD4Nu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hvxnffF3bEig+TJB5fkyHz/AGoko7vIvL3Cm5wRdsWY=; b=loHtRVUleh7tIkXqboONuHpVSP
	Ae9uSDxs0yZweLRa7logUMTcpGXTNHnNAWhKMDK4n9Gdoq3sLhJ5RWkKv8tpJeqS4rz7FqNvncmZN
	txYQc2wIfZ1ZSr8+HrWrEy7gatMN6bLwOOLEYKZieNaiIgi95Av+T1de/GNcJF7mS61GeneEBcNGQ
	2s1q6i21/cG767I6oX38FB6xrxCf9WYhnLA3DUp81zrrwhv8/+t5sXB+PgRUa/U4Alm1EyRWpMLnV
	Uh52BOfaWiiFETZ1fHKfcf61F/ceM6DRyu7j7vC5wVQwqJqTNr9K/p1lssLxr+gUp+lfb0NiLfn72
	kN3iDNyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab9g-00000006L8E-13BR;
	Mon, 07 Dec 2026 16:01:32 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab9d-00000006L5s-06ls;
	Mon, 07 Dec 2026 16:01:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=FbEmLegihIUPTfWZG5rbFYvSRISqJKkOf2kACu0ADcY=; b=x09LD4NuONP4afLKA69tJm5lSe
	fD8AHeTnw2IaPAUkzEETlj6jooTj4LO1J1PgwvVewwxfcgdTIdoxJ3ViqjULnt4EFyzDJkbG1tlUK
	tF9h2W/RSuGMmnvdod+PbPs5cNMC6svumtq9r8hyPyQyNDfOJpMIItVhOrKBqNem2NJkFVu6R/3eV
	3BrY73lQZoKS6FmuKDb8VZkQcrx03aP8/dOcnrTTotSv3Bo4jHcjprvpK+bU84/khkzMUDsddQZ3y
	dvT1aPhOTXo1rEU2wh/yPSHoxezELvZR7TL6MIXCzHrLq4I5v/MvIQ4W3quRU5zS0zRO7/USS3U2+
	BqLU4QbA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Ricardo Pardini <ricardo@pardini.net>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
Date: Mon, 07 Dec 2026 17:01:11 +0100
Message-ID: <8IeTV-QQQyyjx-y6fVOHOA@sntech.de>
In-Reply-To: <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_080129_353142_35D5896E 
X-CRM114-Status: GOOD (  20.09  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUmljYXJkbywKCkFtIE1vbnRhZywgNy4gRGV6ZW1iZXIgMjAyNiwgMTY6NDI6MTkgTWl0dGVs
ZXVyb3DDpGlzY2hlIE5vcm1hbHplaXQgc2NocmllYiBSaWNhcmRvIFBhcmRpbmk6Cj4gSGkgU2hh
d24sIHRoYW5rcyBmb3IgdGhlIHJldmlldy4KPiAKPiBPbiAwNy8xMi8yMDI2IDEwOjQxLCBTaGF3
biBMaW4gd3JvdGU6Cj4gPiDlnKggMjAyNi8xMi8wNyDmmJ/mnJ/kuIAgMTozOCwgUmljYXJkbyBQ
YXJkaW5pIHZpYSBCNCBSZWxheSDlhpnpgZM6Cj4gPj4gRnJvbTogUmljYXJkbyBQYXJkaW5pIDxy
aWNhcmRvQHBhcmRpbmkubmV0Pgo+ID4gLi4uCj4gPj4gKwo+ID4+ICsmc2RoY2kgewo+ID4+ICsg
ICAgYnVzLXdpZHRoID0gPDg+Owo+ID4+ICsgICAgbm8tc2Q7Cj4gPj4gKyAgICBuby1zZGlvOwo+
ID4+ICsgICAgbm9uLXJlbW92YWJsZTsKPiA+PiArICAgIG1tYy1oczIwMC0xXzh2Owo+ID4gCj4g
PiBUaGlzIGlzIHJlZHVuZGFudCwgYXMgdGhlIHNkaGNpIGRyaXZlciBhbHJlYWR5IHJlYWRzIHRo
ZSBzdXBwb3J0ZWQgYnVzCj4gPiBzcGVlZHMgZnJvbSB0aGUgY2FwYWJpbGl0eSByZWdpc3Rlciwg
ZXhjZXB0IGZvciBIUzQwMC4KPiAKPiBJbmRlZWQ7IHRoaXMgd2FzIG1lYW50IGFzIGEgIkhTNDAw
IGRvZXNuJ3Qgd29yayIgbWFya2VyIGZyb20gYSB3aGlsZSBhZ28uIAo+IEkgZm9yZ290IGFib3V0
IGl0IHVudGlsIHlvdXIgcmV2aWV3Lgo+IFRoZSB2ZW5kb3Iga2VybmVsICg2LjEtcmtyNy4yKSB3
b3JrcyB3aXRoIEhTNDAwLgo+IAo+IFNvIEkgaW52ZXN0aWdhdGVkIGEgYml0OyBpbiB0aGUgdmVu
ZG9yIGtlcm5lbCwgWWlmZW5nIFpoYW8gKGluIGVkMDhkMDFlYzZhOTQpIAo+IGNoYW5nZWQgdGhl
IFJLMzU4OCBIUzQwMCBUWCBETEwgdGFwIGZyb20gMHhBIHRvIDB4OS4gCj4gVGhhdCB3YXMgb25s
eSBhIGZldyBtb250aHMgYmVmb3JlIHRoZSBtYWlubGluZSBwb3J0LCB3aGljaCBoYXMgMHhBIHRv
IHRoaXMgZGF5Lgo+IAo+IEkndmUganVzdCB0ZXN0ZWQsIGFuZCBvbiBCbGFkZSAzLCBIUzQwMCB3
b3JrcyBmaW5lIHdpdGggMHg5IGluIG1haW5saW5lLgo+IFVuZm9ydHVuYXRlbHksIHRoZSBkcml2
ZXIgaWdub3JlcyByb2NrY2hpcCx0eGNsay10YXBudW0gRFQgcHJvcGVydHkgZm9yIEhTNDAwLgo+
IAo+IERvIHlvdSB0aGluayBJIHNob3VsZCBzdWJtaXQgYSBzZXBhcmF0ZSBtbWMgc2VyaWVzIGZv
ciB0aG9zZSAoMHg5IGJ5IGRlZmF1bHQsCj4gYWxsb3cgZm9yIERUIG92ZXJyaWRlKT8gSSBzdXNw
ZWN0IGl0IG1pZ2h0IGhlbHAgd2l0aCBvdGhlciBib2FyZHMgdG9vLCBlZywKPiBBcm1iaWFuIGhh
cyBkb3duZ3JhZGUtdG8tSFMyMDAgcGF0Y2hlcyBmb3IgUm9jayA1QiBhbmQgSVRYLCBhbmQgSSB0
aGluawo+IFNlYmFzdGlhbi9Db2xsYWJvcmEgaGFzIHRoZSBzYW1lIChhZGRlZCBoaW0gdG8gQ2M6
IGhlcmUpLgoKVGhlIGRpZmZpY3VsdCBwYXJ0IGlzLCB0byBub3QgYmxlZWQgY29udHJvbGxlciBp
bnRlcm5hbHMgaW50byB0aGUgRFQuClNpbWlsYXIgdG8gdGhlIGdtYWMncyB0eF9kZWxheStyeF9k
ZWxheSB2YWx1ZXMsIHRoZSAidGFwIiB2YWx1ZSBzZWVtcyB0bwpkZW5vdGUgImRlbGF5IGVsZW1l
bnQgbnVtYmVyInMgb2Ygc29tZSB1bnNwZWNpZmllZCB1bml0LgooYW5kIHRoZSBnbWFjIGRlbGF5
cyBnZXQgZmxhayBmb3IgdGhhdCBleGFjdCByZWFzb24pCgpTbyBmb3IgdGhlIERUIHlvdSdkIG5l
ZWQgYSB2YWx1ZSB3aXRoIHNvbWUgc29ydCBvZiB1bml0IHRoYXQgeW91IHRoZW4KY291bGQgY29u
dmVydCBpbnRvIHRoYXQgcmVnaXN0ZXIgdmFsdWUuIEp1c3QgaGF2aW5nICJyYW5kb20iIHNldHRp
bmdzCm9mICIweGEiIG9yICIweDkiIGluIHRoZSBEVCB3b24ndCBmbHkuCgoKSGVpa28KCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2No
aXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
