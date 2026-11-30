Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701A5606A329
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 09:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yQJ6zGOR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBEw/6jE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wlgkklGr7XHUCdXTyQ65RsRFbgTpOBrF19zyjs5Q318=; b=yQJ6zGORLm9c75l9Qb0YLNZajn
	Gk/pnzli9kZ7PTltzXiwr/lqnNXU6dZ+h3v9RnXfo3abanhIOWcse9Sn3ZvTrEGUQ1zSR+127a1nB
	cBSKrIg5Oj2pfYC1xURQkZxNapPoFjWEVhB6WwjBdQYklwn0YfOWT81D42WRB+62AquMQjKOyIS0O
	rCeM+EM7sNFTLE+rv124LSMXMarbqBsD6Qsr6Hn6FTIuTM/aVIPKAErok6kHFcMPzOvJiu68o2i7u
	cgz0uZ55iHJbn+7bf5mO7sYU3bVyiByu/zr9TT5PKGZQ2CC0/0VCDaGWpfuP44qh/kI0RlIBguN5E
	B4s9MLyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxU4-00000003uHL-0CaR;
	Mon, 30 Nov 2026 09:15:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxU2-00000003uGr-2NxH;
	Mon, 30 Nov 2026 09:15:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DD074439D;
	Mon, 30 Nov 2026 09:15:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5BD81F00897;
	Mon, 30 Nov 2026 09:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796030138;
	bh=H+2eGXeIkyaBX8xukhbNqA7RqnweRy8BJMqbctpSt6M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UBEw/6jEFzi4aav/UqOg+JH82oa3vZraJIsdeIHzKsq2whhC0hmuoSlISLhkISq8D
	 utCdZDzwE7tKxDChTzZGGEKHn+Df7b96FRyTaO3cIOy0tCZQ9lfdaPk+dB0/3opbY0
	 C/0Z40QfaZsUiBsioh3xFIQjEJQFOjQaV84hXf1oxCkQ/yzjl6u7tpJpc70m/5CJWM
	 qmRlqEVXehPMxfDwv/xWNdYOAvSc/o5cZLwMJy/O1dCVhHVmMXEvcdjrZFOle7dnjF
	 tmY0G/sDbnEv2HitW/mVdTrrhMGXlzrGwHD066ReHfQHgsYEmv2tEiE0CQISP0wxdi
	 HlIqHNCvs6oCQ==
Date: Mon, 30 Nov 2026 14:45:28 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Igor Velkov <iav@iav.lv>, 
	Enrique =?utf-8?Q?Hern=C3=A1ndez?= Bello <ehbello@gmail.com>, lpieralisi@kernel.org, kwilczynski@kernel.org, 
	bhelgaas@google.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	heiko@sntech.de, dlemoal@kernel.org, devicetree@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] PCI: rockchip-host: Make the PERST# inactive
 delay configurable
Message-ID: <aw0-hafLlJUhT7nQ@debian>
References: <20261104215848.2087944-1-ehbello@gmail.com>
 <20261104215848.2087944-3-ehbello@gmail.com>
 <179596114526.2288.5995800864070065544.b4-reply@b4>
 <20261129-rockchip-pcie-ltssm-order-1@iav.lv>
 <aw0rinzOKMPaQlPU@debian>
 <5b757016-3926-4123-a02b-d7348448b535@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5b757016-3926-4123-a02b-d7348448b535@rock-chips.com>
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDQ6NDA6MjhQTSArMDgwMCwgU2hhd24gTGluIHdyb3Rl
Ogo+IOWcqCAyMDI2LzExLzMwIOaYn+acn+S4gCAxNTo1NywgTWFuaXZhbm5hbiBTYWRoYXNpdmFt
IOWGmemBkzoKPiA+IE9uIFN1biwgTm92IDI5LCAyMDI2IGF0IDA4OjIwOjM2UE0gKzAyMDAsIEln
b3IgVmVsa292IHdyb3RlOgo+ID4gPiBPbiAyMDI2LTExLTI5IDE5OjM1ICswNTMwLCBNYW5pdmFu
bmFuIFNhZGhhc2l2YW0gd3JvdGU6Cj4gPiA+ID4gQmFzaWNhbGx5LCBJIGp1c3QgbW92ZWQgdGhl
IExUU1NNIHN0YXJ0IGFmdGVyIFBFUlNUIyBkZWFzc2VydCBhbmQgaW5jcmVhc2VkIHRoZQo+ID4g
PiA+IHN0YXR1cyBjaGVjayB0byAxcyBhcyBwZXIgdGhlIHNwZWMuCj4gPiA+IAo+ID4gPiBUaGUg
ZGlmZiBkb2VzIG5vdCBtb3ZlIHRoZSBzdGFydCBvZiB0cmFpbmluZzogcm9ja2NoaXBfcGNpZV9p
bml0X3BvcnQoKQo+ID4gPiBhbHJlYWR5IHNldHMgUENJRV9DTElFTlRfTElOS19UUkFJTl9FTkFC
TEUgZm9yIHRoZSBSQywgaW4gdGhlCj4gPiA+IFBDSUVfQ0xJRU5UX0NPTkZJRyB3cml0ZSBiZWZv
cmUgdGhlIGNvcmUgcmVzZXRzIGFyZSByZWxlYXNlZC4gVGhlIG1vdmVkCj4gPiA+IHdyaXRlIG9u
bHkgc2V0cyB0aGUgYml0IGFnYWluLCBzbyB0aGUgMSBzIHRpbWVvdXQgaXMgdGhlIG9ubHkgY2hh
bmdlLgo+ID4gCj4gPiBBaCwgSSBkaWRuJ3QgbG9vayBpbnRvIHRoZSBpbXBsZW1lbnRhdGlvbiBv
ZiByb2NrY2hpcF9wY2llX2luaXRfcG9ydCgpLiBCdXQgaXQKPiA+IGZlZWxzIHN1cGVyIHdlaXJk
IHRvIHN0YXJ0IHRoZSBMVFNTTSBpbiB0d28gc3VjY2Vzc2l2ZSBwbGFjZXMgd2l0aG91dCBhIGNv
bW1lbnQKPiA+IGluIHRoZSBjb2RlLgo+ID4gCj4gCj4gTG9va2luZyBiYWNrIHRocm91Z2ggdGhl
IGdpdCBoaXN0b3J5LCB0aGlzIGFwcGVhcnMgdG8gYmUgYSBsZWZ0b3ZlciBmcm9tCj4gdGhlIHJl
d29yayB0aGF0IGFkZGVkIEVQIHN1cHBvcnQuIEluIHByYWN0aWNlLCByb2NrY2hpcF9wY2llX2lu
aXRfcG9ydCgpCj4gc2hvdWxkIG5vdCBlbmFibGUgTFRTU00sIHRoYXQgY2FsbCBjYW4gc2ltcGx5
IGJlIHJlbW92ZWQuIFRoZSBMVFNTTQo+IGVuYWJsZSBpbiByb2NrY2hpcF9wY2llX2hvc3RfaW5p
dF9wb3J0KCkgY291bGQgdGhlbiBiZSBtb3ZlZCB0byBhZnRlcgo+ICNQRVJTVCBpcyBkZWFzc2Vy
dGVkLgo+IAoKVGhhbmtzIGZvciBjb25maXJtaW5nLiBJIGJlbGlldmUgRW5yaXF1ZSBjYW4gc3Vi
bWl0IGEgcGF0Y2ggZm9yIHRoaXMuCgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPg
rqngr40g4K6a4K6k4K6+4K6a4K6/4K614K6u4K+NCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgt
cm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
