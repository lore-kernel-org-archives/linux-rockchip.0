Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD3A606A686
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 08:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c4cmrWBU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fHenqE8u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u+6QTKqZg5kTL8Q0s5AGmrY4nYedqgp/xtVcEQGZlzU=; b=c4cmrWBULimzMAnQeJBlVitccP
	ObCCyplTCOxqAdSmTkMt7Zx9pXa784qJJganzjvRc+QV86M2Iea3TbB4/Q3jBwFotXitDpf8jH2Yc
	Gz2hpGHv+UZJ4NYJex4m6h0Cwg9XsJgWpIcT7/59q89uGoxD7cFGU9zPCQWn+jSAfpEX2CW5Feqcs
	fp0yuwyn/LHlsUM+cmM/pZ+s0W1+HMvUqF+LuFhOPngRNIaDbtpiaQnL3Au8Nw8n3HaHxJIdY3mNC
	g05f2jrENt+NqPoVeIAEv5KTApLsSOH/11h+bkDouTL5cRONzRRCEAAdqSDioqn01K0vZoTrfHw7Q
	fsSzZEaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwwF-00000003ncb-1zCU;
	Mon, 30 Nov 2026 08:40:43 +0000
Received: from mail-m16023652119.xmail.ntesmail.com ([160.236.52.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwwA-00000003nZk-2y13;
	Mon, 30 Nov 2026 08:40:41 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567d522fd;
	Mon, 30 Nov 2026 16:40:29 +0800 (GMT+08:00)
Message-ID: <5b757016-3926-4123-a02b-d7348448b535@rock-chips.com>
Date: Mon, 30 Nov 2026 16:40:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, =?UTF-8?Q?Enrique_Hern=C3=A1ndez_Bello?=
 <ehbello@gmail.com>, lpieralisi@kernel.org, kwilczynski@kernel.org,
 bhelgaas@google.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, heiko@sntech.de, dlemoal@kernel.org,
 devicetree@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] PCI: rockchip-host: Make the PERST# inactive delay
 configurable
To: Manivannan Sadhasivam <mani@kernel.org>, Igor Velkov <iav@iav.lv>
References: <20261104215848.2087944-1-ehbello@gmail.com>
 <20261104215848.2087944-3-ehbello@gmail.com>
 <179596114526.2288.5995800864070065544.b4-reply@b4>
 <20261129-rockchip-pcie-ltssm-order-1@iav.lv> <aw0rinzOKMPaQlPU@debian>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <aw0rinzOKMPaQlPU@debian>
X-HM-Tid: 0aa22b9cda8303a4kunma8d2a1caede644
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ0JJVktJTRkeTExKHksZTlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=fHenqE8u+/69Nw9D1tVbSFL7QNQ4NoKL4gdM+RI/hp80VqX0ZI7sXt1ZLZp14yIAFnCUGNrzf8qg4AhIHg1jKXymvPoCjY5+z8e8+JrxfpyxTInAoRchMjEFlPul29O1seBkzRM0gKUDNPyCtIHAhhk4oGQ4rwiTWZ+Yf1bW+zs=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=RFgcZYh9+xSxFVbvcjNtpbZMe4mhIjp4IFjC6haEipg=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004039_453413_ACA7DE0A 
X-CRM114-Status: GOOD (  17.72  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYvMTEvMzAg5pif5pyf5LiAIDE1OjU3LCBNYW5pdmFubmFuIFNhZGhhc2l2YW0g5YaZ
6YGTOgo+IE9uIFN1biwgTm92IDI5LCAyMDI2IGF0IDA4OjIwOjM2UE0gKzAyMDAsIElnb3IgVmVs
a292IHdyb3RlOgo+PiBPbiAyMDI2LTExLTI5IDE5OjM1ICswNTMwLCBNYW5pdmFubmFuIFNhZGhh
c2l2YW0gd3JvdGU6Cj4+PiBCYXNpY2FsbHksIEkganVzdCBtb3ZlZCB0aGUgTFRTU00gc3RhcnQg
YWZ0ZXIgUEVSU1QjIGRlYXNzZXJ0IGFuZCBpbmNyZWFzZWQgdGhlCj4+PiBzdGF0dXMgY2hlY2sg
dG8gMXMgYXMgcGVyIHRoZSBzcGVjLgo+Pgo+PiBUaGUgZGlmZiBkb2VzIG5vdCBtb3ZlIHRoZSBz
dGFydCBvZiB0cmFpbmluZzogcm9ja2NoaXBfcGNpZV9pbml0X3BvcnQoKQo+PiBhbHJlYWR5IHNl
dHMgUENJRV9DTElFTlRfTElOS19UUkFJTl9FTkFCTEUgZm9yIHRoZSBSQywgaW4gdGhlCj4+IFBD
SUVfQ0xJRU5UX0NPTkZJRyB3cml0ZSBiZWZvcmUgdGhlIGNvcmUgcmVzZXRzIGFyZSByZWxlYXNl
ZC4gVGhlIG1vdmVkCj4+IHdyaXRlIG9ubHkgc2V0cyB0aGUgYml0IGFnYWluLCBzbyB0aGUgMSBz
IHRpbWVvdXQgaXMgdGhlIG9ubHkgY2hhbmdlLgo+IAo+IEFoLCBJIGRpZG4ndCBsb29rIGludG8g
dGhlIGltcGxlbWVudGF0aW9uIG9mIHJvY2tjaGlwX3BjaWVfaW5pdF9wb3J0KCkuIEJ1dCBpdAo+
IGZlZWxzIHN1cGVyIHdlaXJkIHRvIHN0YXJ0IHRoZSBMVFNTTSBpbiB0d28gc3VjY2Vzc2l2ZSBw
bGFjZXMgd2l0aG91dCBhIGNvbW1lbnQKPiBpbiB0aGUgY29kZS4KPiAKCkxvb2tpbmcgYmFjayB0
aHJvdWdoIHRoZSBnaXQgaGlzdG9yeSwgdGhpcyBhcHBlYXJzIHRvIGJlIGEgbGVmdG92ZXIgZnJv
bQp0aGUgcmV3b3JrIHRoYXQgYWRkZWQgRVAgc3VwcG9ydC4gSW4gcHJhY3RpY2UsIHJvY2tjaGlw
X3BjaWVfaW5pdF9wb3J0KCkKc2hvdWxkIG5vdCBlbmFibGUgTFRTU00sIHRoYXQgY2FsbCBjYW4g
c2ltcGx5IGJlIHJlbW92ZWQuIFRoZSBMVFNTTQplbmFibGUgaW4gcm9ja2NoaXBfcGNpZV9ob3N0
X2luaXRfcG9ydCgpIGNvdWxkIHRoZW4gYmUgbW92ZWQgdG8gYWZ0ZXIKI1BFUlNUIGlzIGRlYXNz
ZXJ0ZWQuCgo+PiBUbyBzdGFydCB0cmFpbmluZyBhZnRlciBQRVJTVCMsIGluaXRfcG9ydCgpIHdv
dWxkIGhhdmUgdG8gY2xlYXIgdGhlIGJpdAo+PiBmb3IgdGhlIFJDIChQQ0lFX0NMSUVOVF9MSU5L
X1RSQUlOX0RJU0FCTEUpLgo+Pgo+PiBFbnJpcXVlLCBhIHRlc3Qgb24gdGhlIFJPQ0sgUGkgNEMg
dGhhdCBuZWVkcyBubyByZWdpc3RlciBjaGFuZ2U6Cj4+IG1vdmUgbXNsZWVwKFBDSUVfVF9QVlBF
UkxfTVMpIHRvIGJlZm9yZSByb2NrY2hpcF9wY2llX2luaXRfcG9ydCgpLgo+PiBUaGUgcHVsc2Ug
c3RheXMgfjEwMCBtcywgYnV0IHRyYWluaW5nIHN0YXJ0cyBvbmx5IGp1c3QgYmVmb3JlIFBFUlNU
Iwo+PiBpcyByZWxlYXNlZC4KPj4KPiAKPiBUaGF0IHJlZHVjZXMgdGhlIGRlbGF5IHdpbmRvdywg
d2hpY2ggY2FuIGhlbHAuIEJ1dCBpZGVhbGx5LCBMVFNTTSBzaG91bGQgYmUKPiBzdGFydGVkIGFm
dGVyIFBFUlNUIyBkZWFzc2VydC4gQnV0IGRvaW5nIHNvIHdvdWxkIHJlcXVpcmUgc29tZSBjb2Rl
IHJlb3JnIGFuZAo+IG5lZWQgdG8gZW5zdXJlIHRoYXQgdGhlIHNlcXVlbmNlIG1lbnRpb25lZCBp
biB0aGUgaGFyZHdhcmUgbWFudWFsIGlzIG5vdAo+IGRpc3R1cmJlZC4KPiAKPiBQZXJoYXBzLCBS
b2NrY2hpcCBmb2xrcyBzaG91bGQgbWFrZSBzdWNoIGEgY2hhbmdlPwo+IAo+IFNoYXduLCBjb21t
ZW50cz8KPiAKPiAtIE1hbmkKPiAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
