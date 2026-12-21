Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AF0606A685
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 10:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rSznF016;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=hg3OLYV6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RrDLq1z+6m2LI1MYHViNchNUEje4FtZN41/t86SFpKo=; b=rSznF016UKqtFcMLCZ2zmR5Pi1
	/isPZNLANUqCg9BBwFMAouf2S4AGtoLtGY2eCrHBj4nqmZ0VbGB15lWmlNq4jGr/Ohxxpw9zLMLGY
	sFbhIToC+c7VQai7k4sI/LgSTNeBfY+NvqEFZ5xgNqEOZjzzbwy/6LD+/FDWWhif9yX3vi36+TGZl
	4KFJdFAK+37uFMJly2E4rkvHnvhmj2VL4SHkuWfRbFxjSACWaR2mAYHEQpfCAcxUz07x6VCPhPs31
	0lyExtQBqYmGpg0Uxt+0wHiRx9uS4iBHTiiJ2Ll1+HyZhrYm+wGSFfUZdPj9ghlYorcIyCpWvQQSB
	hMxWmq1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaLi-00000007h4B-2etF;
	Mon, 21 Dec 2026 10:10:34 +0000
Received: from mail-m158204.netease.com ([47.251.158.204])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaLe-00000007h3b-2LKP;
	Mon, 21 Dec 2026 10:10:33 +0000
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71af0ee20;
	Mon, 21 Dec 2026 18:10:25 +0800 (GMT+08:00)
Message-ID: <96700626-dd38-44f4-851d-925f31896762@rock-chips.com>
Date: Mon, 21 Dec 2026 18:10:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Heiko Stuebner <heiko@sntech.de>,
 Vasily Khoruzhick <anarsoul@gmail.com>, linux-mmc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mmc: sdhci-of-dwcmshc: Fix the minimum clock on
 Rockchip
To: Li Ruijian <li.richking@gmail.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
 "yifeng.zhao" <yifeng.zhao@rock-chips.com>
References: <20261221064624.129757-1-li.richking@gmail.com>
 <20261221064624.129757-2-li.richking@gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261221064624.129757-2-li.richking@gmail.com>
X-HM-Tid: 0aa29814bd6603a4kunmcd95892e297030
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQxkfHlYYHxlDGEkZHk
	hOTxhWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=hg3OLYV6CLDc+sodWahvMzgGwlV2B4XL/AhW8AM+UuAthUqwP8OYJ3O1FqSxUKC+DnHBgMxU+bkCiiApvwEMwB/Yut/q1oQAOmXGUJlYQj/gfPKo9m8eL4z7CdDtmBzW5lAaqZgZwNnbBp8I+n2iH2uMJAPJ1ndl3rtTKR0IoS8=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=QAVxCVAcvl8yddYwnEutEAd8lmTGBCaKOTnyz+Ty+WA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_021031_726097_4E082C57 
X-CRM114-Status: GOOD (  24.80  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KyBZaWZlbmcKCuWcqCAyMDI2LzEyLzIxIOaYn+acn+S4gCAxNDo0NiwgTGkgUnVpamlhbiDlhpnp
gZM6Cj4gVGhlIFJvY2tjaGlwIGRyaXZlciByZXBvcnRzIHRoZSBtYXhpbXVtIHJhdGUgb2YgdGhl
IGV4dGVybmFsIGNvcmUKPiBjbG9jay4gV2l0aG91dCBhIGdldF9taW5fY2xvY2sgY2FsbGJhY2ss
IFNESENJIGRpdmlkZXMgdGhhdCByYXRlIGJ5Cj4gMjA0NiB0byBkZXJpdmUgdGhlIG1pbmltdW0u
IE9uIFJLMzU4OCB0aGUgbWF4aW11bSBjYW4gYmUgMS41IEdIeiwKPiBnaXZpbmcgYSBtaW5pbXVt
IG9mIDczMzEzNyBIei4KPiAKPiBUaGUgTU1DIGNvcmUgdGhlbiByYWlzZXMgdGhlIGluaXRpYWwg
cmVxdWVzdCB0byA3MzMxMzcgSHosIGJ5cGFzc2luZwo+IHRoZSBkcml2ZXIncyBzcGVjaWFsIGhh
bmRsaW5nIGZvciBpZGVudGlmaWNhdGlvbiBhdCB1cCB0byA0MDAga0h6Lgo+IE9uIGEgVEwzNTg4
LUVWTSB0aGlzIHNlbGVjdHMgdGhlIDI0IE1IeiBvc2NpbGxhdG9yIGRpdmlkZWQgYnkgMzMKPiBk
dXJpbmcgQ01EMCB0aHJvdWdoIENNRDMsIHdlbGwgYWJvdmUgdGhlIDQwMCBrSHogbGltaXQuCj4g
Cj4gUmVwb3J0IHRoZSAzNzUga0h6IGlkZW50aWZpY2F0aW9uIHJhdGUgYWxyZWFkeSB1c2VkIGJ5
IHRoZSBkcml2ZXIKPiBhcyB0aGUgbWluaW11bS4gVGhpcyBsZXRzIHRoZSBjb3JlIHJlcXVlc3Qg
NDAwIGtIeiBhbmQgdGhlIGRyaXZlcgo+IHNlbGVjdCB0aGUgMjQgTUh6IG9zY2lsbGF0b3IgZGl2
aWRlZCBieSA2NC4KPiAKCldvdywgc3VycHJpc2VkIHRvIHNlZSB0aGF0IHNpbmNlIHY2LjQgbW9z
dCBSb2NrY2hpcCBlTU1DcyBoYXZlIGJlZW4KZW51bWVyYXRlZCBhdCA3MzMgSHosIHdpdGggbm8g
YnVnIHJlcG9ydCBldmVyIGZpbGVkIGluIG91ciBpbnRlcm5hbAp0cmFja2luZyBzeXN0ZW0uLi4K
ClRoYW5rcyBmb3Igc3BvdHRpbmcgdGhpcyBhbmQgZm9yIHRoZSBmaXguIEknZCBsaWtlIHRvIHNl
ZSBpdCBtZXJnZWQKQVNBUCwgc28gRldJVzoKClJldmlld2VkLWJ5OiBTaGF3biBMaW4gPHNoYXdu
LmxpbkByb2NrLWNoaXBzLmNvbT4KCgo+IEZpeGVzOiA0OTUwMjQwODAwN2IgKCJtbWM6IHNkaGNp
LW9mLWR3Y21zaGM6IHByb3Blcmx5IGRldGVybWluZSBtYXggY2xvY2sgb24gUm9ja2NoaXAiKQo+
IFNpZ25lZC1vZmYtYnk6IExpIFJ1aWppYW4gPGxpLnJpY2hraW5nQGdtYWlsLmNvbT4KPiAtLS0K
PiBUZXN0ZWQgb24gYSBUTDM1ODgtRVZNIHdpdGggUkszNTg4IGFuZCBlTU1DIGFzIHRoZSByb290
IGRldmljZS4KPiBXaXRoIHRoZSBzYW1lIERUQiBhbmQgdGVtcG9yYXJ5IGxvZ2dpbmcgYXQgdGhl
IHBvaW50IG9mIGlzc3VpbmcKPiBDTUQwIHRocm91Z2ggQ01EMywgQ1JVX0NMS1NFTF9DT043NyBj
aGFuZ2VkIGZyb20gMHhhMDkwIHRvIDB4YmY5MC4KPiBUaGUgbXV4IHNlbGVjdGVkIHhpbjI0bSBp
biBib3RoIGNhc2VzLiBUaGUgZGl2aXNvciBjaGFuZ2VkIGZyb20KPiAzMyB0byA2NCwgYW5kIHRo
ZSBjbG9jayBmcmFtZXdvcmsgcmVwb3J0ZWQgNzI3MjczIEh6IGFuZCAzNzUwMDAgSHosCj4gcmVz
cGVjdGl2ZWx5LiBUaGUgY2FyZCBlbnVtZXJhdGVkIGluIEhTNDAwIGVuaGFuY2VkIHN0cm9iZSBt
b2RlCj4gd2l0aCBDUUUgZW5hYmxlZCBpbiBib3RoIGJvb3RzLiBObyBzY29wZSBtZWFzdXJlbWVu
dHMgd2VyZSB0YWtlbi4KPiAKPiBJIHVzZWQgT3BlbkFJIENvZGV4IHRvIGhlbHAgYW5hbHl6ZSB0
aGUgY2xvY2sgcGF0aCwgcHJlcGFyZSB0aGlzCj4gcGF0Y2ggYW5kIHJ1biB0aGUgdGVzdHMuCj4g
Cj4gICBkcml2ZXJzL21tYy9ob3N0L3NkaGNpLW9mLWR3Y21zaGMuYyB8IDEwICsrKysrKysrLS0K
PiAgIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4gCj4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbW1jL2hvc3Qvc2RoY2ktb2YtZHdjbXNoYy5jIGIvZHJpdmVy
cy9tbWMvaG9zdC9zZGhjaS1vZi1kd2Ntc2hjLmMKPiBpbmRleCAxZWMzMjU2ZTJkYjEuLjY2Y2U5
ZDA0OWVmMCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL21tYy9ob3N0L3NkaGNpLW9mLWR3Y21zaGMu
Ywo+ICsrKyBiL2RyaXZlcnMvbW1jL2hvc3Qvc2RoY2ktb2YtZHdjbXNoYy5jCj4gQEAgLTQzOSw2
ICs0MzksMTIgQEAgc3RhdGljIHVuc2lnbmVkIGludCByazM1eHhfZ2V0X21heF9jbG9jayhzdHJ1
Y3Qgc2RoY2lfaG9zdCAqaG9zdCkKPiAgIAlyZXR1cm4gY2xrX3JvdW5kX3JhdGUocGx0Zm1faG9z
dC0+Y2xrLCBVTE9OR19NQVgpOwo+ICAgfQo+ICAgCj4gK3N0YXRpYyB1bnNpZ25lZCBpbnQgcmsz
NXh4X2dldF9taW5fY2xvY2soc3RydWN0IHNkaGNpX2hvc3QgKmhvc3QpCj4gK3sKPiArCS8qIFRo
ZSBleHRlcm5hbCBjbG9jayBwcm92aWRlciBzdXBwbGllcyAzNzUga0h6IGZvciBpZGVudGlmaWNh
dGlvbi4gKi8KPiArCXJldHVybiAzNzUwMDA7Cj4gK30KPiArCj4gICBzdGF0aWMgdm9pZCBkd2Nt
c2hjX2NoZWNrX2F1dG9fY21kMjMoc3RydWN0IG1tY19ob3N0ICptbWMsCj4gICAJCQkJICAgICBz
dHJ1Y3QgbW1jX3JlcXVlc3QgKm1ycSkKPiAgIHsKPiBAQCAtNzkwLDkgKzc5Niw4IEBAIHN0YXRp
YyB2b2lkIGR3Y21zaGNfcmszNTY4X3NldF9jbG9jayhzdHJ1Y3Qgc2RoY2lfaG9zdCAqaG9zdCwg
dW5zaWduZWQgaW50IGNsb2NrCj4gICAJCXJldHVybjsKPiAgIAl9Cj4gICAKPiAtCS8qIFJvY2tj
aGlwIHBsYXRmb3JtIG9ubHkgc3VwcG9ydCAzNzVLSHogZm9yIGlkZW50aWZ5IG1vZGUgKi8KPiAg
IAlpZiAoY2xvY2sgPD0gNDAwMDAwKQo+IC0JCWNsb2NrID0gMzc1MDAwOwo+ICsJCWNsb2NrID0g
cmszNXh4X2dldF9taW5fY2xvY2soaG9zdCk7Cj4gICAKPiAgIAllcnIgPSBjbGtfc2V0X3JhdGUo
cGx0Zm1faG9zdC0+Y2xrLCBjbG9jayk7Cj4gICAJaWYgKGVycikKPiBAQCAtMjA2MCw2ICsyMDY1
LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBzZGhjaV9vcHMgc2RoY2lfZHdjbXNoY19yazM1eHhf
b3BzID0gewo+ICAgCS5zZXRfYnVzX3dpZHRoCQk9IHNkaGNpX3NldF9idXNfd2lkdGgsCj4gICAJ
LnNldF91aHNfc2lnbmFsaW5nCT0gZHdjbXNoY19zZXRfdWhzX3NpZ25hbGluZywKPiAgIAkuZ2V0
X21heF9jbG9jawkJPSByazM1eHhfZ2V0X21heF9jbG9jaywKPiArCS5nZXRfbWluX2Nsb2NrCQk9
IHJrMzV4eF9nZXRfbWluX2Nsb2NrLAo+ICAgCS5yZXNldAkJCT0gcmszNXh4X3NkaGNpX3Jlc2V0
LAo+ICAgCS5hZG1hX3dyaXRlX2Rlc2MJPSBkd2Ntc2hjX2FkbWFfd3JpdGVfZGVzYywKPiAgIAku
aXJxCQkJPSBkd2Ntc2hjX2NxZV9pcnFfaGFuZGxlciwKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGlu
dXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
