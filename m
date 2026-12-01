Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8647606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 12:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R8bCOYYe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=p0rZ0X1F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CMHCDilQKz2gzh0bEFEx8+5qQLvXI5k7P7iCxcL4+Q4=; b=R8bCOYYem41W/t99qWjtofiZB0
	e9U1fyVPejBTfrP8LryRVAbkwhIlKYzZSfdZCYCDN4DkgJnStxTwcfd6PrX7Ea9rfFPoXg/eW2Edw
	AJNSTdQK+VEHwWYiBOFhClNB050i1Ogf+lTgbN2zILGkBe74jWS+FVC0xtiUT8ow9Hk+djJt65xSg
	RWoSkx/snDmuTRPzlSLbYHJwEMdXaaOWqpYTbxepcn+fMBaArvTn6+jdEAGAWZ8gRawTbc6Rk4C/C
	ISTyigtL7oktDvsYawdxKeVngszXNHq6sETGV6ZOBI/Iw+2zTI/jOsKjoSuCZNi8NIHloJOB6QBrr
	hmInli/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMkC-00000007jLS-2gw9;
	Tue, 01 Dec 2026 12:14:00 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMk7-00000007jKI-1U0Z;
	Tue, 01 Dec 2026 12:13:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=61UpztRgpoe/BGZz3x+2WtMBhKApkMaNQdAx4keqekw=; b=p0rZ0X1FTatp8Bz20xIw7+Wk4b
	v4jmVo5dRewPcLPmKbLT+ceWZW6nGVaD3ggklsOqo7+O8LWBvZvbZ/6f5Eh1Srd4ejllXKrFolrb9
	tWdO8h8J5CCb+gF2J4xMxw23BYDe/m5vz0cQw7QoII7nkpXvWnVpboMDQ2HRbepgVvKJmlQrlEtd6
	Pa/g123pj3UApaiavA5fLNnZAWqdrk0GdazAjddht6c/iPdLQ+w/Q2BICdpYDfTuJqyQfBuSEYSIh
	Mpw8bBWL9v/ujdcTPzKUn4HAHWgvjWZPnsdUw17LmXrm9ISB5eflH1f15AQ+UJWHBd8RWPlgjl8sm
	SPwH4A4w==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Linus Walleij <linusw@kernel.org>, Ye Zhang <ye.zhang@rock-chips.com>,
 linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: [PATCH] pinctrl: rockchip: Check the error of the pmu syscon lookup
Date: Tue, 01 Dec 2026 13:13:46 +0100
Message-ID: <wdRXf87OSnWP0lH-2JSgAw@sntech.de>
In-Reply-To: <20261201113351.342509-1-a.s.protopopov@gmail.com>
References: <20261201113351.342509-1-a.s.protopopov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_041357_788928_F81CC3A6 
X-CRM114-Status: GOOD (  12.41  )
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

QW0gRGllbnN0YWcsIDEuIERlemVtYmVyIDIwMjYsIDEyOjMzOjQ5IE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQW50b24gUHJvdG9wb3BvdjoKPiBUaGUgc3lzY29uX3JlZ21h
cF9sb29rdXBfYnlfcGhhbmRsZV9vcHRpb25hbCgpIGZ1bmN0aW9uIHJldHVybnMgTlVMTAo+IG9u
bHkgd2hlbiB0aGUgcHJvcGVydHkgaXMgbWlzc2luZyAoLUVOT0RFVikuIE9uIG90aGVyIGVycm9y
cyBpdAo+IHJldHVybnMgYW4gZXJyb3IgcG9pbnRlci4gQmVmb3JlIGNvbW1pdCBkYmQyMzE3ZDdi
OWYgKCJwaW5jdHJsOgo+IHJvY2tjaGlwOiBBZGQgcmszNTA2IHBpbmN0cmwgc3VwcG9ydCIpIHRo
ZSBwcm9iZSByZXR1cm5lZCB0aGUgZXJyb3IKPiBvZiB0aGUgInJvY2tjaGlwLHBtdSIgbG9va3Vw
LiBOb3cgaXQgc3RvcmVzIHRoZSBlcnJvciBwb2ludGVyIGluCj4gaW5mby0+cmVnbWFwX3BtdS4g
VGhlIHBpbiBjb25maWd1cmF0aW9uIGNvZGUgdGhlbiB1c2VzIGFuIGVycm9yCj4gcG9pbnRlciBh
cyBhIHJlZ21hcCwgd2hpY2ggbGVhZHMgdG8gYW4gb29wcy4KPiAKPiBUaGUgbG9va3VwIG1heSBm
YWlsIHdpdGggYSBjb3JyZWN0IGRldmljZSB0cmVlIHRvbzogaXQgcmV0dXJucwo+IC1FUFJPQkVf
REVGRVIgd2hlbiB0aGUgaHdzcGlubG9jayBvZiB0aGUgc3lzY29uIG9yIHRoZSBkcml2ZXIgd2hp
Y2gKPiByZWdpc3RlcnMgaXRzIHJlZ21hcCBpcyBub3QgcHJvYmVkIHlldC4gUmV0dXJuIHRoZSBl
cnJvciBmcm9tIHRoZQo+IHByb2JlLCBzbyB0aGF0IGl0IGlzIHJldHJpZWQuCj4gCj4gRml4ZXM6
IGRiZDIzMTdkN2I5ZiAoInBpbmN0cmw6IHJvY2tjaGlwOiBBZGQgcmszNTA2IHBpbmN0cmwgc3Vw
cG9ydCIpCj4gU3VnZ2VzdGVkLWJ5OiBCam9ybiBIZWxnYWFzIDxiaGVsZ2Fhc0Bnb29nbGUuY29t
Pgo+IFNpZ25lZC1vZmYtYnk6IEFudG9uIFByb3RvcG9wb3YgPGEucy5wcm90b3BvcG92QGdtYWls
LmNvbT4KCkxvb2tlZCB1cCB0aGUgYmVoYXZpb3VyIG9mIHN5c2Nvbl9yZWdtYXBfbG9va3VwX2J5
X3BoYW5kbGVfb3B0aW9uYWwoKSwKc28gZm9yIHRoZSBjaGFuZ2UgaXRzZWxmOgoKUmV2aWV3ZWQt
Ynk6IEhlaWtvIFN0dWVibmVyIDxoZWlrb0BzbnRlY2guZGU+CgoKKGhhZCBhIGJpdCBvZiBmdW4s
IHJlbWVtYmVyaW5nIHRoYXQgdGhlIDJuZCBzeXNjb24gaGFuZGxpbmcgd2FzIHJlbW92ZWQKYnkg
Y29tbWl0IDk4ODRjMzMwZGQ4MCAoInBpbmN0cmw6IHJvY2tjaGlwOiBGaXggUkszNTA2IHBpbmN0
cmwgc3VwcG9ydCIpICkKClRoYW5rcwpIZWlrbwoKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgt
cm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
