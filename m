Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A03606A33E
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 01:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sL/vljdn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=U2a6UE3e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ilaNtRj6ClKXkgAXOnLgLc0S644Wr+rll0yWU7xYYX0=; b=sL/vljdnPC34l9Y3+Aq+k7Cbeb
	10QceXdTvpXTYQqQojPnapTshLpEZJnY+wTn8aa3URVVxocCA+PjJZlNblP5F4HPqoDxm7ZJ8iNZ8
	3yVKx2tG0Tye0+Z+j1O2AE3T4fQOGIfbnGbSiLotCF5T//GuLy/mQpj9OR3qdYAZaUYGGq/ZtL1+W
	rblu42OQ2kjeqdJKKTGD8wQ4qJTX0evf1G6tjw9xQYSMZYmFID8IByV393alwEX+8pvAK8k1WwiFm
	N3WSkgfuFHeTp+BUTbLwTd195yGwCFxNAUrA02V4LT0fJHqC/DLKRxFLyBtS1Tl2R3TgIA4GPuUJr
	DkEHJLRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNQO-00000004Jmc-0cCG;
	Mon, 07 Dec 2026 01:21:52 +0000
Received: from mail-m1602365317.xmail.ntesmail.com ([160.236.53.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNQK-00000004Jl1-3UGS
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 01:21:50 +0000
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fe957f33;
	Mon, 7 Dec 2026 09:21:42 +0800 (GMT+08:00)
Message-ID: <77a2fa49-8404-4408-a0ca-c6f3548d39e9@rock-chips.com>
Date: Mon, 7 Dec 2026 09:21:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Damien Le Moal <dlemoal@kernel.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Koichiro Den <den@valinux.co.jp>, Heiko Stuebner <heiko@sntech.de>,
 linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 5/5] arm64: dts: rockchip: Set refclk-mode in the ROCK 5B
 PCIe overlays
To: Niklas Cassel <cassel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
 <20261206222606.2922399-12-cassel@kernel.org>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261206222606.2922399-12-cassel@kernel.org>
X-HM-Tid: 0aa24e17a50f03a4kunmacfbd1172fdf84
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGUxKHlZCTUsdTU4ZH0
	4aHklWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=U2a6UE3eb9oaZqy9Rqf1k1wkMz2TIxTD+QyLIxxcT8Cys55OWMG7SrZ4VRcfMk+ZiFjFFBE1m+Fm0YCgp+JiIjwYrUGssYMkXRhMsIT5w+pz9Hantundxi/HAvcXaBzwiciNlZbXWCX8srviSb7VMfjrDpNL0OgKgoN71Goh6qI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=qup2tJz237HlIlNgw7fExD9enLFtSYEWS+vnUs39Yic=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_172149_150987_5EA6FC0A 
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTmlrYWxzLAoK5ZyoIDIwMjYvMTIvMDcg5pif5pyf5LiAIDY6MjYsIE5pa2xhcyBDYXNzZWwg
5YaZ6YGTOgo+IEJvdGggb3ZlcmxheXMgY29uZmlndXJlIHRoZSBQQ0llM180TCBjb250cm9sbGVy
IGZvciBTUk5TLCBidXQgb25seSBmb3IKPiB0aGUgUEhZLCB1c2luZyB0aGUgdmVuZG9yIHNwZWNp
ZmljIHJvY2tjaGlwLHJ4LWNvbW1vbi1yZWZjbGstbW9kZQo+IHByb3BlcnR5LiBBbHNvIGRlc2Ny
aWJlIHRoZSBMaW5rIHdpdGggdGhlIGdlbmVyaWMgcmVmY2xrLW1vZGUgcHJvcGVydHksCj4gc28g
dGhhdCBlLmcuIHRoZSBTbG90IENsb2NrIENvbmZpZ3VyYXRpb24gYml0IGdldHMgY2xlYXJlZC4K
PiAKPiBLZWVwIHJvY2tjaGlwLHJ4LWNvbW1vbi1yZWZjbGstbW9kZSB1bnRpbCB0aGUgUEhZIGRy
aXZlciBjYW4gZGVyaXZlIHRoZQo+IHJlY2VpdmVyIG1vZGUgZnJvbSByZWZjbGstbW9kZS4KPiAK
PiBTaWduZWQtb2ZmLWJ5OiBOaWtsYXMgQ2Fzc2VsIDxjYXNzZWxAa2VybmVsLm9yZz4KPiAtLS0K
PiAgIGFyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LXJvY2stNWItcGNpZS1lcC5k
dHNvICAgfCAxICsKPiAgIGFyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LXJvY2st
NWItcGNpZS1zcm5zLmR0c28gfCA0ICsrKysKPiAgIDIgZmlsZXMgY2hhbmdlZCwgNSBpbnNlcnRp
b25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmsz
NTg4LXJvY2stNWItcGNpZS1lcC5kdHNvIGIvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9y
azM1ODgtcm9jay01Yi1wY2llLWVwLmR0c28KPiBpbmRleCBmMjI5Y2I0OWRhNjguLjhlM2RmOTk0
YTQwYyAxMDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1y
b2NrLTViLXBjaWUtZXAuZHRzbwo+ICsrKyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAv
cmszNTg4LXJvY2stNWItcGNpZS1lcC5kdHNvCj4gQEAgLTIwLDYgKzIwLDcgQEAgJnBjaWUzeDQg
ewo+ICAgfTsKPiAgIAo+ICAgJnBjaWUzeDRfZXAgewo+ICsJcmVmY2xrLW1vZGUgPSAic3JucyI7
Cj4gICAJdnBjaWUzdjMtc3VwcGx5ID0gPCZ2Y2MzdjNfcGNpZTMwPjsKPiAgIAlzdGF0dXMgPSAi
b2theSI7Cj4gICB9Owo+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlw
L3JrMzU4OC1yb2NrLTViLXBjaWUtc3Jucy5kdHNvIGIvYXJjaC9hcm02NC9ib290L2R0cy9yb2Nr
Y2hpcC9yazM1ODgtcm9jay01Yi1wY2llLXNybnMuZHRzbwo+IGluZGV4IDFhMGYxYWY2NWM0My4u
ZjJhODJhMzIzMzIyIDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAv
cmszNTg4LXJvY2stNWItcGNpZS1zcm5zLmR0c28KPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRz
L3JvY2tjaGlwL3JrMzU4OC1yb2NrLTViLXBjaWUtc3Jucy5kdHNvCj4gQEAgLTE0LDMgKzE0LDcg
QEAKPiAgICZwY2llMzBwaHkgewo+ICAgCXJvY2tjaGlwLHJ4LWNvbW1vbi1yZWZjbGstbW9kZSA9
IDwwIDAgMCAwPjsKPiAgIH07Cj4gKwo+ICsmcGNpZTN4NCB7Cj4gKwlyZWZjbGstbW9kZSA9ICJz
cm5zIjsKPiArfTsKCk5vdywgY29udHJvbGxlciBvciBwaHkgaGFzIGl0cyBvd24gcmVjbGsgbW9k
ZSBwcm9wZXJ0eSwgd2hpY2gKQlNQIG5lZWQgdG8gY2hlY2sgYm90aCB0byBtYWtlIGl0IHJpZ2h0
LgpDb3VsZG4ndCB3ZSB1c2UgcGh5X3NldF9tb2RlIG9yIHNvbWV0aGluZyBzaW1pbGFyIGZvciBj
b250cm9sbGVyCmRyaXZlciB0byBjb25maWd1cmUgdGhlIFBIWT8KCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
