Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F733606A329
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 01:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=slLD/Fg0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MEVJ2WJ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pc1gwZREFLAE0+K6YnXQxb0jqZe1eWnwkHFiUL/jQi8=; b=slLD/Fg0JyFACGmKDwwmaJwWbi
	ehrTQqYeydOxsjP7E3vEVURGg2dvvPuqwPYYirIgZYwxBfecn4W5CErC9UkJpVBagt9PMWiI7VYpg
	SW+BqU13zaEbGRDOVFt5LaF2TBwZhRR9eep8eJe2HNM7fRLjjaSrtHGx2k7ZVOxHyK8kzdP5kcwHs
	B34WjYKZCLSJiyU7m2uY80jXd1dXvycqoUWvX8IjpLCK1sidGUB2LeQ8/sHQRfQOGpdJR5I5q01yG
	fh4kOg7q2h7Vus4OG3k6d/r2yG01iWk7quXp80SvdQ+VecChbrCDiPsnpTrzJzfiqIhtlmsvxBDIR
	Z9uJt35w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSjh-0000000Dc8f-0NsF;
	Thu, 10 Dec 2026 01:14:17 +0000
Received: from mail-m128145.netease.com ([103.209.128.145])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSjd-0000000Dc8J-29ag
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 01:14:15 +0000
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 705e24cbd;
	Thu, 10 Dec 2026 09:14:05 +0800 (GMT+08:00)
Message-ID: <9e980b9d-5f94-40d7-96bc-9d7751f958c9@rock-chips.com>
Date: Thu, 10 Dec 2026 09:14:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
 imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
To: Bjorn Helgaas <helgaas@kernel.org>
References: <20261209235701.GA1694774@bhelgaas>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261209235701.GA1694774@bhelgaas>
X-HM-Tid: 0aa25d83c09d03a4kunm7d08732d10db9f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQ04ZSlYYTU4aTRpOQk
	pKQ0JWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=MEVJ2WJ8MBGGoSDiI0df5+rUujV2Q85MkPIDtC+fhX6NT/Bw/aQQJDgNR9RLcr2EAYuZJsXax9Ox1dFcotbbvHITne+o2kVoPO7qDZL0BAMkJuBxo6cXq8K3f1h9gVATWtV7r4GEjaqSOOtmr/ObLO2Meco7y2A3Nsk5vra2xJc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=7myx53k8zXO+Cx0qdxje73d3MXG9iYDW33YY9wWuCrA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_171414_101562_3BB8704C 
X-CRM114-Status: GOOD (  16.49  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQmpvcm4sCgrlnKggMjAyNi8xMi8xMCDmmJ/mnJ/lm5sgNzo1NywgQmpvcm4gSGVsZ2FhcyDl
hpnpgZM6Cj4gT24gV2VkLCBOb3YgMTEsIDIwMjYgYXQgMTI6MTg6MjFQTSArMDgwMCwgU2hhd24g
TGluIHdyb3RlOgo+PiBkd19wY2llX3N1c3BlbmRfbm9pcnEoKSBpbnZva2VzIHRoZSBvcHRpb25h
bCBob3N0IC0+cG1lX3R1cm5fb2ZmKCkKPj4gY2FsbGJhY2sgYnV0IGlnbm9yZXMgaXRzIHJlc3Vs
dCwgc28gYSBwbGF0Zm9ybSB0aGF0IGZhaWxzIHRvIHNlbmQKPj4gUE1FX1R1cm5fT2ZmIHN0aWxs
IGhhcyB0aGUgbGluayBicm91Z2h0IGRvd24gYXMgaWYgdGhlIGhhbmRzaGFrZSBoYWQKPj4gY29t
cGxldGVkLgo+Pgo+PiBUdXJuIHRoZSBjYWxsYmFjayBpbnRvIGFuIGludCByZXR1cm5pbmcgZnVu
Y3Rpb24gYW5kIHByb3BhZ2F0ZSBpdHMKPj4gZXJyb3IgZnJvbSBkd19wY2llX3N1c3BlbmRfbm9p
cnEoKSwgbWF0Y2hpbmcgaG93IHRoZSBnZW5lcmljCj4+IGR3X3BjaWVfcG1lX3R1cm5fb2ZmKCkg
cGF0aCBpcyBhbHJlYWR5IGhhbmRsZWQuCj4gCj4gVGhpcyB0ZWxscyBtZSB3aGF0IHRoZSBDIGNv
ZGUgZG9lcyAocHJvcGFnYXRlcyBlcnJvcnMpLiAgV2hhdCBpcyBpdAo+IHRlbGxpbmcgbWUgaW4g
cHJhY3RpY2FsIHRlcm1zPyAgSG93IHdpbGwgYSB1c2VyIG5vdGljZSB0aGlzIGNoYW5nZT8KPiAK
PiBJZiB0aGUgUE1FX1R1cm5fT2ZmIGhhbmRzaGFrZSBmYWlscywgd2UgcHJldmlvdXNseSBpZ25v
cmVkIHRoZSBmYWlsdXJlCj4gYW5kIGJyb3VnaHQgZG93biB0aGUgbGluaz8gIEFuZCBzb21ldGhp
bmcgYmFkIGhhcHBlbmVkIGJlY2F1c2Ugb2YKPiB0aGF0Pwo+IAo+IEFuZCBub3cgd2UgZG9uJ3Qg
aWdub3JlIGl0LCBzbyB3aGVuIHRoZSBoYW5kc2hha2UgZmFpbHMgd2UgKmRvbid0Kgo+IGJyaW5n
IGRvd24gdGhlIGxpbms/ICBBbmQgd2hhdCBkb2VzIHRoYXQgbWVhbiB0byBhIHVzZXI/ICBTeXN0
ZW0gc3RpbGwKPiBzdXNwZW5kcyBidXQgdXNlcyBtb3JlIHBvd2VyIHdoaWxlIHN1c3BlbmRlZCBi
ZWNhdXNlIHRoZSBsaW5rIHJlbWFpbnMKPiB1cD8KPiAKCiJoYW5kc2hha2UgZmFpbHMiIGhlcmUg
ZG9lc24ndCBtZWFuICJ0aGUgZW5kcG9pbnQgZGlkbid0IGFjayIuClRoZSBjYWxsYmFjayBvbmx5
IHJlcG9ydHMgd2hldGhlciB0aGUgY29udHJvbGxlciBtYW5hZ2VkIHRvICpzZW5kKgpQTUVfVHVy
bl9PZmYgYXQgYWxsIChSb2NrY2hpcCBzdGVwIDE7IExheWVyc2NhcGUgUEZfTUNSX1BUT01SIG5l
dmVyCnNlbGYtY2xlYXJpbmcpLiAgQSBtaXNzaW5nIFBNRV9UT19BY2sgb3IgTDIzLXJlYWR5IGlz
IHNlcGFyYXRlIGFuZCBzdGlsbApub24tZmF0YWwsIGp1c3QgbG9nZ2VkLCBwZXIgUENJZSByNy4w
IDUuMy4zLjIuMS4KCk9sZCBiZWhhdmlvdXI6IHRoZSByZXN1bHQgd2FzIGlnbm9yZWQsIHNvIHdl
IHN0aWxsIGRpZApkd19wY2llX3N0b3BfbGluaygpIGFuZCBjb21wbGV0ZWQgdGhlIHN1c3BlbmQu
ICBUaGUgYmFkIHBhcnQgaXMgdGhhdCB3ZQp0aGVuIHBvd2VyIGRvd24gdGhlIFJDL2xpbmsgd2l0
aG91dCBldmVyIG5vdGlmeWluZyB0aGUgZW5kcG9pbnRzLiAgT24KdGhlc2UgcGxhdGZvcm1zIHRo
ZSBSQyBtYXkgbG9zZSBwb3dlciBkdXJpbmcgc3VzcGVuZCwgc28gZW5kcG9pbnRzIHRoYXQKbmV2
ZXIgZ290IFBNRV9UdXJuX09mZiBzZWUgYW4gYWJub3JtYWwgbGluay1kb3duIGFuZCBtYXkgbm90
IGNvbWUgYmFjawpjb3JyZWN0bHkgb24gcmVzdW1lLiAgVGhlIHVzZXIgZ290IGEgInN1Y2Nlc3Nm
dWwiIHN1c3BlbmQgYW5kIGEgYnJva2VuCmRldmljZSBhZnRlcndhcmRzLgoKTmV3IGJlaGF2aW91
cjogdGhlIGVycm9yIGlzIHJldHVybmVkIGJlZm9yZSBzdG9wX2xpbmsvZGVpbml0LCBzbyB0aGUK
Y29udHJvbGxlciBpcyBsZWZ0IHVudG91Y2hlZCAocGNpLT5zdXNwZW5kZWQgc3RheXMgZmFsc2Us
IGFuZCB0aGUgUE0KY29yZSBza2lwcyByZXN1bWVfbm9pcnEgc2luY2UgaXNfbm9pcnFfc3VzcGVu
ZGVkIHdhcyBuZXZlciBzZXQpLiAgU2luY2UKdGhpcyBpcyAuc3VzcGVuZF9ub2lycSwgdGhlIGVy
cm9yIGFib3J0cyB0aGUgd2hvbGUgc3lzdGVtIHN1c3BlbmQ6IHRoZQptYWNoaW5lIHN0YXlzIGF3
YWtlLiBJdCBkb2VzIG5vdCBzdXNwZW5kIHdpdGggdGhlIGxpbmsgdXAgYW5kIGJ1cm4KbW9yZSBw
b3dlci4gIFRoZSB1c2VyIGp1c3Qgc2VlcyBzdXNwZW5kIGZhaWwuCgpUaGlzIGFsc28gbWF0Y2hl
cyB0aGUgZ2VuZXJpYyBkd19wY2llX3BtZV90dXJuX29mZigpIHBhdGgsIHdoaWNoIGFscmVhZHkK
YWJvcnRzIG9uIGZhaWx1cmUgKC1FTk9TUEMvLUVOT01FTSkuICBIYXBweSBwYXRoIGlzIHVuY2hh
bmdlZCwgYW5kCmVuZHBvaW50IHRpbWVvdXRzIGtlZXAgdGhlIGxvZy1hbmQtY29udGludWUgYmVo
YXZpb3VyLgoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXJvY2tjaGlwCg==
