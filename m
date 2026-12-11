Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D0B606A6B0
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 10:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eG4kMaB6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=veRFasGq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4BUjtnXtX4HUBieGMDABcLLdV1uK29pqjD6/uczFRMs=; b=eG4kMaB6DfPFC69aNnb5n55C3Z
	taLgptYBSl3Scy7DkHUVAEpUsT2kfNRF6ZCjTc8CYAE45OCDzY9g/PIjdhd5zsWG5T8HziIpy7FL4
	lqcKhC0JlMLcmJO6Qst6x9q6SM4fN1EQC8MxloDH3txxQdeQCaHGhTxsVyFjc+y7ZQlw+HIez8diP
	AWpmkzsaqybV4RtxRYKK9zOB74iplYK7+Sa34PvPDMeWRH08WiIHYY13x7ltM2MFlmCSnSzMF6s97
	8NZLPDKZBNV2BpeuvtFricV/Gp0SzLpLFou9+wetHEqU7i4r9UdrM8JJzcXgwGftZ3CriZsmqsFrY
	Lo5WUwGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxU5-00000000LxD-3snn;
	Fri, 11 Dec 2026 10:04:13 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTV-00000000L9X-3t6R;
	Fri, 11 Dec 2026 10:03:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=nN+UzmcIuGJFT+sSyAEragyoqbUaS0RSZ3u4Bk6GanI=; b=veRFasGqiYPSED+qbpOtDJNepn
	pId3qTedc0o5mgssxrGlXpUFK3BRFqaSHcy4BayfuWpAdcHk8RB4QKAr3kJnFjdKipoCBapA6CPxk
	kbfeLBWvQuiyuxrXuWZN1V1aqtOpDfKaua88LqhkgXkta+s87Os+cL5ztbZ2UGEnl+o1U3PIe6mSR
	7Ce5+csQoNQc5PGwam5D7q/uYQ8y3Z552M9B1tkhZVl8QcKK1/pIeDJpotHhwSWeEw0VHpE7vWy03
	0z2tjO7qL/qwUQzeVvsDvjLftlaGDCUpKoNZNoDLXgGytX6e1K4WSM0TEaSNBPoz6bv+OdiQgDl0+
	5yn7FRiA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: devicetree@vger.kernel.org, Aethersailor <me@asailor.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Date: Fri, 11 Dec 2026 11:03:30 +0100
Message-ID: <PfgBS3E0SBGJN_FiGOv9zA@sntech.de>
In-Reply-To: <010001a2639d6d46-765a31b9-8895-488c-af05-1222e187d9e3-000000@email.amazonses.com>
References: <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
 <010001a2639d6d46-765a31b9-8895-488c-af05-1222e187d9e3-000000@email.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020337_999794_93C59508 
X-CRM114-Status: UNSURE (   8.73  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRnJlaXRhZywgMTEuIERlemVtYmVyIDIwMjYsIDA2OjM5OjUxIE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQWV0aGVyc2FpbG9yOgo+IEZyb206IEtDck8gPDIyMDkzNTIz
MDFAcXEuY29tPgo+IAo+IERlc2NyaWJlIHRoZSBSSzM1NjgtYmFzZWQgWGlHdWFQaSBWMyBjYXJy
aWVyIHdpdGggb25ib2FyZCBlTU1DLCBhCj4gbWljcm9TRCBzbG90LCB0d28gUlRMODIxMUYgR2ln
YWJpdCBFdGhlcm5ldCBQSFlzLCBIRE1JLCBVU0IsIGEgUFdNCj4gZmFuIGFuZCBQQ0llIGV4cGFu
c2lvbiBzbG90cy4KPiAKPiBVc2UgdGhlIGNvbW1vbiBSSzM1NjggZGV2aWNlIHRyZWUuIEtlZXAg
dGhlIGVNTUMgYW5kIG1pY3JvU0QgYWxpYXNlcwo+IHN0YWJsZSBhbmQgdXNlIHRoZSBTb0MncyBD
UFUgY29vbGluZyBtYXAgYWxvbmdzaWRlIHRoZSBib2FyZCdzIGZvdXIKPiBmYW4gY29vbGluZyBt
YXBzLgo+IAo+IEdQSU8wX0Q0IGNvbnRyb2xzIHRoZSBQQ0llIHJlZmVyZW5jZS1jbG9jaywgV2kt
RmkgYW5kIFdXQU4gc3VwcGxpZXMuCj4gTW9kZWwgdGhlaXIgc2hhcmVkIGVuYWJsZSBhbmQgdGhl
IHNlcGFyYXRlIHN1cHBseSBpbnB1dHMgYXMgc2hvd24KPiBpbiB0aGUgVjMgY2FycmllciBzY2hl
bWF0aWMuCj4gCj4gTGluazogaHR0cHM6Ly9naXRodWIuY29tL2ltbW9ydGFsd3J0L2ltbW9ydGFs
d3J0L2NvbW1pdC9lZGY5MTU0ZjZkMjQzNmRhM2FmMmQ2NjYwNjA0NGMzZWQ4NDAxNjM5Cj4gU2ln
bmVkLW9mZi1ieTogS0NyTyA8MjIwOTM1MjMwMUBxcS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogVGlh
bmxpbmcgU2hlbiA8Y25zenRsQGltbW9ydGFsd3J0Lm9yZz4KPiBTaWduZWQtb2ZmLWJ5OiBBZXRo
ZXJzYWlsb3IgPG1lQGFzYWlsb3Iub3JnPgoKd2UgZ2VuZXJhbGx5IGV4cGVjdCByZWFsIG5hbWVz
IGhlcmUgcGxlYXNlLgoKCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcm9ja2NoaXAK
