Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4F9606A322
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 11:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vIL/KiNE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=i4j/qc2Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6EAR2UKQjYkEpRPTas4Km/pILwy63gfqeyUEguvpRkg=; b=vIL/KiNEDx+XxegXn3NBy1iDfJ
	J61NwdYPF8m97EGF4lEnem8kJcEq5JBwJC7fMju8DbOb1LtVU++1zh7djfXJqSR194nmyIfxhCEPW
	vw7LbpiO17LlpvcLAGeRzh4tZrs62DMtuLVKAu9fF97omCq5O5hA9WUrvCvS+Y65KEOhfiKi+46Hk
	QTpTkJKDk06kmpDpMj3dEzWyuNIPTUfSZnZMYpcmFF2ODlp3/7KzZY/W8hKIsbMYz3BJ8AAmmsAhg
	wF9tMDSh5QjPcIKP+ntdR+Nhh19h1BecmymQngcA8La9hVKVLLq0wfIgJl8/3X/rIdm4nVUl87/Fn
	GNv3MmUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggZW-0000000EwgN-1iY9;
	Thu, 24 Dec 2026 11:01:22 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggZQ-0000000Ewe4-0eG8;
	Thu, 24 Dec 2026 11:01:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=tCzGvv4IbtmAmH6W6z4O3sukcN9PTCH5VhXWh+jZFB0=; b=i4j/qc2ZgpcB1s2cHGDhtF1675
	mbb78qE2afleGhpoKSl6SuEB8qAi0f77MXUPma42Clzv3H+4SOPrhp7B/zTap3wRT5eHBwF/JEA5S
	FVZstqA22jSFaWITXG812Ep6Tf0sXujYcezvdOKCg+9xJqbcwgCSXhdihjyJOHPTZDIkZrWd/VMRw
	ClAj/rbyk9zyHYztZqX0td5iVaxf5CxjGmbHvwPZkYVJ93mVx8zWxEF99fpk/h4E+4z2N7jAgZRTJ
	XzdNmTMkfslfDHYm+INdwC5mbkCVy10ApfpYwVi5EH3FjWkS0sWBDtQ5cLUvjKwbDKm1WPxKI4mrh
	E+mUAJwg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ruiqi Liu <Pnut@vip.qq.com>
Cc: Ruiqi Liu <Pnut@vip.qq.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: soc: rockchip: grf: add RK3588 PMU0 GRF and UMS
Date: Thu, 24 Dec 2026 12:01:02 +0100
Message-ID: <rM0231b_T_WPMuaO-FiSIQ@sntech.de>
In-Reply-To: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
References: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_030116_217861_4A194825 
X-CRM114-Status: GOOD (  12.47  )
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpBbSBNaXR0d29jaCwgMjMuIERlemVtYmVyIDIwMjYsIDE4OjI3OjU4IE1pdHRlbGV1cm9w
w6Rpc2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgUnVpcWkgTGl1Ogo+IEFkZCB0aGUgInJvY2tjaGlw
LHJrMzU4OC1wbXUwLWdyZiIgY29tcGF0aWJsZSBmb3IgdGhlIFJLMzU4OCBQTVUwCj4gR2VuZXJh
bCBSZWdpc3RlciBGaWxlIHN5c2Nvbiwgd2hpY2ggaG9zdHMgdGhlIHBlcnNpc3RlbnQgYm9vdC1t
b2RlCj4gc2NyYXRjaCByZWdpc3RlciAoUE1VMF9HUkZfT1NfUkVHMCBhdCBvZmZzZXQgMHg4MCkg
dXNlZCBhY3Jvc3Mgd2FybQo+IHJlYm9vdHMgYnkgdGhlIEJvb3RST00gYW5kIFUtQm9vdC4KPiAK
PiBBbHNvIGFkZCBCT09UX1VNUyAoUkVCT09UX0ZMQUcgKyAxMiwgMHg1MjQyYzMwYykgdG8KPiBp
bmNsdWRlL2R0LWJpbmRpbmdzL3NvYy9yb2NrY2hpcCxib290LW1vZGUuaCBhbmQgYWxsb3cgIm1v
ZGUtdW1zIiBpbgo+IGdyZi55YW1sJ3MgcmVib290LW1vZGUgcGF0dGVyblByb3BlcnRpZXMuICBV
cHN0cmVhbSBVLUJvb3QgYWxyZWFkeQo+IGRlZmluZXMgQk9PVF9VTVMgd2l0aCB0aGUgc2FtZSB2
YWx1ZSBpbgo+IGFyY2gvYXJtL2luY2x1ZGUvYXNtL2FyY2gtcm9ja2NoaXAvYm9vdF9tb2RlLmgg
YW5kIGhhbmRsZXMgaXQgaW4KPiBhcmNoL2FybS9tYWNoLXJvY2tjaGlwL2Jvb3RfbW9kZS5jIHRv
IGVudGVyIFVTQiBNYXNzIFN0b3JhZ2UgcmVjb3ZlcnkKPiBtb2RlIG9uICJyZWJvb3QgdW1zIi4K
CkFkZGluZyB0aGUgbWFzcy1zdG9yYWdlIG1vZGUgaXMgYSBzZXBhcmF0ZSBjaGFuZ2UgZnJvbSBh
ZGRpbmcgbmV3CmNvbXBhdGlibGVzLCBzbyBwbGVhc2Ugc3BsaXQgdGhpcy4KKEdlbmVyYWwgcnVs
ZSBvZiB0aHVtYiBpcyB0aGF0IHdoZW4geW91IGhhdmUgYW4gIkFsc28uLi4iIGluIHlvdXIgY29t
bWl0Cm1lc3NhZ2UgdGhhdCBpbmRpY2F0ZXMgYSBzcGxpdCBtaWdodCBtYWtlIHNlbnNlKQoKQWxz
bywgcGxlYXNlIHVzZSAtLWNvdmVyLWxldHRlciB3aGVuIHNlbmRpbmcgYSBwYXRjaC1zZXJpZXMg
c28gdGhhdCB3ZSBnZXQKdGhyZWFkaW5nIGluIG1haWwgY2xpZW50cy4KCkFsc28gcGxlYXNlIGxv
b2sgaW50byB1c2luZyB0aGUgYjQtcHJveHkgc2VuZGluZyBtZXRob2QgWzBdIHdoZW4gc2VuZGlu
ZwpwYXRjaGVzLCBiZWNhdXNlIHRlbmNlbnQvcXEgYnJlYWtzIE1lc3NhZ2UtSWRzIGFuZCB0aGVy
ZWZvcmUgdGhyZWFkaW5nLgoKVGhhbmtzCkhlaWtvCgpbMF0gaHR0cHM6Ly9iNC5kb2NzLmtlcm5l
bC5vcmcvZW4vbGF0ZXN0L2NvbnRyaWJ1dG9yL3NlbmQuaHRtbAoKPiAKPiBUZXN0aW5nOgo+IC0g
VmVyaWZpZWQgd2l0aCAibWFrZSBBUkNIPWFybTY0IERUX1NDSEVNQV9GSUxFUz1zb2Mvcm9ja2No
aXAvZ3JmLnlhbWwKPiAgIGR0X2JpbmRpbmdfY2hlY2siICgwIGVycm9ycywgMCB3YXJuaW5ncyku
Cj4gLSBWZXJpZmllZCB3aXRoICJtYWtlIEFSQ0g9YXJtNjQgVz0xIENIRUNLX0RUQlM9eSIgYW5k
IGV4cGxpY2l0Cj4gICAiZHQtdmFsaWRhdGUgLW0iIG9uIHJrMzU4OC1jb29scGktY201LWdlbmJv
b2suZHRiIGFuZAo+ICAgcmszNTg4LWNvb2xwaS1jbTUtZXZiLmR0YiB0b2dldGhlciB3aXRoIHBh
dGNoIDIvMiAoMCBuZXcgd2FybmluZ3MpLgo+IAo+IFRvb2wtYXNzaXN0ZWQgZGV2ZWxvcG1lbnQg
ZGlzY2xvc3VyZSAocGVyCj4gRG9jdW1lbnRhdGlvbi9wcm9jZXNzL2dlbmVyYXRlZC1jb250ZW50
LnJzdCk6Cj4gLSBSZXNlYXJjaCwgYmluZGluZy9oZWFkZXIgZHJhZnRpbmcsIGFuZCBzdGF0aWMg
c2NoZW1hIHZhbGlkYXRpb246Cj4gICBBbnRpZ3Jhdml0eSBDTEkuCj4gLSBJbmRlcGVuZGVudCBj
cm9zcy12ZW5kb3IgYXVkaXQ6IGNvbXBsZXRlZCB2aWEgT3BlbkFJIENvZGV4Cj4gICAoZ3B0LTYu
My1hc3RyYSwgbWVkaXVtOyBzdGF0aWMgJiBwcml2YWN5IHJldmlldyBQQVNTLCAyMDI2LTEyLTIz
KS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBSdWlxaSBMaXUgPFBudXRAdmlwLnFxLmNvbT4KCgoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tj
aGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
