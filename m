Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AB9606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 09:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gdPlcLHI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CSEEapbp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FzQHinyB4gYhd6KrF5HfGXbOYZKs9zzYE/XrBx2z28Y=; b=gdPlcLHIv5kNTWIRxWhDTgBxKf
	yrMTkrfG6K/aVxRnMYjOdr12QHbix04eCusuQA/TGm2CydPUAOVdh9SEMlD7Qf9azxHlQf7rK3FiG
	xZSo7JgpwBO8vv1DvFmeNXMBuijrcHfTTr2ePFLo73nxSvMIO5O1WOMxX0gwdc88dI40QLwnOrXDN
	l1fdaaJ4a4XNcYGOc4fuihcjkGyOvn4FByX+CMEub3Kr0uXKVSJ76ukTM+H46SE+Si1CeurZGO0oC
	49d3ONfIIj6kRgE9mbTU7H6xskhh5vUq4hED6eyK26Qwygjv6vBlHkQbezs8vqn5znGfhQlMJtl3d
	qXVVzZkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhO1U-0000000HGCV-49Vq;
	Sat, 26 Dec 2026 09:25:08 +0000
Received: from mail-m10193.netease.com ([154.81.10.193])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhO1Q-0000000HGB7-21Ig;
	Sat, 26 Dec 2026 09:25:07 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7250306e3;
	Sat, 26 Dec 2026 17:24:51 +0800 (GMT+08:00)
Message-ID: <550b3022-894d-443d-8fc3-1f6dbf15e5bf@rock-chips.com>
Date: Sat, 26 Dec 2026 17:24:49 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Rob Herring <robh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: dw-rockchip: Don't fail suspend if L23 ready times
 out
To: niu xiaolong <n482525715@163.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>
References: <20261226050249.3565-1-n482525715@163.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261226050249.3565-1-n482525715@163.com>
X-HM-Tid: 0aa2b1aad19103a4kunmc3b5392221ca0d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGkkYVhhDGBlMS0JKS0xMQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=CSEEapbps+oK95kdt0bXh2MymOVLqDDdsj3Xppax3q003VxEcO6Kt9WESCMAMMSd57zukx8Jt3YEvRfRFwjiP10v4j2Sk/efkaLfuA20bl0fqLAr6niEbFfHtELVsvhdqdPdkhLqNVZ29Zsm4ci8NMahapzLwnpzmjpu/pBBqrE=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=Rk3bT89XWa/KEK0MY7w/YW8HLCnvyv+A9A5nE3vyuQo=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_012505_239639_EA6B724B 
X-CRM114-Status: GOOD (  22.60  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYvMTIvMjYg5pif5pyf5YWtIDEzOjAyLCBuaXUgeGlhb2xvbmcg5YaZ6YGTOgo+IENv
bW1pdCA2NTllYzZhYWZiMTggKCJQQ0k6IGR3YzogRmFpbCBzeXN0ZW0gc3VzcGVuZCBpZiBkcml2
ZXIgUE1FX1R1cm5fT2ZmCj4gZmFpbHMiKSBtYWRlIC5wbWVfdHVybl9vZmYoKSByZXR1cm4gYW4g
ZXJyb3IgdGhhdCBhYm9ydHMgc3lzdGVtIHN1c3BlbmQuCj4gSXRzIGNvbW1pdCBsb2cgc2F5cyB0
aGF0IFJvY2tjaGlwIG9ubHkgcmV0dXJucyBhbiBlcnJvciB3aGVuIFBNRV9UdXJuX09mZgo+IGNv
dWxkIG5vdCBiZSBzZW50LCBhbmQgdGhhdCB0aGUgUE1FX1RPX0FjayBhbmQgTDIzIHJlYWR5IHRp
bWVvdXRzIHJlbWFpbgo+IG5vbi1mYXRhbC4KPiAKPiBUaGUgY29kZSBkb2Vzbid0IGRvIHRoYXQu
IHJvY2tjaGlwX3BjaWVfcG1lX3R1cm5fb2ZmKCkgZW5kcyB3aXRoICJyZXR1cm4KPiByZXQiLCB3
aGVyZSByZXQgaXMgdGhlIHJlc3VsdCBvZiBwb2xsaW5nIGZvciBMMjMgcmVhZHkuIElmIGFuIGVu
ZHBvaW50IGRvZXMKPiBub3QgZ2V0IHRoZXJlIGluIHRpbWUsIC1FVElNRURPVVQgaXMgcmV0dXJu
ZWQgYW5kIHRoZSB3aG9sZSBzeXN0ZW0gc3VzcGVuZAo+IGlzIGFib3J0ZWQuCj4gCj4gUmV0dXJu
IDAgb25jZSBQTUVfVHVybl9PZmYgaGFzIGJlZW4gc2VudCwgYXMgZG9jdW1lbnRlZC4gVGhpcyBh
bHNvIG1hdGNoZXMKPiBkd19wY2llX3N1c3BlbmRfbm9pcnEoKSwgd2hpY2ggb25seSB3YXJucyBp
ZiB0aGUgbGluayBkb2Vzbid0IGVudGVyIEwyLgo+IAoKTEdUTSwKClJldmlld2VkLWJ5OiBTaGF3
biBMaW4gPHNoYXduLmxpbkByb2NrLWNoaXBzLmNvbT4KCj4gRml4ZXM6IDY1OWVjNmFhZmIxOCAo
IlBDSTogZHdjOiBGYWlsIHN5c3RlbSBzdXNwZW5kIGlmIGRyaXZlciBQTUVfVHVybl9PZmYgZmFp
bHMiKQo+IFNpZ25lZC1vZmYtYnk6IG5pdSB4aWFvbG9uZyA8bjQ4MjUyNTcxNUAxNjMuY29tPgo+
IC0tLQo+IFRlc3RlZCBvbiBhbiBSSzM1NjggYm9hcmQgd2l0aCBhbiBOVk1lIFNTRCAoR2VuMyB4
MiksIHVzaW5nIHBtX3Rlc3Q9cGxhdGZvcm0KPiBhbmQgYSB0ZXN0LW9ubHkgaGFjayB0aGF0IGZv
cmNlcyB0aGUgTDIzIHJlYWR5IHBvbGwgcmVzdWx0IHRvIC1FVElNRURPVVQ6Cj4gd2l0aG91dCB0
aGlzIHBhdGNoIHN1c3BlbmQgaXMgYWJvcnRlZCB3aXRoIC0xMTAsIHdpdGggaXQgc3VzcGVuZCBh
bmQgcmVzdW1lCj4gY29tcGxldGUgYW5kIHRoZSBTU0QgaXMgc3RpbGwgcmVhZGFibGUuIFRoZSB0
aW1lb3V0IHdhcyBpbmplY3RlZDsgaXQgd2FzIG5vdAo+IHNlZW4gbmF0dXJhbGx5IG9uIHRoaXMg
Ym9hcmQuCj4gCj4gQW4gQUkgY29kaW5nIGFzc2lzdGFudCB3YXMgdXNlZCB0byBmaW5kIHRoaXMg
YnVnLCB3cml0ZSB0aGUgZml4IGFuZCBjb21taXQKPiBtZXNzYWdlLCBhbmQgcnVuIHRoZSB0ZXN0
cy4KPiAKPiAgIGRyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaWUtZHctcm9ja2NoaXAuYyB8
IDIgKy0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+
IAo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLWR3LXJvY2tj
aGlwLmMgYi9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLWR3LXJvY2tjaGlwLmMKPiBp
bmRleCBmYmNkODk4NjQuLjI0NmU5YWU4MSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BjaS9jb250
cm9sbGVyL2R3Yy9wY2llLWR3LXJvY2tjaGlwLmMKPiArKysgYi9kcml2ZXJzL3BjaS9jb250cm9s
bGVyL2R3Yy9wY2llLWR3LXJvY2tjaGlwLmMKPiBAQCAtNTAwLDcgKzUwMCw3IEBAIHN0YXRpYyBp
bnQgcm9ja2NoaXBfcGNpZV9wbWVfdHVybl9vZmYoc3RydWN0IGR3X3BjaWVfcnAgKnBwKQo+ICAg
CWlmIChyZXQpCj4gICAJCWRldl9lcnIoZGV2LCAiRmFpbGVkIHRvIGdldCByZWFkeSB0byBlbnRl
ciBMMjMgbWVzc2FnZVxuIik7Cj4gICAKPiAtCXJldHVybiByZXQ7Cj4gKwlyZXR1cm4gMDsKPiAg
IH0KPiAgIAo+ICAgc3RhdGljIGNvbnN0IHN0cnVjdCBkd19wY2llX2hvc3Rfb3BzIHJvY2tjaGlw
X3BjaWVfaG9zdF9vcHMgPSB7Cj4gCj4gYmFzZS1jb21taXQ6IGE3OTU0M2MxMGIyMDIyYmJlNmJj
NTU3YTRjMmY5NDVmM2I5NTllOWUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
