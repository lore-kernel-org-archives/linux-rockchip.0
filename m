Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC48606A32E
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 09:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qIP8igwE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=cdv8nrNa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zI4EVoARnAShSy2sa7MQ0rOz1gPEQ1YfwJVWcqdtz1A=; b=qIP8igwEDatLMFLUpxJIw9gTZF
	au9zOuQBPJAl1IKVJQaD8+ecUej0UYK0BEKIkuY0eTN2Zpgq1Lu2KZH7MqxDUzXL8BKkCM37Cy3xQ
	GpOfLRhmStpLSLCbDaq3TESnBpI8M+DtC0o5OcKq6XR+cs3MjNa5arw6jeBmnxYRDxGPsgcdHBahL
	M4r6sdWm1cc1gDWAvCL0xUbbW9hrpA5p1DMhVJftGzf5+LP6To65rM8OyZaS8gJJKzlylY0m5jWuO
	aEJcqm7Pr/k7CbBE55Kia1nCTnyChXvDg2dDQLpfZmRfihkZx06g9F0lRrsuSKAsgjqCBW9dIy3Vz
	sohZ14UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7lI-0000000GCzQ-0pqY;
	Thu, 17 Dec 2026 09:26:56 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7l1-0000000GCwn-18AA;
	Thu, 17 Dec 2026 09:26:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=XnRtrzytW+1aouiAt+YmJ9B6GxcVWpX4H+gn54efpCE=; b=cdv8nrNaHiU2wLKPROi4DVCFDm
	MPKczmD+7t216Weh5ynZ662rwGi2w7UXZPbHnSJFoCV8kL2p2vLuMT70BKEKjXfkE5tWTAm3KyLxe
	NuFNRXG5swmnD8O+jBY5o7JpyNwXqAWodQ2/lKXhLfxPj53QUsUu3CODgF5jQsRDYoqetHDglCvvq
	T/XToTaImSaWIZ3jtQP8SQUW1gq5VdM8faSKSdXS9foSdSQcVlCRJtdGDClOWP33LfHYKNrXx68JY
	bu077HhueaySdCe+3uSdr9ofdk3iw5bUGLpjepF0jGI0Swzpf8/s5M6QU8o3tthd0KarteqP3WvEv
	yYjvsl5Q==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Weihong Guan <weihong.guan@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Linus Walleij <linusw@kernel.org>, Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
 Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject: Re: [PATCH 3/4] Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
Date: Thu, 17 Dec 2026 10:26:29 +0100
Message-ID: <kz7Q1nJbTLOTjb-D3q-yKg@sntech.de>
In-Reply-To: <20261216135757.2179563-4-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-4-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_012639_333522_79CB51CB 
X-CRM114-Status: GOOD (  12.92  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gTWl0dHdvY2gsIDE2LiBEZXplbWJlciAyMDI2LCAxNDo1Nzo1NiBNaXR0ZWxldXJvcMOkaXNj
aGUgTm9ybWFsemVpdCBzY2hyaWViIFdlaWhvbmcgR3VhbjoKPiBEb2N1bWVudCB0aGUgQmx1ZXRv
b3RoIHBhcnQgb2YgdGhlIEJDTTQzNzUyLCBhcyBmb3VuZCBpbiB0aGUgQVA2Mjc1Uwo+IG1vZHVs
ZS4gSXQgbmVlZHMgbm8gZHJpdmVyIGRhdGEgb2YgaXRzIG93biwgc28gYWxsb3cgaXQgd2l0aAo+
IGJyY20sYmNtNDMyOS1idCBhcyB0aGUgZmFsbGJhY2ssIGxpa2UgaW5maW5lb24sY3l3NDM0Mzkt
YnQuCj4gCj4gVGhpcyB0YWtlcyBvdmVyIGFuIGVhcmxpZXIgcG9zdGluZyB0aGF0IGFkZGVkIHRo
ZSBjb21wYXRpYmxlIHRvIHRoZQo+IGRyaXZlciBhbmQgdGhlIGJpbmRpbmc6IHRoZSByZXZpZXcg
YXNrZWQgZm9yIGEgYmluZGluZyB0aGF0IHBlcm1pdHMgYQo+IGZhbGxiYWNrIGluc3RlYWQsIHdo
aWNoIG1ha2VzIHRoZSBkcml2ZXIgY2hhbmdlIHVubmVjZXNzYXJ5Lgo+IAo+IExpbms6IGh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MDYyODA5NTUwMC4yOTgxMC0yLWh1Z29Ad2h5bm90
aHVnby5ubC8KPiBMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjA2MjktY29w
ZS1oYXppbmctMDUyM2Y5Mzg3YjBiQHNwdWQvCj4gQ2M6IEh1Z28gT3N2YWxkbyBCYXJyZXJhIDxo
dWdvQHdoeW5vdGh1Z28ubmw+Cj4gU2lnbmVkLW9mZi1ieTogV2VpaG9uZyBHdWFuIDx3ZWlob25n
Lmd1YW5AZ21haWwuY29tPgoKYSBudW1iZXIgb2Ygc3Vic3lzdGVtcyBkb24ndCB3YW50IHRvIHBp
Y2sgcGF0Y2ggc2VyaWVzIGFwYXJ0CmJ1dCBpbnN0ZWFkIGV4cGVjdCB0byBhcHBseSBhbGwgb3Ig
bm90aGluZywgYW5kIEkgdGhpbmsgbmV0IGlzIG9uZQpvZiB0aGVtLgoKU28gSSB0aGluayBpdCBp
cyBiZXR0ZXIgdG8gc2VuZCB0aGlzIG9uZSBzZXBhcmF0ZWx5IGFuZCBsaW5rIHRvIGl0CmZyb20g
djIgb2YgdGhlIGJvYXJkIGRldmljZXRyZWUuCgoKSGVpa28KCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0
CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
