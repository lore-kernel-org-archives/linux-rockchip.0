Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E83606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 13:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XUhSCSP5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=c1j5k3Ky
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RCw79iD5etmH+ATWjJltmPiLPemL4N9sT8Zwcs7WBNE=; b=XUhSCSP5grud+trDwPLpEPidJE
	xn7pytRuVZvb2M4RjD00HhNkIG/595qhHgxnRURI9ctobvk9BBceCegpqiPTREbBRQiN0jysfwsLy
	b6EWn5Gs4AKQ1+zvzL+t81gvPGLH1weWds22tTB355LKXHKkNxm0J2efjx7jNon1p/LRL99vTgdNf
	i3pnlVTWa77EQdX+UmF+DENpE5jxmhwtSWtkTmmXk3n9rHsEM51oQCOryCXTqDjgbPHeXsWd+o04K
	Kas4f8dBvzhlgx7eK0Y6m0vYyLi+i8SrurgmLIvN4y0h//ODTqKQHsaswhw2bmRHApqoBSP7viAva
	tzVyIS9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTf5-00000000TKc-3f3i;
	Fri, 04 Dec 2026 13:49:19 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTeg-00000000TFm-2Kq8;
	Fri, 04 Dec 2026 13:49:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=BLxqPpjHxIRWwkWsCq/A8l445f28XTo8DyPzcE297Wo=; b=c1j5k3KyKf9QUCv0C1PdNaXoSY
	z780GO8JacQDrPld7Ern1SrFpKscNcSEP7L54Lj63ST3Exl/Onz3ABbSueFICYvutl360QG8QA7eh
	94mJ780J6j/KWwUnNbPYAl1SsSU2/n0LFnA67gHKwqJOJYTpv8Eb/+ZJeY908dlhIBWf4LgOILIuK
	CBVvt+l5i6WBch2lubibbS7M3jRi9buRcKy3Zk//427mwQqRonsgUNdanRmaCXvR5Dcdd0iadmukx
	4k9qM9rz8Bstw8e2cQR6tbFbXo9TGZMvFH4FhvBUdnXOkTdy/v+1Agr0Ro+Rsw38BLQnRIIGAh63R
	UhmV5paA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Alexey Charkov <alchark@flipper.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, John Clark <inindev@gmail.com>,
 Detlev Casanova <detlev.casanova@collabora.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 0/7] arm64: dts: rockchip: Updates to RGMII PHYs on Sige5 and
 NanoPi M5
Date: Fri, 04 Dec 2026 14:48:46 +0100
Message-ID: <AXdsrwhBTt6858K1mivVWA@sntech.de>
In-Reply-To: <CAKTNdwG470DfHBHOxsDs=dtoYT6_DHCEnYLuq9s1PmHn5mOKiw@mail.gmail.com>
References: <20261120-rk3576-phys-v1-0-6382cd14e3dc@flipper.net>
 <Cu3H0uEZRa63R-pg_rJRCw@sntech.de>
 <CAKTNdwG470DfHBHOxsDs=dtoYT6_DHCEnYLuq9s1PmHn5mOKiw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_054855_830000_1C8C9974 
X-CRM114-Status: GOOD (  21.07  )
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

SGV5IEFsZXhleSwKCkFtIERvbm5lcnN0YWcsIDMuIERlemVtYmVyIDIwMjYsIDE1OjU0OjE3IE1p
dHRlbGV1cm9ww6Rpc2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQWxleGV5IENoYXJrb3Y6Cj4gT24g
VGh1LCBOb3YgMjYsIDIwMjYgYXQgMjowOOKAr0FNIEhlaWtvIFN0w7xibmVyIDxoZWlrb0BzbnRl
Y2guZGU+IHdyb3RlOgo+ID4gQW0gTWl0dHdvY2gsIDI1LiBOb3ZlbWJlciAyMDI2LCAyMjo1ODow
OSBNaXR0ZWxldXJvcMOkaXNjaGUgTm9ybWFsemVpdCBzY2hyaWViIEFsZXhleSBDaGFya292Ogo+
ID4gPiBPbiBUaHUsIE5vdiAyNiwgMjAyNiBhdCAxMjoyMeKAr0FNIEhlaWtvIFN0dWVibmVyIDxo
ZWlrb0BzbnRlY2guZGU+IHdyb3RlOgo+ID4gPiA+Cj4gPiA+ID4KPiA+ID4gPiBPbiBGcmksIDIw
IE5vdiAyMDI2IDE0OjQ4OjA4ICswNDAwLCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToKPiA+ID4gPiA+
IEJvdGggQXJtU29NIFNpZ2U1IGFuZCBOYW5vUGkgTTUgYm9hcmRzIHVzZSB0aGUgc2FtZSBSZWFs
dGVrIFJHTUlJIFBIWXMKPiA+ID4gPiA+IHdoaWNoIGN1cnJlbnRseSBzaGFyZSBhbiBpc3N1ZSBw
cmV2ZW50aW5nIHRoZW0gZnJvbSBlbnVtZXJhdGlvbiB1bmxlc3MgYW4KPiA+ID4gPiA+IGVhcmxp
ZXIgYm9vdCBzdGFnZSBsZWZ0IHRoZW0gb3V0IG9mIHJlc2V0OiBhdCBwb3dlci1vbiwgdGhlaXIg
cmVzZXQgbGluZXMKPiA+ID4gPiA+IGFyZSBhc3NlcnRlZCwgc28gdGhleSBjYW5ub3QgYW5zd2Vy
IGFuIE1ESU8gcHJvYmUuIFVudGlsIHRoZXkgYW5zd2VyLCB0aGUKPiA+ID4gPiA+IE9TIGNhbm5v
dCBsb29rIHVwIHRoZSBJRCB0byBtYXRjaCBhIGRyaXZlci4gQW5kIHVudGlsIHRoZSBPUyBoYXMg
YSBkcml2ZXIsCj4gPiA+ID4gPiBub3RoaW5nIHJlbGVhc2VzIHRoZWlyIHJlc2V0IGxpbmUuCj4g
PiA+ID4gPgo+ID4gPiA+ID4gWy4uLl0KPiA+ID4gPgo+ID4gPiA+IEFwcGxpZWQsIHRoYW5rcyEK
PiA+ID4gPgo+ID4gPiA+IFsxLzddIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBEZXNjcmliZSBOYW5v
UGkgTTUgRXRoZXJuZXQgUEhZcyBieSB0aGVpciBJRAo+ID4gPiA+ICAgICAgIGNvbW1pdDogNjkz
ZTBjNGYwMDM4OWEwOTdkNzEwNTc3ZWQ1YzI0YzRhYzNmNzVhNwo+ID4gPiA+IFsyLzddIGFybTY0
OiBkdHM6IHJvY2tjaGlwOiBEZXNjcmliZSBTaWdlNSBFdGhlcm5ldCBQSFlzIGJ5IHRoZWlyIElE
Cj4gPiA+ID4gICAgICAgY29tbWl0OiA1ZDgzOWFkOTU1M2Y5MGM3MjcxNTdjNDU0NzFhOTExZjY0
Y2QwNjdhCj4gPiA+ID4gWzMvN10gYXJtNjQ6IGR0czogcm9ja2NoaXA6IERyb3AgTmFub1BpIE01
IFBIWSByZWZlcmVuY2UgY2xvY2tzCj4gPiA+ID4gICAgICAgY29tbWl0OiA5YzgzYjUzZTZjODU4
YTlhOGYwMGNhODJlY2QxZjQ2ZDJkNzIzYjcwCj4gPiA+ID4gWzQvN10gYXJtNjQ6IGR0czogcm9j
a2NoaXA6IEVuYWJsZSBBTERQUyBvbiBOYW5vUGkgTTUgRXRoZXJuZXQgUEhZcwo+ID4gPiA+ICAg
ICAgIGNvbW1pdDogNjIwYWQ1YjA5YmVjNWFiZDgzZDM1YmYyM2MxYWYxZmI2OGVlZDgwYgo+ID4g
PiA+IFs1LzddIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBFbmFibGUgQUxEUFMgb24gU2lnZTUgRXRo
ZXJuZXQgUEhZcwo+ID4gPiA+ICAgICAgIGNvbW1pdDogZTQ4ZjFkMzA0ZjdiNjliNDdjNmY5OGI3
MDFhYTZmOGM4NGZmYmI5YQo+ID4gPiA+IFs2LzddIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBTaG9y
dGVuIE5hbm9QaSBNNSBFdGhlcm5ldCBQSFkgcmVzZXQgdG8gZGF0YXNoZWV0IHRpbWluZwo+ID4g
PiA+ICAgICAgIGNvbW1pdDogNWVmYWI5ZTdjMjg0NDhmNjAzNWU3MjE2MjU1ZjdiNzZiMjhmZjk3
Ygo+ID4gPiA+IFs3LzddIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBTaG9ydGVuIFNpZ2U1IEV0aGVy
bmV0IFBIWSByZXNldCB0byBkYXRhc2hlZXQgdGltaW5nCj4gPiA+ID4gICAgICAgY29tbWl0OiBh
MmEzOTBlN2ZhOWU3M2ZmMDdkMmE5ZmMwMDIxMTRlMjk5NDgzMjAyCj4gPiA+Cj4gPiA+IFdvdWxk
IHlvdSBtaW5kIGRyb3BwaW5nIHRoZSBsYXN0IHR3byBwYXRjaGVzIGhlcmU/IFNhc2hpa28gcG9p
bnRlZCBvdXQKPiA+ID4gdGhhdCBhIGxhdGVyIHJldmlzaW9uIG9mIHRoZSBkYXRhc2hlZXQgcHJl
c2NyaWJlcyBsb25nZXIgcmVzZXQgdGltaW5ncwo+ID4gPiB2cy4gdGhvc2UgaW4gdGhlIHJldmlz
aW9uIEkgaGFkLCBhbmQgd2l0aCB0aG9zZSBpbiBtaW5kIGl0J3Mgbm90IHdvcnRoCj4gPiA+IHRo
ZSBjaHVybi4KPiA+ID4KPiA+ID4gVGhlIHJlc3Qgc2hvdWxkIGJlIGZpbmUuCj4gPgo+ID4gSSd2
ZSBub3cgZHJvcHBlZAo+ID4gYTJhMzkwZTdmYTllIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBTaG9y
dGVuIFNpZ2U1IEV0aGVybmV0IFBIWSByZXNldCB0byBkYXRhc2hlZXQgdGltaW5nCj4gPiA1ZWZh
YjllN2MyODQgYXJtNjQ6IGR0czogcm9ja2NoaXA6IFNob3J0ZW4gTmFub1BpIE01IEV0aGVybmV0
IFBIWSByZXNldCB0byBkYXRhc2hlZXQgdGltaW5nCj4gPgo+ID4gZm9yY2UtcHVzaGVkIHRoZSBi
cmFuY2ggYW5kIHJlLWNyZWF0ZWQgbXkgZm9yLW5leHQgYnJhbmNoLCBzbyB0aGV5Cj4gPiBzaG91
bGQgYmUgZ29uZSBub3cgOi0pCj4gCj4gU29ycnkgZm9yIHRoZSBiYWNrIGFuZCBmb3J0aCBoZXJl
LiBJJ3ZlIGp1c3QgcnVuIGludG8gYSBTaWdlNSBib2FyZAo+IHdoaWNoIGNhcnJpZXMgTW90b3Jj
b21tIFBIWXMgaW5zdGVhZCBvZiBSZWFsdGVrLCBzbyBwYXRjaCAyIGJyZWFrcyBpdHMKPiBFdGhl
cm5ldCBjb25uZWN0aW9uLiBJdCdzIHJldmlzaW9uIDEuMyBhbmQgdGhlIHNjaGVtYXRpYyBzdGls
bCBuYW1lcwo+IFJUTDgyMTFGLUNHIChsaWtlIHRoZSBvbmUgSSBoYXZlIG9uIG15ICJtYWluIiBT
aWdlNSksIGJ1dCBhcHBhcmVudGx5Cj4gQXJtU29NIHN3YXBzIHRoZW0gcmFuZG9tbHkuCj4gCj4g
Q291bGQgeW91IHBsZWFzZSBkcm9wICJbMi83XSBhcm02NDogZHRzOiByb2NrY2hpcDogRGVzY3Jp
YmUgU2lnZTUKPiBFdGhlcm5ldCBQSFlzIGJ5IHRoZWlyIElEIiBhbmQgIls1LzddIGFybTY0OiBk
dHM6IHJvY2tjaGlwOiBFbmFibGUKPiBBTERQUyBvbiBTaWdlNSBFdGhlcm5ldCBQSFlzIiwgdG9v
PwoKZHJvcHBlZCBub3cuIEhvcGVmdWxseSB0aGF0J2xsIGJlIHRoZSBsYXN0IGNoYW5nZXMgOi0p
CgpIZWlrbwoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXJvY2tjaGlwCg==
