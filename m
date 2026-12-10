Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AA9606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 09:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1zorDOT+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Lnt83h30
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rl1X4Qq5gd2hVbkgiN04JzZWepSTAL0LCm82aWfp51o=; b=1zorDOT+arJ+i5XAh/yPWF+jX6
	wSn65zgnhCA4I4GLmeF+Bo+xcLYkXoR/hwjH6mkWwskiZkAmSO9m/fm0iyGcW+tRewCoj0gI2JKA6
	OisndCSJ2LB3prd1++wTVdT9TpEOhyhffZ4/ZG76qeqK9FBiOvLsLVUdSljOkO7cDQRiWYier8zxX
	eQVlutwfFpBI0aL/SdWRfx9nvxbo1GliSrxlpiwLNu5wKM5ddG++Lfbr5tFY7fmxkLyea7f3WA1Gh
	Spdf2+icbuR97XWX4alWANgHAX147UtGA1N3k1XmCOInmlkQWTZP9i/GST4nNvB6384IE86sIwRg8
	z+/oo08w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaDa-0000000EHhg-2gqT;
	Thu, 10 Dec 2026 09:13:38 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaDW-0000000EHh7-35jN
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 09:13:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=lBZsxW9apBAZX4c2RCP31bSljhVf92CsDDxcYOgESQQ=; b=Lnt83h30G2xLHSXI2G4Ym1VGTL
	MepOrGHuBzvgksAmj1gIbmKksYXcfvYXMLmm4odgYNgqQBwDrJl/yHvWp+Yjr/BB0kK+IThf5+gnD
	mjpTDHVhAt9OqupMRWGWDZCIrt0l5xslT/X1VIZklqfEiBvJ6TXA7Lnq2xq7eFOuiwNvDk+l8/9g+
	r7XxfU452fSqIzoIf7QHzZ9kN56nSCZjks2ffWQRsFnUkJRpvDngsRyXCVgtvbq4l7mR01MOcpEbn
	TByXJxokSm8KxC6+D8pUaGnfknq7vplOscWDS+eUCKss0n2PaHkrrjMVuNazdrj1G1gKujX9kT14J
	aZe2LLPw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Lee Jones <lee@kernel.org>, Weihong Guan <weihong.guan@gmail.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Eric Anderson <ejona86@gmail.com>, mfd@lists.linux.dev,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject: Re: [PATCH] mfd: rk8xx: Power off an SPI-attached PMIC from the prepare stage
Date: Thu, 10 Dec 2026 10:13:25 +0100
Message-ID: <3L_JAPuKRd6vUV2gKjd6UQ@sntech.de>
In-Reply-To: <20261210014155.1436295-1-weihong.guan@gmail.com>
References: <20261210014155.1436295-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_011334_908650_FAEA1CB2 
X-CRM114-Status: GOOD (  10.66  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpBbSBEb25uZXJzdGFnLCAxMC4gRGV6ZW1iZXIgMjAyNiwgMDI6NDE6NTUgTWl0dGVsZXVy
b3DDpGlzY2hlIE5vcm1hbHplaXQgc2NocmllYiBXZWlob25nIEd1YW46Cj4gU2luY2UgY29tbWl0
IGE5YzhjYmVjOWY1ZCAoIm1mZDogcms4eHg6IFJlZ2lzdGVyIHBvd2Vyb2ZmIGhhbmRsZXIgaW4K
PiBhdG9taWMgcGhhc2UiKSByazgwOF9wb3dlcl9vZmYoKSBydW5zIGluIHRoZSBmaW5hbCBwb3dl
ci1vZmYgc3RhZ2UsIHdpdGgKPiBpbnRlcnJ1cHRzIGRpc2FibGVkIGFuZCBmcm9tIGFuIGF0b21p
YyBub3RpZmllciBjaGFpbi4gVGhhdCBpcyByaWdodCBmb3IKPiB0aGUgSTJDIFBNSUNzLCBhcyB0
aGUgUm9ja2NoaXAgSTJDIGRyaXZlciBkb2VzIGF0b21pYyB0cmFuc2ZlcnMsIGJ1dCB0aGUKPiBS
SzgwNiBpcyBvbiBTUEksIGFuZCB0aGUgUm9ja2NoaXAgU1BJIGRyaXZlciBhbHdheXMgc2xlZXBz
IG9uIGl0cwo+IHRyYW5zZmVyLiBFdmVyeSBwb3dlci1vZmYgb2YgYW4gUkszNTg4IGJvYXJkIHdp
dGggYW4gUks4MDYgbm93IHdhcm5zOgo+IAo+ICAgcmVib290OiBQb3dlciBkb3duCj4gICBWb2x1
bnRhcnkgY29udGV4dCBzd2l0Y2ggd2l0aGluIFJDVSByZWFkLXNpZGUgY3JpdGljYWwgc2VjdGlv
biEKPiAgIFdBUk5JTkc6IGtlcm5lbC9yY3UvdHJlZV9wbHVnaW4uaDozMzAgYXQgcmN1X25vdGVf
Y29udGV4dF9zd2l0Y2grMHgzOWMvMHgzZTQsIENQVSMwOiBzaHV0ZG93bi8xCj4gICBDYWxsIHRy
YWNlOgo+ICAgIHJjdV9ub3RlX2NvbnRleHRfc3dpdGNoKzB4MzljLzB4M2U0IChQKQo+ICAgIF9f
c2NoZWR1bGUrMHg5Yy8weGRkYwoKWy4uLl0KCj4gS2VlcCB0aGUgSTJDIFBNSUNzIGluIHRoZSBm
aW5hbCBzdGFnZSwgYW5kIHJlZ2lzdGVyIGFuIFNQSS1hdHRhY2hlZAo+IG9uZSBpbiB0aGUgcHJl
cGFyZSBzdGFnZSwgd2hpY2ggbWF5IHNsZWVwLCBhcyBpdCB3YXMgYmVmb3JlIHRoYXQKPiBjb21t
aXQuIFNlYmFzdGlhbiBSZWljaGVsIHByb3Bvc2VkIHRoZSBzYW1lIHNwbGl0IGluIDIwMjQgWzFd
Lgo+IAo+IFNlZW4gb24gYSBZb3VyTGFuZCBDb2RlQm9vayAoUkszNTg4LCBSSzgwNiBvbiBTUEkp
Lgo+IAo+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXJvY2tjaGlwLzIwMjQw
NzMwMTgwOTAzLjgxNjg4LTEtc2ViYXN0aWFuLnJlaWNoZWxAY29sbGFib3JhLmNvbS8gWzFdCj4g
Rml4ZXM6IGE5YzhjYmVjOWY1ZCAoIm1mZDogcms4eHg6IFJlZ2lzdGVyIHBvd2Vyb2ZmIGhhbmRs
ZXIgaW4gYXRvbWljIHBoYXNlIikKPiBBc3Npc3RlZC1ieTogQ2xhdWRlOmNsYXVkZS1vcHVzLTUu
NQo+IFNpZ25lZC1vZmYtYnk6IFdlaWhvbmcgR3VhbiA8d2VpaG9uZy5ndWFuQGdtYWlsLmNvbT4K
CgpXZSBoYXZlIGhhZCB0aGF0IGJhY2sgYW5kIGZvcnRoIGZvciBhIHdoaWxlIG5vdy4gRmlyc3Qg
Z29pbmcgdG8gdGhlCnByZXBhcmUgc3RhZ2UgZm9yIGFsbCwgdGhlbiByZWNlbnRseSBiYWNrIGZv
ciBhbGwsIHdpdGggYSBwYXRjaCB0cnlpbmcKdG8gaGFuZGxlIHRoaW5ncyBkaWZmZXJlbnRseSBm
b3IgaTJjIGFuZCBzcGkuCgpXaXRoIGEgcmVjZW50IGNoYW5nZSB0byB0aGUgU1BJIGZyYW1ld29y
ayBbMF0sIHdlIG5vdyBjYW4gYWxzbyBkbyBhdG9taWMKdHJhbnNmZXJzIC0gc28gdGhpcyBsYXRl
IHBvd2Vyb2ZmIGZvciBleGFtcGxlIG5hdGl2ZWx5LgoKU28gdGhpcyBpcyBkZWZpbml0bHkgbm90
IG5lZWRlZC4KCkhlaWtvCgpbMF0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMTE5
MTM1ODA4LjIzNzc4NDktMS1oZWlrb0BzbnRlY2guZGUvCgoKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QK
TGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
