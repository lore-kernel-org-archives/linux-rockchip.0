Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48ADD606A33F
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 14:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2zp2bUOp;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=dQMqrUli
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:From:
	Subject:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=01z7TrJRhkcR8rGjbBrfncjm7cTwbdP2Soc3K0KgR3k=; b=2zp2bUOpgh1M63G+NV0Ba5Q4ox
	NaBMfOgQBJMB7OX0kyysV1uPdUOZ9wndzoPjc98rYanM4AUbPYIlFRdep/Bq8aJGyMuNfxHh0tclo
	SooLww02OWMaz2Elbgl3YipO7QCAZ0M9a6JSb6OkFiZeuCyO7FKVAweKoKKL5nznIdBxrffP1owby
	/HY3QSVJrSZobRjOWfhGUWt6cvIkFFF2hO3wZ89Kg22rx8Qf+A/HugDGU9NKxwm5Kx+MZ73Jbcrt6
	Td8B7Al2WH8rscCcsJkHhbRyIpsSKBhtfU6hNvOG7SjqkJqYRPD0jsyD+HQYxIFFKHw0wWZ9DcB0H
	c/yNnmgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Du-0000000AsmE-3U6F;
	Tue, 22 Dec 2026 14:52:18 +0000
Received: from mta-64-225.siemens.flowmailer.net ([185.136.64.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Dr-0000000AslF-3xvd
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 14:52:17 +0000
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261222145210c9648bb50100020797
        for <linux-rockchip@lists.infradead.org>;
        Tue, 22 Dec 2026 15:52:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=B7vmriHtFheKW3FtD9/bHmgTItAEcQmlYGhNPgM4O48=;
 b=dQMqrUliDra0348HScVwZCChRynH2yoyyHoXTBp+PAyKZfWfVCqDjLOL9cyfFmc+MWXyQK
 wvt4FDB5ldoqi6iWE2GsKkbtOZm0uetHDgVvWaje6Ppm++X5bqO+ODM3llgvupsfymtJM8Kj
 J5NwGQ44LOxptJEpDIrsDdPF2mgCo7Zv4CqIcvvEztkTOCRbPk1LkkLkUEezqElencICRxGn
 pGL8fcrwRelESwUIFxKEreqGiPY3SKzxnBrhScncTuZcO+3OtWsFbuvRtIlkauF30Xa5HIqh
 98lJyoYRQvjURiG3iby2EiFeb4c4FLNInEmpsodn3kMYsIj9tmQ2B1uw==;
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 22 Dec 2026 15:52:10 +0100
Message-Id: <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
Subject: Re: [PATCH net-next v12 1/6] net: pcs: xpcs: add ANRESTART support
 for SGMII link recovery
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: "Coia Prant" <coiaprant@gmail.com>
Cc: "Jakub Kicinski" <kuba@kernel.org>, <netdev@vger.kernel.org>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Heiko
 Stuebner" <heiko@sntech.de>, "Maxime Chevallier"
 <maxime.chevallier@bootlin.com>, "Maxime Coquelin"
 <mcoquelin.stm32@gmail.com>, "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Russell King" <linux@armlinux.org.uk>, "David Wu"
 <david.wu@rock-chips.com>, <linux-rockchip@lists.infradead.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, "Jiawen Wu" <jiawenwu@trustnetic.com>, "Jan
 Kiszka" <jan.kiszka@siemens.com>, "Andreas Ziegler"
 <ziegler.andreas@siemens.com>, "Felix Moessbauer"
 <felix.moessbauer@siemens.com>
References: <20261017054406.1828061-1-coiaprant@gmail.com>
 <20261017054406.1828061-2-coiaprant@gmail.com>
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
 <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
In-Reply-To: <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-68982:519-21489:flowmailer
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_065216_538617_CE1E146A 
X-CRM114-Status: GOOD (  32.14  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlIERlYyAyMiwgMjAyNiBhdCAzOjQ0IFBNIENFVCwgQ29pYSBQcmFudCB3cm90ZToKPiBG
bG9yaWFuIEJlemRla2EgPGZsb3JpYW4uYmV6ZGVrYUBzaWVtZW5zLmNvbT4g5LqOMjAyNuW5tDEy
5pyIMjLml6XlkajkuowgMjI6MzLlhpnpgZPvvJoKPj4KPj4gT24gU2F0IE9jdCAxNywgMjAyNiBh
dCA3OjQzIEFNIENFU1QsIENvaWEgUHJhbnQgd3JvdGU6Cj4+ID4gT24gc29tZSBoYXJkd2FyZSB1
c2luZyB0aGUgRGVzaWduV2FyZSBYUENTIElQIChlLmcuLCBSSzM1NjggTUFDIHNpZGUKPj4gPiBT
R01JSSksIHRoZSBQQ1MgZG9lcyBub3QgYXV0b21hdGljYWxseSByZXN0YXJ0IGF1dG8tbmVnb3Rp
YXRpb24gd2hlbiB0aGUKPj4gPiBsaW5rIGdvZXMgZG93biBhbmQgY29tZXMgYmFjayB1cC4gV2l0
aG91dCBhbiBleHBsaWNpdCBBTlJFU1RBUlQsIHRoZSBsaW5rCj4+ID4gc3RheXMgZG93biBmb3Jl
dmVyLgo+PiA+Cj4+ID4gQWRkIEJNQ1JfQU5SRVNUQVJUIGluIHR3byBwbGFjZXM6Cj4+ID4gMS4g
SW4geHBjc19jb25maWdfYW5lZ19jMzdfc2dtaWkoKSwgd2hlbiBzdGFydGluZyBBTiwgc2V0IEFO
UkVTVEFSVAo+PiA+ICAgIGFsb25nc2lkZSBBTkVOQUJMRSB0byBpbml0aWF0ZSBhIGZyZXNoIG5l
Z290aWF0aW9uLgo+PiA+IDIuIEluIHhwY3NfZ2V0X3N0YXRlX2MzN19zZ21paSgpLCB3aGVuIGxp
bmsgaXMgZG93biBhbmQgQU4gY29tcGxldGlvbiBpcwo+PiA+ICAgIGRldGVjdGVkLCBjbGVhciB0
aGUgaW50ZXJydXB0IGFuZCB0cmlnZ2VyIEFOUkVTVEFSVCB0byByZXN0YXJ0IHRoZQo+PiA+ICAg
IG5lZ290aWF0aW9uIHByb2Nlc3MuIFByb3BhZ2F0ZSB0aGUgcmV0dXJuIHZhbHVlIG9mIHRoZSBy
ZXN0YXJ0IHNvCj4+ID4gICAgZXJyb3JzIGFyZSBub3Qgc2lsZW50bHkgaWdub3JlZC4KPj4gPgo+
PiA+IFRoZSByZXN0YXJ0IGNhbm5vdCBnbyB0aHJvdWdoIHRoZSAucGNzX2FuX3Jlc3RhcnQgb3A6
IHBoeWxpbmsgb25seQo+PiA+IGNhbGxzIGl0IGZvciA4MDIuM3ogaW50ZXJmYWNlcywgYW5kIFNH
TUlJIGlzIG5vdCBvbmUuIENoYW5naW5nIGhhcmR3YXJlCj4+ID4gc3RhdGUgZnJvbSBwY3NfZ2V0
X3N0YXRlKCkgaXMgYWxyZWFkeSBkb25lIGVsc2V3aGVyZSBpbiB0aGlzIGRyaXZlcgo+PiA+ICh4
cGNzX2dldF9zdGF0ZV9jNzMoKSBjYWxscyB4cGNzX3NvZnRfcmVzZXQoKSBhbmQgeHBjc19kb19j
b25maWcoKSksCj4+ID4gc28gdGhlIHNhbWUgcGF0dGVybiBpcyB1c2VkIGhlcmUuCj4+ID4KPj4g
PiBUaGUgbGF0Y2ggaXMgY2xlYXJlZCBiZWZvcmUgaXNzdWluZyB0aGUgcmVzdGFydCwgbm90IGFm
dGVyOiBjbGVhcmluZyBpdAo+PiA+IGFmdGVyd2FyZHMgd291bGQgZGlzY2FyZCBhIGZyZXNobHkg
bGF0Y2hlZCBBTkNNUExUIGZyb20gdGhlIG5ldwo+PiA+IG5lZ290aWF0aW9uLiBJZiBhbiBNRElP
IGFjY2VzcyBmYWlscyBhdCB0aGlzIHBvaW50LCBpdCBpbmRpY2F0ZXMgYW4KPj4gPiB1bnJlY292
ZXJhYmxlIGhhcmR3YXJlIGNvbmRpdGlvbiB1bnRpbCByZXNldC4KPj4gPgo+PiA+IEFsc28gY2xl
YXIgRFdfVlJfTUlJX0FOX0lOVFJfU1RTIGluIHhwY3NfY29uZmlnX2FuZWdfYzM3X3NnbWlpKCkg
YmVmb3JlCj4+ID4gc3RhcnRpbmcgQU4sIG1hdGNoaW5nIHdoYXQgeHBjc19jb25maWdfYW5lZ19j
MzdfMTAwMGJhc2V4KCkgYWxyZWFkeSBkb2VzLgo+PiA+IE9uIHRoZSBub24taW5iYW5kIHBhdGgg
dGhlIGZ1bmN0aW9uIG5vdyByZXR1cm5zIHRoZSByZXN1bHQgb2YgdGhhdCB3cml0ZQo+PiA+IGlu
c3RlYWQgb2YgdGhlIERJR19DVFJMMSBtb2RpZnkuCj4+ID4KPj4gPiBVcGRhdGUgdGhlIGNvbW1l
bnQgaW4geHBjc19jb25maWdfYW5lZ19jMzdfc2dtaWkoKSB0byBub3RlIHRoYXQgYWx0aG91Z2gK
Pj4gPiB0aGUgRGVzaWduV2FyZSBkYXRhYm9vayBzYXlzIEFOIHJlc3RhcnQgaXMgbm90IG5lZWRl
ZCBmb3IgTUFDIHNpZGUgU0dNSUksCj4+ID4gc29tZSBpbXBsZW1lbnRhdGlvbnMgKGUuZy4gUm9j
a2NoaXAgUkszNTY4KSByZXF1aXJlIGl0IHRvIHJlY292ZXIgdGhlCj4+ID4gbGluayBhZnRlciBh
IGRpc2Nvbm5lY3QuCj4+ID4KPj4gPiBUaGlzIGlzIG5vdCBhIGZpeCBmb3IgYW4gZXhpc3Rpbmcg
bWFpbmxpbmUgcGxhdGZvcm06IHRoZSBhZmZlY3RlZAo+PiA+IHBsYXRmb3JtIChSSzM1NjggWFBD
UykgaXMgaW50cm9kdWNlZCBsYXRlciBpbiB0aGUgc2FtZSBzZXJpZXMuCj4+ID4KPj4gPiBUZXN0
ZWQtYnk6IEppYXdlbiBXdSA8amlhd2Vud3VAdHJ1c3RuZXRpYy5jb20+Cj4+ID4gVGVzdGVkLWJ5
OiBNYXhpbWUgQ2hldmFsbGllciA8bWF4aW1lLmNoZXZhbGxpZXJAYm9vdGxpbi5jb20+Cj4+ID4g
U2lnbmVkLW9mZi1ieTogQ29pYSBQcmFudCA8Y29pYXByYW50QGdtYWlsLmNvbT4KPj4gPiAtLS0K
Pj4KPj4gSGkgQ29pYSwKPj4KPj4gdGhpcyBwYXRjaCwgbm93IGNvbW1pdCBlNDIzMjk5NDVkMTYg
aW4gdjcuNCwgc2VlbXMgdG8gYnJlYWsgbGluawo+PiBkZXRlY3Rpb24gb24gSW50ZWwgbUdiRSAo
ZHdtYWMtaW50ZWwpIHdpdGggYW4gU0dNSUkgUEhZIGJlaGluZCB0aGUKPj4gWFBDUy4KPj4KPj4g
TXkgaGFyZHdhcmUgcmVwb3J0cyB0aGUgZGV2aWNlIHdpdGg6Cj4+Cj4+ICAgaW50ZWwtZXRoLXBj
aSAwMDAwOjAwOjFlLjQgZW5vMzogY29uZmlndXJpbmcgZm9yIGluYmFuZC9zZ21paSBsaW5rIG1v
ZGUKPj4KPj4gU3ltcHRvbTogd2l0aCB0aGUgY2FibGUgcGx1Z2dlZCBpbiBhdCBib290LCB0aGUg
aW50ZXJmYWNlIG5ldmVyIGNvbWVzCj4+IHVwLiBUaGUgUEhZIHJlcG9ydHMgbGluaywgYnV0IHRo
ZSBYUENTIGRvZXNuJ3QsIHNvIHBoeWxpbmsga2VlcHMgdGhlCj4+IGxpbmsgZG93bi4gVW5wbHVn
Z2luZyBhbmQgcmVwbHVnZ2luZyB0aGUgY2FibGUgYnJpbmdzIHRoZSBsaW5rIHVwLgo+PiB2Ny4z
IHdvcmtzIGZpbmUsIHJldmVydGluZyBlNDIzMjk5NDVkMTYgb24gdG9wIG9mIHY3LjQgZml4ZXMg
aXQuCj4+Cj4+IE15IHVuZGVyc3RhbmRpbmcgb2Ygd2hhdCBoYXBwZW5zOgo+Pgo+PiAxLiB4cGNz
X2NvbmZpZ19hbmVnX2MzN19zZ21paSgpIG5vdyBjbGVhcnMgRFdfVlJfTUlJX0FOX0lOVFJfU1RT
IGFuZAo+PiAgICBzZXRzIEJNQ1JfQU5SRVNUQVJUIHdoZW4gcGh5bGlua19zdGFydCgpIGNvbmZp
Z3VyZXMgdGhlIFBDUy4gQmVmb3JlLAo+PiAgICBpZiB0aGUgUEhZJ3MgY29wcGVyIGxpbmsgd2Fz
IGFscmVhZHkgdXAgKGUuZy4gZnJvbSBmaXJtd2FyZSksIHRoZQo+PiAgICByZXN1bHQgb2YgdGhl
IGxhc3QgU0dNSUkgQU4gc3RheWVkIGluIHRoYXQgcmVnaXN0ZXIgYW5kIHRoZSBYUENTCj4+ICAg
IHJlcG9ydGVkIGxpbmsgdXAuIE5vdyBpdCBpcyBjbGVhcmVkLCBhbmQgdGhlIFBIWSBhcHBhcmVu
dGx5IGRvZXNuJ3QKPj4gICAgc2VuZCBhIG5ldyBTR01JSSBjb25maWcgd29yZCB3aXRoIGxpbmsg
dXAgdW5sZXNzIGl0cyBjb3BwZXIgbGluawo+PiAgICBjaGFuZ2VzLiBTbyB0aGUgWFBDUyByZXBv
cnRzIGxpbmsgZG93biB1bnRpbCB0aGUgY2FibGUgaXMgcmVwbHVnZ2VkLgo+Pgo+PiAyLiB4cGNz
X2dldF9zdGF0ZV9jMzdfc2dtaWkoKSBub3cgcmVzdGFydHMgQU4gb24gZXZlcnkgcG9sbCB0aGF0
IHNlZXMKPj4gICAgbGluayBkb3duIHdpdGggQU5DTVBMVCBsYXRjaGVkLiBwaHlsaW5rX3Jlc29s
dmUoKSBjYWxscwo+PiAgICBwY3NfZ2V0X3N0YXRlKCkgdHdpY2UgaW4gYSByb3cgd2hlbiB0aGUg
bGluayBpcyBkb3duLCBhbmQgYSBsaW5rLXVwCj4+ICAgIHJlc3VsdCBjYW4gbGFuZCBiZXR3ZWVu
IHRoZSByZWFkIGFuZCB0aGUgY2xlYXIsIHNvIGl0IGNhbiBiZQo+PiAgICBjbGVhcmVkIGJlZm9y
ZSBpdCBpcyBldmVyIHNlZW4uCj4+Cj4+IFRoZSBjb21taXQgbWVzc2FnZSBzYXlzIHRoZSBEZXNp
Z25XYXJlIGRhdGFib29rIGRvZXNuJ3QgcmVxdWlyZSBhbiBBTgo+PiByZXN0YXJ0IGZvciBNQUMt
c2lkZSBTR01JSSBhbmQgdGhhdCB0aGlzIGlzIGFuIFJLMzU2OCBxdWlyay4gU2luY2UgdGhlCj4+
IGNoYW5nZSBhcHBsaWVzIHRvIGV2ZXJ5IFhQQ1MgdXNlciwgd291bGQgeW91IGJlIE9LIHdpdGgg
bWFraW5nIGl0Cj4+IG9wdC1pbj8gRm9yIGV4YW1wbGUsIGEgZmxhZyBzZXQgYnkgeHBjc19ya19j
cmVhdGUoKSAobGlrZQo+PiB4cGNzX2NvbmZpZ19lZWVfbXVsdF9mYWN0KCkpIHRoYXQgZ2F0ZXMg
Ym90aCB0aGUgSU5UUl9TVFMgY2xlYXIgaW4KPj4gY29uZmlnX2FuZWcgYW5kIHRoZSBBTlJFU1RB
UlQgY2FsbHMuCj4+Cj4+ICNyZWd6Ym90IGludHJvZHVjZWQ6IGU0MjMyOTk0NWQxNgo+Pgo+PiBU
aGFua3MsCj4+IEZsb3JpYW4KPj4KPgo+IEhpIEZsb3JpYW4sCj4KPiBBZ3JlZWQg4oCUIHRoYW5r
cyBmb3IgdGhlIHJlcG9ydCBhbmQgdGhlIGFuYWx5c2lzLgo+Cj4gV2hhdCdzIG9kZCBpcyB0aGF0
IFJvY2tjaGlwJ3Mgb3JpZ2luYWwgdmVuZG9yIGNvZGUgY29uZmlndXJlcyB0aGUgWFBDUwo+IGlu
c2lkZSBgZHdtYWMtcmtgIHdpdGhvdXQgbmVlZGluZyBwb2xsaW5nIG9yIGFuIGBBTlJFU1RBUlRg
IGF0IGFsbC4KPiBPbmNlIGl0J3Mgd2lyZWQgdGhyb3VnaCB0aGUgUENTIHN1YnN5c3RlbSwgdGhv
dWdoLCBsaW5rIHJlY292ZXJ5IGFmdGVyCj4gYSBkaXNjb25uZWN0IHNlZW1zIHRvIG5lZWQgaXQs
IHNvIHRoZSByb290IGNhdXNlIHN0aWxsIG5lZWRzIG1vcmUKPiBkaWdnaW5nLgo+Cj4gSW4gdGhl
IG1lYW50aW1lLCBnYXRpbmcgdGhpcyBiZWhpbmQgYSBxdWlyayBmbGFnLgo+Cj4gQXJlIHlvdSBw
bGFubmluZyB0byBzZW5kIGEgcGF0Y2ggZm9yIHRoaXM/IElmIG5vdCwgSSBjYW4gcHV0IG9uZQo+
IHRvZ2V0aGVyIGFuZCBzdWJtaXQgaXQgc29vbiB0byBmaXggdGhlIHJlZ3Jlc3Npb24uCj4KCkkg
dGhpbmsgeW91IGFyZSBtdWNoIGRlZXBlciBpbnRvIHRoZSBjb2RlIHRoYW4gSSBhbS4gSSB3b3Vs
ZCBoaWdobHkKYXBwcmVjaWF0ZSBpZiB5b3Ugd291bGQgdGFrZSBvdmVyLiBJIGNhbiBoYXBwaWx5
IG9mZmVyIHJldmlldyBhbmQgCnRlc3Rpbmcgb24gbXkgc2V0dXAuCgpUaGFua3MgZm9yIHRoZSBz
dXBlciBmYXN0IHJlcGx5IQoKRmxvcmlhbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tj
aGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
