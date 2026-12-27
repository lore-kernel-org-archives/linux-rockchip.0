Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEBF606A334
	for <linux-rockchip@archiver.kernel.org>; Sun, 27 Dec 2026 00:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I/KSi/TG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=qXxOIL9A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3LAbxKcp9D6ffMq/0sDApnUwLxrsQcPfb0HG2yg8zuc=; b=I/KSi/TGTNjRfp01Nupp55um6K
	FeGppuLdNPkMtForb4eREYpfV+Vj8d3+YKXR+nXuDcXcBNIWSgv4AdXRbkkoq87Sj4ZcoKciFsOZQ
	/FHMVAtIO8W4mXQfhp8EQlA5npzg6CZi3kcsw6pFRxyBPC6p0vGvqjT48+eYP+G4JF8eIj66UaB/F
	fZoq7bEewJ+Nx9N5pr/QXSfe6afNlGOx1OzXyTvY4c1AUWtROsq4E+Ua8MQ0odyKyIhvXPossmTnO
	dVEcuCoMMKTv98Zz0lzRbYZv4Yd+QDPtfcYJEm/2FRi3ssxEphiI1N8QG5//1DCSC6BNNoaau3Xyb
	thUZBGcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbsI-00000000M5W-0TjC;
	Sun, 27 Dec 2026 00:12:34 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbsF-00000000M53-2fV5;
	Sun, 27 Dec 2026 00:12:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=VIDvUVQHZszhgW6X64YeJBSGQyidwSzXG15uSpp5HHs=; b=qXxOIL9A9pFhDpDBfA/7a3pC6b
	apTilRUijwMioIsXfAoboWcc1K5HJk/er8KBOdhf6FhF0ocYhtC3Vekqst67+rvwTmga7EwDEHii2
	CFucNSWA+pKjJGutleBJG9U7kPbrtTzAKC4t95+i6sPF4yZ8C8uxmrQcw3R8A+zir9uuZzxv74iw3
	Lvt2zMFS/69mP59CULfuVHsk2dIhJGqzzxlqprFnqDyFFBfHaHFRBNCq03gOMEZ5D8Fll4mSEsizF
	k4ofHhdz6In2NfMm0x9sT61WuTwAytmAdZO8Vxt4eUw/IWbsu9pPYxMoj7ioj2vvSbwAmeeizK7NA
	yKTrGS3g==;
From: Heiko Stuebner <heiko@sntech.de>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Pnut@vip.qq.com
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Shengfei Xu <xsf@rock-chips.com>, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 stable@vger.kernel.org, Ruiqi Liu <Pnut@vip.qq.com>
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
Date: Sun, 27 Dec 2026 01:12:16 +0100
Message-ID: <iNcLXveJRyiNz691t5sfJg@sntech.de>
In-Reply-To: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_161231_706980_F27C41E7 
X-CRM114-Status: GOOD (  12.91  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRG9ubmVyc3RhZywgMjQuIERlemVtYmVyIDIwMjYsIDIyOjAyOjE5IE1pdHRlbGV1cm9ww6Rp
c2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgUnVpcWkgTGl1IHZpYSBCNCBSZWxheToKPiBGcm9tOiBS
dWlxaSBMaXUgPFBudXRAdmlwLnFxLmNvbT4KPiAKPiBBbGwgUks4MDYgcmVndWxhdG9ycyAoRENE
QzEtMTAsIE5MRE8xLTUsIGFuZCBQTERPMS02KSB1c2Ugd3JpdGUtbWFza2VkCj4gZW5hYmxlIHJl
Z2lzdGVycyAoUks4MDZfUE9XRVJfRU4wLi41KSwgd2hlcmUgYml0cyBbNzo0XSBhcmUKPiBzZWxm
LWNsZWFyaW5nIHdyaXRlLWVuYWJsZSBtYXNrIGJpdHMgdGhhdCBhbHdheXMgcmVhZCBiYWNrIGFz
IHplcm8gYW5kCj4gYml0cyBbMzowXSBob2xkIHRoZSBlbmFibGUgc3RhdGUuIEJlY2F1c2UgUks4
MDZfUE9XRVJfRU4wLi41IGFyZSBtYXJrZWQKPiB2b2xhdGlsZSBpbiB0aGUgUks4MDYgcmVnbWFw
IGFuZCBSSzgwNl9SRUdVTEFUT1IoKSBzZXRzIGJvdGgKPiBlbmFibGVfbWFzayBhbmQgZW5hYmxl
X3ZhbCB0byBCSVQoY3RybF9iaXQpIHwgQklUKDQgKyBjdHJsX2JpdCksCj4gcmVndWxhdG9yX2lz
X2VuYWJsZWRfcmVnbWFwKCkgY29tcGFyZXMgKHZhbCAmIGVuYWJsZV9tYXNrKSBhZ2FpbnN0Cj4g
ZW5hYmxlX3ZhbCBhbmQgdW5jb25kaXRpb25hbGx5IHJldHVybnMgMC4KPiAKPiBXaGlsZSByazgw
Nl9vcHNfZGNkYyBhbHJlYWR5IHVzZXMgcms4eHhfaXNfZW5hYmxlZF93bXNrX3JlZ21hcCgpLCBi
b3RoCj4gcms4MDZfb3BzX25sZG8gYW5kIHJrODA2X29wc19wbGRvIHdlcmUgd2lyZWQgdG8KPiBy
ZWd1bGF0b3JfaXNfZW5hYmxlZF9yZWdtYXAoKS4gQXMgYSByZXN1bHQsIGFsbCBSSzgwNiBOTERP
IGFuZCBQTERPCj4gcmVndWxhdG9ycyBhbHdheXMgcmVwb3J0IGRpc2FibGVkLCB3aGljaCBhbHNv
IGNhdXNlcyB0aGUgcmVndWxhdG9yIGNvcmUKPiB0byBza2lwIHZvbHRhZ2UgcmFtcCBzZXR0bGlu
ZyBkZWxheXMgaW4gX3JlZ3VsYXRvcl9kb19zZXRfdm9sdGFnZSgpLAo+IGJ5cGFzcyB1bnVzZWQt
cmVndWxhdG9yIGNsZWFudXAgaW4gcmVndWxhdG9yX2xhdGVfY2xlYW51cCgpLCBhbmQgcmV0dXJu
Cj4gMCBmcm9tIHJlZ3VsYXRvcl9pc19lbmFibGVkKCkuCj4gCj4gU3dpdGNoIHJrODA2X29wc19u
bGRvIGFuZCByazgwNl9vcHNfcGxkbyB0bwo+IHJrOHh4X2lzX2VuYWJsZWRfd21za19yZWdtYXAo
KSB0byBtYXRjaCByazgwNl9vcHNfZGNkYy4KPiAKPiBGaXhlczogZjk5MWEyMjBhNDQ3ICgicmVn
dWxhdG9yOiByazgwODogYWRkIHJrODA2IHN1cHBvcnQiKQo+IENjOiBzdGFibGVAdmdlci5rZXJu
ZWwub3JnCj4gU2lnbmVkLW9mZi1ieTogUnVpcWkgTGl1IDxQbnV0QHZpcC5xcS5jb20+Cj4gLS0t
Cj4gVGVzdGluZyAoQ29vbCBQaSBDTTUgR2VuQm9vayBSSzM1ODgsIDcuMy4xMC1lZGdlLXJlZzIz
IGNhcnJ5aW5nIHRoaXMKPiBwYXRjaCBhbmQgdGhlIG9ydGhvZ29uYWwgc3VzcGVuZF8qX3N0YXRl
IHN5c2ZzIGZpeCwgMiBib290czoKPiBpbml0aWFsIGJvb3QgKyB3YXJtIHJlYm9vdCwgc2FtcGxl
ZCBwYXN0IDMwcyByZWd1bGF0b3JfbGF0ZV9jbGVhbnVwKToKPiAtIFN0YXRpYyAvIGNvbXBpbGU6
Cj4gICAqIG1ha2UgQVJDSD1hcm02NCBXPTEgZHJpdmVycy9yZWd1bGF0b3Ivcms4MDgtcmVndWxh
dG9yLm86IDAgd2FybmluZ3MuCj4gICAqIHNjcmlwdHMvY2hlY2twYXRjaC5wbCAtLXN0cmljdDog
MCBlcnJvcnMsIDAgd2FybmluZ3MsIDAgY2hlY2tzLgo+IC0gUkVEICh1bnBhdGNoZWQgNy4zLjEw
LWVkZ2UsIHN0b2NrIERUQik6Cj4gICAqIEFsbCAxMC8xMCBSSzgwNiBEQ0RDcyAoZGNkYy1yZWcx
Li4xMCkgcmVwb3J0IHN0YXRlPWVuYWJsZWQuCj4gICAqIEFsbCAxMS8xMSBSSzgwNiBMRE9zIChu
bGRvLXJlZzEuLjUsIHBsZG8tcmVnMS4uNikgZXJyb25lb3VzbHkKPiAgICAgcmVwb3J0IHN0YXRl
PWRpc2FibGVkIGRlc3BpdGUgcmVndWxhdG9yLWFsd2F5cy1vbiBhbmQgYWN0aXZlIHVzZXJzLgo+
IC0gR1JFRU4gKHBhdGNoZWQgNy4zLjEwLWVkZ2UtcmVnMjMsIEJvb3QgMSArIFdhcm0gUmVib290
IDIpOgo+ICAgKiBBbGwgMTEvMTEgUks4MDYgTERPcyAobmxkby1yZWcxLi41OiB2ZGRfMHY3NV9z
MywgdmRkX2Rkcl9wbGxfczAsCj4gICAgIGF2ZGRfMHY3NV9zMCwgdmRkXzB2ODVfczAsIHZkZF8w
djc1X3MwOyBwbGRvLXJlZzEuLjY6IGF2Y2NfMXY4X3MwLAo+ICAgICB2Y2NfMXY4X3MwLCBhdmRk
XzF2Ml9zMCwgdmNjXzN2M19zMCwgdmNjaW9fc2RfczAsIHBsZG82X3MzKSBmbGlwCj4gICAgIGRp
c2FibGVkIC0+IGVuYWJsZWQgb24gYm90aCBib290czsgYWxsIDEwLzEwIERDRENzIHJlbWFpbiBl
bmFibGVkLgo+ICAgKiBaZXJvIHVuZXhwZWN0ZWQgcmVndWxhdG9yX2xhdGVfY2xlYW51cCgpIGRp
c2FibGVzIChhbGwgMTEgUks4MDYKPiAgICAgTERPcyBkZWNsYXJlIHJlZ3VsYXRvci1hbHdheXMt
b24gaW4gcmszNTg4LWNvb2xwaS1jbTUuZHRzaSkuCj4gICAqIEZ1bGwgc3Vic3lzdGVtIG5vbi1y
ZWdyZXNzaW9uIHN3ZWVwIGFjcm9zcyBib3RoIGJvb3RzIChXaS1GaSwKPiAgICAgQmx1ZXRvb3Ro
LCBOVk1lLCBlTU1DLCBlRFAvYmFja2xpZ2h0IFBXTSwgUGFudGhvciBHUFUvcGFudmssCj4gICAg
IEVTODMxNiBhdWRpbywgaTJjLWhpZCB0b3VjaHBhZCwgY3cyMDE1IGJhdHRlcnksIGRjLWNoYXJn
ZXIsIGxpZAo+ICAgICBHUElPLCBVU0IgaHVicyk6IDAgcmVncmVzc2lvbnMsIDAgZmFpbGVkIHVu
aXRzLCAwIE9vcHMvQlVHL1NFcnJvci4KPiAKPiBUb29sLWFzc2lzdGVkIGRldmVsb3BtZW50IGRp
c2Nsb3N1cmUgKHBlcgo+IERvY3VtZW50YXRpb24vcHJvY2Vzcy9nZW5lcmF0ZWQtY29udGVudC5y
c3QpOgo+IC0gUm9vdC1jYXVzZSBhdWRpdCwgcGF0Y2ggYXV0aG9yaW5nLCBzdGF0aWMvY29tcGls
ZSB2YWxpZGF0aW9uLCBhbmQKPiAgIGxpdmUgUkszNTg4IGhhcmR3YXJlLWluLXRoZS1sb29wIHZl
cmlmaWNhdGlvbjogQW50aWdyYXZpdHkgQ0xJCj4gICAoR2VtaW5pIE5lb24pLgo+IC0gSW5kZXBl
bmRlbnQgYWR2ZXJzYXJpYWwgYml0LW1hc2ssIGNvZGUsIGFuZCByYXcgSElMIGxvZyBhdWRpdDoK
PiAgIEFudGlncmF2aXR5IENMSSAoR2VtaW5pIENhcmJvbiwgSGlnaCkuCj4gLS0tCgpMb29rcyBn
b29kLCBidXQgcGxlYXNlIGZvbGxvdyB0aGUgc3VnZ2VzdGlvbnMgYnkgU2ViYXN0aWFuIGFuZApB
bGV4ZXk6CgotIG1lbnRpb24gaW4gdGhlIGNvbW1pdCBtZXNzYWdlIHRoYXQgaXQgc2hvdWxkIGJl
IHBhcnQgb2Ygc3RhYmxlCiAgdG8gbm90IGJyZWFrIGJvYXJkcyByZXRyb2FjdGl2ZWx5Ci0gZHJv
cCB0aGUgc3RhYmxlIHRhZwotIGFzIHRoaXMgQUkgYXNzaXN0ZWQgYW55d2F5LCBwbGVhc2UgbGV0
IGl0IGZpbmQgdGhlIG90aGVyIG9jY3VyZW5jZXMKICBpbiBvdGhlciBSSzh4eCB2YXJpYW50cy4g
VFJNcyBmb3IgYWxsIHZhcmlhbnRzIGhhdmUgYWxyZWFkeSBsZWFrZWQKICBldmVyeXdoZXJlIG9u
IHRoZSBpbnRlcm5ldCBhbmQgSSBndWVzcyBhbGwgdGhvc2UgTExNcyB3aWxsIGFscmVhZHkKICBo
YXZlIGluZ2VzdGVkIHRoZW0gOi0pCgoKSGVpa28KCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4
LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
