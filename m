Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3349E606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 14:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pJx6UQZZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvxj7l65
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Xsewh+g06F99/zPFfI5cnX1zsnn/dKF49isTIHwLdQ=; b=pJx6UQZZkJWUBxSHum6aM+rNmh
	T4DfG9xbn0yxMXwBtsAUhsa7NoH0XHm0uJ9dNUd7LkHrVn0Rm2vhhgsfbi0j3ZfEYSUX2zMWHqSeD
	22lbw6A66lzSoe03tsc+fS4xKNppU6BS0ID1ITQAYipC6nqixlwXqhAFZYPaJPOicMEkhNR5aT2A+
	yvhnSSC9ionW8335wF1tJ6LrTrPmwkF5553l4slnQyCkV3ha7Ua1KWI6iMXjG/OHsUEZm+pXbfpO8
	5PZlM/k0s5KVfP7xeQ+6OzH5Bt7gn2vcb39XxB0KKYnn92jNxjeT4wyZR1jHTbypkDKsrFqFK+w5I
	vwvEfeGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeK8-00000008HDG-2SGl;
	Mon, 21 Dec 2026 14:25:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeK7-00000008HCq-3GI3;
	Mon, 21 Dec 2026 14:25:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C01244623;
	Mon, 21 Dec 2026 14:25:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE841F000D9;
	Mon, 21 Dec 2026 14:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797863111;
	bh=AsNFX91Ta7GxF3UjuXlCPWCofdw/iBx+XnyJvigJEiM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dvxj7l65bq0zor3Pv8zcnT3IPv7i87eEc5JlLF2vLq2TrBkH24k9RJVGZoTwBFmt+
	 v+zp32bXhL8SDy5sZL3vgRQrwCSFecW5vL9ynEMDk7L1fyajI3zjIwkqjgiKbaALh4
	 EJrxI7x/t8c66CEC/MfrExZvlkYAylyV17++ZcnBnJtNbDoM2Cnxt66QPdLzWDrrCQ
	 ko3ZpRNKZNbeCjZeAjM8vOpWKqsVOUCoQsl/hHG98v7lLbBetl01kEZHvm2keR2Bkq
	 BNXYQxwY/vX8K00WLCGFNkJoJbWqFy8rcr5/09hIWvD7gioJjdNPfmY2ICs5fZSHs8
	 IkF4tLEhFAVmg==
Date: Mon, 21 Dec 2026 19:55:02 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Heiko Stuebner <heiko@sntech.de>, Niklas Cassel <cassel@kernel.org>, devicetree@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/3] Support using internal reference clk in SRNS mode
Message-ID: <ayk1gZbpOxBW6bpg@debian>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTEsIDIwMjYgYXQgMDQ6MDM6MDhQTSArMDgwMCwgU2hhd24gTGluIHdyb3Rl
Ogo+IAo+IE9uIFJLMzU4OCBhIFBDSWUzIFBIWSBwb3J0IHRha2VzIGl0cyByZWZlcmVuY2UgY2xv
Y2sgZWl0aGVyIGZyb20gdGhlCj4gZXh0ZXJuYWwgcmVmX3BhZF9jbGsgb3IgZnJvbSB0aGUgaW50
ZXJuYWwgcmVmX2FsdF9jbGsgZGVyaXZlZCBmcm9tIFBQTEwuCj4gSW4gc2VwYXJhdGUtcmVmZXJl
bmNlLWNsb2NrIChTUk5TKSBtb2RlLCBhbGxvdyBhIHBvcnQgdG8gc2VsZWN0IHRoZQo+IGludGVy
bmFsIHJlZl9hbHRfY2xrIGluc3RlYWQgb2YgdGhlIGV4dGVybmFsIHBhZCBjbG9jay4KPiAKCkNh
bid0IHlvdSByZXVzZSB0aGUgJ3JlZmNsay1tb2RlJyBwcm9wZXJ0eSBbMV0/IElmIFNSSVMvU1JO
UyBzZXR0aW5ncyBhcmUgbmVlZGVkCm9uIHRoZSBQSFkgbm9kZSBhbHNvLCB3ZSBjYW4gZGVmaW5l
IGl0IGluIGEgY29tbW9uIGJpbmRpbmcuCgotIE1hbmkKClsxXSBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9saW51eC1wY2kvMjAyNjEyMDYyMjI2MDYuMjkyMjM5OS05LWNhc3NlbEBrZXJuZWwub3Jn
LwoKLS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7g
r40KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2No
aXAK
