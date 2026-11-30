Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004D2606A31C
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 00:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q1iA2xj9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LZ/mHU2S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UBXccSeTXAyIGY4xDpAEsOx/oJvlpexbE3mP8BJWUok=; b=Q1iA2xj99r6CYSpmJHua1WP9A4
	JMu6sySuiUpk6Ichso9J4CNKgOY7cIwzv2VpXZKOP2gnsIkOrZMGdvcPI+qrQuZW6iEH/+RHZyv99
	gGaKMwCp3RzWdNxF89Veq1K4qbphs0f58brkINh+Q8t4DDpu/l9ZT5Yt4tSJIScv2D3nHSu/OvI1W
	qmjYdnu9s4qcZN1OPMIpPVE68Dmm4Z36reNKgcwY+tXvilH88O0wyVL4RdtH96vJRjcZv/we2DZPE
	yGnHEkTlYysSrZFfso1fwQ5osSEwPZE96u2FC3kJsUw3IIxzjZCwsqDyxhsBg1wa2oUqBuSsNphQm
	e1xzHV+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXpUO-00000002ghT-2g3l;
	Mon, 30 Nov 2026 00:43:28 +0000
Received: from out-69.mta0.migadu.com ([2001:41d0:1004:224b::45] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXpUK-00000002gh9-0ewc
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 00:43:27 +0000
X-Envelope-To: linux-rockchip@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=hOVuh+qkizzRy+rRaI/b90rElEWu6+c5TvsCoUaxxWM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795999399; v=1; x=1796604199;
 b=LZ/mHU2SEztvS6gd3+cnzTpZpELG4eL4SjvdNHWxRo1HfshEU5veJlcGODoFcFAq1IEe4xT+
 UeTK52RC2j+2YiR/H66lv55A6zHFvmdTT/raF7N1Tp81NozZnPXFjAZwK6WusyCYGip0JozE4LR
 fEvl6obOCkmaLqaLzXzlLsH0=
X-Envelope-To: linux-rockchip@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 0e8d0ca8adc11d5e;
	Mon, 30 Nov 2026 00:43:19 +0000
X-Mizu-Trace-ID: 0e8d0ca8adc11d5e
X-Migadu-Flow: FLOW_OUT
Message-ID: <bf549398-4d4b-4944-8cb5-8f62c9939c85@linux.dev>
Date: Mon, 30 Nov 2026 08:43:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@linux.dev, Shawn Lin <shawn.lin@rock-chips.com>,
 Ulf Hansson <ulfh@kernel.org>, Jaehoon Chung <jh80.chung@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>, linux-mmc@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH 1/4] mmc: dw_mmc: add central watchdog and convert CTO
 onto it
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
References: <1787817486-137277-1-git-send-email-shawn.lin@rock-chips.com>
 <1787817486-137277-2-git-send-email-shawn.lin@rock-chips.com>
 <awRdY6Xw5scc5V7-@venus> <5b7318ff-b41e-45f6-8127-d42eab0dcb67@linux.dev>
 <80B31457-E1F0-4FED-B0A6-AF331889D274@gmail.com>
From: Shawn Lin <shawn.lin@linux.dev>
In-Reply-To: <80B31457-E1F0-4FED-B0A6-AF331889D274@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_164326_005565_0D42FADD 
X-CRM114-Status: GOOD (  17.80  )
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

SGkgRnJhbmNlc2NvLAoK5ZyoIDIwMjYvMTEvMjkg5pif5pyf5pelIDE3OjQxLCBGcmFuY2VzY28g
U2F2ZXJpbyBQYXZvbmUg5YaZ6YGTOgo+IEhpIFNoYXduLAo+IAo+IFNhbWUgd2FybmluZyBoZXJl
IG9uIGEgUk9DSyA1QisgKFJLMzU4OCwgZmUyYzAwMDAubW1jLCBTRFIxMDQgYXQKPiAxOTggTUh6
KSwgb25jZSBvciB0d2ljZSBwZXIgYm9vdCwgd2l0aCBwbGFpbiB2Ny40LXJjNCB0b28uCj4gCj4g
VGhlIHJlc3QgaXMgZnJvbSBhIHRyZWUgd2l0aCBDb2xsYWJvcmEncyByb2NrY2hpcC1kZXZlbCBh
bmQgbG9jYWwKPiBwYXRjaGVzIG9uIHRvcDsgZHdfbW1jLmMgdGhlcmUgaXMgdGhlIG1haW5saW5l
IGZpbGUuCj4gCj4gSSBoYWQgYSB0cmFjZSBvbiBvbmUgb2YgdGhlc2UsIGluIGNhc2UgdGhlIGRl
dGFpbCBpcyB1c2VmdWwuIEluIHRoZQo+IG9uZSBib290IEkgdHJhY2VkLCB0aGUgQ1JDIGVycm9y
IGNvbWVzIDEwIG1zIGFmdGVyIHRoZSBjb21tYW5kLCB0aGUKPiB3YXRjaGRvZyBpcyByZS1hcm1l
ZCBhbmQgZmlyZXMgMTUgbXMgbGF0ZXIgd2l0aCBNSU5UU1RTIGVtcHR5LCBhbmQKPiBkYXRhLW92
ZXIgc2hvd3MgdXAgYSBmZXcgbWljcm9zZWNvbmRzIGFmdGVyIHRoZSBkcml2ZXIgc3RvcHMgdGhl
IERNQS4KPiBTbyBpdCBsb29rcyBoZWxkIGJhY2sgdW50aWwgdGhlIHRlYXJkb3duLCBub3QgbG9z
dC4KPiAKPiBBcyBhIGxvY2FsIGV4cGVyaW1lbnQgSSBzZW50IENNRDE5IHRocm91Z2ggUElPIGlu
c3RlYWQgb2YgSURNQUMsIHR1bmluZwo+IG9ubHkuIEluIHR3byBib290cyBkYXRhLW92ZXIgYXJy
aXZlZCBmb3IgYWxsIDI4NCB0dW5pbmcgY29tbWFuZHMsCj4gaW5jbHVkaW5nIHRoZSBmb3VyIHRo
YXQgZmFpbGVkLCBhbmQgdGhlIHdhdGNoZG9nIG5ldmVyIGZpcmVkLiBQSU8KPiBjaGFuZ2VzIHRo
ZSBvcmRlciBvZiBldmVudHMgdG9vLCBzbyBJIHdvdWxkIG5vdCByZWFkIGEgY2F1c2UgaW50byBp
dC4KPiAKPiBJIGNhbiB0ZXN0IGEgcGF0Y2ggaWYgeW91IHNlbmQgb25lLgo+IAoKVGhlIENSQyBl
cnJvciBjYXNlIG1heSBjb21lIGZyb20gdGhlIGFib3J0IGNvbW1hbmQgd2hpY2ggZGlkbid0CmRp
c2FybSB0aGUgd2F0Y2hkb2cuIENvdWxkIHlvdSBoZWxwIHRlc3QgdGhlIHBhdGNoIGJlbG93OgoK
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtbW1jLzIwMjYxMTIzMTkxNzAzLjE3OTI4My0x
Mi1sZWVAa2VybmVsLm9yZy8KCj4gTExNIGFnZW50cyAoT3BlbkFJIENvZGV4IGFuZCBIZXJtZXMp
IHdyb3RlIHRoZSB0cmFjZSBjb2RlIGFuZCByYW4gdGhlCj4gYm9vdHMgb24gbXkgYm9hcmQsIGFu
ZCBDbGF1ZGUgaGVscGVkIHdyaXRlIHRoaXMgbWFpbC4gSSBjaGVja2VkIHRoZQo+IG51bWJlcnMg
YWdhaW5zdCB0aGUgbG9ncy4KPiAKPiBGcmFuY2VzY28KCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGlu
dXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
