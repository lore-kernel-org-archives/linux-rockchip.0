Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3A4606A323
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 17:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AgW+nVcF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=d+okpkvl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6NwcZlCnHrs70Ntjhvdv61IO0gfolDcvsf6WGFogktg=; b=AgW+nVcFxcMemP96GqIFIbEEhL
	Ti4NOyKuMBUuGvyJx9ufb9CNGhhd07MxBt4+3BHf+MW/w52c49rVCPB9C1iL4MSlzAvW3D3o5jR0t
	KQA3b6fVlirNSgCADIdWmSwgPJ2YmIUVPvKufoOT6dSePNGiziz61dJ8zycuQxMEfy/FAj+7QlNa3
	iIsP+mljOiwGhG7Lq/LPPzlm5xMNTbIcBpeOer1fvs8vBc4itYNlkuUW8oMRaiuEBLwrdQ6hGWYFd
	/A2WjzlTpulWK9U2XM8Go1o/S/EakTX74IumI/ZptqqBFntCREYL93J+0Dmn0+OJezNDaRfLROr1V
	xj29Sgvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiSS-00000002HuL-3eSe;
	Sun, 29 Nov 2026 17:13:00 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiSR-00000002Htc-0krx;
	Sun, 29 Nov 2026 17:13:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=GuPGXfTX3Ju+pBwD8YWKXfH5MHBYnePqcs0cVcgEW5M=; b=d+okpkvlnQ/nbib0Z7vOSFvjPO
	fDiLIwt9XpM+/MowW8QXGKMk3my23Q+dHklKRi7Dun803u2xtxB+IbHWtmN0paOYN78HTioa+9Rfy
	YlCh8hJpM/PLQUWG4acw/vvTCJlJNL8CjUA8sfmA5tFf8HbYwCrh4LeaJW00o4hGxvYjCXtIaA3kM
	KOpz4V0thOA25yZoYfU7VcVLSLKCDv6BAFYThJiqy6B5vkmvk6IYKXJ5tfxFX55ca5oFfylacOi3/
	1U5zqg7LnFP1qE1HCwG7Hgu2sbTmmTBpJw2V+neMIxDLVu16Shr+FzXdR/0O/fB9MSdwWELuoJodC
	FRXOT5KQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, aiyengar1990@gmail.com
Cc: linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: rockchip: samsung-hdptx: Power down the lanes on
 phy_power_off()
Date: Sun, 29 Nov 2026 18:12:52 +0100
Message-ID: <53_xeZk5SIWsPxtDV7trpA@sntech.de>
In-Reply-To: <20261110-hdptx-lanes-pwroff-v1-1-c2f85b7e06a4@gmail.com>
References: <20261110-hdptx-lanes-pwroff-v1-1-c2f85b7e06a4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_091259_222235_87628315 
X-CRM114-Status: GOOD (  15.97  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRGllbnN0YWcsIDEwLiBOb3ZlbWJlciAyMDI2LCAwODoxNjo0MSBNaXR0ZWxldXJvcMOkaXNj
aGUgTm9ybWFsemVpdCBzY2hyaWViIEFydW4gSXllbmdhciB2aWEgQjQgUmVsYXk6Cj4gRnJvbTog
QXJ1biBJeWVuZ2FyIDxhaXllbmdhcjE5OTBAZ21haWwuY29tPgo+IAo+IFNpbmNlIHRoZSBQSFkg
YmVjYW1lIGEgY2xvY2sgcHJvdmlkZXIsIHJrX2hkcHR4X3BoeV9wb3dlcl9vZmYoKSBkb2VzCj4g
bm90aGluZyBidXQgZHJvcCB0aGUgc2hhcmVkIHVzYWdlIGNvdW50LCBhbmQgdGhlIFBIWSBpcyBv
bmx5IHJlYWxseQo+IGRpc2FibGVkIHdoZW4gdGhhdCBjb3VudCByZWFjaGVzIHplcm8uICBUaGUg
Y291bnQgaXMgYWxzbyBoZWxkIGJ5IGV2ZXJ5Cj4gY2xvY2sgY29uc3VtZXIgb2YgdGhlIFBIWSBQ
TEwsIHNvIHdpdGggYSBjbG9jayByZWZlcmVuY2Ugb3V0c3RhbmRpbmcKPiB0aGUgbGFuZXMga2Vl
cCBkcml2aW5nIHRoZSBsaW5rIGFmdGVyIHRoZSBIRE1JIGNvbnRyb2xsZXIgaGFzIGFza2VkIGZv
cgo+IHRoZSBQSFkgdG8gYmUgcG93ZXJlZCBvZmYuCj4gCj4gT24gUkszNTg4IGEgY2xvY2sgcmVm
ZXJlbmNlIGlzIGFsbW9zdCBhbHdheXMgb3V0c3RhbmRpbmc6IHRoZSBWT1AgbGlzdHMKPiB0aGUg
UEhZIGNsb2NrIGFtb25nIGl0cyBjbG9ja3Mgc28gaXQgY2FuIHNvdXJjZSBpdHMgRENMSyBmcm9t
IGl0LCBhbmQKPiB0aGUgUm9ja2NoaXAgcG93ZXIgZG9tYWluIGRyaXZlciBwdXRzIGV2ZXJ5IGNs
b2NrIG9mIGEgZGV2aWNlIHVuZGVyCj4gcG1fY2xrLCB3aGljaCBwcmVwYXJlcyB0aGUgUEhZIGNs
b2NrIChpLmUuIGJ1bXBzIHRoZSB1c2FnZSBjb3VudCkKPiB3aGVuZXZlciB0aGUgVk9QIGlzIHJ1
bnRpbWUgYWN0aXZlLiAgQXMgc29vbiBhcyBhbnkgb3RoZXIgdmlkZW8gcG9ydCBpcwo+IGluIHVz
ZSwgZS5nLiBhIERQIG91dHB1dCwgc3dpdGNoaW5nIHRoZSBIRE1JIENSVEMgb2ZmIHRoZXJlZm9y
ZSBsZWF2ZXMKPiB0aGUgSERNSSBsYW5lcyBlbmFibGVkIGFuZCB0aGUgVE1EUyBjbG9jayBvbiB0
aGUgY2FibGUsIHNvIHRoZSBzaW5rCj4gbmV2ZXIgc2VlcyB0aGUgbGluayBnbyBhd2F5LiAgVGhl
IGxhbmVzIHN0YXkgb24gdW50aWwgdGhlIHdob2xlIFZPUAo+IGdvZXMgdG8gcnVudGltZSBzdXNw
ZW5kLgo+IAo+IFRoZSBsYW5lcyBiZWxvbmcgdG8gdGhlIFBIWSBjb25zdW1lciBhbG9uZSwgd2hl
cmVhcyB0aGUgUExMIGlzIHNoYXJlZAo+IHdpdGggdGhlIGNsb2NrIGNvbnN1bWVycy4gIEhlbmNl
IGRpc2FibGUgdGhlIGxhbmUgb3V0cHV0IGFuZCBob2xkIHRoZQo+IGxhbmVzIGluIHJlc2V0IGlu
IHJrX2hkcHR4X3BoeV9wb3dlcl9vZmYoKSByZWdhcmRsZXNzIG9mIHRoZSB1c2FnZQo+IGNvdW50
LCBhbmQga2VlcCBsZWF2aW5nIHRoZSBQTEwgdG8gdGhlIGNvdW50LiAgVGhpcyBpcyB0aGUgc3Rh
dGUgdGhlCj4gUEhZIGlzIGluIGJldHdlZW4gUExMIGFuZCBsYW5lIGJyaW5nLXVwIGFueXdheSwg
YW5kIHRoZSBuZXh0Cj4gcmtfaGRwdHhfcGh5X3Bvd2VyX29uKCkgcmVzdG9yZXMgdGhlIGxhbmVz
IHRocm91Z2ggdGhlIHJlZ3VsYXIKPiBya19oZHB0eF9wb3N0X2VuYWJsZV9sYW5lKCkgcGF0aCwg
c28gbm8gYWRkaXRpb25hbCBQTEwgcmUtaW5pdCBpcwo+IG5lZWRlZC4gIFRoZSB2ZW5kb3IgZHJp
dmVyIGRvZXMgdGhlIHNhbWU6IGl0cyBwb3dlcl9vZmYgY2FsbGJhY2sgb25seQo+IGNsZWFycyB0
aGUgbGFuZSBlbmFibGUgYml0cywgbGVhdmluZyB0aGUgUExMIHRvIHRoZSBjbG9jayByZWZjb3Vu
dC4KPiAKPiBUaGUgRFAgbW9kZSBpcyBsZWZ0IHVudG91Y2hlZDogaXRzIFBMTCBpcyBub3QgZXhw
b3NlZCBhcyBhIGNsb2NrIGFuZAo+IHRoZSBsYW5lcyBhcmUgdG9ybiBkb3duIGJ5IHJrX2hkcHR4
X2RwX3Jlc2V0KCkgZnJvbSB0aGUgdXNhZ2UgY291bnQuCj4gCj4gRml4ZXM6IGM0YjA5YzU2MjA4
NiAoInBoeTogcGh5LXJvY2tjaGlwLXNhbXN1bmctaGRwdHg6IEFkZCBjbG9jayBwcm92aWRlciBz
dXBwb3J0IikKPiBTaWduZWQtb2ZmLWJ5OiBBcnVuIEl5ZW5nYXIgPGFpeWVuZ2FyMTk5MEBnbWFp
bC5jb20+CgpSZXZpZXdlZC1ieTogSGVpa28gU3R1ZWJuZXIgPGhlaWtvQHNudGVjaC5kZT4KCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9j
a2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
