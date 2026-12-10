Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D1A606A329
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 21:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bWPhaQLZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNFsn4Xz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=maTRQ58c3f4SLwbJgEjbTJUdH5ohvpqc7lZpQNhiKBY=; b=bWPhaQLZTuXQBVKtViWwxW6FyC
	fbyjTBSa6rFzNWcBR+3v9lJARjymR5tRQPgz2PhSMiO8JUb3o55lVoniee24gqCWx/n0YDeceHX6l
	KYjik+0w8Tn9ik7ylYjJ5KVY+lwc4om8HN9taJQxtLMWvRANbJMOOYrodBNp9kEl+oPasIcQDKwfw
	ppTuoDLsLpyw8AlSry5laxqVVanuh2A9ieHIhu35lP0KCLvvXbQxztb4wex65UBVeufWoVBhKl0wJ
	3AdyHFfLdo/owaoFaN0H686eFrVtI36qXpY7bF3XEIhrcZkPlfzotFTWShgyI4i3vosGvBqdOteqr
	WjXyQ0Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblXc-0000000GfrP-2Akh;
	Thu, 10 Dec 2026 21:19:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblXb-0000000Gfr2-20A6
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 21:19:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 943C361B44
	for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 21:19:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB021F00936
	for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 21:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937542;
	bh=zSgmDdpZp4cg2frSDJ2f2T+eHeAeYZVdUd1tG2tRg8E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nNFsn4XzrqYj7OLZwTiVn5QBNrrQqSHorZiFGr1Qg6gr/pgTNFm1FakAlJ5+hBGrA
	 4dmfeEqPaAcNj9gnMdZoGyMflCOC/FmAb/0A/UXbZhv8zizUiYaRkjB5upAyv9xW4V
	 v4JBEWfAm8kbWnK7Zz3io1w0ZJcvIfZ7eVbx1S7KgS2m4xWRoPcqaiSF/HT4vuOjmt
	 TMhgfouhECg/cNJCSavUvfCASihtWo8+ers1MOomAtxghUhoQCE72dGYFWfkXCpXSI
	 rSBM+XO8Jo0/3jX2YU/ynF7dXRrbBxpuVrtpLn4H0twK310nFq9cSWPDv+UFs77Dr4
	 2U9uDFBVtgETw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so138916e87.1
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 13:19:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEUPnBQvz/zHwV05CUZElY2NBUeqNgn2n4/19pCgCYnMJC2WoUK0XNTCMZNq9i+FPlssAETbaaLkHUlkwdcZQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHR2qu+0KqAJmGTBLusH/OJUY8JydbyCREXc2LNn9hA2t4lYbmo
	CGzrTDWU1jvFc5Z2r4kN+CwWWRWYXyrRJhajbKnLLCV/Qsp9BXrCZ5Y7fjWJGGohELpF+FtgQrN
	u6Ja80pTZEVjAQHcr84bzLPOK+wm+4xQ=
X-Received: by 2002:a05:6512:3f14:b0:5c1:c192:8f0 with SMTP id
 2adb3069b0e04-5c5054ad111mr125282e87.4.1796937541058; Thu, 10 Dec 2026
 13:19:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-5-lee@kernel.org>
In-Reply-To: <20261208143729.732005-5-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:18:48 +0100
X-Gmail-Original-Message-ID: <CAD++jL=0ntRSyjrzYO54NBs_L2ktMJnD7E_OFU0JhF+ee_mr6w@mail.gmail.com>
X-Gm-Features: Aa3M54onWH-PJmYA3BF_fIBN02skdbYshcwDTxtaOv7H2eBZDpvmEjnSUG1YoMM
Message-ID: <CAD++jL=0ntRSyjrzYO54NBs_L2ktMJnD7E_OFU0JhF+ee_mr6w@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] gpio: rockchip: Unregister gpiochip on pin-range
 lookup errors
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Jianqun Xu <jay.xu@rock-chips.com>, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCAzOjM44oCvUE0gTGVlIEpvbmVzIDxsZWVAa2VybmVsLm9y
Zz4gd3JvdGU6Cgo+IEFmdGVyIGdwaW9jaGlwX2FkZF9kYXRhKCkgc3VjY2VlZHMgaW4gcm9ja2No
aXBfZ3Bpb2xpYl9yZWdpc3RlcigpLCB0aGUKPiBmYWxsYmFjayBwYXRoIHdoZW4gZ3Bpby1yYW5n
ZXMgaXMgYWJzZW50IHJldHVybnMgLUVOT0RBVEEgb3IgLUVOT0RFVgo+IGRpcmVjdGx5IHdoZW4g
dGhlIHBhcmVudCBwaW5jdHJsIG5vZGUgb3IgZGV2aWNlIGNhbm5vdCBiZSBmb3VuZCwKPiBza2lw
cGluZyB0aGUgZmFpbCBsYWJlbCB0aGF0IGNhbGxzIGdwaW9jaGlwX3JlbW92ZSgpLgo+Cj4gSnVt
cCB0byB0aGUgZmFpbCBsYWJlbCBvbiBib3RoIGVycm9yIHBhdGhzIHNvIHRoZSBHUElPIGNoaXAg
aXMgcHJvcGVybHkKPiB1bnJlZ2lzdGVyZWQgb24gcHJvYmUgZmFpbHVyZS4KPgo+IEZpeGVzOiA5
MzZlZTI2NzVlZWUgKCJncGlvL3JvY2tjaGlwOiBhZGQgZHJpdmVyIGZvciByb2NrY2hpcCBncGlv
IikKPiBDbG9zZXM6IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9idWcvbGludXgtZDMzNmJiMzMtNzM4
MS00NWFjLTg2OGYtMTEyNDE5MGMyN2ExCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBT
aWduZWQtb2ZmLWJ5OiBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPgoKUmV2aWV3ZWQtYnk6IExp
bnVzIFdhbGxlaWogPGxpbnVzd0BrZXJuZWwub3JnPgoKWW91cnMsCkxpbnVzIFdhbGxlaWoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tj
aGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
