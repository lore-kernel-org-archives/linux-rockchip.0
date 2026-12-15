Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B20606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 13:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1AfoP2Ck;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=HJdTlmXv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Subject:Cc:To:
	From:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iTiirQVT7BeaWC8qZsxL58cJpNgjMAhpenXIphvcWYA=; b=1AfoP2Ckze1soIl89WvTv3koq3
	qLFfh5neUezsONjFPRZAzBclfNoBqbGAqObzRvjDXPe59Z6icycU5bbQECnEBSfU7EccggDeOeqHE
	eQGtH1AZ8ICzc6UzRil3JC3qfagh9PFEKHqXhouWfn4ySPscd+bM1Hdfanf+FhgXCGV+bR7SxNjxs
	aCh0dgbrPAuBBnkuYX9ttLEsB+PiRNxtStetVz5eogPnoarYaXmqLEN683h7FUXeZf5s81jg7onao
	I5TouS+w93yBzMD7024wl51w1kGq0DXG9XZ83NnRYuIIIoQu4Gx2/fvdiDFrp3h6QP5Seja+X8dhM
	X+TZ64eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT0A-0000000AkUv-01Fz;
	Tue, 15 Dec 2026 13:55:34 +0000
Received: from out-135.mta1.migadu.com ([2001:41d0:203:375::87] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT07-0000000AkS0-22LM
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 13:55:33 +0000
X-Envelope-To: linux-rockchip@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=HHdAINh0LDYoNbb6qV4wehdfFi9MTrQ31EFet5qDWLs=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797342928; v=1; x=1797947728;
 b=HJdTlmXvaUVa6h1qYE50hyuhUW6Za1nxNAx8DnqoluBnu53TjmWPO5XHpCTSr+VRJTrvp7Nu
 Ye4IJNvRxdxjSW3qUOYCpF3TndaQ4B9D2Gmu6Gy97O6m4w2Fj59tk+4ZIPvN0EEo5AKFX08BZVE
 yO7b7AvzkZowXzp74q9ZoAclfGlMR3QjlL4DhbzYUll0+QbhGzF6MKIeQcKNTZA/UC8J8QwA9it
 EkO1K8nHYISqovn2Al0I6cWsq8Fx9Ew8by+2OqrpBAOrRfLiMPgbNLnZmOEOwmGXoUnKYkSwKl+
 J3m8Bc+khXIJ9GWClIJ8Ron2ARYn7Af1YZtbSr5EbGITA==
X-Envelope-To: linux-rockchip@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 4599aed80137ba25;
	Tue, 15 Dec 2026 13:55:26 +0000
X-Mizu-Trace-ID: 4599aed80137ba25
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 15 Dec 2026 14:55:24 +0100
Message-Id: <DNLCW4U78UQZ.1WZDPJMPHZIDH@cknow-tech.com>
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, "Freimut Diener"
 <f.diener@pengutronix.de>, <wens@kernel.org>
Cc: "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Andy
 Shevchenko" <andriy.shevchenko@linux.intel.com>, "Pengutronix Kernel Team"
 <kernel@pengutronix.de>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de> <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com> <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
In-Reply-To: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_055531_726168_BCF52798 
X-CRM114-Status: GOOD (  13.72  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlIERlYyAxNSwgMjAyNiBhdCAxMjo0NyBQTSBDRVQsIEhlaWtvIFN0w7xibmVyIHdyb3Rl
Ogo+IEFtIERpZW5zdGFnLCAxNS4gRGV6ZW1iZXIgMjAyNiwgMTI6MjM6MTIgTWl0dGVsZXVyb3DD
pGlzY2hlIE5vcm1hbHplaXQgc2NocmllYiBDaGVuLVl1IFRzYWk6Cj4+IE9uIFR1ZSwgRGVjIDE1
LCAyMDI2IGF0IDc6MTfigK9QTSBGcmVpbXV0IERpZW5lciA8Zi5kaWVuZXJAcGVuZ3V0cm9uaXgu
ZGU+IHdyb3RlOgo+PiA+Cj4+ID4gUmVtb3ZlIHRoZSBETUEgcHJvcGVydGllcyBpbmhlcml0ZWQg
ZnJvbSB0aGUgU29DIGRldmljZSB0cmVlCj4+ID4gdG8gYXZvaWQgdW5uZWNlc3NhcnkgRE1BIHNl
dHVwIGZvciB0aGUgZGVzaWduYXRlZCBzZXJpYWwgY29uc29sZS4KPj4gPgo+PiA+IFVBUlQyIGlz
IHJvdXRlZCB0byB0aGUgZGVidWcgVUFSVCBwaW5zIG9uIHRoZSBHUElPIGhlYWRlciBvZgo+PiA+
IHRoZXNlIGJvYXJkcyBhbmQgc2VsZWN0ZWQgYXMgdGhlIHNlcmlhbCBjb25zb2xlIHZpYSB0aGUK
Pj4gPiBzdGRvdXQtcGF0aCBwcm9wZXJ0eSBpbiB0aGUgY2hvc2VuIG5vZGUuCj4+ID4KPj4gPiBU
aGUgODI1MCBkcml2ZXIgZGVsaWJlcmF0ZWx5IGRpc2FibGVzIERNQSBmb3Iga2VybmVsIGNvbnNv
bGUKPj4gPiBwb3J0cywgcmVzdWx0aW5nIGluIHRoZSBmb2xsb3dpbmcgd2FybmluZyBkdXJpbmcg
Ym9vdCBvbiB0aGUKPj4gPiBST0NLIDVUOgo+PiA+Cj4+ID4gICBkdy1hcGItdWFydCBmZWI1MDAw
MC5zZXJpYWw6IGZvcmJpZCBETUEgZm9yIGtlcm5lbCBjb25zb2xlCj4+IAo+PiBZb3UgYXJlIHB1
c2hpbmcgdGhlIG9wZXJhdGluZyBzeXN0ZW0ncyBkZWNpc2lvbiBpbnRvIHRoZSBkZXZpY2UgdHJl
ZS4KPj4gRG9lc24ndCBzZWVtIHJpZ2h0Lgo+Cj4gWWVhaCwgdGhlIGRlc2NyaXB0aW9uIGlzIGFi
b3V0IGEga2VybmVsLWlzc3VlIHRoYXQgaXMgbm90IGhhcmR3YXJlCj4gcmVsYXRlZC4KPgo+IEFs
c28gaXQgc2VlbXMgbm9ib2R5IGhhcyByZXBvcnRlZCB0aGF0IFVBUlQvRE1BL2Zsb3ctY29udHJv
bCBpc3N1ZSAgWzBdCj4gZm9yIHRoZSBSSzM1ODgsIHNvIGl0IHNlZW1zIHRoZXkgYWxzbyBmaXhl
ZCB0aGF0IG5vd2FkYXlzPwoKSSBtYXkgbWlzdW5kZXJzdGFuZCBpdCwgYnV0IEFGQUlLIHRoZSBh
Ym92ZSBrZXJuZWwgd2FybmluZyBpcyBhbHdheXMgdGhlcmUKb24gYWxsIG9mIG15IGRldmljZXMu
IEF0IGxlYXN0IHdoZW4gdXNpbmcgYGBjb25zb2xlPXR0eVMyLDE1MDAwMDBuOGBgIGluCm15IGNt
ZGxpbmUgLi4uIHdoaWNoIGlzIGVzc2VudGlhbGx5IGFsd2F5cy4KTmV2ZXIgcmVwb3J0ZWQgaXQg
YXMgSSB0aG91Z2h0IGl0IHdhcyBleHBlY3RlZC4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1y
b2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
