Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50461606A321
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 09:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W82YqKib;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGEiRYAd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5IlpDRYi0snCxeq4y83o3tIXG6xzPH3zs1efhvDQNts=; b=W82YqKiblxI1bsCURt+BTAlAdk
	3s1D89oP+W+q4zcKlOdqxJmdewTe7UL6fgwJOl4SLLUZ6tdqmn8gL7Etr47+Ulo5mjBafPL38Ijhx
	lzZodPAzUEy5R7htrpvJ1N3/mA2oiSEMGR07+IKFWXeyAbfMso6FOKPn2fKpzL6IiJ5OPPjd/3ef9
	WRXaINmPa+U/MLtzuooi+Yi+RGrCtraAJkZBAGpkJtV8pHgcd2Qor9hDoSrUTkEhXK7WefccXQLjX
	R610AGnYQGCNfWZIiMPXiUeAivlGmifoZRITqNnD69uULGVK7Q5ZRoazNNrtJ4JomEIryaV8f/I0u
	hMtLg4Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfbf-0000000EqFy-1VB0;
	Thu, 24 Dec 2026 09:59:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfbe-0000000EqFQ-0kRp;
	Thu, 24 Dec 2026 09:59:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5843D612A7;
	Thu, 24 Dec 2026 09:59:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0D61F000D9;
	Thu, 24 Dec 2026 09:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106369;
	bh=A8d9ro2mXRhHwOFPDxv96EI4bNCWVhEUX1q2fyU1EcE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EGEiRYAdfH5AGr3VysF984Euq8iT0kxoILnnkCZmD8X398YbGGkQ/5y6+nosrLEmP
	 nW78BPTZeqpD6jb5qvY7PGh1bleGSWFrb9CYo18DQu1v3q2AHAeKwTF9O07Rf8yFf1
	 zMmNkOSkRjXEJJ+kGU6Gxjkp6hGSGLiOOmP9f/LDJ17katUbrOqwnIKvVtFIQlJbhE
	 3hkDM4ZJEkqj8XbIFfmDr/BV+oYFwFeb5PtDS6aTgP2zjf+UKcXCogqLZcTmZrgjqE
	 ecIKUhLSxIMjjrUifJjMm6fFrylpJFqaKaNRKsC8j5oiKxaplyZ6ca9z8dB4j2MaBH
	 17MyydbIUXgGw==
Date: Thu, 24 Dec 2026 10:59:25 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	conor+dt@kernel.org, andrew@lunn.ch, krzk+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-rockchip@lists.infradead.org, robh@kernel.org, heiko@sntech.de, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <20261224-fancy-koala-of-business-becb1e@quoll>
References: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
 <010001a2a64f4437-0375b3a5-9d5a-4c78-87b9-9848ca503c0e-000000@email.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <010001a2a64f4437-0375b3a5-9d5a-4c78-87b9-9848ca503c0e-000000@email.amazonses.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIFRodSwgMjQgRGVjIDIwMjYgMDQ6Mjk6MDIgKzAwMDAsIEFydGh1ciBTYXlsb3Igd3JvdGU6
Cj4gUmVnaXN0ZXIgbmxuZXQgZm9yIHRoZSBjb21tdW5pdHktZGV2ZWxvcGVkIFhpR3VhUGkgYm9h
cmRzLiBUaGUKPiBwcm9qZWN0J3Mgb3JpZ2luYWwgZmlybXdhcmUgdXNlZCBOTG5ldCBhcyB0aGUg
dmVuZG9yIG5hbWUgaW4gaXRzCj4gYnVpbGQgc3lzdGVtIGluIEFwcmlsIDIwMjMsIGJlZm9yZSB0
aGUgVjMgd2FzIGludHJvZHVjZWQuCj4gCj4gVGhlIGxldHRlcnMgTkwgbWF5IGJlIHRoZSBwaW55
aW4gaW5pdGlhbHMgb2YgIuWKquWKmyIgKE51IExpKSwgcGFydAo+IG9mIHRoZSBvcmdhbml6ZXIn
cyBvbmxpbmUgaGFuZGxlLiBUaGlzIGRlcml2YXRpb24gaXMgdW5jb25maXJtZWQuCj4gS2VlcCB0
aGUgcHJlZml4IHVzZWQgYnkgZG93bnN0cmVhbSBmaXJtd2FyZSB0byBpZGVudGlmeSB0aGUgVjMu
Cj4gCj4gTGluazogaHR0cHM6Ly9naXRodWIuY29tLzZhbmc5OTYvbGVkZS9jb21taXQvNTVlNWU4
MjQ0ZjY2OGU5ODNlY2UzODkxYjJjNmQyOWFhYmQwMjkyMgo+IExpbms6IGh0dHBzOi8vd3d3LnJp
Z2h0LmNvbS5jbi9mb3J1bS90aHJlYWQtODMwMjgxMS0xLTEuaHRtbAo+IExpbms6IGh0dHBzOi8v
Z2l0aHViLmNvbS9pbW1vcnRhbHdydC9pbW1vcnRhbHdydC9jb21taXQvZWRmOTE1NGY2ZDI0MzZk
YTNhZjJkNjY2MDYwNDRjM2VkODQwMTYzOQo+IFNpZ25lZC1vZmYtYnk6IEFydGh1ciBTYXlsb3Ig
PG1lQGFzYWlsb3Iub3JnPgo+IC0tLQo+IENoYW5nZXMgaW4gdjQ6Cj4gLSBDbGFyaWZ5IHdoaWNo
IHByb2plY3QgdXNlcyBOTG5ldCBhbmQgZG9jdW1lbnQgdGhlIG5hbWUncyBoaXN0b3J5Cj4gICBh
cyByZXF1ZXN0ZWQgYnkgQ29ub3IgRG9vbGV5Lgo+IAoKQWNrZWQtYnk6IEtyenlzenRvZiBLb3ps
b3dza2kgPGtyenlzenRvZi5rb3psb3dza2lAb3NzLnF1YWxjb21tLmNvbT4KCkJlc3QgcmVnYXJk
cywKS3J6eXN6dG9mCgoKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1yb2NrY2hpcAo=
