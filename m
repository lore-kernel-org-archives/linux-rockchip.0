Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17F4606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 14:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wPLAdzxB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+Ad3Yno
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mzEL7tBqtuutSlAsoPsscL75mPLtQEX2uLlNwhQIB6w=; b=wPLAdzxB26LoEaYNUdNbbO2gZb
	d+8jfQAbE1ReEjo8j6QrPHXuaCd0jJHP7QqlhURGRyJSZOQaRi2TyvVmsxRMv5D7ztpY7SCdBMe4t
	rFIWWCXwMLgAhdvE/SskM10KaWo7AqCQU8vjCx0h5GOYDXbumEiEeqiZTuTm/RH6drWnU0vZ4nhx7
	2sKbMKyJCJhES2fk2PJrtHHGWcNjmI4Xzx6wW16WKgfAu9kLjeKLRrUcxUvd6qHGIMTRIHCaqzLOn
	obv5tVVIA86kwqR9CQAanYMAkxNVVyGv1uT+cNSaAvKB/V8VTqTXABbKkOfzWvlPGvCmHBKJvwroL
	/RDt7wSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN3n-0000000Dazr-26es;
	Wed, 23 Dec 2026 14:11:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN3l-0000000Daz0-35RB;
	Wed, 23 Dec 2026 14:11:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C70E661ED2;
	Wed, 23 Dec 2026 14:11:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 120AF1F000D9;
	Wed, 23 Dec 2026 14:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035076;
	bh=AlpGi9OU5nMjIF7AsSF8Fv6qubPxVu/1MYtljJ6coOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k+Ad3YnoOwpv9hhzk9a0AGYLjfDkULWioht2DopbrTQXgOdJk61aUGNEJq7Oo/O6i
	 H9MNn2Hdat+tymvMUNDnS14mCwx5GC1Bceh0HVSHU3vAaTDLMVmaxDWzmhAOv7U1CR
	 JQB/3/j18Kj3aaEWjVzTblwifMjeoCR5YKvCLhsM7X/sS621OC6C+jEJSFm9BkI2Ol
	 rlnsYjTNUCVW+OOGaKxBe4J1P9Wp4jGg5nAOFi7ce4zkEsz0f7uGQT0lDn8X62cPWl
	 QZBO11d7ZUO6K50RW6jjWjMWAX+jxm7UPouXrWPkWSM/9llZa+cSOsKLKaME3oQCNP
	 +CkajeLmGZF7g==
Date: Wed, 23 Dec 2026 19:41:08 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, heiko@sntech.de, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Michael Riesch <michael.riesch@collabora.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2] phy: rockchip: samsung-dcphy: select REGMAP_MMIO
Message-ID: <ayvWWuMMGWCVUG5W@debian>
References: <20261203032911.55819-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203032911.55819-1-hppiscas@163.com>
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

T24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMTE6Mjk6MTFBTSArMDgwMCwgUGVuZ3BlbmcgSG91IHdy
b3RlOgo+IFRoZSBEQ1BIWSBkcml2ZXIgY2FsbHMgZGV2bV9yZWdtYXBfaW5pdF9tbWlvKCkgYnV0
IGl0cyBLY29uZmlnIGVudHJ5Cj4gZG9lcyBub3Qgc2VsZWN0IHRoZSBNTUlPIHJlZ21hcCBiYWNr
ZW5kLiBTZWxlY3QgUkVHTUFQX01NSU8gc28gdGhhdCB0aGUKPiBiYWNrZW5kIGlzIGF2YWlsYWJs
ZSB3aGVuZXZlciB0aGUgZHJpdmVyIGlzIGVuYWJsZWQuCj4gCj4gVGhlIGlzc3VlIHdhcyBmb3Vu
ZCBieSBvdXIgc3RhdGljLWFuYWx5c2lzIHRvb2wgYW5kIG1hbnVhbGx5IHJldmlld2VkLgo+IAo+
IEZpeGVzOiBiMmExYTJhZTc4MTggKCJwaHk6IHJvY2tjaGlwOiBBZGQgU2Ftc3VuZyBNSVBJIEQt
L0MtUEhZIGRyaXZlciIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBSZXZpZXdlZC1i
eTogTWljaGFlbCBSaWVzY2ggPG1pY2hhZWwucmllc2NoQGNvbGxhYm9yYS5jb20+Cj4gU2lnbmVk
LW9mZi1ieTogUGVuZ3BlbmcgSG91IDxocHBpc2Nhc0AxNjMuY29tPgoKUmV2aWV3ZWQtYnk6IE1h
bml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRoYXNpdmFtQG9zcy5xdWFsY29tbS5j
b20+CgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqngr40g4K6a4K6k4K6+4K6a
4K6/4K614K6u4K+NCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXJvY2tjaGlwCg==
