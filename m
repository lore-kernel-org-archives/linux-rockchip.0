Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DE5606A31F
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PTq8rkgY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ZyHJM3VC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oZ6rTlm53pM6Crom9UQvXWWzVl3eB/c8hk0fjF1Ti6w=; b=PTq8rkgYz09S/NbIaun8pHLCpE
	olqPwUrOVJr8WxA+yiRn+PrbjquQ5CNtQw9kplSuQPDJcCY47dFBFt/v00uYZYDdr0mfROyxw4OtM
	eZRtFdLkuZdG7ESDadaSSOxdZVw84fcVE6gT15yNGTXMy9GIvs+NxeHPSrAGbqeQzkYkmy6Z969ml
	uuoMGH+sIqaOf89eYnigTuXbsbM/EwKk8+H2/BLKB6dLSpA7Fum3FUrCyx+dhiTHqeDtPlK77Unz+
	QCj5yaRuMb3l2e9FVrq451q5zf1iWM7xLAd1rjFhTbjy5arMTZa9I3weiAbANYRA5WJXGnAXynBRF
	Nuee2pag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4e-0000000BEcr-1bxx;
	Tue, 15 Dec 2026 17:12:24 +0000
Received: from [185.11.138.130] (helo=gloria.sntech.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4M-0000000BEOb-2BAb;
	Tue, 15 Dec 2026 17:12:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=IG6QgPE8I4DRHsrMEdRPZUCgEvvhZ1+S+2ufnVTSySQ=; b=ZyHJM3VC5qHFAJP0KvE5zP8vKF
	6hLKIwuvYeVCLpVT1X4ZJOoR/LoLndV3WmBQWVN6pYEP8wUmwqWB/nf1m8vLN/RMzjfMpuEiDbpgw
	BuoFIhd5VMt5LeaFrrtntnG11YDJkec1Ojx9MTpAvfRVbkNJl6nbaVIyGZEHSIX487vWtA126bkG+
	axEbZwUc5J2z5g+YJApN9uaZlfCbD0/LjIKlwKfyhrpY0Qvj5H2rdF5GzhsO8qCyKDhzG6DvE0Rbi
	VisaS8wXxYtJJMvqm9pjYIX2RfF5XDyUTigzdfjj3J/jdJQmG3yHIlEOICZRAIMChORYBsrpE2V75
	L/HfHFTw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Ricardo Pardini <ricardo@pardini.net>,
 Igor Paunovic <royalnet026@gmail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
Date: Tue, 15 Dec 2026 18:11:17 +0100
Message-ID: <CS85QZpsSnSzhI_U2uHIiQ@sntech.de>
In-Reply-To: <798cef54-e6c0-4e79-bfb4-9101fde716af@collabora.com>
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
 <798cef54-e6c0-4e79-bfb4-9101fde716af@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091207_106389_46F76C96 
X-CRM114-Status: GOOD (  19.86  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRGllbnN0YWcsIDE1LiBEZXplbWJlciAyMDI2LCAxNTowMzo1MCBNaXR0ZWxldXJvcMOkaXNj
aGUgTm9ybWFsemVpdCBzY2hyaWViIERtaXRyeSBPc2lwZW5rbzoKPiBPbiAxMi8xNS8yNiAxNToz
NiwgUmljYXJkbyBQYXJkaW5pIHdyb3RlOgo+ID4gT24gMjEvMDcvMjAyNiAwODo0MSwgSWdvciBQ
YXVub3ZpYyB3cm90ZToKPiA+PiBBZGQgYSBzaGFyZWQgc2ltcGxlLWF1ZGlvLWNhcmQgcm91dGlu
ZyB0aGUgcmVjZWl2ZXIgSTJTIERBSSB0bwo+ID4+IGkyczdfOGNoLCB0aGUgcmVjZWl2ZS1vbmx5
IEkyUyBpbnRlcmZhY2UgZGVkaWNhdGVkIHRvIEhETUkgUlgsIHdpdGgKPiA+PiB0aGUgcmVjZWl2
ZXIgYXMgYml0Y2xvY2sgYW5kIGZyYW1lIG1hc3Rlci4KPiA+IAo+ID4gVGVzdGVkIG9uIGEgTWVr
b3Ryb25pY3MgUjU4WC1Qcm8gKFJLMzU4OCksIG9uIDcuNC1yYzYgd2l0aCB0aGlzIHBhdGNoCj4g
PiBhbmQgYSBib2FyZCBEVCB0aGF0IGVuYWJsZXMgJmhkbWlfcmVjZWl2ZXJfc291bmQgYW5kICZp
MnM3XzhjaC4gVGhlCj4gPiBib2FyZCdzIEhETUkwIG91dHB1dCBpcyBsb29wZWQgYmFjayBpbnRv
IGl0cyBIRE1JIGlucHV0ICgzODQweDIxNjBAMzAsCj4gPiBkZWZhdWx0IEVESUQpLiBBIDQ0MCBI
eiAvIDEga0h6IEwvUiB0b25lIHBsYXllZCBvbiBIRE1JMCBjb21lcyBiYWNrCj4gPiBvbiB0aGUg
IlJLMzU4OCBIRE1JLUlOIiBjYXJkIHdpdGggdGhlIHJpZ2h0IGZyZXF1ZW5jaWVzIGFuZCBsZXZl
bCwgYXQKPiA+IDQ4IGtIeiBhbmQgNDQuMSBrSHo7IDYwcyBhdCA0OCBrSHogd2l0aG91dCB4cnVu
cyBvciBkcm9wb3V0cy4KPiA+IAo+ID4gVGVzdGVkLWJ5OiBSaWNhcmRvIFBhcmRpbmkgPHJpY2Fy
ZG9AcGFyZGluaS5uZXQ+ICMgTWVrb3Ryb25pY3MgUjU4WC1Qcm8gKFJLMzU4OCkKPiA+IAo+ID4g
QWJvdXQgdGhlIGNvbGQtc3RhcnQgaXNzdWUgZnJvbSB5b3VyIHYzIHRlc3Rpbmcgbm90ZSAoRUlP
IHVudGlsIGEKPiA+IHZpZGVvIHN0cmVhbSBoYXMgYmVlbiBzdGFydGVkIG9uY2UpOiB0aGUgZHJp
dmVyIHNldHMgQVVESU9fRU5BQkxFIGJ1dAo+ID4gbmV2ZXIgcmVzZXRzIHRoZSBhdWRpbyBkb21h
aW4sIHdoaWxlIHRoZSB2ZW5kb3IgZHJpdmVyIHdyaXRlcwo+ID4gQVVESU9fU1dSRVNFVFJFUSBy
aWdodCBhZnRlciBpdC4gRG9pbmcgdGhlIHNhbWUgaW4KPiA+IGhkbWlyeF9hdWRpb19zZXR1cCgp
IGZpeGVzIGl0IGhlcmU6IGNhcHR1cmUgd29ya3MgcmlnaHQgYWZ0ZXIgYm9vdAo+ID4gYW5kIGFm
dGVyIGVhY2ggcmVwbHVnLCB3aXRob3V0IGFueSB2aWRlbyBzdHJlYW0uIEknbSBzZW5kaW5nIHRo
YXQgYXMKPiA+IGEgc2VwYXJhdGUgZml4IHRvIGxpbnV4LW1lZGlhIGV2ZW50dWFsbHkuCj4gPiAK
PiA+IEhlaWtvOiB0aGUgYmluZGluZyAoZWU2YTk2NGRjYTY1KSBhbmQgdGhlIGRyaXZlciAoZDY2
N2EzYzRkMDAzKSBhcmUKPiA+IGluIG1haW5saW5lIHNpbmNlIHY3LjQtcmMxLCBzbyAzLzQgYW5k
IDQvNCBsZWZ0IGJlaGluZCwgZG8geW91IG5lZWQKPiA+IGFueXRoaW5nIGVsc2UgZm9yIHRob3Nl
PyBTb3JyeSBmb3IgcGVzdGVyaW5nLCBsZXQgbWUga25vdy4KPiAKPiBUaGFua3MgZm9yIHRoZSB0
ZXN0aW5nLiBGZWVsIGZyZWUgdG8gc2VuZCBmaXhlcy4KPiAKPiBIZWlrbywgY291bGQgeW91IHBs
ZWFzZSBhcHBseSB0aGUgZGV2aWNlLXRyZWUgcGF0Y2hlcz8KCkkgYXNzdW1lIHRoZSBtZWRpYSBw
YXJ0cyBnb3QgbWVyZ2VkLCByaWdodD8KQmVjYXVzZSB0aGVyZSAoYXMgYWx3YXlzKSB3YXMgbm8g
cHVibGljIG1lbnRpb24gb2YgdGhhdC4KCkFueXdheSwgd2UncmUgcGFzdCAtcmM3IG5vdywgc28g
SSBoYXZlbid0IHlldCBtYWRlIHVwIG15IG1pbmQgaWYgSSdsbAp3YWl0IHRpbGwgYWZ0ZXIgdGhl
IG1lcmdlLXdpbmRvdyBvciBkbyBhIHRlbXBvcmFyeSBicmFuY2ggbWVhbndoaWxlLgoKCkhlaWtv
CgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2No
aXAK
