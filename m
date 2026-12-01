Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D244F606A325
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 13:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x0jFjdz8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=heJmK4he
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pbMgfYRJLVPil/DJDi4p0vPe7zcGY7F9MlLV5r4MJ30=; b=x0jFjdz8xIAH2OALK+RBhMsCNm
	fY5/ROmnYV1TvDoMLGrG9+Np3R40Ef1w5b+6cH0hFIf+O/k5rdXapE8XQXcrRmSaospDXmIYyu6EG
	M7RTqcsMg+MhmK3K6OkQ4MoG8mhnjTbBfagVQQekvkC/AC35cDkab9zoW6ebM+ZiFrbu8FWL1xzts
	oqEeCuhQSdRG8v0JIv+z9ZbflzeHJF/dY6pQE1A00j82Oo8Tg9y4I0bZ2MUkAzelWF3K+ZHefqYxL
	rZKiUyYVKNSCIhSNbJzXCqZrY9/3l6DIPtmaJmt8BzTBL1ol3Bzod0geAEDggBXFPihsChOv4huNq
	U7MriVRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNbo-000000089OT-211b;
	Tue, 01 Dec 2026 13:09:24 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNYm-000000082D4-1DYQ;
	Tue, 01 Dec 2026 13:06:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=jFVqKk0yZS0Sf2rZ3fi2bBnTnI57X3lEyvpjV6thPS8=; b=he
	JmK4heK+m0O29sp5cNfiT6MVrU3D9OgL0D6PL7lwM3hWPuih4cStpgEaUa7E1u2nEBQ53njauMmJI
	pszUNQE88Ax5UWh7mBfNq696EN2RH4K8vtCNBcNrCAgox9LPaBLSy56NdXEgiKqKcwJQObeLRISpY
	olA3MMfs84ktTsk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYNYL-002cO2-1J; Tue, 01 Dec 2026 14:05:49 +0100
Date: Tue, 1 Dec 2026 14:05:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alexey Charkov <alchark@flipper.net>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ryan Leung <untilscour@protonmail.com>,
	Ricardo Pardini <ricardo@pardini.net>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
Message-ID: <d856501d-501b-4618-9f8b-0b59538086bd@lunn.ch>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net>
 <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
 <CAKTNdwFHOTjzBaFJkKpcwTsxVQUc=FG3u4o9urO6noWFCJzfcQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAKTNdwFHOTjzBaFJkKpcwTsxVQUc=FG3u4o9urO6noWFCJzfcQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_050616_362830_A217DF35 
X-CRM114-Status: GOOD (  21.00  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMDEsIDIwMjYgYXQgMDg6MTc6MDNBTSArMDQwMCwgQWxleGV5IENoYXJrb3Yg
d3JvdGU6Cj4gT24gVHVlLCBEZWMgMSwgMjAyNiBhdCA1OjMw4oCvQU0gQW5kcmV3IEx1bm4gPGFu
ZHJld0BsdW5uLmNoPiB3cm90ZToKPiA+Cj4gPiA+IEBAIC0xNDIsNyArMjM5LDExIEBAIGludCBv
Zl9nZXRfbWFjX2FkZHJlc3Moc3RydWN0IGRldmljZV9ub2RlICpucCwgdTggKmFkZHIpCj4gPiA+
ICAgICAgIGlmICghcmV0KQo+ID4gPiAgICAgICAgICAgICAgIHJldHVybiAwOwo+ID4gPgo+ID4g
PiAtICAgICByZXR1cm4gb2ZfZ2V0X21hY19hZGRyZXNzX252bWVtKG5wLCBhZGRyKTsKPiA+ID4g
KyAgICAgcmV0ID0gb2ZfZ2V0X21hY19hZGRyZXNzX252bWVtKG5wLCBhZGRyKTsKPiA+ID4gKyAg
ICAgaWYgKCFyZXQgfHwgcmV0ID09IC1FUFJPQkVfREVGRVIpCj4gPiA+ICsgICAgICAgICAgICAg
cmV0dXJuIHJldDsKPiA+Cj4gPiBZb3UgbmVlZCB0byBiZSBjYXJlZnVsIGhlcmUuIFRoZXJlIG1p
Z2h0IGJlIGRldmljZXMgd2hpY2ggY3VycmVudGx5Cj4gPiB3b3JrIGJlY2F1c2UgdGhleSByZXR1
cm4gRVBST0JFX0RFRkVSIGhlcmUgYW5kIHRyeSBhZ2FpbiBsYXRlci4KPiAKPiBCdXQgdGhhdCdz
IGV4YWN0bHkgd2h5IEknbSBjYXRjaGluZyBFUFJPQkVfREVGRVIgYW5kIHJldHVybmluZyBpdAo+
IGltbWVkaWF0ZWx5LCBzbyB0aGF0IHRoZSBkcml2ZXIgY29yZSBjYW4gcmV0cnkgb25jZSB0aGUg
TlZNRU0gY2VsbAo+IGFwcGVhcnMsIGluc3RlYWQgb2YgZmFsbGluZyB0aHJvdWdoIHRvIHRoZSBu
ZXh0IGNhc2UuIEFtIEkgbWlzc2luZwo+IGFueXRoaW5nPwo+IAo+ID4gQWxzbywgbm9uZSBvZiB0
aGUgb3RoZXIgc291cmNlcyBvZiB0aGUgTUFDIGFkZHJlc3MgaW4gdGhpcyBmdW5jdGlvbgo+ID4g
c3BlY2lhbCBjYXNlIGl0Lgo+IAo+IEkgZG9uJ3QgdGhpbmsgYW55IG9mIHRoZSBvdGhlcnMgY2Fu
IGRlZmVyLCBiZWNhdXNlIHRoZXkgZG9uJ3QgcmVseSBvbgo+IGFuIGV4dGVybmFsIHByb3ZpZGVy
LiBXaGlsZSBOVk1FTSByZWxpZXMgb24gdGhlIG52bWVtIGRyaXZlciwgd2hpY2gKPiBtaWdodCBi
ZSBhIG1vZHVsZS4KCkFoLCB0aGlzIGZ1bmN0aW9uIGlzIG5vdCBncmVhdC4gR2VuZXJhbGx5IHdl
IGNvbnNpZGVyIHJlYWwgZXJyb3JzIGFzCmZhdGFsIGFuZCByZXR1cm4gdGhlbS4gRUlPLCBFVElN
RURPVVQsIEVJTlZBTCBldGMgaW5kaWNhdGUgc29tZXRoaW5nCmhhcyBnb25lIHdyb25nLiBFUFJP
QkVfREVGRVIgd291bGQgYWxzbyBmYWxsIGludG8gdGhhdCBjbGFzcy4gRXJyb3JzCmxpa2UgRU5P
REVWIHdvdWxkIGluZGljYXRlIHRoZSBwcm9wZXJ0eSBkb2VzIG5vdCBleGlzdCwgYW5kIHdlIHNo
b3VsZAp0cnkgdGhlIG5leHQuCgpIb3dldmVyLCB0aGlzIGNvZGUgZG9lcyBub3QgZG8gdGhhdC4g
QWxsIGVycm9ycyBhcmUgaWdub3JlZCwgYW5kIHRoZQpuZXh0IHNvdXJjZSBpcyB0cmllZC4KClNv
IHlvdXIgY2hhbmdlIGlzIGNvcnJlY3QsIGluIHRoaXMgY29udGV4dC4gQW5kIGl0IGlzIHByb2Jh
Ymx5IHRvbwpsYXRlIHRvIGFkZCBwcm9wZXIgZXJyb3IgaGFuZGxpbmcuCgpSZXZpZXdlZC1ieTog
QW5kcmV3IEx1bm4gPGFuZHJld0BsdW5uLmNoPgoKICAgIEFuZHJldwoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
