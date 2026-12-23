Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30FD606A333
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 16:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VRdph7ea;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCjEJ5Et
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MRvhWsLLRSnqLG/S1FdVjcpPdkQtQeXPVTzPIKn4w8c=; b=VRdph7eauSpvUpy/VShLfHJSMv
	VqhuBQsnN1mk3S7U4P3aiPWeuTyDuVyJDX1rwV6me4jhF9Em+mE2paJa25PCLE/4PUhBVH+cuj4iR
	HyknY3IG83WokuXCHRPbcu8pt278O5Wgi4jPZc5mg9LFQy8y10iZCZN7y7YLOmdGq24OPkDAM4Pdk
	In9c8ji8C9Fb4W5F1y02bxZ0kRpIZ5d58R0r2wXutBJt64mMnPykQd0fGvozXdZPQXAcFAcWGxbG3
	F+hIOmo3eppkwkY6HteTWtqFFOvfGpSgNec/gNwBhXiw+F0tQnO7XN13KM3VUv2rxLfeAOc0fVBXj
	u7xZ85zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPKq-0000000DpNk-46hv;
	Wed, 23 Dec 2026 16:37:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPKX-0000000DpJp-0Wyu;
	Wed, 23 Dec 2026 16:36:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BBF2E414B4;
	Wed, 23 Dec 2026 16:36:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85E781F000DA;
	Wed, 23 Dec 2026 16:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043804;
	bh=F+HGP/mg5yhSqJpb/cEUmMEalrwmdwknel/3W9VRQIk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HCjEJ5EtWHiTOuLIJ/A+wadIlBv4M8/GhcKQiKY9X6DmL+QZrHLhgL9Tt1gBbCJzc
	 fqOF2NVt3tk9F6OsTUP8g24nxKghnhMhWLC+zkNKYKzFePyP9GJ+CqDnrbIS+V04nS
	 rP3MNdRhNcMY9uDPP/uxhLVU2YOX5s+/b7z64me4D7BqdiycuQGOPXcYZ2QcrL35up
	 x809iIo/e+DY0xOz40B+Co4JLC16cPcWouoa9oTP6CAJieycNOBqKkeWPnE2O+Bd0k
	 GfJ0by2zILZlE4PreOMaCCiJJLdlhqZOMxplq6WL2D9JIqTSEUMAnZ/7lvBmtFRrvz
	 WqPzcLXkyN9xQ==
Date: Wed, 23 Dec 2026 22:06:34 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 05/10] phy: rockchip-samsung-dcphy: Move block-level
 setup to runtime resume
Message-ID: <ayv4g5XAhaPwzdrt@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-5-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204-dcphy-rx-v1-v9-5-fad1cfe7f536@gmail.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMTE6MTg6NTVBTSArMDgwMCwgSmFzb24gWWFuZyB3cm90
ZToKPiBUaGUgQVBCIHJlc2V0IGFuZCB0aGUgQklBUyByZWZlcmVuY2VzIGhhdmUgdG8gYmUgdHJl
YXRlZCBhcyBibG9jay1sZXZlbAo+IFsxXTogYm90aCB0aGUgdHJhbnNtaXR0ZXIgYW5kIHRoZSBy
ZWNlaXZlciBuZWVkIHRoZW0sIGFuZCB0aGV5IG9ubHkgaGF2ZQo+IHRvIGJlIHByb2dyYW1tZWQg
b25jZS4gVGhleSBhcmUgcHJvZ3JhbW1lZCBmcm9tIHRoZSB0cmFuc21pdHRlcidzCj4gcG93ZXIt
b24gcGF0aCB0b2RheS4KPiAKPiBBIGxhdGVyIGNoYW5nZSByZWdpc3RlcnMgb25lIHN0cnVjdCBw
aHkgZm9yIGVhY2ggb2YgdGhlbSwgYW5kIGEgc2Vjb25kCj4gY29uc3VtZXIgY29taW5nIHVwIHdv
dWxkIHRoZW4gcmVzZXQgdGhlIGJsb2NrIHVuZGVybmVhdGggYSBQSFkgdGhhdCBpcwo+IGFscmVh
ZHkgcnVubmluZy4KPiAKPiBQcm9ncmFtIHRoZW0gZnJvbSBydW50aW1lIHJlc3VtZSBpbnN0ZWFk
LCB3aGVyZSB3aGljaGV2ZXIgb2YgdGhlIHR3bwo+IGNvbWVzIHVwIGZpcnN0IGJyaW5ncyB0aGUg
YmxvY2sgdXAgYW5kIGEgc2Vjb25kIG9uZSBubyBsb25nZXIgcmVzZXRzIGl0Lgo+IAo+IFRoaXMg
cHV0cyB0aGUgQklBUyB3cml0ZXMgYWhlYWQgb2YgdGhlIHBlci1QSFkgcmVzZXQgYXNzZXJ0LCB3
aGVyZSB0aGUKPiBUUk0ncyB3b3JrZWQgZXhhbXBsZSBoYXMgdGhlbSBhZnRlciBbMV0uIFRoYXQg
aXMgc2FmZTogbmVpdGhlciBNX1JFU0VUTgo+IG5vciBTX1JFU0VUTiBjb3ZlcnMgdGhlIEJJQVMg
cmVnaXN0ZXJzLCBhbmQgdGhlIHZhbHVlcyB3cml0dGVuIGFyZSB0aG9zZQo+IHJlZ2lzdGVycycg
cmVzZXQgZGVmYXVsdHMuCj4gCj4gWzFdIFJLMzU4OCBUUk06IHNlY3Rpb25zIDIyLjQuMSAoYWRk
cmVzcyBtYXApLCAyMi40LjIgKHJlc2V0IHZhbHVlcyksCj4gICAgIDIyLjYuMS4yIChyZXNldCkg
YW5kIDIyLjYuNC4xIChELVBIWSB0cmFuc21pdHRlciBzdGFydC11cCkKPiAKPiBTaWduZWQtb2Zm
LWJ5OiBKYXNvbiBZYW5nIDxqYXNvbjk4MTY2QGdtYWlsLmNvbT4KClJldmlld2VkLWJ5OiBNYW5p
dmFubmFuIFNhZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29t
PgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCu
v+CuteCuruCvjQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1yb2NrY2hpcAo=
