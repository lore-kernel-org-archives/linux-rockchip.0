Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698F7606A338
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 16:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lk+9f9ba;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/hTduJn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yA7kXJFeYrH8Bj1KPtmdIvLDauEdMHDXliYHAUhoMLw=; b=lk+9f9baeVS+9XXUynZTh2/Jwv
	oIOJvWaW0p1NbrWUJd2f5c0WmWVJ931d1CByDidbWZT+tTmoVTxq0A+fF7O3O5x29VmHAjs5b+1zu
	A3KsORnpXNEm4aRNnnjBBntSmnzeoDXNsfQIknhZEVjcEOX0us4x2JWog+OCxGKmf9uOGUeAHxUIn
	9tCh3q+gCTBb9S5+sggzgubM6QdUg8Mlhi95s1618hNHiwORVsalhnUkQ9QfDeYV2TztSjFSbYt3R
	wyBerWevzMJ83i2Yvk5LLcBBPtz+bN2GqdAEPaB5EDc7GT6f0uji6H4F0Co3Sbk6ROkV6y62g66/H
	6HUGc03w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPWT-0000000Dr4L-0hs4;
	Wed, 23 Dec 2026 16:49:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPWQ-0000000Dr3l-4ADo;
	Wed, 23 Dec 2026 16:49:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 609B3418E1;
	Wed, 23 Dec 2026 16:49:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114591F000D9;
	Wed, 23 Dec 2026 16:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044542;
	bh=oD7BOkfihRWTHvYwo2u4Nnkjegj/Gjlvjvz1cFm/o2I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g/hTduJnfFonwfSn+m7bJK2jYCASVB6l/oybH6N5udIf4lf4QYwxoFZmENIcTo32i
	 dLbyAEAEldJVb6k2uSRrRdIi/jjI7wK1x7DcpkwdLqj6JPoSsZcsrIFZ43gbldJ0OK
	 jAN2dh9Cmw7uOXzG/QlZiGDUpkAe2ynR6MotybX9B4nCRtmbOGE3L7bcWvkZwlsMvJ
	 nhT1KTPLrLMgYv+q7hx9b+9opakbfWtuxBpW5QnDzz3Rr6igPoBDt8ymRcVvZFydMa
	 pE476aS/q4XcQUeCbSvMUORneEPHh/u1Z/6Ns+m/dp9SWr8Y0uvNC3Ks/eIKq2dUef
	 hVWJKiIq2l1+g==
Date: Wed, 23 Dec 2026 22:18:52 +0530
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
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
Message-ID: <ayv7V6zJ4fMbToWq@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMTE6MTg6NThBTSArMDgwMCwgSmFzb24gWWFuZyB3cm90
ZToKPiBUaGUgYmluZGluZyBub3cgc2VsZWN0cyB0aGUgUEhZIHdpdGggdGhlIGNlbGwgYW5kIHRo
ZSBtb2RlIG9mIHRoZSBibG9jawo+IHdpdGggdGhlIHBoeS10eXBlIHByb3BlcnR5IG9mIHRoZSBw
cm92aWRlci4gUmVhZCBwaHktdHlwZSBpbiBwcm9iZSwKPiBELVBIWSBieSBkZWZhdWx0Lgo+IAo+
IG9mX3hsYXRlKCkgcmV0dXJucyB0aGUgdHJhbnNtaXR0ZXIgZm9yIFBIWV9ESVJFQ1RJT05fVFgu
IFRoZSBkZXByZWNhdGVkCj4gUEhZX1RZUEVfRFBIWSBhbmQgUEhZX1RZUEVfQ1BIWSBzZWxlY3Qg
dGhlIHRyYW5zbWl0dGVyIGFzIHRvZGF5LCBzbwo+IGV4aXN0aW5nIERUcyBhcmUgdW5hZmZlY3Rl
ZC4KPiAKPiBBIHBoeS10eXBlIG90aGVyIHRoYW4gRC1QSFkgb3IgQy1QSFkgZmFpbHMgcHJvYmUu
IEEgZGVwcmVjYXRlZCBjZWxsCj4gdmFsdWUgdGhhdCBkb2VzIG5vdCBtYXRjaCBwaHktdHlwZSBn
ZXRzIGEgd2FybmluZywgYW5kIHRoZSB0cmFuc21pdHRlcgo+IHRoZW4gcmVmdXNlcyB0byBwb3dl
ciBvbiwgYXMgaW4gQy1QSFkgbW9kZSB0b2RheS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBKYXNvbiBZ
YW5nIDxqYXNvbjk4MTY2QGdtYWlsLmNvbT4KPiBSZXZpZXdlZC1ieTogTWljaGFlbCBSaWVzY2gg
PG1pY2hhZWwucmllc2NoQGNvbGxhYm9yYS5jb20+Cj4gVGVzdGVkLWJ5OiBRdWVudGluIFNjaHVs
eiA8cXVlbnRpbi5zY2h1bHpAY2hlcnJ5LmRlPiAjIFJLMzU4OCBUaWdlciBDU0kxIDItbGFuZSBJ
TVgyMTksIENTSTAgMi1sYW5lIE9WNTY3NStEU0kKPiAtLS0KPiAgZHJpdmVycy9waHkvcm9ja2No
aXAvcGh5LXJvY2tjaGlwLXNhbXN1bmctZGNwaHkuYyB8IDMyICsrKysrKysrKysrKysrKysrKy0t
LS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAyNSBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQo+
IAo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc2Ftc3Vu
Zy1kY3BoeS5jIGIvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNhbXN1bmctZGNw
aHkuYwo+IGluZGV4IDc1MTdjZjRkNDA2OC4uZWUxYzhmNTIxOWFlIDEwMDY0NAo+IC0tLSBhL2Ry
aXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zYW1zdW5nLWRjcGh5LmMKPiArKysgYi9k
cml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc2Ftc3VuZy1kY3BoeS5jCj4gQEAgLTMw
OSw2ICszMDksNyBAQCBzdHJ1Y3Qgc2Ftc3VuZ19taXBpX2RjcGh5IHsKPiAgCXN0cnVjdCByZXNl
dF9jb250cm9sICpncmZfYXBiX3JzdDsKPiAgCXN0cnVjdCBzYW1zdW5nX21pcGlfcGh5IHR4Owo+
ICAJdTggdHlwZTsKPiArCWJvb2wgbGVnYWN5X21pc21hdGNoOwoKSG93IGFib3V0ICd0eXBlX21p
c21hdGNoJyBvciBzb21ldGhpbmcgbW9yZSBkZXNjcmlwdGl2ZT8KCi0gTWFuaQoKLS0gCuCuruCu
o+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1h
aWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
