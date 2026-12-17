Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98162606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 12:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nsYKMMwY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=HLGMU6BB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WdDPymN8mNPO1rO5AeGChq3+aJR1jiVXMvY8UWM7xkw=; b=nsYKMMwYk/UaD7sumu3p/UeVCb
	3UWK4oz6hGloH8IIEJWWBPsnahGFunv0kaLvO3UjfDJ6UG7j2izO9UFqTIv+b8Q+5XhnclXviFV99
	mwmCaktvBizd8MvICuDCuoB2orkl1G3P3t6SX0Nil9dSrTjdM0iPhvU7RFYCoRNIGTn/y7CRRMqBJ
	W9/Mp72okStT8XgyF6YPo3vbm/bvJftFFNI8H4nc04cPg0+WIVcj1S4/ShGs5VC7PAK1ZZcHVOxqU
	eCKVthQajdestgN4N08sjMfXOuIsnYx++tEq/1SeELl6zX3EE7qO9nKttfM5OWt7RZ15NjIqBcVUZ
	7AbJyxcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA9p-0000000GfEw-3pOT;
	Thu, 17 Dec 2026 12:00:25 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA9n-0000000GfEG-0qoT;
	Thu, 17 Dec 2026 12:00:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=OfeqAWCAAbSTf7GXpQLSYaV2lEkxjWxzVzDlMwsqCJw=; b=HLGMU6BBCI6zMFcDuQXmp13lSh
	MgWcrNrpXG833uK4urYco5kBYGHitzy19kW0gcMsPTeELia2euUBKm16pPYs5kFdDoCKve3A0Pq3U
	qALtbbUh77M2SYkBaRMhcu2z1FdJuGipvezFwIrbcXdg9+IjnrOopo4IzMP8GDL68/CPXroOQCIEa
	wHv9kGs7aHPAhXXbRTRLNrON8BNaezxkKKewVpYNDkk708x5jLeHJlyu84/Ze6N/zZVm+Q2b60e+I
	RJpQxWkI6yJfIyzhrxBDT5t9rtg6XoSCfFayo9aRtvHMq5bq49nMKrKxzCz1lR5D2TFYj8OxV16M1
	WViOum8Q==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Conor Dooley <conor@kernel.org>, Arthur Saylor <me@asailor.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, shawn.lin@rock-chips.com,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Date: Thu, 17 Dec 2026 13:00:03 +0100
Message-ID: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
In-Reply-To: <010001a2825a9be3-8760b29f-adc1-418d-9ef7-7b4785cb38da-000000@email.amazonses.com>
References: <010001a2825a9be3-8760b29f-adc1-418d-9ef7-7b4785cb38da-000000@email.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_040023_323777_4DEFEB41 
X-CRM114-Status: GOOD (  11.96  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRG9ubmVyc3RhZywgMTcuIERlemVtYmVyIDIwMjYsIDA1OjU1OjA1IE1pdHRlbGV1cm9ww6Rp
c2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQXJ0aHVyIFNheWxvcjoKPiBPbiBXZWQsIERlYyAxNiwg
MjAyNiBhdCAwNzowNTowMVBNICswMDAwLCBDb25vciBEb29sZXkgd3JvdGU6Cj4gPiBXaGVyZSBk
b2VzICJOTG5ldCIgY29tZSBmcm9tPwo+IAo+IEhpIENvbm9yLAo+IAo+IEkgdG9vayAiTkxuZXQi
IGZyb20gdGhlIGJvYXJkJ3MgZXhpc3RpbmcgZmlybXdhcmUgc291cmNlcy4gVGhlIDIwMjMKPiBY
aUd1YVBpIFYzIGFubm91bmNlbWVudCBbMV0gZGVzY3JpYmVzIGl0IGFzIGEgRElZIGJvYXJkIGFu
ZCBsaW5rcyB0bwo+IHRoZSA2YW5nOTk2L2xlZGUgcmVwb3NpdG9yeS4gVGhlIHBvc3QgaXMgaW4g
Q2hpbmVzZSwgYnV0IHRoZSBkZXZpY2UKPiBkZWZpbml0aW9uIFsyXSBsaXN0cyB0aGUgdmVuZG9y
IGFuZCBtb2RlbCBzZXBhcmF0ZWx5Ogo+IAo+ICAgICBERVZJQ0VfVkVORE9SIDo9IE5MbmV0Cj4g
ICAgIERFVklDRV9NT0RFTCA6PSBYaUd1YVBpCj4gCj4gVGhlIFYzIERUUyBzZXRzIHRoZSBtb2Rl
bCB0byAiTkxuZXQgWGlHdWFQaSBCb2FyZCBWMyIgWzNdIGFuZCBpbmNsdWRlcwo+IHJrMzU2OC14
Z3AuZHRzLCB3aGljaCBhbHJlYWR5IHVzZXMgIm5sbmV0LHhncCIgWzRdLiBCb3RoIGlTdG9yZU9T
IFs1XQo+IGFuZCBJbW1vcnRhbFdydCBbNl0gYWxzbyB1c2UgIk5MbmV0IiBmb3IgdGhpcyBib2Fy
ZC4KPiAKPiBJIGNvdWxkbid0IHZlcmlmeSBhIGNvbm5lY3Rpb24gYmV0d2VlbiB0aGlzIGJvYXJk
IGFuZCB0aGUgY29tcGFueQo+IHlvdSBtZW50aW9uZWQuCgp2ZW5kb3IgZGV2aWNldHJlZXMgb2Z0
ZW4ganVzdCBjb3B5IGV4aXN0aW5nIG9uZXMsIHdpdGhvdXQgYWRhcHRpbmcKY29ycmVjdGx5IC0g
ZXNwZWNpYWxseSBhcyBmaW5lciBkdCBkZXRhaWxzIGFyZSBvZnRlbiBvdmVybG9va2VkLgoKRm9y
IHRoaXMgcmVhc29uIHdlIHNvbWV0aW1lcyBhbHNvIGVuZCB1cCB3aXRoICJyb2NrY2hpcCwkYm9h
cmRuYW1lIgphcyBjb21wYXRpYmxlLgoKSSBfdGhpbmtfIHRoaXMgY291bGQgYWxzbyBiZSBvbmUg
b2YgdGhlc2UgY2FzZXMsIHdoZXJlIGp1c3QgYW4gZXhpc3RpbmcKdGhpbmcgd2FzIGNvcGllZC4K
CgpIZWlrbwoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXJvY2tjaGlwCg==
