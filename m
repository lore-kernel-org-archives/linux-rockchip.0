Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2201C606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 10:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iW7uEt/O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=dkim header.b=ozrs0B/Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:Cc:References:Message-Id
	:Date:Subject:Mime-Version:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2gisLWSazZoKu0BE43+slxPRrdv5mqQPNx1SOsCE41Q=; b=iW7uEt/OdGnEocri6JJ7EmkT6D
	/CAo5LKIZYJn7SITqKfadjD1giLUg9WFJISrrCjbRoO7U75YxU1DYDQpFMeJARcCgmTF5gzWijhOn
	s9qhf1zh9rTHQjnT5EY0qSxl7JsXM06doewGdF183mPqwAxWlR87DY1mkOZjJb/g80GYEIDWXU7FR
	DWIygszCeANbE31jM1elaSBcp+k/fuXQqFMbrHQRhsaNu0MtwV+YRRuQNgXehdkAN9efBgE+qosQB
	CB/1GKFpNriy3GF4Bm+8B2a7+Z69TrIdYFAimUqiFr3hipNDS+lUqXUSawGcCsSTROZkLHZuZhs80
	zj4xjTVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWh-00000007TLK-0hlR;
	Tue, 01 Dec 2026 10:55:59 +0000
Received: from mx.kappa-family.de ([2a02:c206:3015:147::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWd-00000007T8p-0ljh;
	Tue, 01 Dec 2026 10:55:57 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C9CC1894613;
	Tue, 01 Dec 2026 11:55:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=merkens.bayern;
	s=dkim; t=1796122544;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=g+dTPLNHdIjlDH74AzR4OlO/JZ5Z0euXuDjtRcZBfME=;
	b=ozrs0B/Yjh9ZmV2CUop9aay9bCLllODburWoQLPG7HvYv27c/VWG7+XkH571mcl5DhCSjf
	RpWIpkF8Sr6kB/LpaUhRRzrJZ+g8KLkkEIIeIf2yElyh7xtCW7IKqo5VjtwaxVCKfedASZ
	cqNp0BDkk1NanSjjUj5Psjz8FcjS1pE/EQNn/f+nG7OwVZWwduLgHcjrOcxf1OGx5iLzex
	JConk+NEHexvwK9tLSDFQlIQ0d8hqnhDMJYZeyLGwnmHRfu6Zhq8Btq24YhyiVRrvlrWDe
	T1tD9FBawCt8EIZVVfybtKpkRhdhRQyPf98d1QVtIIqpkHbGY3jiUr5LWf1+Mg==
From: Tobias Merkens <tobias@merkens.bayern>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 1/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi R2S
Date: Tue, 1 Dec 2026 11:55:29 +0100
Message-Id: <2998B5ED-59E8-4EA5-967A-027526B1ADCD@merkens.bayern>
References: <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
Cc: linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org
In-Reply-To: <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
To: =?utf-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
X-Mailer: iPhone Mail (24B156)
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_025555_658333_1F86DAF3 
X-CRM114-Status: GOOD (  20.68  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_DEVICE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGV5IEhlaWtvLAoKVGhhbmtzIGZvciB0aGUgcXVpY2sgcmVzcG9uc2UuCkkgaGF2ZSBhIGxvb2sg
YXQgbXkgbWFpbGVyIGFuZCBhbHNvIHRyeWluZyB0byBnZXQgYSBzaG9ydGVyIGNvbW1pdCBNZXNz
YWdlIGJ5IG15IHNlbGYuIApUaGVuIGkgd291bGQgc3VibWl0IGEgcGF0Y2ggYWdhaW4gYnV0IGZv
ciB0aGUgcmszMzI4LmR0c2kgCgpzb3JyeSBmb3IgdGhlIGluY29udmVuaWVuY2UsIGZpcnN0IHRp
bWUgZ2V0dGluZyBhbGwgdGhpbmtzIHRvZ2V0aGVyLgoKVG9iaWFzCgoKPiBBbSAwMS4xMi4yMDI2
IHVtIDEwOjQ5IHNjaHJpZWIgSGVpa28gU3TDvGJuZXIgPGhlaWtvQHNudGVjaC5kZT46Cj4gCj4g
77u/SGkgVG9iaWFzLAo+IAo+IEFtIE1vbnRhZywgMzAuIE5vdmVtYmVyIDIwMjYsIDE4OjQ2OjIw
IE1pdHRlbGV1cm9ww6Rpc2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgVG9iaWFzIE1lcmtlbnM6Cj4+
IE9uIGEgTmFub1BpIFIyUyB3aXRoIGEgVUhTLUkgU0QgY2FyZCBpbiBTRFIxMDQgbW9kZSwgdGhl
IGJvYXJkIGhhbmdzCj4+IGFmdGVyIGEgcmVib290IHVudGlsIHRoZSBwb3dlciBpcyByZW1vdmVk
LiBBZnRlciB0aGUgcmVib290IG9ubHkgdGhlIFNZUwo+PiBMRUQgbGlnaHRzIHVwLCBhbmQgdGhl
IGJvYXJkIGRvZXMgbm90IGFuc3dlciBvbiB0aGUgbmV0d29yay4KPj4gCj4+IFRoZSBjYXVzZSBp
cyBub3QgY29uZmlybWVkLCBidXQgdGhlIGxpa2VseSBleHBsYW5hdGlvbiBpcyB0aGF0IHRoZSBj
YXJkCj4+IGlzIHN0aWxsIGluIDEuOFYgc2lnbmFsbGluZyB3aGVuIHRoZSBTb0MgaXMgcmVzZXQu
IFRoZSBib290IFJPTSBhbmQKPj4gVS1Cb290IHRoZW4gY2Fubm90IHJlYWQgdGhlIGNhcmQsIGJl
Y2F1c2UgdGhleSBjb21tdW5pY2F0ZSB3aXRoIGl0IGF0Cj4+IDMuM1YuCj4+IAo+PiBDb21taXQg
M2M2Zjk4YjZlNjRlICgibW1jOiBjb3JlOiBBZGQgcG93ZXItb2ZmLWRlbGF5LXVzIHN1cHBvcnQi
KSBtYWtlcwo+PiB0aGUgZGVsYXkgYWZ0ZXIgc3dpdGNoaW5nIG9mZiB0aGUgY2FyZCBzdXBwbHkg
Y29uZmlndXJhYmxlLCBhbmQgaXRzCj4+IGRlZmF1bHQgaXMgMSBtcy4gU2V0IHRoZSBkZWxheSB0
byAxMCBtcyBzbyB0aGF0IHRoZSBjYXJkIGhhcyB0aW1lIHRvCj4+IGRpc2NoYXJnZSBiZWZvcmUg
dGhlIFNvQyBpcyByZXNldC4gVGhpcyBrZWVwcyB0aGUgVUhTIG1vZGVzIG9mIHRoZSBjYXJkCj4+
IGVuYWJsZWQuCj4+IAo+PiBPbiBvbmUgYm9hcmQgd2l0aCBvbmUgY2FyZCwgZXZlcnkgcmVib290
IGhhbmdzIHdpdGggdGhlIGRlZmF1bHQgZGVsYXksCj4+IGJ1dCBldmVyeSB0ZXN0ZWQgcmVib290
IHN1Y2NlZWRzIHdpdGggYSBkZWxheSBvZiAxLjUgbXMgb3IgbG9uZ2VyLiBUaGUKPj4gMTAgbXMg
aXMgYWJvdXQgc2V2ZW4gdGltZXMgdGhlIHNob3J0ZXN0IHNldHRpbmcgdGhhdCB3b3JrZWQuCj4+
IAo+PiBUaGUgZGV2aWNldHJlZSBjaGFuZ2UgYW5kIHRoaXMgY2hhbmdlbG9nIHdlcmUgd3JpdHRl
biB3aXRoIGFuIEFJCj4+IGFzc2lzdGFudCAoQ2xhdWRlLCBjbGF1ZGUtc29ubmV0LTUtNSkuIFRo
ZSBzdWJtaXR0ZXIgcmV2aWV3ZWQgYm90aC4KPj4gCj4+IFNpZ25lZC1vZmYtYnk6IFRvYmlhcyBN
ZXJrZW5zIDx0b2JpYXNAbWVya2Vucy5iYXllcm4+Cj4gCj4gRm9yIHRoYXQgYml0IG9mIGNoYW5n
ZXNldCwgdGhpcyBjb21taXQgbWVzc2FnZSBpcyB3YXkgdG9vIGxvbmcuCj4gUGxlYXNlIHRyeSB0
byB3cml0ZSB0aGlzIHlvdXJzZWxmIC0gd2F5IG11Y2ggc2hvcnRlci4KPiAKPiBBbHNvIHlvdXIg
bWFpbGVyIG1hbmdsZXMgbWVzc2FnZS1pZHMsIGJyZWFraW5nIHRocmVhZGluZyBhbmQgb25lLXBh
dGNoCj4gbWVzc2FnZXMgZG9uJ3QgbmVlZCBhIGNvdmVyLWxldHRlci4KPiAKPj4gLS0tCj4+IGFy
Y2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszMzI4LW5hbm9waS1yMnMuZHRzaSB8IDQgKysr
Kwo+PiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspCj4+IAo+PiBkaWZmIC0tZ2l0IGEv
YXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazMzMjgtbmFub3BpLXIycy5kdHNpIGIvYXJj
aC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazMzMjgtbmFub3BpLXIycy5kdHNpCj4+IGluZGV4
IDMwOGU1MjYuLmNjNTNhM2YgMTAwNjQ0Cj4+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9j
a2NoaXAvcmszMzI4LW5hbm9waS1yMnMuZHRzaQo+PiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRz
L3JvY2tjaGlwL3JrMzMyOC1uYW5vcGktcjJzLmR0c2kKPj4gQEAgLTI3LDMgKzI3LDcgQEAKPj4g
ICAgICAgIH07Cj4+ICAgIH07Cj4+IH07Cj4+ICsKPj4gKyZzZG1tYyB7Cj4+ICsgICAgcG93ZXIt
b2ZmLWRlbGF5LXVzID0gPDEwMDAwPjsKPj4gK307Cj4+IAo+IAo+IGlmIHRoaXMgaXMgbmVlZGVk
IHRvIGRpc2NoYXJnZSBjYXJkcyB0byBzdXJ2aXZlIHJlYm9vdHMsIHNvbWVob3cgcGFydCBvZgo+
IG1lIHRoaW5ncyBpZiB0aGF0IGlzIG1vcmUgYSBwcm9wZXJ0eSBmb3IgdGhlIHJrMzMyOC5kdHNp
LCBpbnN0ZWFkIG9mIGxhdGVyCj4gaGF2aW5nIGRvemVucyBvZiBvZiBwYXRjaGVzIGZvciBlYWNo
IGJvYXJkLCBhZnRlciBtb3JlIHBlb3BsZSBhY3R1YWxseQo+IGRpc2NvdmVyIHRoZSBpc3N1ZSBh
bmQgcG9zc2libGUgZml4Lgo+IAo+IEFmdGVyYWxsIG1vc3QgYm9hcmRzIGZvbGxvdyB0aGUgcmVm
ZXJlbmNlIGRlc2lnbiBhbmQgMTBtcyBvbiByZWJvb3QKPiAocHJvYmFibHkpIGRvbid0IHJlYWxs
eSBtYXR0ZXIgdGhhdCBtdWNoLgo+IAo+IAo+IEhlaWtvCj4gCj4gCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
