Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BF4606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 14:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rv7sH0s/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=czsjyhj1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9TUCYXr4lhoB/66nbJJTe0HX55O3/zoeXo9Z2sTYP44=; b=Rv7sH0s/pLneF2CDu6O6zcwdR4
	N659qBeOZB6bJxkPqJTgSoZjwZ+HDJJw1BZT4MZPDyyT73K4S0vipToICgMvW3uzo9M/2ktcqCG1f
	mbBofDPvTeeGtWqamoyHxnry4/eVG67pm4IIz4EVD3Bn0W19Ulw4BlnzEFNa6jsCBtdsQGgXKf3XZ
	OQy4diFcp/on4HT8dHPC7OF72yF/eaBHn5aVzaqaj2IOXUgzYUc5VOGaZol0qa514rETkDUkv2i0F
	EdG3D7BX5fvX6P+hQlllVW1lOwQqu4anEBbi1df7p8504JvMQUOKnLinigf5e8ZQpD48Vm93j6z8v
	c43eu8Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIl9-0000000CIIN-1E1w;
	Wed, 09 Dec 2026 14:35:07 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIl7-0000000CIFk-0GFU;
	Wed, 09 Dec 2026 14:35:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ndBJMfOw3nk1puV0BIgNHGANXtUY+sGLx4QJy4P3BHE=; b=czsjyhj1sWPMvxvQiMabx37Ais
	JvH3zDBu3qA/cRhtlyeqq1k8243oKFNCuXNpXcFTx368su6gGhJugYYMUO92lO5XxA1DkRAS1SBhg
	OubO9grTzzUui3mD/L0bE9K/nS8WYVJpgiJpqpyN7x5rtYzJ1l2kW+qFAyI1axaOL9ksBUxXQhdMR
	sFXDP7eNbk+2kjM/n1n4JTru7U2S8LzY8EdVdTSp3TnQZ69QePMmbhKRucDlu8/fNblRiyJLJdDr7
	GJnVX5EbT2Onqh2Gwcy9+q7/zCoI5qusmqbPp2Qyt/0osbFoONgBY6xRQHy69UxS/uTNZBCJlHvQk
	Ybt7OIhg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Viktor Oreshkin <imselfish@stek29.rocks>, joachim.eastwood@gmail.com
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org,
 Joachim Eastwood <joachim.eastwood@gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
Date: Wed, 09 Dec 2026 15:34:56 +0100
Message-ID: <pog4hyl6QQitKUftOCKfUw@sntech.de>
In-Reply-To: <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_063505_391735_8D8E02B0 
X-CRM114-Status: GOOD (  14.17  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gTW9udGFnLCA3LiBEZXplbWJlciAyMDI2LCAyMjo1NzoxNSBNaXR0ZWxldXJvcMOkaXNjaGUg
Tm9ybWFsemVpdCBzY2hyaWViIEpvYWNoaW0gRWFzdHdvb2QgdmlhIEI0IFJlbGF5Ogo+IEZyb206
IEpvYWNoaW0gRWFzdHdvb2QgPGpvYWNoaW0uZWFzdHdvb2RAZ21haWwuY29tPgo+IAo+IEZpeCBI
RE1JIEVESUQgcmVhZGluZyBieSBlbmFibGluZyBwdWxsLXVwcyBvbiBEREMgU0NMIGFuZCBTREEg
cGlucy4gV2l0aAo+IHB1bGwtdXBzIGVuYWJsZWQgcmVhZGluZyBFRElEIHdvcmtzIGZpbmUgb24g
dHdvIHRlc3RlZCBUVnMuIEV4YWN0bHkgd2h5Cj4gdGhpcyBpcyBuZWNlc3NhcnkgZm9yIHRoaXMg
Ym9hcmQgaXMgbm90IGtub3duLiBCdXQgdGhlcmUgbXVzdCBiZSBzb21lCj4ga2luZGEgZGVzaWdu
IGZsYXcuCj4gCj4gRml4ZXM6IGI1Mzg2NDgxMWIzNSAoImFybTY0OiBkdHM6IHJvY2tjaGlwOiBB
ZGQgSDk2IE1heCBWNTggVFYgQm94IGJhc2VkIG9uIFJLMzU4OCBTb0MiKQo+IFN1Z2dlc3RlZC1i
eTogVmlrdG9yIE9yZXNoa2luIDxpbXNlbGZpc2hAc3RlazI5LnJvY2tzPgo+IFNpZ25lZC1vZmYt
Ynk6IEpvYWNoaW0gRWFzdHdvb2QgPGpvYWNoaW0uZWFzdHdvb2RAZ21haWwuY29tPgo+IC0tLQo+
ICBhcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1oOTYtbWF4LXY1OC5kdHMgfCA4
ICsrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0t
Z2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtaDk2LW1heC12NTguZHRz
IGIvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtaDk2LW1heC12NTguZHRzCj4g
aW5kZXggZTg2OWY3ZWNmOTNjZS4uODgzM2QwNDQ4MGRhNSAxMDA2NDQKPiAtLS0gYS9hcmNoL2Fy
bTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1oOTYtbWF4LXY1OC5kdHMKPiArKysgYi9hcmNo
L2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1oOTYtbWF4LXY1OC5kdHMKPiBAQCAtMzQ4
LDYgKzM0OCwxNCBAQCBoZG1pIHsKPiAgCQloZG1pMF90eF9vbl9oOiBoZG1pMC10eC1vbi1oIHsK
PiAgCQkJcm9ja2NoaXAscGlucyA9IDw0IFJLX1BCMSBSS19GVU5DX0dQSU8gJnBjZmdfcHVsbF9u
b25lPjsKPiAgCQl9Owo+ICsKPiArCQloZG1pbTBfdHgwX3NjbDogaGRtaW0wLXR4MC1zY2wgewo+
ICsJCQlyb2NrY2hpcCxwaW5zID0gPDQgUktfUEI3IDUgJnBjZmdfcHVsbF91cF9kcnZfbGV2ZWxf
NT47Cj4gKwkJfTsKPiArCj4gKwkJaGRtaW0wX3R4MF9zZGE6IGhkbWltMC10eDAtc2RhIHsKPiAr
CQkJcm9ja2NoaXAscGlucyA9IDw0IFJLX1BDMCA1ICZwY2ZnX3B1bGxfdXBfZHJ2X2xldmVsXzE+
Owo+ICsJCX07CgpobW0sIG5vdCBzdXJlIGlmIHRoYXQgd29uJ3QgY2F1c2UgcHJvYmxlbXMgZG93
biB0aGUgcm9hZC4gV2l0aCB0aGlzIGNoYW5nZSwKdGhlIGJvYXJkIGhhcyB0d28gZGVmaW5pdGlv
bnMgaGVyZSBhbmQgaW4gcmszNTg4LWJhc2UtcGluY3RybC5kdHNpIC4KCkFuZCBpZiBmb3Igd2hh
dGV2ZXIgcmVhc29uIHRoZSBub2RlLW5hbWUgaW4gdGhlIHBpbmN0cmwuZHRzaSBjaGFuZ2VzLCBh
bGwKaGVsbCBicmVha3MgbG9va3MgOy0pIC4KClNvIEknZCB0aGluayB0aGUgcGluY3RybCBvdmVy
cmlkZSBzaG91bGQgZG8gaXQgdmlhCgomaGRtaW0wX3R4MF9zY2wgewoJcm9ja2NoaXAscGlucyA9
IDw0IFJLX1BCNyA1ICZwY2ZnX3B1bGxfdXBfZHJ2X2xldmVsXzU+Owp9OwoKJmhkbWltMF90eDBf
c2RhIHsKCXJvY2tjaGlwLHBpbnMgPSA8NCBSS19QQzAgNSAmcGNmZ19wdWxsX3VwX2Rydl9sZXZl
bF8xPjsKfTsKCnRvIHByZXZlbnQgYW55IHN1Y2ggY29uZmxpY3RzLgoKCkhlaWtvCgoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlw
IG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
