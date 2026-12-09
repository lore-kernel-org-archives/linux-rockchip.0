Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF38606A32D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 22:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cHy+rMzi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Tr5jqyHD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pdpL1meMVC0C/2wBO+ooh2RqI3Dzu0ERQ8ZQH1HYjfo=; b=cHy+rMzisdRyKfo46Po/1pSRue
	Sgpwxd3SDnXaNUPq1XAP9cyltuv1nnjNK82YaNG+mcEAY7Uq3lZGwRugro7RJIWkvVOgHr3rFtxmv
	uzOhWDugrx3R6wLzFqOUgEEAXUBz3Yb0ITraMQ38HbG9JGvlvNmfMtyu4LwXZxEedmYpUw/udlFfv
	bofejZaFj+c5TbmbiFZDT1uNnjCG2j/tYdvMn5351KSsAZLb5SUhL9W/XTmKVCNNfezkW5J1PjM6o
	Z7HGJtYgboGotTJcifsKy2pQe/St0vEqB4tQndopESo3yanWbFAqAah8QkIVGAKjiAiYKUOwi/rih
	1eXU7d6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPi4-0000000DMwj-0NyC;
	Wed, 09 Dec 2026 22:00:24 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPi0-0000000DMvP-2gaC;
	Wed, 09 Dec 2026 22:00:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=R6Ecd5in8Uz17ODp8D8p4Zi5HNralHR0Gq3q5ays9IE=; b=Tr5jqyHD/b/AME4mefQg/IBd2Z
	n9JCzjT5kRm+WC1b8rPgIn9eVhVUHN+BxxnB14k2MVRIKVuDbgcz1VSUt/eO9ehj8bKoL4aBxDb5x
	fD6+yR9Qckw69yjT417Vj9Pq8Y7zxj+67QNX2iLdmMGYb5PoYH5/KAFsDxapVcAyKCqGqHjlNzVSd
	V9NNbBQ5JJ0AJ04z8fkj5hvIaKTqXJyQ+fL8paRv7Xd5/+g4qHV3usbR/OKPLcee85nrN1oBrbNwB
	VIBXJoom6f53J8dhBEirxEuXwzsuZSnHveqeI+4k54VGidJGCvGIRgbcpVXef1C7C95RTHglvcTgV
	7y9dGOwQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Joachim Eastwood <joachim.eastwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Viktor Oreshkin <imselfish@stek29.rocks>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
Date: Wed, 09 Dec 2026 23:00:06 +0100
Message-ID: <STw72oZyRtis147ZnRKqKQ@sntech.de>
In-Reply-To: <CAPSPb=uX8A0Q2WwXYSqxU=oEnBEDc04FWz5KzqdjnGJpO6bPqQ@mail.gmail.com>
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <pog4hyl6QQitKUftOCKfUw@sntech.de>
 <CAPSPb=uX8A0Q2WwXYSqxU=oEnBEDc04FWz5KzqdjnGJpO6bPqQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_140020_761635_2FA77ED5 
X-CRM114-Status: GOOD (  24.50  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gTWl0dHdvY2gsIDkuIERlemVtYmVyIDIwMjYsIDE4OjE2OjU3IE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgSm9hY2hpbSBFYXN0d29vZDoKPiBIaSBIZWlrbywKPiAKPiBP
biBXZWQsIDkgRGVjIDIwMjYgYXQgMTU6MzYsIEhlaWtvIFN0w7xibmVyIDxoZWlrb0BzbnRlY2gu
ZGU+IHdyb3RlOgo+ID4KPiA+IEFtIE1vbnRhZywgNy4gRGV6ZW1iZXIgMjAyNiwgMjI6NTc6MTUg
TWl0dGVsZXVyb3DDpGlzY2hlIE5vcm1hbHplaXQgc2NocmllYiBKb2FjaGltIEVhc3R3b29kIHZp
YSBCNCBSZWxheToKPiA+ID4gRnJvbTogSm9hY2hpbSBFYXN0d29vZCA8am9hY2hpbS5lYXN0d29v
ZEBnbWFpbC5jb20+Cj4gPiA+Cj4gPiA+IEZpeCBIRE1JIEVESUQgcmVhZGluZyBieSBlbmFibGlu
ZyBwdWxsLXVwcyBvbiBEREMgU0NMIGFuZCBTREEgcGlucy4gV2l0aAo+ID4gPiBwdWxsLXVwcyBl
bmFibGVkIHJlYWRpbmcgRURJRCB3b3JrcyBmaW5lIG9uIHR3byB0ZXN0ZWQgVFZzLiBFeGFjdGx5
IHdoeQo+ID4gPiB0aGlzIGlzIG5lY2Vzc2FyeSBmb3IgdGhpcyBib2FyZCBpcyBub3Qga25vd24u
IEJ1dCB0aGVyZSBtdXN0IGJlIHNvbWUKPiA+ID4ga2luZGEgZGVzaWduIGZsYXcuCj4gPiA+Cj4g
PiA+IEZpeGVzOiBiNTM4NjQ4MTFiMzUgKCJhcm02NDogZHRzOiByb2NrY2hpcDogQWRkIEg5NiBN
YXggVjU4IFRWIEJveCBiYXNlZCBvbiBSSzM1ODggU29DIikKPiA+ID4gU3VnZ2VzdGVkLWJ5OiBW
aWt0b3IgT3Jlc2hraW4gPGltc2VsZmlzaEBzdGVrMjkucm9ja3M+Cj4gPiA+IFNpZ25lZC1vZmYt
Ynk6IEpvYWNoaW0gRWFzdHdvb2QgPGpvYWNoaW0uZWFzdHdvb2RAZ21haWwuY29tPgo+ID4gPiAt
LS0KPiA+ID4gIGFyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LWg5Ni1tYXgtdjU4
LmR0cyB8IDggKysrKysrKysKPiA+ID4gIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKykK
PiA+ID4KPiA+ID4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmsz
NTg4LWg5Ni1tYXgtdjU4LmR0cyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4
LWg5Ni1tYXgtdjU4LmR0cwo+ID4gPiBpbmRleCBlODY5ZjdlY2Y5M2NlLi44ODMzZDA0NDgwZGE1
IDEwMDY0NAo+ID4gPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1o
OTYtbWF4LXY1OC5kdHMKPiA+ID4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9y
azM1ODgtaDk2LW1heC12NTguZHRzCj4gPiA+IEBAIC0zNDgsNiArMzQ4LDE0IEBAIGhkbWkgewo+
ID4gPiAgICAgICAgICAgICAgIGhkbWkwX3R4X29uX2g6IGhkbWkwLXR4LW9uLWggewo+ID4gPiAg
ICAgICAgICAgICAgICAgICAgICAgcm9ja2NoaXAscGlucyA9IDw0IFJLX1BCMSBSS19GVU5DX0dQ
SU8gJnBjZmdfcHVsbF9ub25lPjsKPiA+ID4gICAgICAgICAgICAgICB9Owo+ID4gPiArCj4gPiA+
ICsgICAgICAgICAgICAgaGRtaW0wX3R4MF9zY2w6IGhkbWltMC10eDAtc2NsIHsKPiA+ID4gKyAg
ICAgICAgICAgICAgICAgICAgIHJvY2tjaGlwLHBpbnMgPSA8NCBSS19QQjcgNSAmcGNmZ19wdWxs
X3VwX2Rydl9sZXZlbF81PjsKPiA+ID4gKyAgICAgICAgICAgICB9Owo+ID4gPiArCj4gPiA+ICsg
ICAgICAgICAgICAgaGRtaW0wX3R4MF9zZGE6IGhkbWltMC10eDAtc2RhIHsKPiA+ID4gKyAgICAg
ICAgICAgICAgICAgICAgIHJvY2tjaGlwLHBpbnMgPSA8NCBSS19QQzAgNSAmcGNmZ19wdWxsX3Vw
X2Rydl9sZXZlbF8xPjsKPiA+ID4gKyAgICAgICAgICAgICB9Owo+ID4KPiA+IGhtbSwgbm90IHN1
cmUgaWYgdGhhdCB3b24ndCBjYXVzZSBwcm9ibGVtcyBkb3duIHRoZSByb2FkLiBXaXRoIHRoaXMg
Y2hhbmdlLAo+ID4gdGhlIGJvYXJkIGhhcyB0d28gZGVmaW5pdGlvbnMgaGVyZSBhbmQgaW4gcmsz
NTg4LWJhc2UtcGluY3RybC5kdHNpIC4KPiA+Cj4gPiBBbmQgaWYgZm9yIHdoYXRldmVyIHJlYXNv
biB0aGUgbm9kZS1uYW1lIGluIHRoZSBwaW5jdHJsLmR0c2kgY2hhbmdlcywgYWxsCj4gPiBoZWxs
IGJyZWFrcyBsb29rcyA7LSkgLgo+ID4KPiA+IFNvIEknZCB0aGluayB0aGUgcGluY3RybCBvdmVy
cmlkZSBzaG91bGQgZG8gaXQgdmlhCj4gPgo+ID4gJmhkbWltMF90eDBfc2NsIHsKPiA+ICAgICAg
ICAgcm9ja2NoaXAscGlucyA9IDw0IFJLX1BCNyA1ICZwY2ZnX3B1bGxfdXBfZHJ2X2xldmVsXzU+
Owo+ID4gfTsKPiA+Cj4gPiAmaGRtaW0wX3R4MF9zZGEgewo+ID4gICAgICAgICByb2NrY2hpcCxw
aW5zID0gPDQgUktfUEMwIDUgJnBjZmdfcHVsbF91cF9kcnZfbGV2ZWxfMT47Cj4gPiB9Owo+ID4K
PiA+IHRvIHByZXZlbnQgYW55IHN1Y2ggY29uZmxpY3RzLgo+IAo+IEkgYWdyZWUuIFNhc2hpa28g
Y29tcGxhaW5lZCBhYm91dCB0aGlzIGlzIHdlbGwuCj4gV2lsbCBjaGFuZ2UgaXQgYXMgYWJvdmUg
YW5kIGFkZCBhIHNtYWxsIGNvbW1lbnQgb24gdGhlc2Ugb3ZlcnJpZGVzLgo+IAo+IFNhc2hpa28g
YWxzbyBjb21wbGFpbmVkIGFib3V0IGlucHV0LXNjaG1pdHQtZW5hYmxlIGJlaW5nIHJlbW92ZWQu
Cj4gQ3VycmVudGx5IHRoZXJlIGlzIG5vdCAicGNmZ19wdWxsX3VwX2Rydl9sZXZlbF94X3NtdCIg
ZGVmaW5lLCBzbyBJCj4gZ3Vlc3MgdGhhdCBuZWVkcyB0byBiZSBhZGRlZCBhcyB3ZWxsLgoKeWVw
LCBJIGd1ZXNzIDotKQoKCkhlaWtvCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hp
cEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcm9ja2NoaXAK
