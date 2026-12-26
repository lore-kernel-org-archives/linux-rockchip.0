Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37F7606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 00:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dj0iN9UO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=EURlYVb7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rYwLrP8nEGshOen9CeSHDTXQC9LVymqQgkA20hBLfzU=; b=Dj0iN9UOvR8TYnne1l/fVcd8Pk
	5dxP0J1y+eM5fKZho7dJiXcqyat5B1URJ+UAAUvhIuIRNdN8cJCHdshvRAh+XTdBKOs7g1QXRh/yc
	xYZzoihMoKAwkQtMMh7WStVBgOebN6FSCzxoZBoqe2oIuKOfms+Pc7OA6Hj21MoOi522eUGU2NykW
	Uqgibn8+U1OXE27dyCpQDPrOH82/6Zb+p1RWhULw/xdmkty1igxvic12TKN/06CRlH0FjdA2ZFkE+
	vkJC/4cjpgvMlL0qHTTy9Lo1m2L0ktabiGLr8e63CvdBdU1I5MdA7TU6WEO7VkPxYH72SnzGrz4Or
	jQAz7d2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFPJ-0000000Gq5P-1Gyl;
	Sat, 26 Dec 2026 00:13:09 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFPG-0000000Gq4x-4AjT;
	Sat, 26 Dec 2026 00:13:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ugJ/bCAiRjWKlhZNvZGY33M2hq8zWgifutjIS1uIPCo=; b=EURlYVb7LhePsycPrO0nkRRxzy
	OlJtFYB2376xzfR3H2u4A7Zf1VI4P9Q3yX/pZxtBKCrTvgG6skeF+jcbiNnj1MzZiPykpQ/sRwct3
	RToH9tOwGCFdyETvtsD6PiaRWRqmOsn4sQh4JwfRC4epEBy1uNdIUkQ7GtNiEg1cyKS2ChUGqvOG4
	QM19G2E4TLsF7G9dpH2EWLst9cTDFLyrJKdmSv/034ieNLPs+L6WEgUVRkTKm1pkeOjFwCTJ1u2Rn
	qQ/1trdAa1GEzGPDl5HjS0qB3qVwLhK+kO82KH/RDk6UN0Uhz+7i0eCDHT5ackrKJkET0KLYrYTo+
	WCi7SrqQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Krzysztof Kozlowski <krzk@kernel.org>, Ruiqi Liu <Pnut@vip.qq.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 2/3] dt-bindings: soc: rockchip: grf: Add USB mass storage
 reboot mode
Date: Sat, 26 Dec 2026 01:12:59 +0100
Message-ID: <d-V1uWSyRfGFNDGX-RCaHg@sntech.de>
In-Reply-To: <tencent_8947A8C2DDB05D9D71F3492E205903624808@qq.com>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
 <179818817042.33409.33747274689612406.b4-reply@b4>
 <tencent_8947A8C2DDB05D9D71F3492E205903624808@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_161307_056825_07FE5A1F 
X-CRM114-Status: GOOD (  14.65  )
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRnJlaXRhZywgMjUuIERlemVtYmVyIDIwMjYsIDA5OjU4OjM5IE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgUnVpcWkgTGl1Ogo+IE9uIEZyaSwgRGVjIDI1LCAyMDI2IGF0
IDA5OjQyOjUwQU0gKzAxMDAsIEtyenlzenRvZiBLb3psb3dza2kgd3JvdGU6Cj4gPiBObywgQUJJ
IGlzIG5vdCBmaXhlZC4gV2hhdGV2ZXIgYmluZGluZ3MgVS1Cb290IGNvbnRyaWJ1dG9ycyB3YW50
ZWQsIHRoZXkKPiA+IEhBRCBUTyBjb25zdWx0IGl0IHdpdGggTGludXggZmlyc3QgaWYgdGhleSB3
YW50IHRoYXQgdG8gYmUgQUJJIGZvcgo+ID4gTGludXguCj4gPgo+ID4gcm9jay1jaGlwcyBhZGRp
bmcgc29tZSByYW5kb20gQUJJIGJ5cGFzc2luZyBMaW51eCBpcyB0aGVyZWZvcmUgbm90IGFuCj4g
PiBBQkkgZm9yIHVzLiBFdmVuIGlmIGl0IHdhcyBhZGRlZCBpbiAyMDE2Lgo+ID4KPiA+IFlvdSBu
ZXZlciByZXNwb25kZWQgdG8gY29tbWVudHMsIHNvIEkgbmVlZCB0byBrZWVwIHJlcGVhdGluZyBt
eXNlbGYuCj4gPgo+ID4gSSB3aWxsIG5vdCByZXBlYXQgbW9yZSwganVzdCBOQUsuCj4gCj4gSGkg
S3J6eXN6dG9mLAo+IAo+IEFwb2xvZ2llcyBmb3Igc2VuZGluZyB2MiB3aXRob3V0IGZpcnN0IHJl
cGx5aW5nIG9uIHRoZSB2MSB0aHJlYWQgdG8KPiBkaXNjdXNzIHlvdXIgY29tbWVudC4KPiAKPiBV
bmRlcnN0b29kIHJlZ2FyZGluZyB0aGUgRFQgYmluZGluZ3MgQUJJIHBvbGljeTsgSSB3aWxsIGRy
b3AgcGF0Y2ggMi8zCj4gKEJPT1RfVU1TIC8gbW9kZS11bXMpIGZyb20gdGhpcyBzZXJpZXMuIEJl
Zm9yZSBzZW5kaW5nIHYzLCBkbyBwYXRjaCAxLzMKPiAocm9ja2NoaXAscmszNTg4LXBtdTAtZ3Jm
KSBhbmQgcGF0Y2ggMy8zIChyazM1ODgtYmFzZS5kdHNpIHBtdTBfZ3JmIHdpdGgKPiBvbmx5IHRo
ZSBleGlzdGluZyBzdGFuZGFyZCByZWJvb3QtbW9kZSBwcm9wZXJ0aWVzKSBsb29rIG9rYXkgdG8g
eW91IGFuZAo+IEhlaWtvPwoKeW91J2xsIGhhdmUgdG8gZHJvcCB0aGUgVU1TIHBhcnQgZnJvbSBw
YXRjaCAzIHdoZW4geW91IGRyb3AgdGhpcyBwYXRjaCwKYnV0IG90aGVyd2lzZSBwYXRjaGVzIDEr
MyBsb29rIGZpbmUuCgoKSGVpa28KCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlw
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yb2NrY2hpcAo=
