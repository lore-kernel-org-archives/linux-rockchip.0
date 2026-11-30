Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E5D606A33B
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 21:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wYEUp2+w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRC8MS0Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u1MHMc6E752SiZrIoUw0wA1CU7rTFp0tDRxeq/8wM1M=; b=wYEUp2+wRAhtsAOozkOEjQXKhO
	CgN+tRUNR2syJuy4ky4S4gSW7dTNDtbO7cIStVNgmbnI/Fj0pM3rrjkxxSLWMrOwudM5mnbc8LoQq
	seI+LzOaMEDpCkZD51Bkyw6KsKsCpEKafVW7ElCefDQKr/55PWGpddfv8Hn3kfwFhhHLCx7MRPDtE
	8Ga8qjOvy9DfZnhS7enBIhRjadatN3XKJQP6wc7BIGtVyiDyTcwZpjEDDU7mETxboL4f0J4ui0m3v
	hI4TwFdiBkTLm1yabzuqCURf/r1JHFAsLZ89Q8ly1taT9XIveHAyguo753FJEaWeRygNnjMBZonZ2
	ngSNcJ6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY93Y-00000005tDh-0AL1;
	Mon, 30 Nov 2026 21:37:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY93W-00000005tDK-2wGE
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 21:37:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2780342E10
	for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 21:37:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B08EB1F00898
	for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 21:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074621;
	bh=AMtdlZ0wxrYUBJ/X+sNIqLwOWXULMmyayNzuHTWnKio=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gRC8MS0QQ37rnRCELyoMIXy/PSh7LEsyi8c8ZaP7l8Y50g60MlwNc0DHecms9PSXs
	 pYXHsjN9BM87Tw9NysZlqSjBnkRyp9KH5blMxPL/JCNo6fLQEGSZEMdDt76BicgVv8
	 84E3VDPKdTO14NtRT+5I0pnANtWP7iaxmPSHsuELj1UvjQK4hGrIwgEZyU+tdOqZJW
	 UbF7jlFe6dtVc7OiDac1Uixa6iiSm0fjWOckA5VziaI59UXPUXKLlncSJg4nHeS8Dz
	 kEnK3f9v1YGuBX9Ue2nqyNIjqZZ3clHHMtvwWvR7xSyIXMJeRQgfqkZVBPWUrvybYe
	 C7nn1Bax/QCUA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso12615038e87.1
        for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 13:37:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH8hgrR/981ZzR7WC/v+ixOScrNn2MKiFW72N4sEr6UTQlE5OsPFIeagGWcf3P7FXSbVFMvt5Ktdvreu2Nyvg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+rGUWlqF3dP+wi5lpk0Js2f6wZ+pBOjHt+SOWit2kQyXuBD2IP
	LC26qc3DaBoeHl+Pb9D8oGuxUEXiBWnOijvBUpsLqzbb9iPRRPPU6Aeq5v24nyQDq7QoBL6zn7p
	HZFGDrhgvwn3XMaWsGt6YodrjDmXEBBg=
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937e with SMTP id
 2adb3069b0e04-5c338ba9530mr4006141e87.13.1796074620489; Mon, 30 Nov 2026
 13:37:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120201540.672016-1-jonas@kwiboo.se>
In-Reply-To: <20261120201540.672016-1-jonas@kwiboo.se>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:36:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLn4ogAGzYumD151a7sMK=bg+_x1o=Qgaq9_=4vg_s8REA@mail.gmail.com>
X-Gm-Features: Aa3M54rkS_GK5QFtf01kTFUrcT71d2PIplnUBMiO8Hr6CFZi31zHNqDA1VZkKL8
Message-ID: <CAD++jLn4ogAGzYumD151a7sMK=bg+_x1o=Qgaq9_=4vg_s8REA@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: rockchip: Fix RK3506 pinctrl support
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

T24gRnJpLCBOb3YgMjAsIDIwMjYgYXQgOToxNuKAr1BNIEpvbmFzIEthcmxtYW4gPGpvbmFzQGt3
aWJvby5zZT4gd3JvdGU6Cgo+IFRoZSBwaW5jdHJsIGRyaXZlciBhZGRlZCBpbiBjb21taXQgZGJk
MjMxN2Q3YjlmICgicGluY3RybDogcm9ja2NoaXA6Cj4gQWRkIHJrMzUwNiBwaW5jdHJsIHN1cHBv
cnQiKSBkZXBlbmRzIG9uIGEgcm9ja2NoaXAsaW9jMSBwcm9wZXJ0eSBub3QKPiBkb2N1bWVudGVk
IGluIGR0LWJpbmRpbmdzIHRvIHdvcmssIGkuZS4gaXQgZXhwZWN0cyB0aGUgcGluY3RybCBub2Rl
IHRvCj4gbG9vayBzb21ldGhpbmcgbGlrZSBmb2xsb3dpbmc6Cj4KPiAgIHBpbmN0cmwgewo+ICAg
ICAgICAgcm9ja2NoaXAscG11ID0gPCZncGlvMF9pb2M+Owo+ICAgICAgICAgcm9ja2NoaXAsaW9j
MSA9IDwmZ3BpbzFfaW9jPjsKPiAgICAgICAgIHJvY2tjaGlwLGdyZiA9IDwmZ3BpbzIzNF9pb2M+
Owo+Cj4gICAgICAgICBncGlvMCB7IH07Cj4gICAgICAgICBncGlvMSB7IH07Cj4gICAgICAgICBn
cGlvMiB7IH07Cj4gICB9Owo+Cj4gV2l0aCB0aGUgY29tbWl0IDYzMTEzZDRmY2U2YyAoInBpbmN0
cmw6IHJvY2tjaGlwOiBBZGQgUlYxMTA2IHBpbmN0cmwKPiBzdXBwb3J0IikgdGhlIGRyaXZlciBn
YWluZWQgc3VwcG9ydCBmb3IgdXNpbmcgR1BJTyBiYW5rIHJlZmVyZW5jZWQgSU8KPiBjb250cm9s
IHJlZ2lzdGVyIGJsb2NrcyB1c2luZyB0aGUgcm9ja2NoaXAsZ3JmIHBoYW5kbGUgb2YgdGhlIGJh
bmsgbm9kZS4KPgo+IENoYW5nZSB0aGUgZHJpdmVyIHRvIHdvcmsgd2l0aCBkdC1iaW5kaW5ncyBk
b2N1bWVudGVkIG5vZGVzIGFuZAo+IHByb3BlcnRpZXMsIGkuZS4gc29tZXRoaW5nIGxpa2U6Cj4K
PiAgIHBpbmN0cmwgewo+ICAgICAgICAgcm9ja2NoaXAsZ3JmID0gPCZncGlvMjM0X2lvYz47Cj4K
PiAgICAgICAgIGdwaW8wIHsKPiAgICAgICAgICAgICAgICAgcm9ja2NoaXAsZ3JmID0gPCZncGlv
MF9pb2M+Owo+ICAgICAgICAgfTsKPiAgICAgICAgIGdwaW8xIHsKPiAgICAgICAgICAgICAgICAg
cm9ja2NoaXAsZ3JmID0gPCZncGlvMV9pb2M+Owo+ICAgICAgICAgfTsKPiAgICAgICAgIGdwaW8y
IHsgfTsKPiAgIH07Cj4KPiBGaXhlczogZGJkMjMxN2Q3YjlmICgicGluY3RybDogcm9ja2NoaXA6
IEFkZCByazM1MDYgcGluY3RybCBzdXBwb3J0IikKPiBTaWduZWQtb2ZmLWJ5OiBKb25hcyBLYXJs
bWFuIDxqb25hc0Brd2lib28uc2U+Cj4gUmV2aWV3ZWQtYnk6IEhlaWtvIFN0dWVibmVyIDxoZWlr
b0BzbnRlY2guZGU+CgpUb29rIG91dCB2MSBhbmQgcHV0IGluIHRoaXMgdjIgZm9yIGZpeGVzIGlu
c3RlYWQuCgpZb3VycywKTGludXMgV2FsbGVpagoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJv
Y2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
