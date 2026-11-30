Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437B5606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 21:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fvorLhWI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVwZD+nQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D6DfucHEbZMr6eyDhJCYMr/SUl9stKtRR2NQjQT0FUM=; b=fvorLhWIAPlWa2+C0Pim8S7pSU
	Xk7cM+Rik3qd70Tk3n2kbaJq8iKasTc1vi3WsGeRFS1lJ17I1WXIJiTLc9TnOPmyrB1dVkmCUogJa
	xal8l99kcxj/KKG0xFWTyRMJxkzklyMITgB0WqLiNBXzy3/KyNp8t0IQQfd4b4D51te0D8UVpmZX9
	2ZqUNYE5hnA0tnfW9ha9udOL22v8bAmyTlaWdMnzVlZN3G5HZwwkc6a4lIO3MdRe1BaoXoF6djOek
	AGjrchnJuQ5x2E5xg5lFeWHkqNK9w79PJe/mzIk1VAgp+XB1BTF+XcAG3VeKcp2XR4OGnPWy3vXnH
	eQeeeWog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8k8-00000005qvb-2HBy;
	Mon, 30 Nov 2026 21:17:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8k7-00000005qvN-1opm
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 21:16:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1B1A41685
	for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 21:16:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF1801F0089C
	for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 21:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073418;
	bh=jm1tv6PoSdmn9yQ70InV8birvVhBjDEsq45D6VeEOQw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WVwZD+nQ+68KZmY6RhDk4bEQZLUJAFk8Jh4h3T54rxhz69rIDpQeYh9o2F/f+mhZL
	 oqr6eeHraY2eOxwB281IS6RGeSpFU7a8unDtFDVprofTNnwD0Sg/6k7eNGjqBjtXpG
	 7CF02DhQ1PKtAAmzk6X/YZne4TMZvItGuJGoyV9KqIP0vifruJw2XyPD1R1HkA2zNz
	 C3WH4AtGuzicjnz++Zx1DZh7LAZi2DwLr2yT0o39ljV0ewKeDWiVSvcWMdklNFKrVD
	 do49vIMvk6iwNzZxuzndFY//5UtbC6LydIqDb4C8E6jGApb+LXZngRG0rUTQAXEE1A
	 VBXll11SALA0w==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c1b8120565so7005023e87.3
        for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 13:16:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3j5LXztZPYnsksUXYfKd0T89q2jkpZpANv95BI26vvkaLyntAeoONWxdeX3kC3LUfc6OFx3OPxIxVTWk/bA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8ARYGw2nUnILjSGZxQMqiV3ildBFc6glXUF0vFaM+BmP8li6ep
	8LD1khz/GC9+AGasS2YeLssP1SUmu9xjfxpV9ZDfEuPJOO/2sFAJQrmGfW1QgLGbI6XF8GvdEI+
	UEZwNzhbtfB5GzyoPWLClFaiTS2ZtIOo=
X-Received: by 2002:a05:6512:85c7:20b0:5c0:ca1:46c3 with SMTP id
 2adb3069b0e04-5c1bc7d205cmr6451851e87.22.1796073417527; Mon, 30 Nov 2026
 13:16:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119211739.566874-1-jonas@kwiboo.se>
In-Reply-To: <20261119211739.566874-1-jonas@kwiboo.se>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:16:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLngMkvCib80nc6VUdNFp6b44TAQNaAg_9aOWjChCNSNOQ@mail.gmail.com>
X-Gm-Features: Aa3M54p5wwqOfqXXuebJd1DJbFA7v2iTksMozbfr0WFxRJyjLTy8nRae7wGYhNI
Message-ID: <CAD++jLngMkvCib80nc6VUdNFp6b44TAQNaAg_9aOWjChCNSNOQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rockchip: Fix RK3506 pinctrl support
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, 
	linux-rockchip@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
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

T24gVGh1LCBOb3YgMTksIDIwMjYgYXQgMTA6MTfigK9QTSBKb25hcyBLYXJsbWFuIDxqb25hc0Br
d2lib28uc2U+IHdyb3RlOgoKPiBUaGUgcGluY3RybCBkcml2ZXIgYWRkZWQgaW4gY29tbWl0IGRi
ZDIzMTdkN2I5ZiAoInBpbmN0cmw6IHJvY2tjaGlwOgo+IEFkZCByazM1MDYgcGluY3RybCBzdXBw
b3J0IikgZGVwZW5kcyBvbiBhIHJvY2tjaGlwLGlvYzEgcHJvcGVydHkgbm90Cj4gZG9jdW1lbnRl
ZCBpbiBkdC1iaW5kaW5ncyB0byB3b3JrLCBpLmUuIGl0IGV4cGVjdHMgdGhlIHBpbmN0cmwgbm9k
ZSB0bwo+IGxvb2sgc29tZXRoaW5nIGxpa2UgZm9sbG93aW5nOgo+Cj4gICBwaW5jdHJsIHsKPiAg
ICAgICAgIHJvY2tjaGlwLHBtdSA9IDwmZ3BpbzBfaW9jPjsKPiAgICAgICAgIHJvY2tjaGlwLGlv
YzEgPSA8JmdwaW8xX2lvYz47Cj4gICAgICAgICByb2NrY2hpcCxncmYgPSA8JmdwaW8yMzRfaW9j
PjsKPgo+ICAgICAgICAgZ3BpbzAgeyB9Owo+ICAgICAgICAgZ3BpbzEgeyB9Owo+ICAgICAgICAg
Z3BpbzIgeyB9Owo+ICAgfTsKPgo+IFdpdGggdGhlIGNvbW1pdCA2MzExM2Q0ZmNlNmMgKCJwaW5j
dHJsOiByb2NrY2hpcDogQWRkIFJWMTEwNiBwaW5jdHJsCj4gc3VwcG9ydCIpIHRoZSBkcml2ZXIg
Z2FpbmVkIHN1cHBvcnQgZm9yIHVzaW5nIEdQSU8gYmFuayByZWZlcmVuY2VkIElPCj4gY29udHJv
bCByZWdpc3RlciBibG9ja3MgdXNpbmcgdGhlIHJvY2tjaGlwLGdyZiBwaGFuZGxlIG9mIHRoZSBi
YW5rIG5vZGUuCj4KPiBDaGFuZ2UgdGhlIGRyaXZlciB0byB3b3JrIHdpdGggZHQtYmluZGluZ3Mg
ZG9jdW1lbnRlZCBub2RlcyBhbmQKPiBwcm9wZXJ0aWVzLCBpLmUuIHNvbWV0aGluZyBsaWtlOgo+
Cj4gICBwaW5jdHJsIHsKPiAgICAgICAgIHJvY2tjaGlwLGdyZiA9IDwmZ3BpbzIzNF9pb2M+Owo+
Cj4gICAgICAgICBncGlvMCB7Cj4gICAgICAgICAgICAgICAgIHJvY2tjaGlwLGdyZiA9IDwmZ3Bp
bzBfaW9jPjsKPiAgICAgICAgIH07Cj4gICAgICAgICBncGlvMSB7Cj4gICAgICAgICAgICAgICAg
IHJvY2tjaGlwLGdyZiA9IDwmZ3BpbzFfaW9jPjsKPiAgICAgICAgIH07Cj4gICAgICAgICBncGlv
MiB7IH07Cj4gICB9Owo+Cj4gRml4ZXM6IGRiZDIzMTdkN2I5ZiAoInBpbmN0cmw6IHJvY2tjaGlw
OiBBZGQgcmszNTA2IHBpbmN0cmwgc3VwcG9ydCIpCj4gU2lnbmVkLW9mZi1ieTogSm9uYXMgS2Fy
bG1hbiA8am9uYXNAa3dpYm9vLnNlPgoKUGF0Y2ggYXBwbGllZCBmb3IgZml4ZXMhCgpUaGFua3Mg
Sm9uYXMuCgpZb3VycywKTGludXMgV2FsbGVpagoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJv
Y2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
