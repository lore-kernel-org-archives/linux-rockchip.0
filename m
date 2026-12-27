Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AB7606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 27 Dec 2026 14:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fMXKJVQR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=EF2Zwee5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eO9Jf+bTSWlfaoIM15OxJJmPQHXKYNdd1mZrDGggEhQ=; b=fMXKJVQRnMMr7EMPdCfijtCRkW
	I2+hph12nLOZDImYmHpDsq9phx6XMPepIiSk/N5I9dh6yG5NKDR4IsFXV8QzpgWCjOm9YUf/6Sebf
	wiUmPvOxuSqVpt7ti1FsAHeiAZ00xRvVwTOgpfUpNEYDxc1p3gnBgPaaZWyLcY57nEhWZOYvSUkD0
	NTAhLR9lMZFeHiEp5eTdhGh0QXMTJWbngK1N4kZCQE3FABxCXLF6fDMrU5gbaV1RtR7tRb80vStVj
	qxW7Bewy2xa4GaBWVL9NyOyv/lX0v3NvTfkgiC4N3ESG0o5XojkY5vVcolSFGtARIlEUQwapHnuqT
	R4qXe8WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhpDy-00000000lgv-3rUr;
	Sun, 27 Dec 2026 14:27:50 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhpDw-00000000lgN-1HiL;
	Sun, 27 Dec 2026 14:27:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=Aqm82o2Rp5dJSOU3FZ9qdrRXFB2xT28ioXYeUOc81rw=; b=EF2Zwee5fzVrghwRUGwxSxfFlF
	HTM30f0GL+2wTqGi3pOl7gn8Zam6HuC4BAJG7/M+/KjbNGJYzVONfh2j6bomCJQBR1QGcUlz2SNze
	iittfHgWvC2ayBOO6SnI2Yr+h9/fcZP7oYRja4rX1f3i0+KwQCxxHETOr3/wQ/QQazoXRFvA5yuMC
	VMxY8nWKxsPTi38R7/o1dZC73LAAIlsljZzrRf5jUo/DEKPRoVMDDKY9GTPZaNv5tdKyQTMsWXG/T
	vkmETVYyDxG+GSTrxFaFPvu616GoRaJ02ucVk/+BidNYck9RuLvNFCA9E8pzIJ0kE84NIUzqPD6Z3
	XVxWmCIQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org,
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Sugar Zhang <sugar.zhang@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 cassiogabrielcontato@gmail.com, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bui duc phuc <phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Sun, 27 Dec 2026 15:27:39 +0100
Message-ID: <ugA7Qp3ZSuC6Bf6l732XkA@sntech.de>
In-Reply-To: <20261223125105.4862-4-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
 <20261223125105.4862-4-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_062748_406488_DF59E49A 
X-CRM114-Status: GOOD (  13.92  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gTWl0dHdvY2gsIDIzLiBEZXplbWJlciAyMDI2LCAxMzo1MTowNSBNaXR0ZWxldXJvcMOkaXNj
aGUgTm9ybWFsemVpdCBzY2hyaWViIHBodWNkdWMuYnVpQGdtYWlsLmNvbToKPiBGcm9tOiBidWkg
ZHVjIHBodWMgPHBodWNkdWMuYnVpQGdtYWlsLmNvbT4KPiAKPiBoY2xrIGlzIGFjcXVpcmVkIHdp
dGggZGV2bV9jbGtfZ2V0X2VuYWJsZWQoKSwgc28gaXQgc3RheXMgZW5hYmxlZCB1bnRpbAo+IHRo
ZSBkcml2ZXIgaXMgdW5ib3VuZCwgZXZlbiB3aGlsZSB0aGUgZGV2aWNlIGlzIHJ1bnRpbWUgc3Vz
cGVuZGVkLiBUaGlzCj4gd2FzdGVzIHBvd2VyLgo+IAo+IEdldCBoY2xrIHdpdGggZGV2bV9jbGtf
Z2V0KCkgYW5kIGVuYWJsZSBpdCBmcm9tIHRoZSBydW50aW1lIFBNIGNhbGxiYWNrcwo+IHRvZ2V0
aGVyIHdpdGggbWNsaywgc28gdGhhdCBpdCBpcyBvbmx5IG9uIHdoaWxlIHRoZSBkZXZpY2UgaXMg
YWN0aXZlLgo+IAo+IEFzIGhjbGsgaXMgbm93IG9mZiB1bnRpbCB0aGUgZmlyc3QgcnVudGltZSBy
ZXN1bWUsIHNldCB0aGUgcmVnbWFwIHRvCj4gY2FjaGUtb25seSBtb2RlIGluIHByb2JlKCkgdG8g
YXZvaWQgYWNjZXNzaW5nIHRoZSByZWdpc3RlcnMgYmVmb3JlIHRoZW4uCj4gCj4gU2lnbmVkLW9m
Zi1ieTogYnVpIGR1YyBwaHVjIDxwaHVjZHVjLmJ1aUBnbWFpbC5jb20+CgpJIGFzc3VtZSB0aGlz
IHdhcyB0ZXN0ZWQgdG8gaGFyZHdhcmUsIGp1c3QgdG8gbWFrZSBzdXJlIHRoZXJlIGlzIG5vCmJl
aGF2aW91ciBjaGFuZ2U/CgoKPiBAQCAtMTAxLDkgKzEwMiwxNSBAQCBzdGF0aWMgaW50IGkyc19y
dW50aW1lX3Jlc3VtZShzdHJ1Y3QgZGV2aWNlICpkZXYpCj4gIAlzdHJ1Y3QgcmtfaTJzX2RldiAq
aTJzID0gZGV2X2dldF9kcnZkYXRhKGRldik7Cj4gIAlpbnQgcmV0Owo+ICAKPiArCXJldCA9IGNs
a19wcmVwYXJlX2VuYWJsZShpMnMtPmhjbGspOwo+ICsJaWYgKHJldCkgewo+ICsJCWRldl9lcnIo
aTJzLT5kZXYsICJoY2xrIGVuYWJsZSBmYWlsZWQgJWRcbiIsIHJldCk7Cj4gKwkJcmV0dXJuIHJl
dDsKPiArCX0KCnBsZWFzZSBhZGQgYSBibGFuayBsaW5lIGJldHdlZW4gdGhlIGNsa19wcmVwYXJl
X2VuYWJsZSBjYWxscwoKCgo+ICAJcmV0ID0gY2xrX3ByZXBhcmVfZW5hYmxlKGkycy0+bWNsayk7
Cj4gIAlpZiAocmV0KSB7Cj4gLQkJZGV2X2VycihpMnMtPmRldiwgImNsb2NrIGVuYWJsZSBmYWls
ZWQgJWRcbiIsIHJldCk7Cj4gKwkJY2xrX2Rpc2FibGVfdW5wcmVwYXJlKGkycy0+aGNsayk7Cj4g
KwkJZGV2X2VycihpMnMtPmRldiwgIm1jbGsgZW5hYmxlIGZhaWxlZCAlZFxuIiwgcmV0KTsKPiAg
CQlyZXR1cm4gcmV0Owo+ICAJfQo+ICAKCndpdGggdGhhdApSZXZpZXdlZC1ieTogSGVpa28gU3R1
ZWJuZXIgPGhlaWtvQHNudGVjaC5kZT4KCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2Nr
Y2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
