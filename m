Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5D6606A332
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 21:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qVDqymlO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WY/08pFN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dvhMlbLE6HFE2v5lJP8l8qdWdN5lrC62M5HtSSjwuLg=; b=qVDqymlODLu02aQCK7lLC9pAoh
	7Ii/id2t8ZO2j98xxJXFXO/twVsWJc9colie8vUUYzSX4XJxy7FOUNx6mWYMTg5hTuk6x4EtUdLsA
	u14/WRLImqh4MFR7T8PnyTMKhnt4TbgNHekQyiTceC2eWDytwRymOtNSxN0TsRQK1g9NUTw1dd4iL
	E+95nnXBVBdA3+g1YOO+VOZOQXn/y5P6LbJMmcB4+LeJHxOX5AZLr+0+MlkydDhIY+QBFS+DTwsUl
	k3FCayw579iyN2mw9Ar6exeeKYHme3k4cFG2/hN0ASCgjTkIVC64ee0PW4ZJrxDrViiEvZNp5hSkH
	G9NChf7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY94Q-00000005tOl-2KzC;
	Mon, 30 Nov 2026 21:37:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY94P-00000005tOP-1KL5
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 21:37:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 845376230F
	for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 21:37:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29A7F1F00919
	for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 21:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074676;
	bh=bFx6h8Rjprqhgw83RX8VUV6ZsU98kgIjwybUbpJSUjM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WY/08pFNk1H++mIvJNZCpX0U/4cfL+8ptCpiSt9kf9E8JhPACDz7ZzL+LQU2kThev
	 Yi0VtF8cXDQKaZdCt+tXeqb7VT80slPDccqb0H5vESwg7ObPq5Ar+/H+j90OLs/ONA
	 QYERkbFqdlHgAYl9mTePBFXY1b5Qbg7vsKq91ISiWoCpEuy5OW84pLTIg657ClsqI/
	 OAwcMN8ounyTj6YVPo5LGRM/bJS+I/2scfIBpRfXWveTQU75ZU+bjveoEkuUjymfgJ
	 GKGuNGxf2IrW2dw3Q1q70mjZBTH7mItHv+GSOm8Zkmwb109Q0P1quJX3iiPCk80efY
	 XOXDDLOXpxy+w==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso102393091fa.0
        for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 13:37:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0C7I3E6Nxs1R+j4QqDJS0MuMt0jI3RCLYWUhTw9RJDoK6IEf+ekQ4on2OD98xviyjLl277WjrqyEd9dJGNw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/VCd9KW9vNcjq8SO816xB2cPHev7rB4HqT9EUxMdQF4dzv+yOY
	27uKKDs7q8dTy7s0iYfAePdLOc62POloqlDqgkFBUml6LmaPjRpATTfy4nJBy+UJbNRfr1naAz2
	AJPuIwazbm/Ai3IkCcgMAKv1Cs9rHWUE=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4b7a:958a with SMTP id
 2adb3069b0e04-5c1bc838c7emr8941556e87.7.1796074674939; Mon, 30 Nov 2026
 13:37:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121155810.706866-1-jonas@kwiboo.se>
In-Reply-To: <20261121155810.706866-1-jonas@kwiboo.se>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:37:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLnsdqkKHBamrTctuzJoPORmPjHJ93GCR3sb065QbJQedA@mail.gmail.com>
X-Gm-Features: Aa3M54qKU5pLdn0WE6jp_mIvQp1NrbgF8TNIogQ09YI-zQvYiTQK5_MPrH_QJdY
Message-ID: <CAD++jLnsdqkKHBamrTctuzJoPORmPjHJ93GCR3sb065QbJQedA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rockchip: Fix pull configuration readback on RK3506
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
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

T24gU2F0LCBOb3YgMjEsIDIwMjYgYXQgNDo1OeKAr1BNIEpvbmFzIEthcmxtYW4gPGpvbmFzQGt3
aWJvby5zZT4gd3JvdGU6Cgo+IHJvY2tjaGlwX2dldF9wdWxsKCkgaXMgbWlzc2luZyBhIFJLMzUw
NiBjYXNlIGFuZCBpbnN0ZWFkIHJldHVybnMgLUVJTlZBTAo+IGZvciBhbGwgcGlucy4gQXMgYSBy
ZXN1bHQsIHRoZSBwaW5jb25mLXBpbnMgZGVidWdmcyBmaWxlIG9taXRzIHRoZSBwdWxsCj4gY29u
ZmlndXJhdGlvbiBmb3IgYWxsIHBpbnMgb24gUkszNTA2Ogo+Cj4gICBwaW4gMCAoZ3BpbzAtMCk6
IC4uLiwgcGluIG91dHB1dCAoMSBsZXZlbCkKPiAgIHBpbiAxIChncGlvMC0xKTogLi4uLCBwaW4g
b3V0cHV0ICgxIGxldmVsKQo+ICAgcGluIDIgKGdwaW8wLTIpOiAuLi4sIHBpbiBvdXRwdXQgKDEg
bGV2ZWwpCj4gICBwaW4gMyAoZ3BpbzAtMyk6IC4uLiwgcGluIG91dHB1dCAoMCBsZXZlbCkKPgo+
IEFkZCBSSzM1MDYgdG8gdGhlIGNhc2UgdGhhdCBkZWNvZGVzIHRoZSBwdWxsIGNvbmZpZ3VyYXRp
b24gZnJvbSB0aGUKPiByZWdpc3RlciB2YWx1ZSB0byBmaXggcHVsbCBjb25maWd1cmF0aW9uIHJl
YWRiYWNrIG9uIFJLMzUwNi4KPgo+IEFmdGVyIHRoaXMgdGhlIHBpbmNvbmYtcGlucyBkZWJ1Z2Zz
IGZpbGUgaW5jbHVkZXMgcHVsbCBjb25maWd1cmF0aW9uOgo+Cj4gICBwaW4gMCAoZ3BpbzAtMCk6
IGlucHV0IGJpYXMgcHVsbCB1cCAoMSBvaG1zKSwgLi4uLCBwaW4gb3V0cHV0ICgxIGxldmVsKQo+
ICAgcGluIDEgKGdwaW8wLTEpOiBpbnB1dCBiaWFzIHB1bGwgZG93biAoMSBvaG1zKSwgLi4uLCBw
aW4gb3V0cHV0ICgxIGxldmVsKQo+ICAgcGluIDIgKGdwaW8wLTIpOiBpbnB1dCBiaWFzIHB1bGwg
dXAgKDEgb2htcyksIC4uLiwgcGluIG91dHB1dCAoMSBsZXZlbCkKPiAgIHBpbiAzIChncGlvMC0z
KTogaW5wdXQgYmlhcyBwdWxsIGRvd24gKDEgb2htcyksIC4uLiwgcGluIG91dHB1dCAoMCBsZXZl
bCkKPgo+IEZpeGVzOiBkYmQyMzE3ZDdiOWYgKCJwaW5jdHJsOiByb2NrY2hpcDogQWRkIHJrMzUw
NiBwaW5jdHJsIHN1cHBvcnQiKQo+IFNpZ25lZC1vZmYtYnk6IEpvbmFzIEthcmxtYW4gPGpvbmFz
QGt3aWJvby5zZT4KClBhdGNoIGFwcGxpZWQgZm9yIGZpeGVzIQoKWW91cnMsCkxpbnVzIFdhbGxl
aWoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2No
aXAK
