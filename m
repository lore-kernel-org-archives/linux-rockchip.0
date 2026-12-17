Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2EE606A6B1
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JsXKIods;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=McSNyC54
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TgULE+8SBPrNLhxRBiK/rzMu9CJNZX9hCBwPOTy4Bfo=; b=JsXKIodsQC7FS/sym7kZ7rC6su
	HADgXbWs/nqDslKoqOhgfoJj/Qnp8E7PnkCcsVEw2cuDmgN+F3TZoMpbV0rYnZ3Zbj7DK0nnTjYp7
	7ateunX8J++XKAGCFOq5zje4RcJYSRlhmwwO632md8FihDz1/YV4nlL70dIuLaT8/oYFPsBzu4/Rd
	sV5VJcBp3A+BTAQQ+x81PRyGHj8Z7uzR+k/cfmucI9zN4HQmULgk1eRxJ09AgCd+YSgHNVouhd5VJ
	paW/bStzH/0w5djheQJzZzaU4eBhTG09RQVoWT6DcotxEx4OnkIa4UQscpGW1Yh9KhisEMMYEGvi9
	Yr4CT1Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cj-0000000GYhu-42bR;
	Thu, 17 Dec 2026 11:26:13 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cg-0000000GYdg-04KN;
	Thu, 17 Dec 2026 11:26:12 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4C3141A1AF6;
	Thu, 17 Dec 2026 11:26:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 17C59604ED;
	Thu, 17 Dec 2026 11:26:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 206B4103C0B34;
	Thu, 17 Dec 2026 12:26:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506767; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bNGj7xTuA8AQZ/0T2WhkU12ffx+gc2pC/ngaWeJdRiY=;
	b=McSNyC548SK79LUfbMrITZNg6uZsfCeMu38VntJFx8OjyVanCRxsko1lNupecm0P+89avy
	ZInvbSzSqqlDQRIc34v6y/aOaUU5+i4+4Wk71zSxAC/2mXOqZiycbzjOjlXeDso+ajw7MX
	Zv4YHLDkTLPyUtnummJGzEvIbebyMrPVK65NdnYm0k+gvSA6dETCSmjfkiEF2U20K3ILSa
	HuTZZk31plJ0lx/mwlvKjVBafO9GgNYuvY8dnu4aTxhIJH4EqwXPNCjCoaF97jP7Z7RPFC
	k6MwqFz2+3vTM21vzS2Nje9eHhwBiTDSIjB49ZHSOITSynqUeonkL6BFTFd8Mw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Heiko Stuebner <heiko@sntech.de>, 
 Kees Cook <kees+treewide@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Aleksandr Dovydenkov <asd@altlinux.org>
Cc: Yifeng Zhao <yifeng.zhao@rock-chips.com>, linux-kernel@vger.kernel.org, 
 lvc-project@linuxtesting.org
In-Reply-To: <20261215154119.1005865-1-asd@altlinux.org>
References: <20261215154119.1005865-1-asd@altlinux.org>
Subject: Re: [PATCH] mtd: rawnand: rockchip: write nfc->page_buf in raw
 page write
Message-Id: <179750676400.120437.12114658045948411086.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032610_414344_7790D567 
X-CRM114-Status: GOOD (  10.93  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAxNSBEZWMgMjAyNiAxODo0MToxOSArMDMwMCwgQWxla3NhbmRyIERvdnlkZW5rb3Yg
d3JvdGU6Cj4gSW4gcmtfbmZjX3dyaXRlX3BhZ2VfcmF3KCksIHRoZSBkcml2ZXIgcHJlcGFyZXMg
dGhlIHBhZ2UgaW4gdGhlCj4gY29udHJvbGxlciBsYXlvdXQ6IGRhdGEsIHN5c3RlbSBkYXRhIGFu
ZCBFQ0MgYnl0ZXMgZm9yIGVhY2ggc3RlcCBpbgo+IG5mYy0+cGFnZV9idWYsIGJ1dCB0aGVuIHBh
c3NlcyB0aGUgb3JpZ2luYWwgJ2J1ZicgdG8gcmtfbmZjX3dyaXRlX2J1ZigpCj4gaW5zdGVhZCBv
ZiBuZmMtPnBhZ2VfYnVmLgo+IAo+IFRoaXMgbGVhZHMgdG86Cj4gMS4gVGhlIHBhZ2UgYmVpbmcg
d3JpdHRlbiB0byB0aGUgZmxhc2ggaW4gYSB3cm9uZyBsYXlvdXQsIHNvIGEgcmF3Cj4gICAgd3Jp
dGUgZm9sbG93ZWQgYnkgYSByYXcgcmVhZCBkb2VzIG5vdCByb3VuZC10cmlwLgo+IDIuIEFuIG91
dC1vZi1ib3VuZHMgcmVhZDogJ2J1ZicgaXMgb25seSBndWFyYW50ZWVkIHRvIGhvbGQKPiAgICBt
dGQtPndyaXRlc2l6ZSBieXRlcywgd2hpbGUgcmtfbmZjX3dyaXRlX2J1ZigpIHNlbmRzCj4gICAg
bXRkLT53cml0ZXNpemUgKyBtdGQtPm9vYnNpemUgYnl0ZXMuIFRoaXMgbWF5IGhhcHBlbiB3aGVu
IHRoZSBOQU5ECj4gICAgY29yZSBwYXNzZXMgdGhlIGNhbGxlcidzIGJ1ZmZlciBkaXJlY3RseS4K
PiAKPiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25leHQsIHRoYW5rcyEKClsxLzFdIG10ZDogcmF3
bmFuZDogcm9ja2NoaXA6IHdyaXRlIG5mYy0+cGFnZV9idWYgaW4gcmF3IHBhZ2Ugd3JpdGUKICAg
ICAgY29tbWl0OiA0YjgyMTI2NGZmODZhZjc3OGU4YjIzMzA0ZTE4OTg5NjQwZGZhN2M1CgpQYXRj
aGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBh
cnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRo
ZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJv
Y2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
