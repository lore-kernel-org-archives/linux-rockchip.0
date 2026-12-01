Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244A9606A325
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 13:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HNxNpuCz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EuLMneDy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IJxCA9FfKrF8kvjnctp8H9peMFvCpQf4G3oeaXweaPQ=; b=HNxNpuCzt7LTu4sGnfERIklNre
	LGihTm6yCdLNbGLTOlMKejWGbdq4fHx99HaFR+31yKYUFfpFPeWKmJbl3YdLp6UPLeQraucAipr/f
	FTPi6+EmaDfPwj/ycviC8Ss7UXW1jeVxAlHce9PfqXIoyVbbTAFfaiF1mwe2wLbNFkUFZpk571GZT
	7chgiwqpGs8aoPausfmggkzqH1Sabl2PqRKdMf+O/5gkATFhY+fFzJ70Ghme4C1jfUii2mdDoQ69f
	3J1E7avtOFCNpFs8ZNUPnW+kdCm6RRNfN5M/fCdA920qvFLlJUlboxJ4+Gc/Iij8Imu7BkIn8g1Qr
	AeOX10nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNbn-000000089LO-1eKG;
	Tue, 01 Dec 2026 13:09:23 +0000
Received: from mail-m158234.netease.com ([47.251.158.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNYT-000000081U0-29Od;
	Tue, 01 Dec 2026 13:06:00 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56afb6577;
	Tue, 1 Dec 2026 21:05:52 +0800 (GMT+08:00)
Message-ID: <04986d10-87f2-40ba-aeb4-486c1d39ac72@rock-chips.com>
Date: Tue, 1 Dec 2026 21:05:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, robh@kernel.org, maz@kernel.org,
 pgwipeout@gmail.com, linux-pci@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] PCI: rockchip-dw: Fix potential stale INTx handler on
 probe failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com, heiko@sntech.de
References: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
X-HM-Tid: 0aa231b62d1c03a4kunmaea2941f1babc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSBlCVkgZGU8dS04eGkMZQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=EuLMneDyanNwyra5XguVPKP3L8Axh/UHrWKbIC1K+6dQ7gxYt3N2BYpe0HMWzNamDD3QMIB+fD0mZg3BfWVqLxHHy/7iYG76IP7UhdoYSopufduGRsLV7FAaNqQ2Z2t6yaJLWMRFHYRtS6/K7fnW2C/f0z3vDBdtZolpSR6+tUI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=rUQ0Zd4YxTdINqOszZyXtqoXxmbc/rdcdrCF901HeI0=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_050558_569121_2DB01E87 
X-CRM114-Status: GOOD (  13.66  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYvMTIvMDEg5pif5pyf5LqMIDIwOjI5LCBHdWFuZ3NodW8gTGkg5YaZ6YGTOgo+IElm
IGhvc3QgaW5pdGlhbGl6YXRpb24gZmFpbHMsIHByb2JlIGNsZWFudXAgcmVsZWFzZXMgdGhlIFJv
Y2tjaGlwCj4gY29udHJvbGxlciBidXQgbGVhdmVzIHRoZSBjaGFpbmVkIElOVHggaGFuZGxlciBh
bmQgaXRzIGRvbWFpbgo+IHJlZ2lzdGVyZWQuIEJvdGggcmV0YWluIHBvaW50ZXJzIHRvIHRoZSBm
cmVlZCBjb250cm9sbGVyLgo+IAo+IENsZWFyIHRoZSBjaGFpbmVkIGhhbmRsZXIgYW5kIHJlbW92
ZSB0aGUgdW51c2VkIGRvbWFpbiBiZWZvcmUgcmV0dXJuaW5nCj4gdGhlIGhvc3QgaW5pdGlhbGl6
YXRpb24gZXJyb3IuCj4gCgpSZXZpZXdlZC1ieTogU2hhd24gTGluIDxzaGF3bi5saW5Acm9jay1j
aGlwcy5jb20+Cgo+IFRoaXMgaXNzdWUgd2FzIGZvdW5kIGJ5IG91ciBzdGF0aWMgYW5hbHlzaXMg
dG9vbCB1bmRlciBkZXZlbG9wbWVudC4KPiAKPiBGaXhlczogZThhYWUxNTRkZjYxICgiUENJOiBy
b2NrY2hpcC1kd2M6IEFkZCBsZWdhY3kgaW50ZXJydXB0IHN1cHBvcnQiKQo+IFNpZ25lZC1vZmYt
Ynk6IEd1YW5nc2h1byBMaSA8bGlndWFuZ3NodW9AbWFpbC5zZHUuZWR1LmNuPgo+IC0tLQo+ICAg
ZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1kdy1yb2NrY2hpcC5jIHwgMiArKwo+ICAg
MSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLWR3LXJvY2tjaGlwLmMgYi9kcml2ZXJzL3BjaS9jb250
cm9sbGVyL2R3Yy9wY2llLWR3LXJvY2tjaGlwLmMKPiBpbmRleCBhYjJlMjY2OTk0MDkuLjEzOGY2
OWQwYTE4YyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLWR3
LXJvY2tjaGlwLmMKPiArKysgYi9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLWR3LXJv
Y2tjaGlwLmMKPiBAQCAtNzM2LDYgKzczNiw4IEBAIHN0YXRpYyBpbnQgcm9ja2NoaXBfcGNpZV9j
b25maWd1cmVfcmMoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldiwKPiAgIAlyZXQgPSBkd19w
Y2llX2hvc3RfaW5pdChwcCk7Cj4gICAJaWYgKHJldCkgewo+ICAgCQlkZXZfZXJyKGRldiwgImZh
aWxlZCB0byBpbml0aWFsaXplIGhvc3RcbiIpOwo+ICsJCWlycV9zZXRfY2hhaW5lZF9oYW5kbGVy
X2FuZF9kYXRhKGlycSwgTlVMTCwgTlVMTCk7Cj4gKwkJaXJxX2RvbWFpbl9yZW1vdmUocm9ja2No
aXAtPmlycV9kb21haW4pOwo+ICAgCQlyZXR1cm4gcmV0Owo+ICAgCX0KPiAgIAo+IAo+IGJhc2Ut
Y29tbWl0OiBmZTZmZjhkNWQ2NzVjMDE3OTNiOWYwNTFkMTYwNTVkZDRhYTc1MjQ0Cj4gCj4gCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9j
a2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
