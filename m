Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62DE606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 01:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mdNcH0FD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=L/cgjIP2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bP7DNwGB3D3ICq4zAYVxQ9WkvzDQB3B3xPPQFJiLPbM=; b=mdNcH0FDz6T1g1cpO58kih1YzV
	NoXh2pPYKQaZ4JdcyEE3NCzdYQNePPeXaWAnfLgSTnUqDx5CgeRATn3aVD9LBSwYfufIKzIUu+WBN
	pO4xmuWYb1x7hnnNsE6mHhCa2CxG/amrL2CWsFbh9Y1Y9Mlgqkg+tC4w77TrCHlqshOcbCSzDA3Uv
	4L/iH7CmiB7F6fuZe6XoDCdQ2RzMpBkmFqkkNXEbLScAI1a817HK3LufPf6IhZPte2fBohzRwC+Sn
	Nq966esHavAnkglb1lw6PszSpRbIbRI8HDGg/AcSgr/wlXsAaPwAsyDqxawLOBkYycZM0APVK3lx/
	hxdKwk0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCyg-00000006Cwn-389j;
	Tue, 01 Dec 2026 01:48:18 +0000
Received: from mail-m128141.netease.com ([103.209.128.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCyc-00000006CvG-0N5g;
	Tue, 01 Dec 2026 01:48:17 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56972792c;
	Tue, 1 Dec 2026 09:48:09 +0800 (GMT+08:00)
Message-ID: <d8fb719b-c30f-45cb-9f20-4dece304d8ff@rock-chips.com>
Date: Tue, 1 Dec 2026 09:47:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
To: Robin Murphy <robin.murphy@arm.com>,
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <d16afa17-f0ce-413c-87c0-bbc88e79def4@arm.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <d16afa17-f0ce-413c-87c0-bbc88e79def4@arm.com>
X-HM-Tid: 0aa22f49b41f03a7kunm35395d6b1463d36
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGR5KVktCSkMeTU9OShpIH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=L/cgjIP2Ge53y+0eZG0/kHBMR6hXRM03r1l/JRDVmfKylUuLeEucJWWY6YNV47/7XK02UaY4qxmLwE2RhxvPCjN9OZuwuwyv88/A5qEbLaq39g06TetGM4qrgzkceD2qyXZkazm3/GpjW2JI7fYazyl9Vv3LZEMVqCCfDPjDRzc=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=Ja8nFbDex7cTNieKA7vZh6L/1V0zfUUv5QDQvF8ccv4=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_174815_891477_D7B63706 
X-CRM114-Status: GOOD (  20.09  )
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
Cc: iommu@lists.linux.dev, dri-devel@lists.freedesktop.org, Sebastian Reichel <sebastian.reichel@collabora.com>, Lucas Tanure <tanure@linux.com>, Damon Ding <damon.ding@rock-chips.com>, Jagan Teki <jagan@amarulasolutions.com>, Jiaxing Hu <gahing@gahingwoo.com>, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUm9iaW4sCgpPbiAxMS8zMC8yMDI2IDc6NDAgUE0sIFJvYmluIE11cnBoeSB3cm90ZToKPiBP
biAyMDI2LTExLTI5IDk6MzggYW0sIEZyYW5jZXNjbyBTYXZlcmlvIFBhdm9uZSB3cm90ZToKPj4g
SGksCj4+Cj4+IE9uIGEgUk9DSyA1QisgKFJLMzU4OCkgYm9vdGVkIGZyb20gRURLMiB3aXRoIHRo
ZSBkaXNwbGF5IG9uLCBwbGFpbgo+PiB2Ny40LXJjNCBsb2dzIHRoaXMgYXJvdW5kIHRoZSBWT1Ag
YmluZDoKPj4KPj4gwqAgcGxhdGZvcm0gZmRkOTAwMDAudm9wOiBBZGRpbmcgdG8gaW9tbXUgZ3Jv
dXAgNwo+PiDCoCAuLi4KPj4gwqAgcmtfaW9tbXUgZmRkOTdlMDAuaW9tbXU6IEVuYWJsZSBzdGFs
bCByZXF1ZXN0IHRpbWVkIG91dCwgc3RhdHVzOiAweDAwMDAxZAo+PiDCoCBya19pb21tdSBmZGQ5
N2UwMC5pb21tdTogRW5hYmxlIHN0YWxsIHJlcXVlc3QgdGltZWQgb3V0LCBzdGF0dXM6IDB4MDAw
MzBiCj4+IMKgIHJvY2tjaGlwLWRybSBkaXNwbGF5LXN1YnN5c3RlbTogYm91bmQgZmRkOTAwMDAu
dm9wIChvcHMgdm9wMl9jb21wb25lbnRfb3BzKQo+PiDCoCBya19pb21tdSBmZGQ5N2UwMC5pb21t
dTogUGFnZSBmYXVsdCBhdCAweDAwMDAwMDAwZTY4MTAwMDAgb2YgdHlwZSByZWFkCj4+Cj4+IEJh
bmsgMCBzdGFsbHMuIEJhbmsgMSBpcyBwYWdpbmcgd2l0aCBhIHBhZ2UgZmF1bHQgYWN0aXZlLCBi
dXMgaWQgMHhjLAo+PiBhbmQgbmV2ZXIgc3RhbGxzLiBUaGUgc3RhbGwgbGluZXMgYW5kIGEgcGFn
ZSBmYXVsdCBjb21lIG9uY2UgbW9yZQo+PiBhYm91dCAxMyBzIGludG8gdGhlIGJvb3QuCj4+Cj4+
IFRoaXMgbG9va3MgbGlrZSB3aGF0IEphZ2FuIFRla2kgcmVwb3J0ZWQgZm9yIFJLMzMyOCBpbiAy
MDIzIFsxXSwgd2hlcmUKPj4gUm9iaW4gcG9pbnRlZCBvdXQgdGhhdCByZXNldHRpbmcgdGhlIElP
TU1VIHdoaWxlIGJvb3Rsb2FkZXIgZnJhbWVidWZmZXIKPj4gdHJhZmZpYyBpcyBzdGlsbCBnb2lu
ZyB0aHJvdWdoIGlzIGEgcHJvYmxlbSBvZiBpdHMgb3duLiBMdWNhcyBUYW51cmUncwo+PiBQWDMw
IHBhdGNoIGZyb20gMTQgTm92IFsyXSBkZWFscyB3aXRoIHRoZSBzYW1lIGtpbmQgb2YgbWFzdGVy
IGF0IHJlYm9vdC4KPj4KPj4gV2hhdCBJIHRyYWNlZCBoZXJlOiB0aGUgZmlybXdhcmUgbGVhdmVz
IG9uZSB3aW5kb3cgZW5hYmxlZCAoRXNtYXJ0MiBvbgo+PiBWUDIpIGFuZCBpdCBrZWVwcyByZWFk
aW5nIGl0cyBmcmFtZWJ1ZmZlci4gUGFnaW5nIGlzIGZpcnN0IGVuYWJsZWQgZnJvbQo+PiB0aGUg
SU9NTVUncyBydW50aW1lIHJlc3VtZSwgdGhlIHJlYWQgZmF1bHRzIGJlY2F1c2UgdGhhdCBhZGRy
ZXNzIGlzIG5vdAo+PiBtYXBwZWQsIGFuZCB0aGUgc3RhbGwgdGltZXMgb3V0LiBiMTBkNTkyMGNh
ZmEgYWNrcyB0aGUgc3RhbGUgZmF1bHQsIGJ1dAo+PiB0aGUgd2luZG93IGlzIHN0aWxsIHJ1bm5p
bmcgYW5kIGZhdWx0cyBhZ2FpbiBhdCBvbmNlLiBBIDcuMi1yYzUgdHJlZQo+PiB3aXRob3V0IHRo
YXQgY29tbWl0IGxvZ3MgdGhlIHNhbWUgdHdvIGxpbmVzLiBKaWF4aW5nIEh1J3MgcGF0Y2ggZnJv
bQo+PiAyMyBOb3YgWzNdIGRvZXMgbm90IGNoYW5nZSB0aGVtIGVpdGhlcjogYm90aCBiYW5rcyBy
ZXBvcnQgcGFnaW5nCj4+IGVuYWJsZWQsIHNvIGl0cyBjaGVjayBkb2VzIG5vdCB0cmlnZ2VyLgo+
Pgo+PiBBcyBhbiBleHBlcmltZW50LCBvbiBhIHRyZWUgd2l0aCBDb2xsYWJvcmEncyByb2NrY2hp
cC1kZXZlbCBvbiB0b3AsIEkKPj4gZGlzYWJsZWQgdGhhdCB3aW5kb3csIHB1dCBWUDIgaW4gc3Rh
bmRieSBhbmQgd2FpdGVkIGZvciBpdCBiZWZvcmUKPj4gbGV0dGluZyB0aGUgSU9NTVUgZW5hYmxl
IHBhZ2luZy4gVGhhdCB0b29rIDIyIGFuZCAzMSBtcyBpbiB0d28gYm9vdHMKPj4gYW5kIHRoZSB0
d28gbGluZXMgd2VyZSBnb25lIGluIGJvdGguIFRoZSBoYWNrIGRvZXMgaXQgZnJvbQo+PiByb2Nr
Y2hpcC1pb21tdS5jIGJ5IHdyaXRpbmcgVk9QIHJlZ2lzdGVycywgc28gaXQgaXMgbm90IGEgcGF0
Y2guIEkgY2FuCj4+IHBvc3QgaXQgZm9yIHJlZmVyZW5jZS4KPj4KPj4gV2hlcmUgc2hvdWxkIHRo
aXMgYmUgaGFuZGxlZD8gVGhlIGRyaXZlciBoYXMgbm8gZ2V0X3Jlc3ZfcmVnaW9ucywgc28KPj4g
aW9tbXUtYWRkcmVzc2VzIG9uIGEgZmlybXdhcmUgZnJhbWVidWZmZXIgbm9kZSB3b3VsZCBub3Qg
aGVscCB0b2RheS4KPj4gVGhlIHJlc2V0IHRoYXQgQ29sbGFib3JhJ3MgdHJlZSBkb2VzIGluIHZv
cDJfYmluZCgpIGNvbWVzIGFmdGVyIHRoZQo+PiBmaXJzdCBwYWdpbmcgZW5hYmxlOiB3aXRoIGl0
IHRoZSBwYWdlIGZhdWx0IGxpbmUgaXMgZ29uZSwgdGhlIHR3byBzdGFsbAo+PiBsaW5lcyBzdGF5
LiBPciBpcyB0aGUgZmlybXdhcmUgZXhwZWN0ZWQgdG8gdHVybiB0aGUgZGlzcGxheQo+PiBvZmY/
Cj4gCj4gWWVzLCBzdHJpY3RseSB0aGUgYm9vdCBwcm90b2NvbCBwZXIgRG9jdW1lbnRhdGlvbi9h
cmNoL2FybTY0L2Jvb3RpbmcucnN0IGluY2x1ZGVzICJRdWllc2NlIGFsbCBETUEgY2FwYWJsZSBk
ZXZpY2VzIFsuLi5dIi4gSG93ZXZlciBpZiB5b3UgZG8gd2FudCB0byBwcm9wZXJseSBzdXBwb3J0
IGxpdmUgc3BsYXNoIHNjcmVlbiBoYW5kb3ZlciB0aGVuIHNvbWVvbmUgbmVlZHMgdG8gaG9vayB1
cCBhbGwgdGhlIHJlbGV2YW50IHJlc2VydmVkIHJlZ2lvbiBoYW5kbGluZyBpbiB0aGUgSU9NTVUg
ZHJpdmVyLiBUaGUgZGlmZmVyZW5jZSBzaW5jZSAyMDIzIGlzIHRoYXQgd2UgZG8gbm93IGhhdmUg
Y29tbW9uIERUIGJpbmRpbmdzIGFuZCBjb3JlIGluZnJhc3RydWN0dXJlIHRvIGFsbG93IGZvciBk
b2luZyB0aGF0IGluIGEgc3RhbmRhcmQgYW5kIGZhaXJseSBzdHJhaWdodGZvcndhcmQgd2F5LgoK
SSB0aGluayB5b3UgbWVhbiB0aGlzIHNlcmllcz8gVGhhbmsgeW91LCB0aGF0J3MgdmVyeSBoZWxw
ZnVsLgoKaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjMwMTIwMTc0MjUxLjQwMDQxMDAt
My10aGllcnJ5LnJlZGluZ0BnbWFpbC5jb20vCgoKPiAKPiBUaGFua3MsCj4gUm9iaW4uCj4gCj4+
IE9uZSBib2FyZCwgb25lIGZpcm13YXJlIChFREsyIHYxLjEuMSBmb3IgdGhlIFJPQ0sgNUIrKS4g
VGhlIHBsYWluCj4+IHY3LjQtcmM0IGxvZyBpcyBmcm9tIGEgc2luZ2xlIGJvb3Q7IHRoZSBDb2xs
YWJvcmEtYmFzZWQgdHJlZSBzaG93cyB0aGUKPj4gdHdvIHN0YWxsIGxpbmVzIG9uIGV2ZXJ5IGJv
b3QuCj4+Cj4+IExMTSBhZ2VudHMgKE9wZW5BSSBDb2RleCBhbmQgSGVybWVzKSB3cm90ZSB0aGUg
aW5zdHJ1bWVudGF0aW9uIGFuZCByYW4KPj4gdGhlIGJvb3RzIG9uIG15IGJvYXJkLCBhbmQgQ2xh
dWRlIGhlbHBlZCB3cml0ZSB0aGlzIG1haWwuIEkgd2VudAo+PiB0aHJvdWdoIHRoZSB0cmFjZXMg
cXVvdGVkIGhlcmUuCj4+Cj4+IEZyYW5jZXNjbwo+Pgo+PiBbMV0gaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcvYWxsLzIwMjMwMzMwMTMxNzQ2LjE0NzU1MTQtMi1qYWdhbkBhbWFydWxhc29sdXRpb25z
LmNvbS8KPj4gWzJdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTExNDEzMzczOC41
MjgxNy0xLXRhbnVyZUBsaW51eC5jb20vCj4+IFszXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9h
bGwvMjAyNjExMjMyMzUxNTQuMzE1NDYwLTEtZ2FoaW5nQGdhaGluZ3dvby5jb20vCj4gCgotLSAK
QmVzdCwgCkNoYW95aQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtcm9ja2NoaXAK
