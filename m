Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A92606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 00:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n7dn69z7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Cy0LeQgM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LP4Y2d2fLMGGj0fRvjq89AuINchZzJxbjgcxzkTTsyc=; b=n7dn69z7/J6FZvDfPn3ofMGrLt
	U3ukVthmcH/X5eKVXLpYiSYmEq6xxiyGI6LgnAh6CEK4RxiTJfu64zTB8swqYe4aPjJTl9tjC+b1i
	nQsEaFLunEU2WJzeQn3c9CI65t0uRDPKLFNM0MJHaJpZngfOuKHpdLr2wHDzPMOAj4S1IOHwbRd0D
	lnETTA6YkaMEWAYoXPnx6PKzgt/31bEY+FP09kPfs5/pTOoSS15ITVgMHcoIVBEdjJKVEtv2AtxVt
	n2agpfG2PMhNBHIxF/nlAfyMKOc+PutozYRdvscPBFlUJ/aJwL960xqGkEpy1Lv3FAshBTHX0QMA4
	0FSARsFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajPW-00000007sFy-1lBW;
	Tue, 08 Dec 2026 00:50:26 +0000
Received: from mail-m81136.netease.com ([47.88.81.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajPP-00000007sFT-2y4R;
	Tue, 08 Dec 2026 00:50:23 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7010d416e;
	Tue, 8 Dec 2026 08:50:13 +0800 (GMT+08:00)
Message-ID: <c94f689d-64ec-4d01-964d-ec30f883d819@rock-chips.com>
Date: Tue, 8 Dec 2026 08:50:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, devicetree@vger.kernel.org,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: Ricardo Pardini <ricardo@pardini.net>, Heiko Stuebner <heiko@sntech.de>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
 <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
X-HM-Tid: 0aa25321306b03a4kunm3f983aff5c9dc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTktDVhgdT0hOS0lOTRhIH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Cy0LeQgMraOjn7DtleqiYKMFLD8QcOvO5Zg/0PTo2h8mPTYtv9cv7bHzjrzHHB6EqUhxMQ5TQMudAusutqy7qXjKo7CfmqDypod74TsruYpF4wI988gn2iJghFaP+XqAQAOL44Ig7EycszjHLd7j0f1C/4TWqePQITlDLCuRUHs=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=vbxoSb2y/VSZEnfKRDJoM5h9pQU43K0x+a/Ebtn/i3A=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_165020_622325_64EEE7ED 
X-CRM114-Status: GOOD (  24.65  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMi8wNyDmmJ/mnJ/kuIAgMjM6NDIsIFJpY2FyZG8gUGFyZGluaSDlhpnpgZM6
Cj4gSGkgU2hhd24sIHRoYW5rcyBmb3IgdGhlIHJldmlldy4KPiAKPiBPbiAwNy8xMi8yMDI2IDEw
OjQxLCBTaGF3biBMaW4gd3JvdGU6Cj4+IOWcqCAyMDI2LzEyLzA3IOaYn+acn+S4gCAxOjM4LCBS
aWNhcmRvIFBhcmRpbmkgdmlhIEI0IFJlbGF5IOWGmemBkzoKPj4+IEZyb206IFJpY2FyZG8gUGFy
ZGluaSA8cmljYXJkb0BwYXJkaW5pLm5ldD4KPj4gLi4uCj4+PiArCj4+PiArJnNkaGNpIHsKPj4+
ICvCoMKgwqAgYnVzLXdpZHRoID0gPDg+Owo+Pj4gK8KgwqDCoCBuby1zZDsKPj4+ICvCoMKgwqAg
bm8tc2RpbzsKPj4+ICvCoMKgwqAgbm9uLXJlbW92YWJsZTsKPj4+ICvCoMKgwqAgbW1jLWhzMjAw
LTFfOHY7Cj4+Cj4+IFRoaXMgaXMgcmVkdW5kYW50LCBhcyB0aGUgc2RoY2kgZHJpdmVyIGFscmVh
ZHkgcmVhZHMgdGhlIHN1cHBvcnRlZCBidXMKPj4gc3BlZWRzIGZyb20gdGhlIGNhcGFiaWxpdHkg
cmVnaXN0ZXIsIGV4Y2VwdCBmb3IgSFM0MDAuCj4gCj4gSW5kZWVkOyB0aGlzIHdhcyBtZWFudCBh
cyBhICJIUzQwMCBkb2Vzbid0IHdvcmsiIG1hcmtlciBmcm9tIGEgd2hpbGUgYWdvLgo+IEkgZm9y
Z290IGFib3V0IGl0IHVudGlsIHlvdXIgcmV2aWV3Lgo+IFRoZSB2ZW5kb3Iga2VybmVsICg2LjEt
cmtyNy4yKSB3b3JrcyB3aXRoIEhTNDAwLgo+IAo+IFNvIEkgaW52ZXN0aWdhdGVkIGEgYml0OyBp
biB0aGUgdmVuZG9yIGtlcm5lbCwgWWlmZW5nIFpoYW8gKGluIGVkMDhkMDFlYzZhOTQpCj4gY2hh
bmdlZCB0aGUgUkszNTg4IEhTNDAwIFRYIERMTCB0YXAgZnJvbSAweEEgdG8gMHg5Lgo+IFRoYXQg
d2FzIG9ubHkgYSBmZXcgbW9udGhzIGJlZm9yZSB0aGUgbWFpbmxpbmUgcG9ydCwgd2hpY2ggaGFz
IDB4QSB0byB0aGlzIGRheS4KPiAKPiBJJ3ZlIGp1c3QgdGVzdGVkLCBhbmQgb24gQmxhZGUgMywg
SFM0MDAgd29ya3MgZmluZSB3aXRoIDB4OSBpbiBtYWlubGluZS4KPiBVbmZvcnR1bmF0ZWx5LCB0
aGUgZHJpdmVyIGlnbm9yZXMgcm9ja2NoaXAsdHhjbGstdGFwbnVtIERUIHByb3BlcnR5IGZvciBI
UzQwMC4KPiAKPiBEbyB5b3UgdGhpbmsgSSBzaG91bGQgc3VibWl0IGEgc2VwYXJhdGUgbW1jIHNl
cmllcyBmb3IgdGhvc2UgKDB4OSBieSBkZWZhdWx0LAo+IGFsbG93IGZvciBEVCBvdmVycmlkZSk/
IEkgc3VzcGVjdCBpdCBtaWdodCBoZWxwIHdpdGggb3RoZXIgYm9hcmRzIHRvbywgZWcsCj4gQXJt
YmlhbiBoYXMgZG93bmdyYWRlLXRvLUhTMjAwIHBhdGNoZXMgZm9yIFJvY2sgNUIgYW5kIElUWCwg
YW5kIEkgdGhpbmsKPiBTZWJhc3RpYW4vQ29sbGFib3JhIGhhcyB0aGUgc2FtZSAoYWRkZWQgaGlt
IHRvIENjOiBoZXJlKS4KPiAKCkkgdGhpbmsgdGhlIHVwc3RyZWFtIHNkaGNpLW9mLWR3bXNoYyBk
cml2ZXIgZm9yIFJvY2tjaGlwIHBhcnQKaXMgbWlzc2luZyBxdWl0ZSBhIGxvdCBvZiBTSSBjb25m
aWd1YXRhdGlvbiB3aGljaCBpcyBTb2MKcmVsYXRlZCBpbnN0ZWFkIG9mIHRoZSBib2FyZHMuIElN
Tywgbm8gRFQgZm9yIHRoZW0gaXMgbmVlZGVkIGN1cnJlbnRseQpidXQgaXQncyB3b3J0aCBwb3J0
aW5nIHN0cnVjdCBya190aW1pbmdfcHJpdiBzdXBwb3J0IHRvIHVwc3RyZWFtWzFdCmZvciBlYWNo
IHBkYXRhIG9mIFNvYy4KClsxXSAKaHR0cHM6Ly9naXRodWIuY29tL3JvY2tjaGlwLWxpbnV4L2tl
cm5lbC9ibG9iL2RldmVsb3AtNi4xMi9kcml2ZXJzL21tYy9ob3N0L3NkaGNpLW9mLWR3Y21zaGMu
YyNMMjIzCgo+IEVpdGhlciB3YXksIEknbGwgZHJvcCB0aGUgbW1jLWhzMjAwLTFfOHYgZnJvbSB2
Mi4KPiAKPj4KPj4+ICvCoMKgwqAgc3RhdHVzID0gIm9rYXkiOwo+Pj4gK307Cj4+PiArCj4+PiAr
JnNkbW1jIHsKPj4+ICvCoMKgwqAgYnJva2VuLWNkOwo+Pgo+PiBubyBkZXRlY3QgcGluPwo+Pgo+
IE1lIGFuZCBLZXZpbiBaaHVhbmcgc3BlbnQgc29tZSB0aW1lIG9uIGl0LCBhcyBJIGtuZXcgeW91
J2QgYXNrLgo+IEkgdHJpZWQgdG8gZXhwbGFpbiBpdCBvbiB0aGUgY292ZXIgcGFnZToKPiAKPiAg
ICBUaGUgbWljcm9TRCBzbG90IHVzZXMgYnJva2VuLWNkIChwb2xsaW5nKSBhbmQgbm8gY2QtZ3Bp
b3MuIFRoZQo+ICAgIHNvY2tldCdzIGNhcmQgZGV0ZWN0IGlzIGEgc2VwYXJhdGUgbWVjaGFuaWNh
bCBzcHJpbmcgY29udGFjdCwgYW5kIGl0J3MKPiAgICB1bnJlbGlhYmxlLiBUaGUgU0RNTUNfREVU
X0wgd2lyaW5nIGl0c2VsZiBpcyBmaW5lIChHUElPMF9BNCwgZXh0ZXJuYWwKPiAgICAxMDBLIHB1
bGwtdXAsIFsxXSBwYWdlIDI0KS4KPiAKPiBXb3VsZCB5b3UgcmF0aGVyIEkgYWRkZWQgYSBjb21t
ZW50IHRvIHRoZSBEVCwgb3IgdG8gdGhlIERUIGNvbW1pdCBtZXNzYWdlPwo+IAoKTm8gbmVlZCBm
b3IgdGhhdCBub3csIEkgd2FzIGp1c3QgY3VyaW91cyBhYm91dCBpdC4KCj4gV2UndmUgYWxzbyBj
b25zaWRlcmVkIGluY2x1ZGluZyB0aGUgY2QtZ3Bpb3MgKyBwaW5jdHJsIF90b2dldGhlcl8gd2l0
aAo+IGJyb2tlbi1jZCwgYnV0IHRoYXQgc2VlbWVkIHN0cmFuZ2UgKGFuZCB0aGUgZHJpdmVyIHdv
dWxkIGlnbm9yZSBjZC1ncGlvcwo+IGlmIGJyb2tlbi1jZCBpcyBzZXQpLgo+IAo+IFRoYW5rcyBh
Z2FpbiBmb3IgdGhlIHJldmlldywKPiBSaWNhcmRvCj4gCj4gCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0
CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
