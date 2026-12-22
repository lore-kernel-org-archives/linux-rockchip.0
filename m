Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A20A606A686
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 13:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DdcjwJku;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=C/VknczX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lg3IjcSobAJu24DvfG8YznPXby5IA5MD30t1YdLRxDY=; b=DdcjwJkuhu7KdCUNJ977Xb/i6i
	oLqdIt6r3Or//DVV2QQYR6hjZyEtdLWqMCcn6Rtfn6Qezaogj/cr1NiPHRimVQAD1t149Qa8a9YfY
	Ws8jKTXaswYDKplGyzm1EH3jL9TxWdHgB4x53ELiY9Q2UM0J3UQBeCX2gZpxnZ3QcVWwYBrU0B7zg
	A7h868krO9w1tFh12hR/eXimLvTPizxXJOBSm0I5Q7dN+0dgt12FhCDFAO5xZDCWDmwgbOUJ2A4xs
	NsQZIRT5wBvS9dDfZuakSngR1X8oFkB4NCfp4c6u4zZ7rWavK3dYo7dB+F34Hl70socFWudRiq/tu
	ALJ7/NGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0JJ-0000000AovI-243j;
	Tue, 22 Dec 2026 13:53:49 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0JG-0000000AouO-32Ai;
	Tue, 22 Dec 2026 13:53:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=LLfM8Pg6QxKAxurpUoy5XzC+iW0BqNcCjdfxk6D/p9U=; b=C/VknczXRaQgByE8YvQqZS5tML
	xhD1GsCaFisyXCpvYKsYIIBqf1jylqg9oWVALYRLQ6xFZLD+8eVStWOTBCHkLk5VuBeBVpwLmEbCn
	LkEQhpl2h0CJ0LvCBPoPhG+MsJPrTEHys2Uz4KTECs9p5ahU0NM+g29tEa8FWKpuAejL+ex7Lmz7O
	L1i+4+OhNC4v1wC7oMLTOioz7+oRaRbHef6eUFU/+OL/EMZ4SO1dK/PuBt/2fQMuKTZAO7+2d9UVW
	BN6p+zaI4L8xhg2xEQWc/N+uRR+LpV6PNNY6ygiFIJCqCeNglPssoiYdAiOgZDf7wNuyDBqIQq8dO
	eS8wD3bQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Midgy BALON <midgy971@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v13 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 14:53:46 +0100
Message-ID: <Br6xKgiWRiy0Fm36han7vw@sntech.de>
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_055346_785134_906585E8 
X-CRM114-Status: UNSURE (   8.92  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRGllbnN0YWcsIDIyLiBEZXplbWJlciAyMDI2LCAxNDo0NDozOCBNaXR0ZWxldXJvcMOkaXNj
aGUgTm9ybWFsemVpdCBzY2hyaWViIE1pZGd5IEJBTE9OOgo+IERldmljZS10cmVlIHNpZGUgb2Yg
dGhlIFJLMzU2OCBOUFUgc3VwcG9ydCBmb3IgdGhlIG1haW5saW5lIHJvY2tldAo+IGFjY2VsZXJh
dG9yLCBzcGxpdCBvdXQgb2YgdGhlIGNvbWJpbmVkIHNlcmllcyBwZXIgS3J6eXN6dG9mCj4gS296
bG93c2tpJ3MgcmV2aWV3OiB0aGUgZHJpdmVyIHNlcmllcyAoIltQQVRDSCB2MTMgMDAvMDhdIFJL
MzU2OCBOUFUKPiBzdXBwb3J0IGZvciB0aGUgcm9ja2V0IGFjY2VsZXJhdG9yIChkcml2ZXIgc2Vy
aWVzKSIsIHNlbnQgc2VwYXJhdGVseQo+IHRvIGRyaS1kZXZlbCkgZG9lcyBub3QgZGVwZW5kIG9u
IHRoZXNlIHBhdGNoZXMuCgpJIHRoaW5rIGl0IHdhcyBzYWlkIGJlZm9yZSwgYnV0IHBsZWFzZSBk
b24ndCBzZW5kIG11bHRpcGxlIGl0ZXJhdGlvbnMKcGVyIGRheS4gQWxzbyBwbGVhc2Ugbm90IGRp
cmVjdGx5IHRoZSBuZXh0IGRheS4KClBsZWFzZSBsZXQgYWN0dWFsIGh1bWFucyB0YWtlIGEgbG9v
ayBhdCB0aGUgY2hhbmdlcy4KCgpIZWlrbwoKCgoKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgt
cm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
