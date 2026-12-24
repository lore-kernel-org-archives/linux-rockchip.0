Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761D5606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 07:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WoN3Kw7a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKskrE3q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dtXljsHLvjq9gV2vhWwfMHrlqSgdd5fuF1aXApPlbx8=; b=WoN3Kw7a+6cXaNoqUaCFJq7d+o
	wSAb68SxiPMnsjIsC9RTRSqUXgCTzkifGf9bW0mph+dj8l0WUbVcIWU+U/IBDlTIRMpjAZkfgSNOL
	qmrALK7CDasT3aZokmKPBQFRu01JV3J3s4WUVrwzctyfXcUKS6Ms0H2ojX/9qrIC7vP2op0uMyxwI
	BiW3FzwWmRd9josrojQqCpP3NhVLX9Jv1tMcoYN7Hf5j+HUIZvJI7i0bziXiFOcxE8nqyuNJtqBmW
	rYo4Wf9EgsceclvJCboQ1+Qc5wQfQDX0lGAUCZhuB32MoWW4ofDCgMQ8+YmNAr4KDk36xZrebWObR
	6I1I70jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdHu-0000000EcBD-03n5;
	Thu, 24 Dec 2026 07:30:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdHr-0000000EcAh-1kcH;
	Thu, 24 Dec 2026 07:30:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C800D4097E;
	Thu, 24 Dec 2026 07:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F51E1F000D9;
	Thu, 24 Dec 2026 07:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798097454;
	bh=SFc05MqFFS0hNajyU6mDDUqpKEqQSeWOFYaha29NM8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IKskrE3qMM2cY2pQjiJg7AIhK16I59ZSHR/6PaBTnx2il6er6VumqZnZhQa5O/TCT
	 ylFiMf0mZs0D4W6xpqlOA0JIpNjK8N+T7vYGLGP+sX8btVV4asG8Zp566SzP0SXABv
	 LSE3HJ8pMJl+QelYAxmlc70at+XyqZXkfUb67YH4s3R4UbWcHSC9A3CT5XIVSUQsds
	 X6qEiCzfFh4oLfBcYNmgfYSlyAhKnWGQI59Ly/88fVJiYP5lNI+uV7Dau4m5gDdk5n
	 cDCz3u1PXp1tFf+47KoCVfeic8Bv29NQ5dBwc0Iwp6WtHMDq6fXuIn99OKLcMgvykO
	 u1s2MITbMPVfA==
Date: Thu, 24 Dec 2026 13:00:44 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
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
Message-ID: <ayzJz1ROTuDeNhDG@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
 <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMjQsIDIwMjYgYXQgMTE6NDU6MjVBTSArMDgwMCwg5qWK5pm65oiQIHdyb3Rl
Ogo+IEhpIE1hbmksCj4gCj4gT24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMTA6MTg6NTJQTSArMDUz
MCwgTWFuaXZhbm5hbiBTYWRoYXNpdmFtIHdyb3RlOgo+ID4gPiArIGJvb2wgbGVnYWN5X21pc21h
dGNoOwo+ID4KPiA+IEhvdyBhYm91dCAndHlwZV9taXNtYXRjaCcgb3Igc29tZXRoaW5nIG1vcmUg
ZGVzY3JpcHRpdmU/Cj4gCj4gVGhlIGRlc2lnbiBjb21lcyBmcm9tIHRoZSB2NSBkaXNjdXNzaW9u
IFsxXTogcGh5LXR5cGUgZGVmYXVsdHMgdG8gRC1QSFkKPiBzbyB0aGF0IHRoZSBleGlzdGluZyBE
VFMgZG8gbm90IG5lZWQgYW55IGNoYW5nZS4KPiAKPiBUaGlzIGlzIGFsc28gd2hhdCBsZWFkcyB0
byB0aGUgbWlzbWF0Y2ggY2FzZTogYSBuZXcgRFRTIHRoYXQgdXNlcyB0aGUKPiBQSFlfVFlQRV9D
UEhZIGNlbGwgd2l0aG91dCBzZXR0aW5nIHBoeS10eXBlLgo+IAo+IEkgd291bGQgcHJlZmVyIHRv
IGtlZXAgImxlZ2FjeSIgaW4gdGhlIG5hbWUsIHNvIHRoYXQgYW55b25lIHJlYWRpbmcKPiBvbmx5
IHRoZSBkcml2ZXIgY2FuIHRlbGwgdGhlIG1pc21hdGNoIGNvbWVzIGZyb20gbWl4aW5nIHRoZSBv
bGQgYW5kCj4gbmV3IGZvcm1zLCBhbmQgc3dpdGNoIHRvIHRoZSBuZXcgZm9ybSBieSBzZXR0aW5n
IHBoeS10eXBlIGFuZCB0aGUKPiBkaXJlY3Rpb24uCj4gCj4gSG93IGFib3V0IGxlZ2FjeV90eXBl
X21pc21hdGNoPyBJdCBrZWVwcyBib3RoIG1lYW5pbmdzOiB0aGUgbWlzbWF0Y2gKPiBjb21lcyBm
cm9tIHRoZSBvbGQgY2VsbCwgYW5kIGl0IGlzIGEgdHlwZSBtaXNtYXRjaC4KPiAKCidsZWdhY3kn
IGRvZXNuJ3QgZ2l2ZSBjb250ZXh0IGFib3V0ICdsZWdhY3kgRFQnLiBTbyB1c2UgJ2xlZ2FjeV9k
dF9waHlfdHlwZScKbWF5YmU/CgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqng
r40g4K6a4K6k4K6+4K6a4K6/4K614K6u4K+NCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9j
a2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
