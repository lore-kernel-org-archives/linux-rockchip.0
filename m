Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA117606A321
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 02:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oRSs8J8O;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RihKh2Fw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oFSBW6J9XW3u2ouI8X87XravAS7hEpfo0q/vddK7nUY=; b=oRSs8J8OJcXhE3A33v/UfXCn5O
	C8Ap9URyeaxF6SBQo9KdfLbMpZphhaD5teiL16wT5EgGChX12xudHiolCOXWv4EkPBOcuvpxboxKZ
	/PQfc5dPzqEVLrz3S7xZX1MDglXVWdd1aRbuIq08+e+jiEhbWh4FWSgu486Kb2qCLiH50yr/1puOX
	CGp5xaCFL2A82B9ilVqbaBsdsVb/7VKjmHNMsh1vR3ezkEUku6UoZQ6d+v7lclvJS1P/SvEK742k0
	1RYJwJiP1vBR0KMaUf01skyL14DoilJrW2Td7gIq/7CmolhfOyq03f7Ax2uSfZ8PZrAmBcxH+g+Kg
	aUqxrq/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0vs-0000000FXC0-1srC;
	Thu, 17 Dec 2026 02:09:24 +0000
Received: from mail-m128223.netease.com ([103.209.128.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0vp-0000000FXBX-0GV3
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 02:09:23 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 713962ff6;
	Thu, 17 Dec 2026 10:09:10 +0800 (GMT+08:00)
Message-ID: <a1886f88-1cba-48c2-923e-8576f7f9df6e@rock-chips.com>
Date: Thu, 17 Dec 2026 10:09:09 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
 imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
To: Bjorn Helgaas <helgaas@kernel.org>
References: <20261216220523.GA2712664@bhelgaas>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261216220523.GA2712664@bhelgaas>
X-HM-Tid: 0aa281c2b19a03a4kunm9f13638d5c9d6
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQk1IVhhCHk5NGUJKT0JKGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=RihKh2FwJ3Dwkjg73nfDoaD1/SU3SXzUbMx/UYVSjWyoTT/GBvLkRdfh+2l17+SMs2xfCI+2tmjWAWXdmw9i1VuidzjP5XDOE4JkdrcGtv5zoF5K882mg0mtmuL9M3TnHXGifwgcgWHGqeYkWrlb7jvSx6YgNz53xKJtkzDxDAI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=NSQkhB48PGtpGPLSDrdE6PkY9Gos+jMezcJ2kiYFm6A=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_180921_684179_483D8B92 
X-CRM114-Status: GOOD (  11.62  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQmpvcm4KCuWcqCAyMDI2LzEyLzE3IOaYn+acn+WbmyA2OjA1LCBCam9ybiBIZWxnYWFzIOWG
memBkzoKPiBPbiBXZWQsIE5vdiAxMSwgMjAyNiBhdCAxMjoxODoyMVBNICswODAwLCBTaGF3biBM
aW4gd3JvdGU6Cj4+IGR3X3BjaWVfc3VzcGVuZF9ub2lycSgpIGludm9rZXMgdGhlIG9wdGlvbmFs
IGhvc3QgLT5wbWVfdHVybl9vZmYoKQo+PiBjYWxsYmFjayBidXQgaWdub3JlcyBpdHMgcmVzdWx0
LCBzbyBhIHBsYXRmb3JtIHRoYXQgZmFpbHMgdG8gc2VuZAo+PiBQTUVfVHVybl9PZmYgc3RpbGwg
aGFzIHRoZSBsaW5rIGJyb3VnaHQgZG93biBhcyBpZiB0aGUgaGFuZHNoYWtlIGhhZAo+PiBjb21w
bGV0ZWQuCj4+Cj4+IFR1cm4gdGhlIGNhbGxiYWNrIGludG8gYW4gaW50IHJldHVybmluZyBmdW5j
dGlvbiBhbmQgcHJvcGFnYXRlIGl0cwo+PiBlcnJvciBmcm9tIGR3X3BjaWVfc3VzcGVuZF9ub2ly
cSgpLCBtYXRjaGluZyBob3cgdGhlIGdlbmVyaWMKPj4gZHdfcGNpZV9wbWVfdHVybl9vZmYoKSBw
YXRoIGlzIGFscmVhZHkgaGFuZGxlZC4KPj4gLi4uCj4gCj4gSSB0aGluayB0aGVzZSBjYW4gYmUg
c2ltcGxpZmllZCBzbGlnaHRseToKPiAKClN1cmUsIHdpbGwgaW1wcm92ZSBpdCBsYXRlciBvbiB0
b3AgYmFzZWQgb24geW91ciBzdWdnZXN0aW9uLgoKVGhhbmtzLgoKPj4gK3N0YXRpYyBpbnQgbHNf
cGNpZV9zZW5kX3R1cm5vZmZfbXNnKHN0cnVjdCBkd19wY2llX3JwICpwcCkKPj4gLi4uCj4+IC0J
aWYgKHJldCkKPj4gKwlpZiAocmV0KSB7Cj4+ICAgCQlkZXZfZXJyKHBjaWUtPnBjaS0+ZGV2LCAi
UE1FX1R1cm5fb2ZmIHRpbWVvdXRcbiIpOwo+PiArCQlyZXR1cm4gcmV0Owo+PiArCX0KPj4gKwo+
PiArCXJldHVybiAwOwo+PiAgIH0KPiAKPiAgICBpZiAocmV0KQo+ICAgICAgZGV2X2VycihwY2ll
LT5wY2ktPmRldiwgIlBNRV9UdXJuX29mZiB0aW1lb3V0XG4iKTsKPiAKPiAgICByZXR1cm4gcmV0
Owo+IAo+PiArc3RhdGljIGludCByb2NrY2hpcF9wY2llX3BtZV90dXJuX29mZihzdHJ1Y3QgZHdf
cGNpZV9ycCAqcHApCj4+ICAgewo+PiAuLi4KPj4gLQlpZiAocmV0KQo+PiArCWlmIChyZXQpIHsK
Pj4gICAJCWRldl9lcnIoZGV2LCAiRmFpbGVkIHRvIGdldCByZWFkeSB0byBlbnRlciBMMjMgbWVz
c2FnZVxuIik7Cj4+ICsJCXJldCA9IDA7Cj4+ICsJfQo+PiArCj4+ICsJcmV0dXJuIHJldDsKPj4g
ICB9Cj4gCj4gICAgaWYgKHJldCkKPiAgICAgIGRldl9lcnIocGNpZS0+cGNpLT5kZXYsICJQTUVf
VHVybl9vZmYgdGltZW91dFxuIik7Cj4gCj4gICAgcmV0dXJuIHJldDsKPiAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWls
aW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
