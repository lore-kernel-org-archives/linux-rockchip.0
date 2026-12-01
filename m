Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCBA606A325
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 11:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sYe9n2Z+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z84MTrTl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:MIME-Version:
	Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iQcAMWAbvRovIt8TMg39qDcGWPtJuI6fQJ/we7G5XfI=; b=sYe9n2Z+3CeXLftd/YNgscmVf+
	ex3mS8wSejvzTG+cGmw7ucF2dlIIG2bejtkZAhqgqVLDOaBgNtpdh2f8xZXnLZruhnGkceGNVybOq
	1P0lYiY4npKFYUgLGZJDpoAHwnbgHx/TEtZGJquEh8HmXC9Soily2I07qMuoludWY2URURkHmoAZ6
	rpmHOemhfdFV1X1BMi0aSaFRqCXY7+2h9V6e+uOg33aP/A489pzvzFcCyTN568BvIUS1yy4+RCFAE
	dok+6qSkhya5mIFScR+FD3siAqnEFI2cxZnEd68pFWzyBKCaeEAztLCaiMAUYQ9e6u4yCeRnxm512
	MAVDI+Mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMT6-00000007gDh-4BCX;
	Tue, 01 Dec 2026 11:56:21 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMT2-00000007gB3-2jbg;
	Tue, 01 Dec 2026 11:56:19 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 98059497;
	Tue,  1 Dec 2026 03:56:10 -0800 (PST)
Received: from [10.57.72.26] (unknown [10.57.72.26])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6692E3F7D8;
	Tue,  1 Dec 2026 03:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796126173; bh=+uwdtW3AoBOMS74pjH8JNUI/zWedPWG3/iA+PBQTtmQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Z84MTrTl1wuVAv8OmT2yYc6yN2VGaPtaNQdUTVOj+fbBXpBlk2auFMlhVpHb1A464
	 8PSwElZ/xIDvQlftItTrvT+JWDZToVDb67wcNZejP4RXY4yomoL+olmzi/CRJIBmMU
	 JHK5n5MeKmxKNfhEUYpWxmzF/4Ro1/qMMvGuA3BA=
Message-ID: <2ea06ad1-779d-47fd-aa7a-20aba129d14e@arm.com>
Date: Tue, 1 Dec 2026 11:56:00 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <d16afa17-f0ce-413c-87c0-bbc88e79def4@arm.com>
 <d8fb719b-c30f-45cb-9f20-4dece304d8ff@rock-chips.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <d8fb719b-c30f-45cb-9f20-4dece304d8ff@rock-chips.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_035616_794671_C78C040B 
X-CRM114-Status: GOOD (  22.10  )
X-Spam-Score: -4.4 (----)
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMi0wMSAxOjQ3IGFtLCBDaGFveWkgQ2hlbiB3cm90ZToKPiBIaSBSb2JpbiwKPiAK
PiBPbiAxMS8zMC8yMDI2IDc6NDAgUE0sIFJvYmluIE11cnBoeSB3cm90ZToKPj4gT24gMjAyNi0x
MS0yOSA5OjM4IGFtLCBGcmFuY2VzY28gU2F2ZXJpbyBQYXZvbmUgd3JvdGU6Cj4+PiBIaSwKPj4+
Cj4+PiBPbiBhIFJPQ0sgNUIrIChSSzM1ODgpIGJvb3RlZCBmcm9tIEVESzIgd2l0aCB0aGUgZGlz
cGxheSBvbiwgcGxhaW4KPj4+IHY3LjQtcmM0IGxvZ3MgdGhpcyBhcm91bmQgdGhlIFZPUCBiaW5k
Ogo+Pj4KPj4+ICDCoCBwbGF0Zm9ybSBmZGQ5MDAwMC52b3A6IEFkZGluZyB0byBpb21tdSBncm91
cCA3Cj4+PiAgwqAgLi4uCj4+PiAgwqAgcmtfaW9tbXUgZmRkOTdlMDAuaW9tbXU6IEVuYWJsZSBz
dGFsbCByZXF1ZXN0IHRpbWVkIG91dCwgc3RhdHVzOiAweDAwMDAxZAo+Pj4gIMKgIHJrX2lvbW11
IGZkZDk3ZTAwLmlvbW11OiBFbmFibGUgc3RhbGwgcmVxdWVzdCB0aW1lZCBvdXQsIHN0YXR1czog
MHgwMDAzMGIKPj4+ICDCoCByb2NrY2hpcC1kcm0gZGlzcGxheS1zdWJzeXN0ZW06IGJvdW5kIGZk
ZDkwMDAwLnZvcCAob3BzIHZvcDJfY29tcG9uZW50X29wcykKPj4+ICDCoCBya19pb21tdSBmZGQ5
N2UwMC5pb21tdTogUGFnZSBmYXVsdCBhdCAweDAwMDAwMDAwZTY4MTAwMDAgb2YgdHlwZSByZWFk
Cj4+Pgo+Pj4gQmFuayAwIHN0YWxscy4gQmFuayAxIGlzIHBhZ2luZyB3aXRoIGEgcGFnZSBmYXVs
dCBhY3RpdmUsIGJ1cyBpZCAweGMsCj4+PiBhbmQgbmV2ZXIgc3RhbGxzLiBUaGUgc3RhbGwgbGlu
ZXMgYW5kIGEgcGFnZSBmYXVsdCBjb21lIG9uY2UgbW9yZQo+Pj4gYWJvdXQgMTMgcyBpbnRvIHRo
ZSBib290Lgo+Pj4KPj4+IFRoaXMgbG9va3MgbGlrZSB3aGF0IEphZ2FuIFRla2kgcmVwb3J0ZWQg
Zm9yIFJLMzMyOCBpbiAyMDIzIFsxXSwgd2hlcmUKPj4+IFJvYmluIHBvaW50ZWQgb3V0IHRoYXQg
cmVzZXR0aW5nIHRoZSBJT01NVSB3aGlsZSBib290bG9hZGVyIGZyYW1lYnVmZmVyCj4+PiB0cmFm
ZmljIGlzIHN0aWxsIGdvaW5nIHRocm91Z2ggaXMgYSBwcm9ibGVtIG9mIGl0cyBvd24uIEx1Y2Fz
IFRhbnVyZSdzCj4+PiBQWDMwIHBhdGNoIGZyb20gMTQgTm92IFsyXSBkZWFscyB3aXRoIHRoZSBz
YW1lIGtpbmQgb2YgbWFzdGVyIGF0IHJlYm9vdC4KPj4+Cj4+PiBXaGF0IEkgdHJhY2VkIGhlcmU6
IHRoZSBmaXJtd2FyZSBsZWF2ZXMgb25lIHdpbmRvdyBlbmFibGVkIChFc21hcnQyIG9uCj4+PiBW
UDIpIGFuZCBpdCBrZWVwcyByZWFkaW5nIGl0cyBmcmFtZWJ1ZmZlci4gUGFnaW5nIGlzIGZpcnN0
IGVuYWJsZWQgZnJvbQo+Pj4gdGhlIElPTU1VJ3MgcnVudGltZSByZXN1bWUsIHRoZSByZWFkIGZh
dWx0cyBiZWNhdXNlIHRoYXQgYWRkcmVzcyBpcyBub3QKPj4+IG1hcHBlZCwgYW5kIHRoZSBzdGFs
bCB0aW1lcyBvdXQuIGIxMGQ1OTIwY2FmYSBhY2tzIHRoZSBzdGFsZSBmYXVsdCwgYnV0Cj4+PiB0
aGUgd2luZG93IGlzIHN0aWxsIHJ1bm5pbmcgYW5kIGZhdWx0cyBhZ2FpbiBhdCBvbmNlLiBBIDcu
Mi1yYzUgdHJlZQo+Pj4gd2l0aG91dCB0aGF0IGNvbW1pdCBsb2dzIHRoZSBzYW1lIHR3byBsaW5l
cy4gSmlheGluZyBIdSdzIHBhdGNoIGZyb20KPj4+IDIzIE5vdiBbM10gZG9lcyBub3QgY2hhbmdl
IHRoZW0gZWl0aGVyOiBib3RoIGJhbmtzIHJlcG9ydCBwYWdpbmcKPj4+IGVuYWJsZWQsIHNvIGl0
cyBjaGVjayBkb2VzIG5vdCB0cmlnZ2VyLgo+Pj4KPj4+IEFzIGFuIGV4cGVyaW1lbnQsIG9uIGEg
dHJlZSB3aXRoIENvbGxhYm9yYSdzIHJvY2tjaGlwLWRldmVsIG9uIHRvcCwgSQo+Pj4gZGlzYWJs
ZWQgdGhhdCB3aW5kb3csIHB1dCBWUDIgaW4gc3RhbmRieSBhbmQgd2FpdGVkIGZvciBpdCBiZWZv
cmUKPj4+IGxldHRpbmcgdGhlIElPTU1VIGVuYWJsZSBwYWdpbmcuIFRoYXQgdG9vayAyMiBhbmQg
MzEgbXMgaW4gdHdvIGJvb3RzCj4+PiBhbmQgdGhlIHR3byBsaW5lcyB3ZXJlIGdvbmUgaW4gYm90
aC4gVGhlIGhhY2sgZG9lcyBpdCBmcm9tCj4+PiByb2NrY2hpcC1pb21tdS5jIGJ5IHdyaXRpbmcg
Vk9QIHJlZ2lzdGVycywgc28gaXQgaXMgbm90IGEgcGF0Y2guIEkgY2FuCj4+PiBwb3N0IGl0IGZv
ciByZWZlcmVuY2UuCj4+Pgo+Pj4gV2hlcmUgc2hvdWxkIHRoaXMgYmUgaGFuZGxlZD8gVGhlIGRy
aXZlciBoYXMgbm8gZ2V0X3Jlc3ZfcmVnaW9ucywgc28KPj4+IGlvbW11LWFkZHJlc3NlcyBvbiBh
IGZpcm13YXJlIGZyYW1lYnVmZmVyIG5vZGUgd291bGQgbm90IGhlbHAgdG9kYXkuCj4+PiBUaGUg
cmVzZXQgdGhhdCBDb2xsYWJvcmEncyB0cmVlIGRvZXMgaW4gdm9wMl9iaW5kKCkgY29tZXMgYWZ0
ZXIgdGhlCj4+PiBmaXJzdCBwYWdpbmcgZW5hYmxlOiB3aXRoIGl0IHRoZSBwYWdlIGZhdWx0IGxp
bmUgaXMgZ29uZSwgdGhlIHR3byBzdGFsbAo+Pj4gbGluZXMgc3RheS4gT3IgaXMgdGhlIGZpcm13
YXJlIGV4cGVjdGVkIHRvIHR1cm4gdGhlIGRpc3BsYXkKPj4+IG9mZj8KPj4KPj4gWWVzLCBzdHJp
Y3RseSB0aGUgYm9vdCBwcm90b2NvbCBwZXIgRG9jdW1lbnRhdGlvbi9hcmNoL2FybTY0L2Jvb3Rp
bmcucnN0IGluY2x1ZGVzICJRdWllc2NlIGFsbCBETUEgY2FwYWJsZSBkZXZpY2VzIFsuLi5dIi4g
SG93ZXZlciBpZiB5b3UgZG8gd2FudCB0byBwcm9wZXJseSBzdXBwb3J0IGxpdmUgc3BsYXNoIHNj
cmVlbiBoYW5kb3ZlciB0aGVuIHNvbWVvbmUgbmVlZHMgdG8gaG9vayB1cCBhbGwgdGhlIHJlbGV2
YW50IHJlc2VydmVkIHJlZ2lvbiBoYW5kbGluZyBpbiB0aGUgSU9NTVUgZHJpdmVyLiBUaGUgZGlm
ZmVyZW5jZSBzaW5jZSAyMDIzIGlzIHRoYXQgd2UgZG8gbm93IGhhdmUgY29tbW9uIERUIGJpbmRp
bmdzIGFuZCBjb3JlIGluZnJhc3RydWN0dXJlIHRvIGFsbG93IGZvciBkb2luZyB0aGF0IGluIGEg
c3RhbmRhcmQgYW5kIGZhaXJseSBzdHJhaWdodGZvcndhcmQgd2F5Lgo+IAo+IEkgdGhpbmsgeW91
IG1lYW4gdGhpcyBzZXJpZXM/IFRoYW5rIHlvdSwgdGhhdCdzIHZlcnkgaGVscGZ1bC4KPiAKPiBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyMzAxMjAxNzQyNTEuNDAwNDEwMC0zLXRoaWVy
cnkucmVkaW5nQGdtYWlsLmNvbS8KCll1cCwgdGhhdCdzIHRoZSBvbmUuIFRoZSBjb21tb24gZ2V0
X3Jlc3ZfcmVnaW9ucyBoZWxwZXIgc2hvdWxkIGhhbmRsZSAKdGhhdCBzaWRlIG9mIHRoaW5nczsg
d2hhdCBuZWVkcyBhIGJpdCBvZiBjYXJlIGlzIHRoZSBJT01NVSBkcml2ZXIncyBvd24gCmluaXRp
YWwgcHJvYmUgYW5kIHJlc2V0IHRvIG1ha2Ugc3VyZSB0aGF0IGl0IGRvZXNuJ3QgaW5hZHZlcnRl
bnRseSBibG9jayAKcmVzZXJ2ZWQgcmVnaW9uIGluIHRoZSBwZXJpb2QgYmVmb3JlIHdlIGdldCB0
byB0aGUgZGVmYXVsdCBkb21haW4gc2V0dXAgCmluIGlvbW11X2RldmljZV9yZWdpc3RlcigpIG9y
IGEgc3Vic2VxdWVudCBkZXZpY2VfYWRkIG5vdGlmaWVyLiBXaXRoIFJQTSAKd2UgbWlnaHQgYWxz
byBuZWVkIHRvIGRvIHNvbWV0aGluZyB0byBwcmV2ZW50IHN1c3BlbmRpbmcgdGhlIElPTU1VIHVu
dGlsIAp3ZSdyZSBwcm9wZXJseSBsaW5rZWQgdG8gdGhlIFJQTSBzdGF0ZSBvZiBhIHJlc2VydmVk
LXJlZ2lvbiBjb25zdW1lciAtIApJJ3ZlIG5vdCB0aG91Z2h0IGFib3V0IHRoYXQgYXNwZWN0IGJl
Zm9yZS4uLgoKVGhhbmtzLApSb2Jpbi4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hp
cEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcm9ja2NoaXAK
