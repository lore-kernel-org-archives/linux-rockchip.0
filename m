Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E272C606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 21:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LJpDC0A9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=H5507HHp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yT8ut0k3260pU4PfZWbhdCVuv8jUVATPuyIXKbFZj5A=; b=LJpDC0A9RDrKSCFeSkRfGph2Rt
	A9ix1LzhgfJW6yfWPyCGt6UoHq6TyRjmWK/DsaFltCjZ/TeyNeXvE8aZcVRz3GIn3cs4CjFrGZOh3
	OgkK2bHQteFtz0sogQUYBSwP+kXb8q9jehsVp/FepsxEsGmwRbaFG5wPAbA/MmL33gbuY2JL5QbRn
	K8YIER30CnxazHoYeMfO/zf5F1BBZJEnYmF2cG01FyCjwYVkQtTSRQ8P6NkhwqntxEN16a7Ht27pZ
	5z4J0iLyxgSwzC1TgFq2JxaP74Q8k4U52v3+h4S6JYzVPRZqV2DU277JrUVem0s2tXADT4BJ+5zWg
	zcifZ7yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaIc-0000000BfjN-2qof;
	Tue, 15 Dec 2026 21:43:06 +0000
Received: from sender6-op-o11.zoho.com ([165.173.180.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaIP-0000000Bfip-0Cb9;
	Tue, 15 Dec 2026 21:43:00 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797370963; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kCFxxtZNXO6dHCq7LRlELG7MgJqLysLGUOnwCGm4XMaVARVs2agw+xrei8WC37Iri2ruimB4D9+qRjpgQvjpFA38fmJT/6VDbUblASnBZ730gF21lRI7kKyI0beoJySNkzJpA8zwjUwtw2YHDjZ1vEZhbIa1RIUEbwMNAyNwxOo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797370963; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4+in3mqGVu/K/FWLPUw36jvTAvnmQBMIgVnxbZfsPQQ=; 
	b=PEX8tBWCGaoteYDrewu7Q4pSvPdz3Xzk++j0Ceezu7dp2eIr2B0L3k7FwBLgTMANnFREzJlvsuxmHJ09CRJI6oqilkWq1gEJFdS7CzmYmEQDj99NJT3jFPKydbUxiuU3KWFVIjGjF53gGwOFgUSW8Az0Lq5vve81jp0adOrCgo0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=dmitry.osipenko@collabora.com;
	dmarc=pass header.from=<dmitry.osipenko@collabora.com>
DKIM-Signature: a=rsa-sha256; b=H5507HHp88TdSBR6u5cOpyiwgdUMJ71mso+pHBnk3zgUWQt4IQpYrQd47F4L8ZpZrW6os669LWGi+AMhtF8R18NkC8wmu/VobEbCoEkICrVPNjASXbCsL4vJLf/PcdVc3aPVKMJe6sCaV/00B7+ClnJAEzTNl1YUoHJBW7FWB8E=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=4+in3mqGVu/K/FWLPUw36jvTAvnmQBMIgVnxbZfsPQQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797370962270286.3021505352307;
	Tue, 15 Dec 2026 13:42:42 -0800 (PST)
Message-ID: <897c85e3-c7e2-4173-b2d3-e11a8a3e245d@collabora.com>
Date: Wed, 16 Dec 2026 00:42:36 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Ricardo Pardini <ricardo@pardini.net>, Igor Paunovic
 <royalnet026@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
 <798cef54-e6c0-4e79-bfb4-9101fde716af@collabora.com>
 <CS85QZpsSnSzhI_U2uHIiQ@sntech.de>
Content-Language: en-US
From: Dmitry Osipenko <dmitry.osipenko@collabora.com>
In-Reply-To: <CS85QZpsSnSzhI_U2uHIiQ@sntech.de>
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_134259_734022_F5C2DBC1 
X-CRM114-Status: GOOD (  11.63  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMTUvMjYgMjA6MTEsIEhlaWtvIFN0w7xibmVyIHdyb3RlOgo+IEFtIERpZW5zdGFnLCAx
NS4gRGV6ZW1iZXIgMjAyNiwgMTU6MDM6NTAgTWl0dGVsZXVyb3DDpGlzY2hlIE5vcm1hbHplaXQg
c2NocmllYiBEbWl0cnkgT3NpcGVua286Cj4+IE9uIDEyLzE1LzI2IDE1OjM2LCBSaWNhcmRvIFBh
cmRpbmkgd3JvdGU6Cj4+PiBPbiAyMS8wNy8yMDI2IDA4OjQxLCBJZ29yIFBhdW5vdmljIHdyb3Rl
Ogo+Pj4+IEFkZCBhIHNoYXJlZCBzaW1wbGUtYXVkaW8tY2FyZCByb3V0aW5nIHRoZSByZWNlaXZl
ciBJMlMgREFJIHRvCj4+Pj4gaTJzN184Y2gsIHRoZSByZWNlaXZlLW9ubHkgSTJTIGludGVyZmFj
ZSBkZWRpY2F0ZWQgdG8gSERNSSBSWCwgd2l0aAo+Pj4+IHRoZSByZWNlaXZlciBhcyBiaXRjbG9j
ayBhbmQgZnJhbWUgbWFzdGVyLgo+Pj4KPj4+IFRlc3RlZCBvbiBhIE1la290cm9uaWNzIFI1OFgt
UHJvIChSSzM1ODgpLCBvbiA3LjQtcmM2IHdpdGggdGhpcyBwYXRjaAo+Pj4gYW5kIGEgYm9hcmQg
RFQgdGhhdCBlbmFibGVzICZoZG1pX3JlY2VpdmVyX3NvdW5kIGFuZCAmaTJzN184Y2guIFRoZQo+
Pj4gYm9hcmQncyBIRE1JMCBvdXRwdXQgaXMgbG9vcGVkIGJhY2sgaW50byBpdHMgSERNSSBpbnB1
dCAoMzg0MHgyMTYwQDMwLAo+Pj4gZGVmYXVsdCBFRElEKS4gQSA0NDAgSHogLyAxIGtIeiBML1Ig
dG9uZSBwbGF5ZWQgb24gSERNSTAgY29tZXMgYmFjawo+Pj4gb24gdGhlICJSSzM1ODggSERNSS1J
TiIgY2FyZCB3aXRoIHRoZSByaWdodCBmcmVxdWVuY2llcyBhbmQgbGV2ZWwsIGF0Cj4+PiA0OCBr
SHogYW5kIDQ0LjEga0h6OyA2MHMgYXQgNDgga0h6IHdpdGhvdXQgeHJ1bnMgb3IgZHJvcG91dHMu
Cj4+Pgo+Pj4gVGVzdGVkLWJ5OiBSaWNhcmRvIFBhcmRpbmkgPHJpY2FyZG9AcGFyZGluaS5uZXQ+
ICMgTWVrb3Ryb25pY3MgUjU4WC1Qcm8gKFJLMzU4OCkKPj4+Cj4+PiBBYm91dCB0aGUgY29sZC1z
dGFydCBpc3N1ZSBmcm9tIHlvdXIgdjMgdGVzdGluZyBub3RlIChFSU8gdW50aWwgYQo+Pj4gdmlk
ZW8gc3RyZWFtIGhhcyBiZWVuIHN0YXJ0ZWQgb25jZSk6IHRoZSBkcml2ZXIgc2V0cyBBVURJT19F
TkFCTEUgYnV0Cj4+PiBuZXZlciByZXNldHMgdGhlIGF1ZGlvIGRvbWFpbiwgd2hpbGUgdGhlIHZl
bmRvciBkcml2ZXIgd3JpdGVzCj4+PiBBVURJT19TV1JFU0VUUkVRIHJpZ2h0IGFmdGVyIGl0LiBE
b2luZyB0aGUgc2FtZSBpbgo+Pj4gaGRtaXJ4X2F1ZGlvX3NldHVwKCkgZml4ZXMgaXQgaGVyZTog
Y2FwdHVyZSB3b3JrcyByaWdodCBhZnRlciBib290Cj4+PiBhbmQgYWZ0ZXIgZWFjaCByZXBsdWcs
IHdpdGhvdXQgYW55IHZpZGVvIHN0cmVhbS4gSSdtIHNlbmRpbmcgdGhhdCBhcwo+Pj4gYSBzZXBh
cmF0ZSBmaXggdG8gbGludXgtbWVkaWEgZXZlbnR1YWxseS4KPj4+Cj4+PiBIZWlrbzogdGhlIGJp
bmRpbmcgKGVlNmE5NjRkY2E2NSkgYW5kIHRoZSBkcml2ZXIgKGQ2NjdhM2M0ZDAwMykgYXJlCj4+
PiBpbiBtYWlubGluZSBzaW5jZSB2Ny40LXJjMSwgc28gMy80IGFuZCA0LzQgbGVmdCBiZWhpbmQs
IGRvIHlvdSBuZWVkCj4+PiBhbnl0aGluZyBlbHNlIGZvciB0aG9zZT8gU29ycnkgZm9yIHBlc3Rl
cmluZywgbGV0IG1lIGtub3cuCj4+Cj4+IFRoYW5rcyBmb3IgdGhlIHRlc3RpbmcuIEZlZWwgZnJl
ZSB0byBzZW5kIGZpeGVzLgo+Pgo+PiBIZWlrbywgY291bGQgeW91IHBsZWFzZSBhcHBseSB0aGUg
ZGV2aWNlLXRyZWUgcGF0Y2hlcz8KPiAKPiBJIGFzc3VtZSB0aGUgbWVkaWEgcGFydHMgZ290IG1l
cmdlZCwgcmlnaHQ/Cj4gQmVjYXVzZSB0aGVyZSAoYXMgYWx3YXlzKSB3YXMgbm8gcHVibGljIG1l
bnRpb24gb2YgdGhhdC4KCk1lZGlhIHBhdGNoZXMgd2VyZSBtZXJnZWQKCj4gQW55d2F5LCB3ZSdy
ZSBwYXN0IC1yYzcgbm93LCBzbyBJIGhhdmVuJ3QgeWV0IG1hZGUgdXAgbXkgbWluZCBpZiBJJ2xs
Cj4gd2FpdCB0aWxsIGFmdGVyIHRoZSBtZXJnZS13aW5kb3cgb3IgZG8gYSB0ZW1wb3JhcnkgYnJh
bmNoIG1lYW53aGlsZS4KQWNrLCB0aGFua3MKCi0tIApCZXN0IHJlZ2FyZHMsCkRtaXRyeQoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2No
aXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
