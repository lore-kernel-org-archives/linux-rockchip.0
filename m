Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C82B606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JolILXZM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=B3hJhMva
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yt9vJT2olNe/qyR1rZhQNxbWnPi3drO9xPsxzs/vWJI=; b=JolILXZMgvmilRElwe85yT5ZoK
	Nxfp09n81ziNVbSilqxl1q0xdyPt1NfCjo8XUNVLwB+TYC9hVhDE4O63r1AB8dBi1X1T78sEsxCyc
	dYm5WX3EASTLmHuTL4RDXh3tXGpOoR53d6hI0+zm5yquonoWCIIATn0G9AiE88RKwsL5FdC2qpFkt
	QK2P3Kmw1PVqMDhlSBl8KkA9N6ZCmnqJkxZ6OVtm0p+e1AjL+lln2syjO6Dq6aXVjSWtI1bXoN7r9
	//EADjB7yGfWy4giy5iqVHCRnjtbzkWMfLHBcmFtR48Fg3JuVll5Cg0H3LJtRlFtx57OYlpQawjLF
	CXPwDxaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkRq-0000000CxdE-01SM;
	Wed, 16 Dec 2026 08:33:18 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkRm-0000000Cxaq-10QS
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:33:15 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c527383d51eso283226166b.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409992; cv=none;
        d=google.com; s=arc-20260327;
        b=Wio/YhE0ZdEzQDLV3/HRN5PIat7JSubn53YtIzhGX1WNfMvsmEktRCWm9iwVIaxZ3B
         7DXD4SyJ4OxixZsNCpnKQLxjQ0Jk0Rqy2QhsUmnnfD3OOEiR0MT2C0tz6QRTMEjAUUof
         v+ppHUzcx8OwJbuzFB8hRNMTd3MloPwBEOdUbSDkY9OROiEwqaP5IIXOlef82ei62HXE
         uDeOHlg2KC7e2i7u6u8y/Wc5t/hAp9ynKt6Z/TfRmva/2Ao3T4PYP4YXNbcYyRScShr8
         UbNztMhf8yrBx8ewq8aHaepmbybPmzkzsoMc3htiGIDekvmvqA6Bav9GOiH5gTneE8iC
         +Q3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        fh=3m2bLWLeIfCCxvCi/zB9AXDVJzNc2ZQBpVqaKjOONdQ=;
        b=oWMKiUlwN+NepFBNB85Hd7WF7v3BbNjyPNUFpTTnxX+5kjJO1jcYjdNKAb4tG4jiHu
         sH+/SDUEoD6zGTHiy3y8hq+7/borGpw44RePtWFTnz85lxaUiOXROU+hraVfy1Ww8273
         y8jTdElAsKTuiel/+QDKPs5InwRKv7kK23niSiCkbLmAvnLzP+/AnpIegU4SB9UNOGcZ
         yH36darcV6PUlgLA9RlivLm9PAx36vwxqfBq8j9YoJsQ8Gb051ub8K3nIO4UDYYAYxrk
         tWsHUmtH9NVYM7nJIXv2QBmoDnTDkrEodNe9zOelB7tLRBjppfRMcjSS9g9fHK/E+Z2e
         GknQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797409992; x=1798014792; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        b=B3hJhMvaVdbsNRo4Vhg9GRF8aDM72iFdHVxOkMEQbBOehmxK2TfndWh51N5ckTocng
         x8b2pIukOfK78a6ZxzI7i9gBishCrrcAX9D4GvuiWAq8kjodU2U7SjX0q07wwoSAsArK
         ssljzMniPa+gXXkAPTyRSZ2getzZYtD24LI8hsoA88TsorA1PGDTdxQwgTVS48a7mVed
         pAHrtO5wbTCaidhnQYa6frOWbyUT+jySWQUNt97cjHXgYImMYXnwLc7eBvWkg+slo8Fk
         iU94SZ62LBW7rEXPjBuKwGVZ8bavT2dtVqtL1wQZaqhCK7TVVSpVe68bi5QVgfYCHPbq
         aguw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409992; x=1798014792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        b=MJo4K6JcO8MYU0v2fu9HM4brOFi9WQj/jC7j+mbFPGj2h+ojilatmUcT51uZ6ShPSb
         H4HByjS6igKu5nmzlg4xLjQ0od0QQdllxCkiERECVyDcTurgPiIM7/UkKAna95P5S2x2
         QM3XVp9YXsy2nzIzxk94Th9P5E3na6iBYAOP4D7Wh1U8PcON0hHi/AkqddKGVjTaWJ7q
         vnZuHLnCyWjhd52SFhLb6FMUiQ2XMWWmA9tIluiuchQ5KT++zpc1vBEn0QqY2RLnwknN
         W3iJymGmqq7iqrD/lOERz9LnLl43diF6wxOU0owVb2pANK78Bg7va8mxdT6X4WVvLX76
         CWaQ==
X-Forwarded-Encrypted: i=1; AL+hErFcCJlfhj1OXZxc4jkQ7pV6i56OFnwW2j/4ebULoziNaFTRwGHVpe+ZSxD0yATRNQgcKLkTG6AHW5bNSElw8Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFdCOADX+LN6BdwVCC5GfMUEtz1jn01pnPEOZbXQZNAsLbG1o2b
	wNVIX/gslwAGCNk6lg8d/nF2eJGY8NDuu/kkvSu9A7+akRHbY2a2Pu0Toj5sJuSRbTp7y+zLSEn
	O04NdyjfPluh4PIN5yEnuo+KaBFy0lwOXC/HY2ywNlQ==
X-Gm-Gg: AZFdTZfbSK2OskQd/Zg7IHgshMq56bNUUn73yHtjnsE/rvW0HOPEhk2jNc2YimKYd9j
	AHxSPKDldoQy4rEf/ge8/XVgJknYXg41eiHELpE5ydcB90PgaIt8/XjxNlXAAtHZjsTmFIxdqME
	4JsX8bLSAQbKMWXhlFS71z4ZsjfbBOsyMELfldk58o7AO7TzpyUc5Eq4Nu+0GeKRXiIjjscOCyg
	Y3JVnLFvV4bi1q+7g1zf8DLuHBCNTZjqV8TnTvq0ufOf/XY0DUMUjN0Adedibc7/XjVIyRdZCH5
	ZxDIB1HWSmF6u5SHZhXvh4kQeRZvksEAikKEgjHFCrfSs30vAEFKpPpA7eENxjNI8jh7XOzOZEU
	uKccttH38PlM2i6RW+DEEqUsWGfnSXbSct1Vgq2rzmRnhaYM0adZU8f4LtRI18THR5HY1Foni0W
	Gpdgbj6xHmNWhkFA==
X-Received: by 2002:a17:907:944b:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c5674a79d52mr112905366b.0.1797409992279; Wed, 16 Dec 2026
 00:33:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
In-Reply-To: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:33:04 +0400
X-Gm-Features: Aa3M54pQ830Q9mz0MZJQLNbSEk6yfSYmqludUd5nsor4Dyl52w6QssTG_4D5GMQ
Message-ID: <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi
 NEO3 Plus
To: Nikolay Vostrikov <anergo@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_003314_308617_1A9B95BE 
X-CRM114-Status: GOOD (  28.05  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTmlrb2xheSwKCk9uIE1vbiwgRGVjIDE0LCAyMDI2IGF0IDc6NTnigK9QTSBOaWtvbGF5IFZv
c3RyaWtvdiA8YW5lcmdvQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBUaGUgVVNCMSBUeXBlLUEgY29u
bmVjdG9yIG9uIHRoZSBOYW5vUGkgTkVPMyBQbHVzIGlzIHdpcmVkIHRvIE9URzAuCj4gSXRzIFVT
QiAyLjAgZGF0YSBsaW5lcyBnbyB0byB0aGUgT1RHIHBvcnQgb2YgdGhlIFVTQjIgUEhZIHVzZWQg
YnkKPiBEV0MzLiBSMzkyMiBwdWxscyB0aGUgSUQgcGluIGxvdyBmb3IgaG9zdCBvcGVyYXRpb24u
Cj4KPiBUaGUgVVNCX0hPU1RfNVYgc3dpdGNoIHN1cHBsaWVzIHRoaXMgY29ubmVjdG9yLCBidXQg
aXRzIHJlZ3VsYXRvcgo+IGlzIGFzc2lnbmVkIHRvIHRoZSBzZXBhcmF0ZSBob3N0IHBvcnQgdXNl
ZCBieSBFSENJIGFuZCBPSENJLgo+IFRoaXMgdGllcyBWQlVTIHRvIHRoZSB3cm9uZyBQSFkuIE1v
dmUgcGh5LXN1cHBseSB0byB1c2IycGh5X290Zwo+IGFuZCBjb25maWd1cmUgRFdDMyBhcyBhIGZp
eGVkIGhvc3Qgd2l0aG91dCB0aGUgZXh0Y29uIHJlZmVyZW5jZS4KPgo+IEZpeGVzOiA2NzgyNjY1
ZjcwZDYgKCJhcm02NDogZHRzOiByb2NrY2hpcDogQWRkIEZyaWVuZGx5RWxlYyBOYW5vUGkgTkVP
MyBQbHVzIGJvYXJkIikKPiBMaW5rOiBodHRwczovL3dpa2kuZnJpZW5kbHllbGVjLmNvbS93aWtp
L2ltYWdlcy9hL2FlL05hbm9QaV9ORU8zX1BsdXNfMjYwMV9TQ0gucGRmI3BhZ2U9MTUKPiBTaWdu
ZWQtb2ZmLWJ5OiBOaWtvbGF5IFZvc3RyaWtvdiA8YW5lcmdvQGdtYWlsLmNvbT4KPiAtLS0KPiBI
aSBIZWlrbyBhbmQgSm9uYXMsCj4KPiBJIGJhc2VkIHRoaXMgY2hhbmdlIG9uIHRoZSBSb2NrY2hp
cCB2Ny41LWFybXNvYy9kdHM2NCBicmFuY2guCj4gVGhlIHNjaGVtYXRpYyBmb3IgUENCIDI2MDEg
c2hvd3MgdGhlIFNvQyBjb25uZWN0aW9ucyBvbiBwYWdlIDcsCj4gR1BJTzRfQjUgb24gcGFnZSA5
IGFuZCB0aGUgY29ubmVjdG9yIGFuZCBwb3dlciBzd2l0Y2ggb24gcGFnZSAxNS4KPgo+IEkgdGVz
dGVkIHRoZSBUeXBlLUEgcG9ydCBvbiBhIE5hbm9QaSBORU8zIFBsdXMgKFJLMzUyOEEsIFBDQiAy
NjAxKQo+IHdpdGggT3BlbldydCBvbiBMaW51eCA2LjE4LjY3IGFuZCB3aXRoIExpbnV4IHY3LjQt
cmM3LiBCb3RoIGtlcm5lbHMKPiB1c2VkIHRoZSBzdGFuZGFyZCBVU0IyIFBIWSBkcml2ZXIuIEEg
RE4yMTAxIGVudW1lcmF0ZWQgYXQgNDgwIE1iaXQvcwo+IGFuZCBhbiBSVEw5MjAxIFVTQi10by1T
QVRBIGJyaWRnZSBhdCA1MDAwIE1iaXQvcy4gSSB0ZXN0ZWQgaG90cGx1ZywKPiBTU0QgcmVhZHMg
YW5kIGEgcmVib290IHdpdGggdGhlIFNTRCBhdHRhY2hlZC4gSSBkaWQgbm90IHRlc3QgdGhlCj4g
VHlwZS1DIGRhdGEgcGF0aC4KPgo+IEZvciB0aGVzZSB0ZXN0cyBJIGtlcHQgdGhlIFZPIGJ1cyBh
Y3RpdmUgdG8gd29yayBhcm91bmQgYW4gZWFybHkKPiBib290IGZhaWx1cmUuIFRoZSBzZXBhcmF0
ZSBSRkMgaXMgdGl0bGVkICJwbWRvbWFpbjogcm9ja2NoaXA6IEtlZXAKPiB0aGUgUkszNTI4IFZP
IGJ1cyBhY3RpdmUiLiBUaGlzIERUUyBjaGFuZ2UgYXBwbGllcyBpbmRlcGVuZGVudGx5Lgo+Cj4g
SSBidWlsdCB0aGUgRFRCIG9uIHRoZSBSb2NrY2hpcCBicmFuY2ggYW5kIHJhbiBkdC12YWxpZGF0
ZSBvbiBpdC4KPiBUaGUgb25seSBXPTEgZHRjIHdhcm5pbmcgY29uY2VybnMgL3NvYyBpbiByazM1
MjguZHRzaSBhbmQgaXMKPiBwcmVzZW50IHdpdGggYW5kIHdpdGhvdXQgdGhpcyBjaGFuZ2UuCj4K
PiBJIHVzZWQgT3BlbkFJIENvZGV4IHRvIGhlbHAgY29tcGFyZSB0aGUgc2NoZW1hdGljIHdpdGgg
dGhlIERUUywKPiBkcmFmdCB0aGUgY2hhbmdlIGFuZCBjb21taXQgbWVzc2FnZSwgYW5kIGNoZWNr
IHRoZSBVQVJUIGxvZ3MuCj4KPiBUaGFua3MsCj4gTmlrb2xheQo+Cj4gIGFyY2gvYXJtNjQvYm9v
dC9kdHMvcm9ja2NoaXAvcmszNTI4LW5hbm9waS1uZW8zLXBsdXMuZHRzIHwgNCArKy0tCj4gIDEg
ZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0t
Z2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1MjgtbmFub3BpLW5lbzMtcGx1
cy5kdHMgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzUyOC1uYW5vcGktbmVvMy1w
bHVzLmR0cwo+IGluZGV4IDI2ZjdhYTRmZTFhZS4uMjRiZDdjZTk4NzYwIDEwMDY0NAo+IC0tLSBh
L2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTI4LW5hbm9waS1uZW8zLXBsdXMuZHRz
Cj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1MjgtbmFub3BpLW5lbzMt
cGx1cy5kdHMKPiBAQCAtNzgsNyArNzgsNyBAQAo+ICB9Owo+Cj4gICZ1c2JfaG9zdDBfeGhjaSB7
Cj4gLSAgICAgICBleHRjb24gPSA8JnVzYjJwaHk+Owo+ICsgICAgICAgZHJfbW9kZSA9ICJob3N0
IjsKPiAgICAgICAgIHN0YXR1cyA9ICJva2F5IjsKPiAgfTsKPgo+IEBAIC04NywxMCArODcsMTAg
QEAKPiAgfTsKPgo+ICAmdXNiMnBoeV9ob3N0IHsKPiAtICAgICAgIHBoeS1zdXBwbHkgPSA8JnVz
Yl9ob3N0XzV2PjsKPiAgICAgICAgIHN0YXR1cyA9ICJva2F5IjsKPiAgfTsKPgo+ICAmdXNiMnBo
eV9vdGcgewo+ICsgICAgICAgcGh5LXN1cHBseSA9IDwmdXNiX2hvc3RfNXY+OwoKV2h5IHBoeS1z
dXBwbHkgdGhvdWdoPyBJZiB0aGlzIHJlZ3VsYXRvciBvbmx5IGZlZWRzIHRoZSBjb25uZWN0b3In
cwpWQlVTLCB5b3UgY2FuIHVzZSBhIGNvbm5lY3RvciBub2RlIHdpdGggY29tcGF0aWJsZSA9ICJ1
c2ItYS1jb25uZWN0b3IiCmFuZCB2YnVzLXN1cHBseSA9IDwmdXNiX2hvc3RfNXY+LiBJdCBkb2Vz
bid0IHJlYWxseSBwb3dlciB0aGUgUEhZLApkb2VzIGl0PwoKQmVzdCByZWdhcmRzLApBbGV4ZXkK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJv
Y2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
