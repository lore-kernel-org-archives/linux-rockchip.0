Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00C9606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 16:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iZFlHWpf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=N9AgnqQu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I6DnYA5dkLC6lxUwbLOlXbZGi1ZU+co/FtU+1oTucyM=; b=iZFlHWpf98+E9vo+Sr6HlhkLYi
	ykZ9ELdmUNz9uSyxLGT1AFWxNiIpzr5spbdzKfvnhU6lCxOEBvMvc9Da0wVLU3LwtWskI8H0lHzU8
	FX3Wz859E+asYa/XSSE1vIkDJHoRdq9Hr1IfQHTFbiRnioqkJLsVfVGAU7fQcLAcuaTc3sEdwrDt3
	yrkw1pvSl1QWxhe9sCwQWTOrr4pKYoZue6B7hF/2xcwTqUwbhUXczJB0z4E2GeNqN0rFsRD6npc/3
	vzND8Bf0M5rim88nbwyVrtXwxaWnzyeT5rW6QkdvmkMzjxdVj/kGvtw6T14MnZp3BHqM/5oKRFwE0
	6DZ7rOkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabVx-00000006SpV-3Yt5;
	Mon, 07 Dec 2026 16:24:33 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabVt-00000006SoH-2JhV;
	Mon, 07 Dec 2026 16:24:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=zk/+fuzxDZllZWDdG3zK5fyHY5iWRR7QS3WxONgJbqU=; b=N9AgnqQuxBvakg4MeE8bCq4VA9
	cBKMEPtdJmpmRpb+Ne85itF+/E3aPzECp9LNJ6VCkilP248qAp3co3vh2qouQGqX4U9hvbzHQfwTM
	RwJ/nLTl1/InPo8TECGxY1QVbgRreh4i2YzpV2NnA7OhGsI7v8AIMJrB+RK/8hmR/lMPBWMiHbThd
	2Bdclqt9q3Go7PmcR29TS7/WT0wwJjV7sprjWOEORasd4EoiaNm22Yiub9KxHZgwssRTlW99gYyZ8
	L6mVOnMIHnCfqKUIYyt99oS5WrXu7oo0kipbGai9a2DqAxDb627irg5yF+ZIzllJW0nJIINcBCJIB
	8MSgkbrA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Ricardo Pardini <ricardo@pardini.net>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
Date: Mon, 07 Dec 2026 17:24:21 +0100
Message-ID: <vaj6LVKdS1KOGcoThJeXKw@sntech.de>
In-Reply-To: <8IeTV-QQQyyjx-y6fVOHOA@sntech.de>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
 <8IeTV-QQQyyjx-y6fVOHOA@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_082429_590223_389B7ABB 
X-CRM114-Status: GOOD (  25.10  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gTW9udGFnLCA3LiBEZXplbWJlciAyMDI2LCAxNzowMToxMSBNaXR0ZWxldXJvcMOkaXNjaGUg
Tm9ybWFsemVpdCBzY2hyaWViIEhlaWtvIFN0w7xibmVyOgo+IEhpIFJpY2FyZG8sCj4gCj4gQW0g
TW9udGFnLCA3LiBEZXplbWJlciAyMDI2LCAxNjo0MjoxOSBNaXR0ZWxldXJvcMOkaXNjaGUgTm9y
bWFsemVpdCBzY2hyaWViIFJpY2FyZG8gUGFyZGluaToKPiA+IEhpIFNoYXduLCB0aGFua3MgZm9y
IHRoZSByZXZpZXcuCj4gPiAKPiA+IE9uIDA3LzEyLzIwMjYgMTA6NDEsIFNoYXduIExpbiB3cm90
ZToKPiA+ID4g5ZyoIDIwMjYvMTIvMDcg5pif5pyf5LiAIDE6MzgsIFJpY2FyZG8gUGFyZGluaSB2
aWEgQjQgUmVsYXkg5YaZ6YGTOgo+ID4gPj4gRnJvbTogUmljYXJkbyBQYXJkaW5pIDxyaWNhcmRv
QHBhcmRpbmkubmV0Pgo+ID4gPiAuLi4KPiA+ID4+ICsKPiA+ID4+ICsmc2RoY2kgewo+ID4gPj4g
KyAgICBidXMtd2lkdGggPSA8OD47Cj4gPiA+PiArICAgIG5vLXNkOwo+ID4gPj4gKyAgICBuby1z
ZGlvOwo+ID4gPj4gKyAgICBub24tcmVtb3ZhYmxlOwo+ID4gPj4gKyAgICBtbWMtaHMyMDAtMV84
djsKPiA+ID4gCj4gPiA+IFRoaXMgaXMgcmVkdW5kYW50LCBhcyB0aGUgc2RoY2kgZHJpdmVyIGFs
cmVhZHkgcmVhZHMgdGhlIHN1cHBvcnRlZCBidXMKPiA+ID4gc3BlZWRzIGZyb20gdGhlIGNhcGFi
aWxpdHkgcmVnaXN0ZXIsIGV4Y2VwdCBmb3IgSFM0MDAuCj4gPiAKPiA+IEluZGVlZDsgdGhpcyB3
YXMgbWVhbnQgYXMgYSAiSFM0MDAgZG9lc24ndCB3b3JrIiBtYXJrZXIgZnJvbSBhIHdoaWxlIGFn
by4gCj4gPiBJIGZvcmdvdCBhYm91dCBpdCB1bnRpbCB5b3VyIHJldmlldy4KPiA+IFRoZSB2ZW5k
b3Iga2VybmVsICg2LjEtcmtyNy4yKSB3b3JrcyB3aXRoIEhTNDAwLgo+ID4gCj4gPiBTbyBJIGlu
dmVzdGlnYXRlZCBhIGJpdDsgaW4gdGhlIHZlbmRvciBrZXJuZWwsIFlpZmVuZyBaaGFvIChpbiBl
ZDA4ZDAxZWM2YTk0KSAKPiA+IGNoYW5nZWQgdGhlIFJLMzU4OCBIUzQwMCBUWCBETEwgdGFwIGZy
b20gMHhBIHRvIDB4OS4gCj4gPiBUaGF0IHdhcyBvbmx5IGEgZmV3IG1vbnRocyBiZWZvcmUgdGhl
IG1haW5saW5lIHBvcnQsIHdoaWNoIGhhcyAweEEgdG8gdGhpcyBkYXkuCj4gPiAKPiA+IEkndmUg
anVzdCB0ZXN0ZWQsIGFuZCBvbiBCbGFkZSAzLCBIUzQwMCB3b3JrcyBmaW5lIHdpdGggMHg5IGlu
IG1haW5saW5lLgo+ID4gVW5mb3J0dW5hdGVseSwgdGhlIGRyaXZlciBpZ25vcmVzIHJvY2tjaGlw
LHR4Y2xrLXRhcG51bSBEVCBwcm9wZXJ0eSBmb3IgSFM0MDAuCj4gPiAKPiA+IERvIHlvdSB0aGlu
ayBJIHNob3VsZCBzdWJtaXQgYSBzZXBhcmF0ZSBtbWMgc2VyaWVzIGZvciB0aG9zZSAoMHg5IGJ5
IGRlZmF1bHQsCj4gPiBhbGxvdyBmb3IgRFQgb3ZlcnJpZGUpPyBJIHN1c3BlY3QgaXQgbWlnaHQg
aGVscCB3aXRoIG90aGVyIGJvYXJkcyB0b28sIGVnLAo+ID4gQXJtYmlhbiBoYXMgZG93bmdyYWRl
LXRvLUhTMjAwIHBhdGNoZXMgZm9yIFJvY2sgNUIgYW5kIElUWCwgYW5kIEkgdGhpbmsKPiA+IFNl
YmFzdGlhbi9Db2xsYWJvcmEgaGFzIHRoZSBzYW1lIChhZGRlZCBoaW0gdG8gQ2M6IGhlcmUpLgo+
IAo+IFRoZSBkaWZmaWN1bHQgcGFydCBpcywgdG8gbm90IGJsZWVkIGNvbnRyb2xsZXIgaW50ZXJu
YWxzIGludG8gdGhlIERULgo+IFNpbWlsYXIgdG8gdGhlIGdtYWMncyB0eF9kZWxheStyeF9kZWxh
eSB2YWx1ZXMsIHRoZSAidGFwIiB2YWx1ZSBzZWVtcyB0bwo+IGRlbm90ZSAiZGVsYXkgZWxlbWVu
dCBudW1iZXIicyBvZiBzb21lIHVuc3BlY2lmaWVkIHVuaXQuCj4gKGFuZCB0aGUgZ21hYyBkZWxh
eXMgZ2V0IGZsYWsgZm9yIHRoYXQgZXhhY3QgcmVhc29uKQo+IAo+IFNvIGZvciB0aGUgRFQgeW91
J2QgbmVlZCBhIHZhbHVlIHdpdGggc29tZSBzb3J0IG9mIHVuaXQgdGhhdCB5b3UgdGhlbgo+IGNv
dWxkIGNvbnZlcnQgaW50byB0aGF0IHJlZ2lzdGVyIHZhbHVlLiBKdXN0IGhhdmluZyAicmFuZG9t
IiBzZXR0aW5ncwo+IG9mICIweGEiIG9yICIweDkiIGluIHRoZSBEVCB3b24ndCBmbHkuCgpzaG91
bGQndmUgcmVhZCB0aGUgY29kZSBiZWZvcmUgc2VuZGluZyA7LSkgLgoKU28gMHhhIGlzIERMTF9U
WENMS19UQVBOVU1fOTBfREVHUkVFUywgc28gSSBndWVzcyB0aGUgdW5pdCBpcyByb3RhdGlvbgpk
ZWdyZWVzIC4uLiB0aG91Z2ggZmluZGluZyB0aGUgZGVncmVlIC0+IHJlZ2lzdGVyIHZhbHVlIG1p
Z2h0IGdldAppbnRlcmVzdGluZyAtIGkuZS4gd2hhdCBudW1iZXIgb2YgZGVncmVlcyBpcyBlYWNo
IHZhbHVlLXN0ZXAuCgoKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1yb2NrY2hpcAo=
