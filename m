Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36EE606A31F
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 23:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BjQWDIW9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=weIQdx+J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aHVITlkrPDi5r/k857/aP/F0OVKz7t1iqciqsAdGZMc=; b=BjQWDIW9RYB1wH200R/gFy+rs5
	QUzFY30qbMXjbyyivD/lTy9aAv0Fg74I+4SHvdnYaKfnktMDxWM8AxUwvloM0x/vkvU3HCo2DEKJA
	iRMWfZosQuwMcjvmlPyGGz+mSeMCc9nLKKTJUpeiJRyNZOLfVA+Up7fXuAWRVq0zEIdm+Y4ZRM/Ey
	gwHRuaJx1FEIGlvLzPOaq+XMhX64ax2XlQZtsfpilgBFYv9jCe8zzx7dnNeJDgSUuNUqUNq5JJFAV
	crHBwDGEMVUFRo3D0ovUvgOLwFY2bddQT4B8UjFm2Va/0HmPnZtuR1LxYvGQuox25hBO1cWkKs9NG
	NeJBfZfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbGA-00000000KHN-0cDx;
	Sat, 26 Dec 2026 23:33:10 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbG7-00000000KGL-27fB;
	Sat, 26 Dec 2026 23:33:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=oL7Ed7QXpv6LLBAZVW62yNL3RcBEJCogW+Z5hp0x4hw=; b=weIQdx+J6AGAXuRTul62gw7+Mp
	SXkEWU+/hgwStWV1Orhdv3DPsKyS8AcyDXerDJUMqFrVV4UwKV5v6p2CuXSpLQr4OIhvqkXO/6rN1
	BWXoaKQGOvutGwx5sC2sree+vmDnWAa+oOUghgBaypNDLJhm99uPV+DDVnK3QUYt1mjzxUXXofrsP
	D9kS30P75b7dA9usvdjd8uANab3N5c89gy9LH2V/dcth+Y+B53jMSdps8KWHXWyIKUff+Y1yCqsqT
	IUsQuKWhkTOQUM2GLmolmovJph1iQ71/ivw0sdcTLDjcZ72UYbL2cIMhdHvjcCAX7u0Kn1AdsloOA
	kwV/646A==;
From: Heiko Stuebner <heiko@sntech.de>
To: Andi Shyti <andi.shyti@kernel.org>, Li Ruijian <li.richking@gmail.com>
Cc: Wolfram Sang <wsa@kernel.org>, Max Schwarz <max.schwarz@online.de>,
 linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] i2c: rk3x: Only combine messages to the same address
Date: Sun, 27 Dec 2026 00:33:00 +0100
Message-ID: <0iFyiRsBSpGHYcVG45eh0g@sntech.de>
In-Reply-To: <20261225102556.1689374-1-li.richking@gmail.com>
References: <20261225102556.1689374-1-li.richking@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_153307_748367_85E65E28 
X-CRM114-Status: GOOD (  18.22  )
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

QW0gRnJlaXRhZywgMjUuIERlemVtYmVyIDIwMjYsIDExOjI1OjU2IE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgTGkgUnVpamlhbjoKPiByazN4X2kyY19zZXR1cCgpIGNvbWJp
bmVzIGEgd3JpdGUgb2YgdXAgdG8gdGhyZWUgYnl0ZXMgYW5kIGEgcmVhZAo+IGludG8gYSByZWdp
c3RlciByZWFkLiBUaGlzIG1vZGUgdXNlcyB0aGUgYWRkcmVzcyBpbiBNUlhBRERSIGZvcgo+IGJv
dGggbWVzc2FnZXMuCj4gCj4gT24gUkszNTg4LCB3cml0aW5nIGEgcmVnaXN0ZXIgbnVtYmVyIHRv
IGFuIFJUQyBhdCAweDY4IGFuZCByZWFkaW5nCj4gZnJvbSB0aGUgdW51c2VkIGFkZHJlc3MgMHg2
OSByZXR1cm5lZCBSVEMgZGF0YSB3aXRob3V0IGVycm9yLgo+IAo+IE9ubHkgY29tYmluZSBtZXNz
YWdlcyB3aXRoIG1hdGNoaW5nIGFkZHJlc3Nlcy4gT3RoZXJ3aXNlIHByb2Nlc3MKPiB0aGVtIG9u
ZSBhdCBhIHRpbWUgc28gdGhlIHJlYWQgdXNlcyBpdHMgb3duIGFkZHJlc3MuCj4gCj4gRml4ZXM6
IGM0MWFhM2NlOTM4YiAoImkyYzogcmszeDogYWRkIGRyaXZlciBmb3IgUm9ja2NoaXAgUkszeHh4
IFNvQyBJMkMgYWRhcHRlciIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBTaWduZWQt
b2ZmLWJ5OiBMaSBSdWlqaWFuIDxsaS5yaWNoa2luZ0BnbWFpbC5jb20+Cj4gLS0tCj4gVGVzdGVk
IG9uIFJLMzU4OCAoVEwzNTg4LUVWTSkuCgpXaGlsZSB0aGF0IGlzIHRydWUsIGhvdyBtdWNoIG9m
IHRoaXMgaXMgYSBjb25zdHJ1Y3RlZCBwcm9ibGVtPwpJLmUuIHdoZXJlIGRvZXMgdGhpcyBhY3R1
YWxseSBoYXBwZW4gaW4gdGhlIGtlcm5lbD8KCkJvdGggaTJjX3NtYnVzX3RyYW5zZmVyIGFzIHdl
bGwgYXMgaTJjX3RyYW5zZmVyIGxvY2sgdGhlIGJ1cyBiZWZvcmUKYWRkaW5nIGEgYmxvY2sgb2Yg
bWVzc2FnZXMgdG8gZ2V0IHByb2Nlc3NlZCwgc28gYSBkcml2ZXIgd291bGQgbmVlZAp0byB3aWxs
aW5nbHkgbWlzcmVwcmVzZW50IHRoZSBhZGRyZXNzZXMgaW4gdGhpcyAyIG1lc3NhZ2VzLgoKTmV2
ZXJ0aGVsZXNzLCBJIGd1ZXNzCgpBY2tlZC1ieTogSGVpa28gU3R1ZWJuZXIgPGhlaWtvQHNudGVj
aC5kZT4KCj4gCj4gIGRyaXZlcnMvaTJjL2J1c3Nlcy9pMmMtcmszeC5jIHwgMSArCj4gIDEgZmls
ZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQo+IAo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2kyYy9i
dXNzZXMvaTJjLXJrM3guYyBiL2RyaXZlcnMvaTJjL2J1c3Nlcy9pMmMtcmszeC5jCj4gaW5kZXgg
NzczY2JhYjhjODVlLi42ZWVhYjJhYTJmYjggMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9pMmMvYnVz
c2VzL2kyYy1yazN4LmMKPiArKysgYi9kcml2ZXJzL2kyYy9idXNzZXMvaTJjLXJrM3guYwo+IEBA
IC05ODIsNiArOTgyLDcgQEAgc3RhdGljIGludCByazN4X2kyY19zZXR1cChzdHJ1Y3QgcmszeF9p
MmMgKmkyYywgc3RydWN0IGkyY19tc2cgKm1zZ3MsIGludCBudW0pCj4gIAkgKi8KPiAgCj4gIAlp
ZiAobnVtID49IDIgJiYgbXNnc1swXS5sZW4gPCA0ICYmCj4gKwkgICAgbXNnc1swXS5hZGRyID09
IG1zZ3NbMV0uYWRkciAmJgo+ICAJICAgICEobXNnc1swXS5mbGFncyAmIEkyQ19NX1JEKSAmJiAo
bXNnc1sxXS5mbGFncyAmIEkyQ19NX1JEKSkgewo+ICAJCXUzMiByZWdfYWRkciA9IDA7Cj4gIAkJ
aW50IGk7Cj4gCgoKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1yb2NrY2hpcAo=
