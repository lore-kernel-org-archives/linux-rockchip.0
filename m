Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD014606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 17:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uH+LxHXt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=CoqXshLe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1mrCM/gpJKPZwlmohZS+0hj98fIAZ/N73iqPTL/s3WQ=; b=uH+LxHXtx2KO2mNITYDIk8xEDI
	OIGOpETB5wgevyooqcH5EL8O4SLR6c8Udfv++DpdiadLWQM6MsEEPGEeMhTSvMY19SchXq5LRCW0Q
	Vzx9wUS+cZHJVW06RMi0bDWwQcNl8pR6AAhsmieOM6sLbGSzwyme8dQwvjJHSPhBwNJrYIL9MfzdP
	A/l0paPsnVputIS1tWcA18HU9f0cfyUz9+jhXcDip6BzgLq5rkutNOZVCKc6kaHCtSkW5HHAEZN0s
	YmIwjp8R9qI7x3lfWERkdMtU/bmDqnEc2daxyNlpVy18/KE0QOhHlgudQwmzeEtsiCAqb30H4Zsb/
	tcWhRv6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgn3F-0000000Fa3v-2g2d;
	Thu, 24 Dec 2026 17:56:29 +0000
Received: from mx1.wiredblade.com ([162.216.242.36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgn3C-0000000Fa3Y-3ccs;
	Thu, 24 Dec 2026 17:56:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=psihoexpert.ro; s=dynu;
	c=relaxed/relaxed; q=dns/txt; h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=a5P5aQnFoQzKkMbtzsdzGDbkHR0TaQCo66dX75vhNpU=;
	b=CoqXshLejcYZ3MW4rgLoy37QgffGRokQlle+jroZ2FcoJTDWjc9gb1dhr0sAxTdaN8GVCJPe96nRiQt8JRMg3Ok/xDfJDIMvNJkZeNQvkGX5UQOOXvaFClAR5dfwd1H++UeRdZ14fb7e3JxGHXo2/HVzhbK5PmkFwRD4uHMjS/Igcce390rp78u2JIM+Dzuh1KaM2hliuF2QEBqNtw/2RjjQLlcKPMLmdo/v++ylg8OggBWb5+EZ5rH1m6
	Btf68pH4biExh/z1mOrC8/qhQcmqQcRhJSseTI48R0yXu+HmPC6k/1ZI5tFCHW5e+0DDMgkKRXOlaKo50lSSL7RvFeoA==
ARC-Seal: i=1; a=rsa-sha256; cv=none;
	d=dynu.com; s=mail;
	b=w3vsUsSPYjY4K7Xr96zZ2v8BdfRo6apQlvheM442s5N9dYV2GSsGGff8TsCW9XdYCiMYB779RGoUP7LoFwQrZ8I+wdsrlLUdr1i8AV3e6nq9RTYJgaTxy6Bk/qlR37KWwOCAzKCKJeEQkFBMKIMy1WG+bmQieRMzW0dAUec+XdvLCcXlZ3ZIo3xq+w4trJws3O3JqLImAxJdBEwUet3DPbHqXAA97wzTGj4+fl1Ce8fPaPvDRUhBYiJ8RJ
	Xt/XjJ7OHKPZdMApAyQ4SP4KEJFhKeM8yeZxQ4uKUreZnhtceVhegSfV0LCbG6aBByy19IH6zF3Yt4C9EnZThSCd8HWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
	d=dynu.com; s=mail;
	h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=a5P5aQnFoQzKkMbtzsdzGDbkHR0TaQCo66dX75vhNpU=;
	b=Nlgo3xpFZMf1aNP6aj8x/7qO8V5WqntFNNMxcg2VGZ7ShE4lvuiHYaXna6fRJxLvrdG/QF3k88nAIr+JrlYp8550QqVHCx5600ipI5wIBBy5nARIz2cLROnIMDUyiGQ/VpSNZKH+fPmVEzE9/79WtDxV2Meoc4K+sRVu8VcOYXJY8cKpFQlGrtHpI80YpuM5si286+sWH20+eCKULOTEM/N9E9Xs7zoBbZsYIsEMJ/O1QGYVfeht2bmqnd
	WkWYSoznK7YyGIWgsWjgqrZKf6IxT0w9VR7pt8krpqVD1dnSuuVcCVuZ5FNlXXFc10NO1iqcv8wYa0aX8151yfifHb3A==
ARC-Authentication-Results: i=1; mx.dynu.com;
	dkim=none;
	dmarc=fail
Received: from GRAPHRT (188-24-193-1.rdsnet.ro [188.24.193.1])
	by mx1.wiredblade.com with ESMTPSA
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256)
	; Thu, 24 Dec 2026 17:56:21 +0000
Date: Thu, 24 Dec 2026 19:56:17 +0200
From: Marius Dinu <marius@psihoexpert.ro>
To: Coia Prant <coiaprant@gmail.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Message-ID: <ay1cwSvy4QuLQ1nA@GRAPHRT>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
 <ay0l+bar8oBmrjYD@GRAPHRT>
 <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
Authentication-Results: mx.dynu.com;
	dkim=none;
	dmarc=fail
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_095626_959715_5E63AB3B 
X-CRM114-Status: GOOD (  29.45  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyMDI2LTEyLTI0IDIyLjEzLjUyICsrMDgwMCwgQ29pYSBQcmFudCB3cm90ZToKPiBN
YXJpdXMgRGludSA8bWFyaXVzQHBzaWhvZXhwZXJ0LnJvPiDkuo4yMDI25bm0MTLmnIgyNOaXpeWR
qOWbmyAyMjowMuWGmemBk++8mgo+ID4KPiA+IE9uIFRodSwgMjAyNi0xMi0yNCAxOS4yNy4zNyAr
KzA4MDAsIFNoYXduIExpbiB3cm90ZToKPiA+ID4gUENTX1hQQ1NfUk9DS0NISVAgc2VsZWN0cyBQ
TV9HRU5FUklDX0RPTUFJTlMgaWYgUE0uIFNpbmNlCj4gPiA+IERXTUFDX1JPQ0tDSElQIG5vdyBz
ZWxlY3RzIFBDU19YUENTX1JPQ0tDSElQIG9uIGFsbCBSb2NrY2hpcCBwbGF0Zm9ybXMsCj4gPiA+
IGVuYWJsaW5nIERXTUFDIG9uIDMyLWJpdCBSSzMyODggdHVybnMgb24gUE1fR0VORVJJQ19ET01B
SU5TIGFuZAo+ID4gPiBQTV9HRU5FUklDX0RPTUFJTlNfT0YuCj4gPiA+Cj4gPiA+IFJLMzI4OCBo
YXMgbm8gdXNhYmxlIGdlbnBkIHByb3ZpZGVyIGJlY2F1c2UgUk9DS0NISVBfUE1fRE9NQUlOUyBk
ZXBlbmRzIG9uCj4gPiA+IEhBVkVfQVJNX1NNQ0NDX0RJU0NPVkVSWSwgd2hpbGUgUkszMjg4IHVz
ZXMgcm9ja2NoaXAscmszMDY2LXNtcCBpbnN0ZWFkIG9mCj4gPiA+IFBTQ0kuIEFsbCBkZXZpY2Vz
IHdpdGggcG93ZXItZG9tYWlucyB0aGVuIGZhaWwgdG8gYXR0YWNoIHRvIGEgZG9tYWluIGFuZAo+
ID4gPiBmYWlsIHByb2JlIHdoZW4gQ09ORklHX01PRFVMRVM9bjoKPiA+ID4KPiA+ID4gICByb2Nr
Y2hpcC1yZ2EgZmY5MjAwMDAucmdhOiBpZ25vcmluZyBkZXBlbmRlbmN5IGZvciBkZXZpY2UsCj4g
PiA+ICAgYXNzdW1pbmcgbm8gZHJpdmVyCj4gPiA+ICAgLi4uCj4gPiA+ICAgcGFuZnJvc3QgZmZh
MzAwMDAuZ3B1OiBpZ25vcmluZyBkZXBlbmRlbmN5IGZvciBkZXZpY2UsCj4gPiA+ICAgYXNzdW1p
bmcgbm8gZHJpdmVyCj4gPiA+Cj4gPiA+IERyb3AgdGhlIHNlbGVjdCBmcm9tIFBDU19YUENTX1JP
Q0tDSElQIGluc3RlYWQgb2YgcHVsbGluZyBnZW5wZCBpbi4gVGhlCj4gPiA+IGRyaXZlciBvbmx5
IHVzZXMgZGV2X3BtX2dlbnBkX3JwbV9hbHdheXNfb24oKSwgd2hpY2ggaGFzIGEgc3R1YiByZXR1
cm5pbmcKPiA+ID4gLUVPUE5PVFNVUFAgd2hlbiBDT05GSUdfUE1fR0VORVJJQ19ET01BSU5TIGlz
IGRpc2FibGVkLCBzbyBubyBLY29uZmlnCj4gPiA+IGRlcGVuZGVuY3kgaXMgbmVlZGVkLiBSSzM1
Nnggc3RpbGwgZ2V0cyBQTV9HRU5FUklDX0RPTUFJTlMgZnJvbQo+ID4gPiBST0NLQ0hJUF9QTV9E
T01BSU5TLCB3aGljaCBwcm92aWRlcyB0aGUgUERfUElQRSBkb21haW4gdGhlIFhQQ1MgcmVxdWly
ZXMuCj4gPiA+Cj4gPiA+IE9uIFJLMzI4OCwgRFdNQUNfUk9DS0NISVAgc3RpbGwgc2VsZWN0cyBQ
Q1NfWFBDU19ST0NLQ0hJUCBhbmQgYnVpbGRzIHRoZQo+ID4gPiBnbHVlIGRyaXZlciwgYnV0IGl0
IG5vIGxvbmdlciBmb3JjZXMgZ2VucGQgb24uIElmIHRoZSBYUENTIGRldmljZSBpcyBuZXZlcgo+
ID4gPiBpbnN0YW50aWF0ZWQgdGhlIGRyaXZlciBzaW1wbHkgbmV2ZXIgcHJvYmVzOyBpZiBpdCBp
cyBwcm9iZWQgd2l0aG91dCBnZW5wZCwKPiA+ID4gZGV2X3BtX2dlbnBkX3JwbV9hbHdheXNfb24o
KSBmYWlscyBhbmQgcHJvYmUgZXhpdHMgY2xlYW5seS4KPiA+ID4KPiA+ID4gRml4ZXM6IGI5ZTdj
Yjg5YWFjOCAoIm5ldDogcGNzOiB4cGNzOiBhZGQgUm9ja2NoaXAgUkszNTY4IHBsYXRmb3JtIGds
dWUgZHJpdmVyIikKPiA+ID4gUmVwb3J0ZWQtYnk6IE1hcml1cyBEaW51IDxtYXJpdXNAcHNpaG9l
eHBlcnQucm8+Cj4gPiA+IENsb3NlczogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtcm9j
a2NoaXAvYXlxbU9yQU9SRWJ0emdkWkBHUkFQSFJULwo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBTaGF3
biBMaW4gPHNoYXduLmxpbkByb2NrLWNoaXBzLmNvbT4KPiA+ID4KPiA+ID4gLS0tCj4gPiA+Cj4g
PiA+IENoYW5nZXMgaW4gdjI6Cj4gPiA+IC0gT25seSBkcm9wIHRoZSBQTV9HRU5FUklDX0RPTUFJ
TlMgc2VsZWN0IGZyb20gUENTX1hQQ1NfUk9DS0NISVAgaW5zdGVhZCBvZgo+ID4gPiAgIGFkZGlu
ZyBhIEtjb25maWcgZGVwZW5kZW5jeSwgYSBjb25kaXRpb25hbCBzZWxlY3QgYW5kIGFuIHhwY3Nf
cmtfY3JlYXRlKCkKPiA+ID4gICBzdHViLgo+ID4gPgo+ID4gPiAgZHJpdmVycy9uZXQvcGNzL0tj
b25maWcgfCAxIC0KPiA+ID4gIDEgZmlsZSBjaGFuZ2VkLCAxIGRlbGV0aW9uKC0pCj4gPiA+Cj4g
PiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9wY3MvS2NvbmZpZyBiL2RyaXZlcnMvbmV0L3Bj
cy9LY29uZmlnCj4gPiA+IGluZGV4IDEwOGQ0NzI1N2JlZS4uMTlhZTVhZjIzMzVhIDEwMDY0NAo+
ID4gPiAtLS0gYS9kcml2ZXJzL25ldC9wY3MvS2NvbmZpZwo+ID4gPiArKysgYi9kcml2ZXJzL25l
dC9wY3MvS2NvbmZpZwo+ID4gPiBAQCAtMjcsNyArMjcsNiBAQCBjb25maWcgUENTX1hQQ1NfUk9D
S0NISVAKPiA+ID4gICAgICAgdHJpc3RhdGUgIlJvY2tjaGlwIFhQQ1MgY29udHJvbGxlciBzdXBw
b3J0Igo+ID4gPiAgICAgICBkZXBlbmRzIG9uIE9GICYmIChBUkNIX1JPQ0tDSElQIHx8IENPTVBJ
TEVfVEVTVCkKPiA+ID4gICAgICAgc2VsZWN0IEdFTkVSSUNfUEhZCj4gPiA+IC0gICAgIHNlbGVj
dCBQTV9HRU5FUklDX0RPTUFJTlMgaWYgUE0KPiA+ID4gICAgICAgaGVscAo+ID4gPiAgICAgICAg
IFN1cHBvcnQgZm9yIFhQQ1MgY29udHJvbGxlciBvbiBSb2NrY2hpcCBSSzM1NnggU29DLgo+ID4g
Pgo+ID4gPiAtLQo+ID4gPiAyLjI1LjEKPiA+Cj4gPiBUZXN0ZWQgb24gUkszMjg4IChBc3VzIFRp
bmtlcmJvYXJkIFMpLiBUaGlzIHdvcmtzIHRvbywgYnV0IEkgZG9uJ3QgYWdyZWUgd2l0aAo+ID4g
dGhlIGRlcGVuZGVjeS4gSXQgZm9yY2VzIFJLMzI4OCBrZXJuZWxzIHRvIGluY2x1ZGUgYSBkcml2
ZXIgdGhhdCB3aWxsIG5ldmVyCj4gPiBiZSB1c2VkLgo+ID4KPiA+IE1hcml1cwo+IAo+IFRoYW5r
cyBmb3IgdGVzdGluZyBvbiBSSzMyODguCj4gCj4gQWdyZWVkIHRoYXQgUkszMjg4IHNob3VsZG4n
dCBidWlsZCBhIGRyaXZlciBpdCBjYW4gbmV2ZXIgdXNlLiBCdXQgZm9yIHRoaXMKPiByZWdyZXNz
aW9uIGZpeCBJJ2QgbGlrZSB0byBrZWVwIHRoZSBjaGFuZ2UgbWluaW1hbDoganVzdCBkcm9wIHRo
ZSBzZWxlY3QsCj4gc28gd2UgZG9uJ3QgcHVsbCBQTV9HRU5FUklDX0RPTUFJTlMgaW50byBSSzMy
ODggY29uZmlncy4KPiAKPiBUaGUgImRvbid0IGJ1aWxkIFBDU19YUENTX1JPQ0tDSElQIG9uIFJL
MzI4OCIgcGFydCBuZWVkcyBhIGNvbmRpdGlvbmFsCj4gc2VsZWN0IGluIERXTUFDX1JPQ0tDSElQ
IHBsdXMgYSBzdHViIGZvciB4cGNzX3JrX2NyZWF0ZSgpLCBhbmQgdGhhdCBpcyBhCj4gc2VwYXJh
dGUgbmV0LW5leHQgcGF0Y2ggcmF0aGVyIHRoYW4gc29tZXRoaW5nIHRvIGZvbGQgaW50byB0aGUg
Zml4Lgo+IAo+IC0gQ29pYQoKUkszMjg4IChhbmQgYXJtdjcgaW4gZ2VuZXJhbCkgaXMgcHJhY3Rp
Y2FsbHkgYWJhbmRvbmVkLiBJZiB5b3UgZG9uJ3QgZG8gaXQKbm93LCBpdCB3aWxsIHJlbWFpbiBs
aWtlIHRoaXMgZm9yZXZlci4gSSBob3BlIHlvdSByZWNvbnNpZGVyLgpUaGFuayB5b3UuCgpNYXJp
dXMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tj
aGlwCg==
