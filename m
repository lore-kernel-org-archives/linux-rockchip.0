Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563E3606A337
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 16:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1OpeZPLi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am79lMMf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=la4NgpeSnAa5jCs3RxJTVYPZm17H4kIWJe8BkZbCogA=; b=1OpeZPLiEAsgm2Rb/1oq77PUIb
	XYqd+NyFqqwSk+iLGhtpLyHBoxMD9jUtknSMxQJKqoclPvLyPURMRSXZGHC9tbakthyOwC94LAbAC
	zblbybH2G0+9VzZ7VvOqevmw5PZIRyrfMxot7wmKESYdWr6mhBbGoX7nmUFxWPGYkllnAELO8My39
	gbZyrYjo6hatzDcdzur1W+q6/0XptUrH08gCWSSkLFNTK3LyRVnSYT3TJHvzdku3FJgJSOYfyUis0
	wLIelgQs7hSSOSye0YUxMBOf6/SJpCLypWXG5bjzQhFtwJ0feLI3lQpA/DCq51bQBn4KhMLwZXwli
	Dt0iPEvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPIV-0000000Douq-0rku;
	Wed, 23 Dec 2026 16:34:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPIT-0000000DouU-3RI3;
	Wed, 23 Dec 2026 16:34:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40F3161B54;
	Wed, 23 Dec 2026 16:34:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E40C1F000D9;
	Wed, 23 Dec 2026 16:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043677;
	bh=QS7ZGWxpCkM8UIgYQxDlUIhnVnaER17IkVVMqFJ2rzc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=am79lMMfN3jlrsSh+07Z4zqKIeC4lO6Gr7RnFxvN8JlIcaA5/X/vzpfKuo0rgfDXd
	 4nMXetVkHx8ap/y9tqzSKflbUH6Ed0FRzxZOSpRp++bGLdv944rti3yTpw5uQZlfal
	 QSjIztcP8ORoGItryO8dvEeBUGBSRdPlSimkbeiZONvFJsK2JiJiCnXOl3m/VTr7VN
	 YGbhnSlBzIVDKu09ncwgSWcu4NgVKJW+RbNkrBBOlZfT+OH2AfsS3f/DfRtbUasPof
	 jbjhrm3CSoDQjnfheONzJdkMSZdba0VavgnsgAsU1MSCSVPW7w+9SeleS1plCxV0qy
	 hDRuvS7hQ19ag==
Date: Wed, 23 Dec 2026 22:04:26 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v9 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
Message-ID: <ayv3-EyqIq9V9c3s@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-3-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204-dcphy-rx-v1-v9-3-fad1cfe7f536@gmail.com>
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

T24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMTE6MTg6NTNBTSArMDgwMCwgSmFzb24gWWFuZyB3cm90
ZToKPiBzYW1zdW5nX21pcGlfZHBoeV9wb3dlcl9vbigpIHJldHVybnMgb24gYSBQTEwgbG9jayB0
aW1lb3V0IHdpdGggUExMX0VOCj4gc2V0IGFuZCBtX3BoeV9yc3Qgc3RpbGwgYXNzZXJ0ZWQsIGFu
ZCB0aGUgUEhZIGNvcmUgZG9lcyBub3QgY2FsbAo+IHBvd2VyX29mZiBhZnRlciBhIGZhaWxlZCBw
b3dlcl9vbi4KPiAKPiBUb2RheSB0aGUgQVBCIHJlc2V0IGF0IHRoZSBzdGFydCBvZiB0aGUgbmV4
dCBwb3dlcl9vbiBjbGVhbnMgdGhpcyB1cC4KPiAKPiBBIGxhdGVyIGNoYW5nZSBtb3ZlcyB0aGF0
IHJlc2V0IHRvIHJ1bnRpbWUgcmVzdW1lLCBzbyB0aGUgbGVmdG92ZXIKPiBQTExfRU4gd291bGQg
c3RheSBzZXQsIGFuZCByZWdtYXBfdXBkYXRlX2JpdHMoKSB3b3VsZCBub3QgZXZlbiB3cml0ZQo+
IGl0IGFnYWluLgo+IAo+IFVud2luZCB0aGUgcG93ZXItb24gYmVmb3JlIHJldHVybmluZyB0aGUg
ZXJyb3IuCj4gCj4gUmVwb3J0ZWQtYnk6IFNhc2hpa28gPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+
Cj4gQ2xvc2VzOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1waHkvc2FzaGlrby1vdXRi
b3gtMTc0MDU5QGtlcm5lbC5vcmcvCj4gU2lnbmVkLW9mZi1ieTogSmFzb24gWWFuZyA8amFzb245
ODE2NkBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5p
dmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoKLS0gCuCuruCuo+Cu
v+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxp
bmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
