Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6974C606A31C
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 07:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f95Q2YBH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0ZlZ9BW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+8NWqkUMNyEPFEY8Eh2PNp0VBBKDQYEUJszVR47LH7o=; b=f95Q2YBHvrAOlc8Jh/GU2XTias
	Trb9W+O+UKux/q9QEVvav/Wi+3HFkb2bBBj8c9XczzuHFsBTbLMsvrUoofSk9ZODCtotH3AsAxctB
	2xhetssb1ZKpIOKCjKxAw2w6aUgZRKkaOS7ERqp5vSinciiC7JQ0bwQsoeJGaP6pOUKEkiwE7ef4h
	AMdDPMLrzkCQAa/k58VZAFPpBipk9pfWv6M1MZwFHZ+t9N2D1o9QdkpadJ4hmgtYBnW6b9E73quu8
	2Y9tI75e/tKn58Z1f5ZHtaKWcFHbUbeEayOkr1a1WLeQeCbEB2Nmvh5ygWJiaP1FHD2gO/Zj5unKG
	Cx60g3Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwGf-00000003fIJ-1Fu4;
	Mon, 30 Nov 2026 07:57:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwGc-00000003fHp-3xBl;
	Mon, 30 Nov 2026 07:57:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 15C10605F0;
	Mon, 30 Nov 2026 07:57:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30F901F000C1;
	Mon, 30 Nov 2026 07:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796025461;
	bh=CVpG39z0sWKzx7BceQSPYDovD+oy9c1a4KP1k10jXNo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X0ZlZ9BWdpht2xrvW/GKtOYIMqaceKIBQfF4rWE7HWvoRKS2nKM7kXZFkq4UHsjsH
	 lSZwm966KI3D1vcddTTnLaZB2fGpxdaWlXvkQsXNiRoYgvjBQwdm/mJZXJYHbmCgRl
	 VoSVkLFU2eJZlS4wNaNliibicWFqRcObMTtnjuPMekK3P7H4wnKVEMFoBqseZnmqXN
	 o1NrfNOMA/cNAQO+sMcAkWQURxSGYE1vzR2Jl/tBPKf3GYh2N427qaJdb5kxFCCO0F
	 feKkYbs+uOQP+kgbZRrB2fVWhNPjmmUcNJSVmx8YpKgq2ZxKzf8beRAV3Hd1JXDgSv
	 Fqf31OLmrRPmQ==
Date: Mon, 30 Nov 2026 13:27:31 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Igor Velkov <iav@iav.lv>
Cc: Enrique =?utf-8?Q?Hern=C3=A1ndez?= Bello <ehbello@gmail.com>, 
	shawn.lin@rock-chips.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
	bhelgaas@google.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	heiko@sntech.de, dlemoal@kernel.org, devicetree@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] PCI: rockchip-host: Make the PERST# inactive
 delay configurable
Message-ID: <aw0rinzOKMPaQlPU@debian>
References: <20261104215848.2087944-1-ehbello@gmail.com>
 <20261104215848.2087944-3-ehbello@gmail.com>
 <179596114526.2288.5995800864070065544.b4-reply@b4>
 <20261129-rockchip-pcie-ltssm-order-1@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261129-rockchip-pcie-ltssm-order-1@iav.lv>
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

T24gU3VuLCBOb3YgMjksIDIwMjYgYXQgMDg6MjA6MzZQTSArMDIwMCwgSWdvciBWZWxrb3Ygd3Jv
dGU6Cj4gT24gMjAyNi0xMS0yOSAxOTozNSArMDUzMCwgTWFuaXZhbm5hbiBTYWRoYXNpdmFtIHdy
b3RlOgo+ID4gQmFzaWNhbGx5LCBJIGp1c3QgbW92ZWQgdGhlIExUU1NNIHN0YXJ0IGFmdGVyIFBF
UlNUIyBkZWFzc2VydCBhbmQgaW5jcmVhc2VkIHRoZQo+ID4gc3RhdHVzIGNoZWNrIHRvIDFzIGFz
IHBlciB0aGUgc3BlYy4KPiAKPiBUaGUgZGlmZiBkb2VzIG5vdCBtb3ZlIHRoZSBzdGFydCBvZiB0
cmFpbmluZzogcm9ja2NoaXBfcGNpZV9pbml0X3BvcnQoKQo+IGFscmVhZHkgc2V0cyBQQ0lFX0NM
SUVOVF9MSU5LX1RSQUlOX0VOQUJMRSBmb3IgdGhlIFJDLCBpbiB0aGUKPiBQQ0lFX0NMSUVOVF9D
T05GSUcgd3JpdGUgYmVmb3JlIHRoZSBjb3JlIHJlc2V0cyBhcmUgcmVsZWFzZWQuIFRoZSBtb3Zl
ZAo+IHdyaXRlIG9ubHkgc2V0cyB0aGUgYml0IGFnYWluLCBzbyB0aGUgMSBzIHRpbWVvdXQgaXMg
dGhlIG9ubHkgY2hhbmdlLgoKQWgsIEkgZGlkbid0IGxvb2sgaW50byB0aGUgaW1wbGVtZW50YXRp
b24gb2Ygcm9ja2NoaXBfcGNpZV9pbml0X3BvcnQoKS4gQnV0IGl0CmZlZWxzIHN1cGVyIHdlaXJk
IHRvIHN0YXJ0IHRoZSBMVFNTTSBpbiB0d28gc3VjY2Vzc2l2ZSBwbGFjZXMgd2l0aG91dCBhIGNv
bW1lbnQKaW4gdGhlIGNvZGUuCgo+IFRvIHN0YXJ0IHRyYWluaW5nIGFmdGVyIFBFUlNUIywgaW5p
dF9wb3J0KCkgd291bGQgaGF2ZSB0byBjbGVhciB0aGUgYml0Cj4gZm9yIHRoZSBSQyAoUENJRV9D
TElFTlRfTElOS19UUkFJTl9ESVNBQkxFKS4KPiAKPiBFbnJpcXVlLCBhIHRlc3Qgb24gdGhlIFJP
Q0sgUGkgNEMgdGhhdCBuZWVkcyBubyByZWdpc3RlciBjaGFuZ2U6Cj4gbW92ZSBtc2xlZXAoUENJ
RV9UX1BWUEVSTF9NUykgdG8gYmVmb3JlIHJvY2tjaGlwX3BjaWVfaW5pdF9wb3J0KCkuCj4gVGhl
IHB1bHNlIHN0YXlzIH4xMDAgbXMsIGJ1dCB0cmFpbmluZyBzdGFydHMgb25seSBqdXN0IGJlZm9y
ZSBQRVJTVCMKPiBpcyByZWxlYXNlZC4KPiAKClRoYXQgcmVkdWNlcyB0aGUgZGVsYXkgd2luZG93
LCB3aGljaCBjYW4gaGVscC4gQnV0IGlkZWFsbHksIExUU1NNIHNob3VsZCBiZQpzdGFydGVkIGFm
dGVyIFBFUlNUIyBkZWFzc2VydC4gQnV0IGRvaW5nIHNvIHdvdWxkIHJlcXVpcmUgc29tZSBjb2Rl
IHJlb3JnIGFuZApuZWVkIHRvIGVuc3VyZSB0aGF0IHRoZSBzZXF1ZW5jZSBtZW50aW9uZWQgaW4g
dGhlIGhhcmR3YXJlIG1hbnVhbCBpcyBub3QKZGlzdHVyYmVkLgoKUGVyaGFwcywgUm9ja2NoaXAg
Zm9sa3Mgc2hvdWxkIG1ha2Ugc3VjaCBhIGNoYW5nZT8KClNoYXduLCBjb21tZW50cz8KCi0gTWFu
aQoKLS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7g
r40KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2No
aXAK
