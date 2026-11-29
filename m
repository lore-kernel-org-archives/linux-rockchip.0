Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D556606A323
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 16:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p5UXR+bT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=rULfHOt2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v7CepKYRDIKipxUmHDBOePbfTjy16kZdX/qxD4rwp4U=; b=p5UXR+bT5Ke4hApp1BzchKJG+6
	hXMF5/r3bYzvCKze/d1VYX+bWwBKtdQk0A9M5bJh0E4tzBzYySkPCAHD99xLDEP6KMoQ7oO1+RGDP
	r+wFZWKwQi7MrZpJ82hOSBnuhvJu9b0WJcsKcbT5yV2n6p2Xj1TcNYd5ADynD0ezu+F5ewMr+Pzw/
	45foSEhyGHjbQhIrfWNwu8rbMv+ebtG77TX1JPui2MwPYdFI87TfxB6NW409I0IwY+a8VrTcT2/HF
	aDWc3oIk3MRLMnsUa62Xt7rNInEc7l1/DCTvJnuPou39Wv9o2i7qQjN8w4g+zDrcH8FZFe6fwrTaJ
	S3yurP+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXi74-00000002GgD-1p0l;
	Sun, 29 Nov 2026 16:50:54 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXi71-00000002GfH-1svz;
	Sun, 29 Nov 2026 16:50:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=baRi97FEjoztNU2Y8dkJmzCyslz/mom/ASGLWrKBO+Y=; b=rULfHOt2qjWIk59r/FyAX+5/iQ
	gmbnNDImV5QgAEt2YBWK/iXBFrH4oHVRxv9JCqSqoUTcOlYyZwpZtJHjpBbQRU3gUvd1d7NaimnpS
	d8LWR2xBaUE0BviHQjhyEnny23abI5msgIjK54+iS4QiD2dGr2NeG6SQn/MIHw2EpYv1Me3v9GRB3
	jePPdcpl95F2bD8ZK48sH9K+tkwcsPeo7hmew6EtGJNwOrT5rFcdx7oHOSHKAUI9+ySlxqthHjPUq
	ESERcgE5hdUDaZajxDmHF9s1tLQv3/idB8aqlbI+l3biEKfxbXYXJzSHWh+C9ThTfjcZc/KeMUFeL
	faB4150Q==;
From: Heiko Stuebner <heiko@sntech.de>
To: vkoul@kernel.org, Xiangyu Zhu <jerrytech92@163.com>
Cc: neil.armstrong@linaro.org, mani@kernel.org, linux-phy@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 jerrytech92@163.com
Subject: Re: [PATCH v3] phy: rockchip: inno-dsidphy: Fix 1.5GHz timing table rate
 units
Date: Sun, 29 Nov 2026 17:50:46 +0100
Message-ID: <owadKmibSNWH10cAPXB5kg@sntech.de>
In-Reply-To: <20261124092154.2280807-1-jerrytech92@163.com>
References: <20261124092154.2280807-1-jerrytech92@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_085051_922525_DCBB2368 
X-CRM114-Status: UNSURE (   9.08  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRGllbnN0YWcsIDI0LiBOb3ZlbWJlciAyMDI2LCAxMDoyMTo1NCBNaXR0ZWxldXJvcMOkaXNj
aGUgTm9ybWFsemVpdCBzY2hyaWViIFhpYW5neXUgWmh1Ogo+IFRoZSAxLjUgR0h6IElubm9zaWxp
Y29uIERTSSBQSFkgdGltaW5nIHRhYmxlIHN0b3JlcyBpdHMgcmF0ZXMgaW4gTWJwcywKPiB3aGVy
ZWFzIHRoZSBvdGhlciB0aW1pbmcgdGFibGVzIGFuZCB0aGUgbG9va3VwIGxvb3AgdXNlIEh6LiBX
aGVuCj4gZW5hYmxpbmcgYSBtb2RlLCB0aGUgZHJpdmVyIGNvbXBhcmVzIGlubm8tPnBsbC5yYXRl
IGluIEh6IChlLmcuCj4gMzcyMDAwMDAwKSBhZ2FpbnN0IHRpbWluZ3NbXS5yYXRlIGluIE1icHMg
KGUuZy4gNDAwKSwgc28gbm8gZW50cnkKPiBtYXRjaGVzLiBUaGUgbG9vcCBmYWxscyB0aHJvdWdo
IHRvIHRoZSBsYXN0LCBmYXN0ZXN0IGVudHJ5IGFuZCBwcm9ncmFtcwo+IGFuIGV4Y2Vzc2l2ZWx5
IGxhcmdlIFRMUFgvTFBYIGNvdW50ZXIsIHByZXZlbnRpbmcgcGFuZWxzIGZyb20gZGVjb2RpbmcK
PiBsb3ctcG93ZXIgRENTIGluaXRpYWxpemF0aW9uIGNvbW1hbmRzLgo+IAo+IENvbnZlcnQgdGhl
IDEuNSBHSHogdGltaW5nIHRhYmxlIHJhdGUgdmFsdWVzIHRvIEh6IHNvIHRoZSBsb29rdXAKPiBz
ZWxlY3RzIHRoZSBtYXRjaGluZyBlbnRyeS4KPiAKPiBUZXN0ZWQgb24gYW4gUkszNTA2QiBib2Fy
ZDogdGhlIHBhbmVsIHJlY2VpdmVzIHRoZSBsb3ctcG93ZXIgaW5pdAo+IHNlcXVlbmNlIGFuZCB0
aGUgZnJhbWVidWZmZXIgY29uc29sZSBkaXNwbGF5cyBwcm9wZXJseS4KPiAKPiBGaXhlczogNzg1
YTlkNWJiMTQ1ICgicGh5OiByb2NrY2hpcDogaW5uby1kc2lkcGh5OiBBZGQgc3VwcG9ydCBmb3Ig
cmszNTA2IikKPiBTaWduZWQtb2ZmLWJ5OiBYaWFuZ3l1IFpodSA8amVycnl0ZWNoOTJAMTYzLmNv
bT4KClJldmlld2VkLWJ5OiBIZWlrbyBTdHVlYm5lciA8aGVpa29Ac250ZWNoLmRlPgoKCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2No
aXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
