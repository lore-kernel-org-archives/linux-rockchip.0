Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543EA606A321
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 06:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mpnIcUYj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ZBPunm0/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=owJiM6j5JnOnA9PAJxPOMkaij7KanugpsJlomf7wA7I=; b=mpnIcUYjFzpsMx+4YjTqdMgoo7
	KwspahIxNqzU+x4fYhzXFVhc8iR6+DL12/kBp6kBHCELFOsAJPKGU/7yJ/FGVcxWdqDhmQ9hTM1mn
	O1OcghPsytri0i7lc+Cg5Mx+qJIBsklExvtdvmBFErDxn+fE22m9OjAKq8FCihLFr5sEW5Xcn0RaG
	17D3/EBBVhKyHe9PN9E821mlfRS1oTckm2zI2wS2A177euSRN6rbk1QguktfSk0DUpXZXIiphwB39
	FvFFolN/uHjx97o3RFH62yATyM98vv9ZTxJAGTRzRIyvV+frj8AfUuvoOJGKxI9AmGP9z90lA947x
	f5VqpP2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe53U-0000000FrS1-0PR4;
	Thu, 17 Dec 2026 06:33:32 +0000
Received: from mail-m16023652106.xmail.ntesmail.com ([160.236.52.106])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe53O-0000000FrQQ-0RT0
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 06:33:30 +0000
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 714267c5b;
	Thu, 17 Dec 2026 14:32:37 +0800 (GMT+08:00)
Message-ID: <dde20ed0-4851-4a79-ac8b-3e845b1363e0@rock-chips.com>
Date: Thu, 17 Dec 2026 14:32:36 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, linux-pci@vger.kernel.org,
 linux-rockchip@lists.infradead.org, Niklas Cassel <cassel@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Ja Mozart <zhangtao.ma@rock-chips.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: [PATCH] PCI: dw-rockchip: Configure RC port BDF from root bus
 number
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
References: <20261217040639.1249723-1-shawn.lin@rock-chips.com>
 <b12e8475-026c-46ec-a26b-9f36d75ead07@oss.qualcomm.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <b12e8475-026c-46ec-a26b-9f36d75ead07@oss.qualcomm.com>
X-HM-Tid: 0aa282b3e64103a4kunma11d72cd88425
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGU9OTVZIGRhCT0lISE
	hMTR5WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=ZBPunm0/c/ignJl8yGEgstYlZEml620PWqYnKeM0Tyoo8UYU0JEvOhx9Ur3nVuOQXiMLNmGVQwWOYRk+wt1IbSxqo+/KxfT36AYoZXvJUqQaxaB7ANgpMvVn+/XEkFT7ZLQXxUxT/A4nC6OoG2wpW7wBEhmfCJwS8uvq08SjRtA=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=/NiYOqX/g87yJz5xZ+dL/R+574p640SHieyO2aVYpvQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_223326_568028_1985F9B4 
X-CRM114-Status: GOOD (  14.84  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYvMTIvMTcg5pif5pyf5ZubIDEyOjU3LCBLcmlzaG5hIENoYWl0YW55YSBDaHVuZHJ1
IOWGmemBkzoKPiAKPiAKPiBPbiAxMi8xNy8yMDI2IDk6MzYgQU0sIFNoYXduIExpbiB3cm90ZToK
Pj4gQWNjb3JkaW5nIHRvIHRoZSBTeW5vcHN5cyBEV0MgUENJZSBkYXRhYm9vaywgc2VjdGlvbiAz
LjEuMSAiQnVzIGFuZAo+PiBEZXZpY2UgTnVtYmVyIjoKPj4KPj4gICAgRm9yIERvd25zdHJlYW0g
UG9ydHMsIHlvdSBtdXN0IGNvbmZpZ3VyZSB0aGUgYnVzIGFuZCBkZXZpY2UgbnVtYmVyCj4+ICAg
IHVzaW5nIHRoZSBhcHBfYnVzX251bSBhbmQgYXBwX2Rldl9udW0gaW5wdXQgc2lnbmFscyB0byBz
ZXQgdGhlIGJ1cwo+PiAgICBhbmQgZGV2aWNlIG51bWJlciByZXNwZWN0aXZlbHksIGluIHRoZSBS
ZXF1ZXN0ZXIgSUQuICBUaGUKPj4gICAgUExfQVBQX0JVU19ERVZfTlVNX1NUQVRVUyByZWdpc3Rl
ciByZWZsZWN0cyB0aGUgdmFsdWUgb2YgdGhlIGJ1cyBhbmQKPj4gICAgZGV2aWNlIG51bWJlciBj
b25maWd1cmVkIGJ5IHlvdXIgYXBwbGljYXRpb24uCj4+Cj4+IFRoZSBSQyBwb3J0J3MgUmVxdWVz
dGVyIElEIGNvbWVzIGZyb20gUENJRV9DTElFTlRfUE9SVF9CREYgKGFwcF9idXNfZGV2Cj4+IGFu
ZCBhcHBfZGV2X251bSksIHdoaWNoIHJlc2V0cyB0byBidXMgMCBhbmQgZGV2aWNlIDAuICBJZiB0
aGUgcm9vdCBidXMKPj4gaXMgYXNzaWduZWQgYSBub24temVybyBidXMgbnVtYmVyLCB0aGUgcG9y
dCdzIFJlcXVlc3RlciBJRCBubyBsb25nZXIKPj4gbWF0Y2hlcyB0aGUgQkRGIG9mIHRoZSByb290
IGJ1cy4KPj4KPj4gUHJvZ3JhbSBQQ0lFX0NMSUVOVF9QT1JUX0JERiB3aXRoIHRoZSByb290IGJ1
cyBudW1iZXIgdGFrZW4gZnJvbSB0aGUKPj4gRFQgYnVzLXJhbmdlIHJlc291cmNlIGFuZCBkZXZp
Y2UgbnVtYmVyIDAgYmVmb3JlIHN0YXJ0aW5nIHRoZSBsaW5rLgo+PiBUaGUgcmVnaXN0ZXIncyB1
cHBlciAxNiBiaXRzIGFyZSBwZXItYml0IHdyaXRlIGVuYWJsZXMsIGhhbmRsZWQgYnkKPj4gRklF
TERfUFJFUF9XTTE2KCkuCj4+Cj4+IFNpZ25lZC1vZmYtYnk6IFNoYXduIExpbiA8c2hhd24ubGlu
QHJvY2stY2hpcHMuY29tPgo+PiAtLS0KPj4KPj4gICBkcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3
Yy9wY2llLWR3LXJvY2tjaGlwLmMgfCAyNiArKysrKysrKysrKysrKysrKysrCj4+ICAgMSBmaWxl
IGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKykKPj4KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGNp
L2NvbnRyb2xsZXIvZHdjL3BjaWUtZHctcm9ja2NoaXAuYyBiL2RyaXZlcnMvcGNpL2NvbnRyb2xs
ZXIvZHdjL3BjaWUtZHctcm9ja2NoaXAuYwo+PiBpbmRleCBhNTM2NGM1MWE1MjYuLjAzNTAxYTcw
NzUwYSAxMDA2NDQKPj4gLS0tIGEvZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1kdy1y
b2NrY2hpcC5jCj4+ICsrKyBiL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaWUtZHctcm9j
a2NoaXAuYwo+PiBAQCAtODEsNiArODEsMTEgQEAKPj4gICAjZGVmaW5lIFBDSUVfQ0xJRU5UX01T
R19HRU4JCTB4MzQKPj4gICAjZGVmaW5lICBQTUVfVFVSTl9PRkYJCQlGSUVMRF9QUkVQX1dNMTYo
QklUKDQpLCAxKQo+PiAgIAo+PiArLyogUG9ydCBSZXF1ZXN0ZXIgSUQgKEJERikgUmVnaXN0ZXIg
Ki8KPj4gKyNkZWZpbmUgUENJRV9DTElFTlRfUE9SVF9CREYJCTB4MDI4MAo+PiArI2RlZmluZSAg
UENJRV9DTElFTlRfQkRGX0JVU19NQVNLCUdFTk1BU0soMTUsIDgpCj4+ICsjZGVmaW5lICBQQ0lF
X0NMSUVOVF9CREZfREVWX01BU0sJR0VOTUFTSyg3LCAzKQo+PiArCj4+ICAgLyogUkFTREVTIFRC
QSBpbmZvcm1hdGlvbiAqLwo+PiAgICNkZWZpbmUgUENJRV9DTElFTlRfQ0RNX1JBU0RFU19UQkFf
SU5GT19DTU4JMHgxNTQKPj4gICAjZGVmaW5lICBQQ0lFX0NMSUVOVF9DRE1fUkFTREVTX1RCQV9M
MV8xCUJJVCg0KQo+PiBAQCAtMTQ5LDYgKzE1NCwxNyBAQCBzdGF0aWMgdm9pZCByb2NrY2hpcF9w
Y2llX3dyaXRlbF9hcGIoc3RydWN0IHJvY2tjaGlwX3BjaWUgKnJvY2tjaGlwLCB1MzIgdmFsLAo+
PiAgIAl3cml0ZWxfcmVsYXhlZCh2YWwsIHJvY2tjaGlwLT5hcGJfYmFzZSArIHJlZyk7Cj4+ICAg
fQo+PiAgIAo+PiArc3RhdGljIHZvaWQgcm9ja2NoaXBfcGNpZV9zZXRfcG9ydF9iZGYoc3RydWN0
IHJvY2tjaGlwX3BjaWUgKnJvY2tjaGlwLAo+PiArCQkJCSAgICAgICB1OCBidXMsIHU4IGRldikK
Pj4gK3sKPj4gKwl1MzIgdmFsOwo+PiArCj4+ICsJdmFsID0gRklFTERfUFJFUF9XTTE2KFBDSUVf
Q0xJRU5UX0JERl9CVVNfTUFTSywgYnVzKSB8Cj4+ICsJICAgICAgRklFTERfUFJFUF9XTTE2KFBD
SUVfQ0xJRU5UX0JERl9ERVZfTUFTSywgZGV2KTsKPiBBcyB5b3UgYXJlIGhhcmQgY29yZGluZyBk
ZXYgdG8gMHgwIGFsd2F5cyBubyBuZWVkIHRvIGhhdmUgRklFTERfUFJFUCBoZXJlLgo+IAoKSXQg
bWFrZXMgc2Vuc2UsIHdpbGwgcmVtb3ZlIGRldiBhcmd1bWVudCB0b2dldGhlci4KClRoYW5rcy4K
Cj4gLSBLcmlzaG5hIENoYWl0YW55YS4KPj4gKwo+PiArCXJvY2tjaGlwX3BjaWVfd3JpdGVsX2Fw
Yihyb2NrY2hpcCwgdmFsLCBQQ0lFX0NMSUVOVF9QT1JUX0JERik7Cj4+ICt9Cj4+ICsKPj4gICBz
dGF0aWMgdm9pZCByb2NrY2hpcF9wY2llX2ludHhfaGFuZGxlcihzdHJ1Y3QgaXJxX2Rlc2MgKmRl
c2MpCj4+ICAgewo+PiAgIAlzdHJ1Y3QgaXJxX2NoaXAgKmNoaXAgPSBpcnFfZGVzY19nZXRfY2hp
cChkZXNjKTsKPj4gQEAgLTQ0NSw5ICs0NjEsMTkgQEAgc3RhdGljIHZvaWQgcm9ja2NoaXBfcGNp
ZV9zdG9wX2xpbmsoc3RydWN0IGR3X3BjaWUgKnBjaSkKPj4gICBzdGF0aWMgaW50IHJvY2tjaGlw
X3BjaWVfaG9zdF9pbml0KHN0cnVjdCBkd19wY2llX3JwICpwcCkKPj4gICB7Cj4+ICAgCXN0cnVj
dCBkd19wY2llICpwY2kgPSB0b19kd19wY2llX2Zyb21fcHAocHApOwo+PiArCXN0cnVjdCByb2Nr
Y2hpcF9wY2llICpyb2NrY2hpcCA9IHRvX3JvY2tjaGlwX3BjaWUocGNpKTsKPj4gKwlzdHJ1Y3Qg
cmVzb3VyY2VfZW50cnkgKmJ1czsKPj4gKwl1OCBidXNfbnVtID0gMDsKPj4gICAKPj4gICAJcGNp
LT5kYmlfYmFzZTIgPSBwY2ktPmRiaV9iYXNlICsgUENJRV9UWVBFMF9IRFJfREJJMl9PRkZTRVQ7
Cj4+ICAgCj4+ICsJLyogQ29uZmlndXJlIHRoZSBSQyBwb3J0IFJlcXVlc3RlciBJRCBmcm9tIHRo
ZSByb290IGJ1cyBudW1iZXIgKi8KPj4gKwlidXMgPSByZXNvdXJjZV9saXN0X2ZpcnN0X3R5cGUo
JnBwLT5icmlkZ2UtPndpbmRvd3MsIElPUkVTT1VSQ0VfQlVTKTsKPj4gKwlpZiAoYnVzKQo+PiAr
CQlidXNfbnVtID0gKHU4KWJ1cy0+cmVzLT5zdGFydDsKPj4gKwo+PiArCXJvY2tjaGlwX3BjaWVf
c2V0X3BvcnRfYmRmKHJvY2tjaGlwLCBidXNfbnVtLCAwKTsKPj4gKwo+PiAgIAlyb2NrY2hpcF9w
Y2llX2NvbmZpZ3VyZV9sMXNzKHBjaSk7Cj4+ICAgCXJvY2tjaGlwX3BjaWVfZW5hYmxlX2wwcyhw
Y2kpOwo+PiAgIAlwcC0+YnJpZGdlLT5yZXNldF9yb290X3BvcnQgPSByb2NrY2hpcF9wY2llX3Jj
X3Jlc2V0X3Jvb3RfcG9ydDsKPiAKPiAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2No
aXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
