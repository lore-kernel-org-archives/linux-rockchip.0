Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE766606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 03:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YAjav1zZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=H7YngGGQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vF5lczNh4+UrMx4uVTbLrB2zDTIAqf4Z1OpTAmY8sDM=; b=YAjav1zZLQdyalgiQE33wIXG9+
	vRjrFHK48RkK9dDNVb9VOqO2+ZiEFtET9kxsdfku8fY5NUrvjooRfVbZdA1aNFvFA/zCGbFcBw67d
	/2LG84N+dQCe+yhi5ikTisFWAcnsOlr2Rj7g1qAX0hj0p6YZKHT8msh+c8f1EZl93TiJZ8fsqnm7G
	aXq/hHmIyE/hP2eIhspzbfbH1uLyoWB5Jab5hgj2HHOTtkgD3DjaEreFqTJqRmteiUJ2qlim4kx04
	T9SxgpGrV4O0tlTruJDIOXBthqD/kR+FwEI2A2rlcOUKku1Thb+uFwWG9L55V7x3bbtfWzbI+QnUb
	m0bZ757g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwMD-000000065dM-3GpG;
	Mon, 14 Dec 2026 03:04:09 +0000
Received: from mail-m60109.netease.com ([210.79.60.109])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwM9-000000065b3-2mMn
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 03:04:08 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70c6e5c61;
	Mon, 14 Dec 2026 11:03:59 +0800 (GMT+08:00)
Message-ID: <c053a15c-8da4-417d-a6fd-ff1628f3d781@rock-chips.com>
Date: Mon, 14 Dec 2026 11:03:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
 Qiang Yu <qiang.yu@oss.qualcomm.com>, linux-rockchip@lists.infradead.org,
 Jingoo Han <jingoohan1@gmail.com>
Subject: Re: [PATCH] PCI: dwc: Fix uninitialized pre_pos in
 dw_pcie_remove_ext_capability()
To: Ja Mozart <zhangtao.ma@rock-chips.com>,
 Manivannan Sadhasivam <mani@kernel.org>
References: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
X-HM-Tid: 0aa27281cedb03a4kunm3aa6c9603f05b2
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ00fVkkYGklCSUkdQhkfQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=H7YngGGQqJw5LQYfjJuskkmi47kfKQA3Spv26eE1lgu/kHm82ETjlw1gWToMAvaqA75soeur1GnValdY57JjD8a58e0gHj3KEHb3YJvTHwnr5I+bTCDuDaelkLXOtQeiCiCzCbuLgZcYwgdvBqzLpxJvr3WIBQcORvVOZ4kQ1zI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=J3RvpNDyOPvlo0u7j47MR0T4StW7iZzUJfAMfHtCgrM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_190406_236622_CB453025 
X-CRM114-Status: GOOD (  15.93  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmEsCgrlnKggMjAyNi8xMi8xNCDmmJ/mnJ/kuIAgMTA6NTIsIEphIE1vemFydCDlhpnpgZM6
Cj4gUENJX0ZJTkRfTkVYVF9FWFRfQ0FQKCkgc3RvcmVzIHRoZSBwcmVjZWRpbmcgY2FwYWJpbGl0
eSBwb3NpdGlvbiB0aHJvdWdoIGEKPiB1MTYgcG9pbnRlcjoKPiAKPiAJKih1MTYgKilwcmV2X3B0
ciA9IF9fcHJldl9wb3M7Cj4gCj4gYnV0IGR3X3BjaWVfcmVtb3ZlX2V4dF9jYXBhYmlsaXR5KCkg
ZGVjbGFyZXMgcHJlX3BvcyBhcyBpbnQuICBPbmx5IHRoZSBsb3cKPiAxNiBiaXRzIGdldCBpbml0
aWFsaXplZCwgdGhlIHVwcGVyIDE2IGJpdHMga2VlcCB3aGF0ZXZlciB3YXMgb24gdGhlIHN0YWNr
LAo+IGFuZCB0aGF0IGdhcmJhZ2UgaXMgbGF0ZXIgdXNlZCBhcyBhIERCSSByZWdpc3RlciBvZmZz
ZXQ6Cj4gCj4gCXByZV9oZWFkZXIgPSBkd19wY2llX3JlYWRsX2RiaShwY2ksIHByZV9wb3MpOwo+
IAo+IHdoaWNoIGNhbiByZWFkIGZyb20gYW4gdW5tYXBwZWQgYWRkcmVzcyBhbmQgY3Jhc2g6Cj4g
Cj4gICAgVW5hYmxlIHRvIGhhbmRsZSBrZXJuZWwgcGFnaW5nIHJlcXVlc3QgYXQgdmlydHVhbCBh
ZGRyZXNzIGZmZmY4MDAwOWJkMTAxNDgKPiAgICAuLi4KPiAgICBkd19wY2llX3JlYWQKPiAgICBk
d19wY2llX3JlbW92ZV9leHRfY2FwYWJpbGl0eQo+ICAgIHJvY2tjaGlwX3BjaWVfZXBfaW5pdAo+
ICAgIGR3X3BjaWVfZXBfaW5pdF9yZWdpc3RlcnMKPiAKPiBEZWNsYXJlIHByZV9wb3MgKGFuZCBj
YXBfcG9zKSBhcyB1MTYgc28gdGhlIHdob2xlIHZhcmlhYmxlIGlzIGluaXRpYWxpemVkCj4gYnkg
dGhlIG1hY3JvLCBhcyBhbHJlYWR5IGRvbmUgaW4gZHdfcGNpZV9yZW1vdmVfY2FwYWJpbGl0eSgp
IGZvciB0aGUKPiBzdGFuZGFyZCBjYXBhYmlsaXR5IHBhdGguCj4gCj4gRml4ZXM6IDAxODM1NjJm
MWU4MiAoIlBDSTogZHdjOiBBZGQgbmV3IEFQSXMgdG8gcmVtb3ZlIHN0YW5kYXJkIGFuZCBleHRl
bmRlZCBDYXBhYmlsaXR5IikKClRoYW5rcyBmb3IgdGhlIHBhdGNoISBJdCBmaXhlcyB0aGUgcmVw
b3J0ZWQgcHJvYmxlbSB3ZSBzYXcgbGFzdCB3ZWVrLgoKUmV2aWV3ZWQtYnk6IFNoYXduIExpbiA8
c2hhd24ubGluQHJvY2stY2hpcHMuY29tPgpUZXN0ZWQtYnk6IFNoYXduIExpbiA8c2hhd24ubGlu
QHJvY2stY2hpcHMuY29tPgoKPiBTaWduZWQtb2ZmLWJ5OiBKYSBNb3phcnQgPHpoYW5ndGFvLm1h
QHJvY2stY2hpcHMuY29tPgo+IC0tLQo+ICAgZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNp
ZS1kZXNpZ253YXJlLmMgfCAzICsrLQo+ICAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygr
KSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BjaS9jb250cm9sbGVy
L2R3Yy9wY2llLWRlc2lnbndhcmUuYyBiL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaWUt
ZGVzaWdud2FyZS5jCj4gaW5kZXggNDRmODEyNWI5MjUxLi42MDk5ZTI5Y2FkYzAgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1kZXNpZ253YXJlLmMKPiArKysg
Yi9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLWRlc2lnbndhcmUuYwo+IEBAIC0yNjUs
NyArMjY1LDggQEAgRVhQT1JUX1NZTUJPTF9HUEwoZHdfcGNpZV9yZW1vdmVfY2FwYWJpbGl0eSk7
Cj4gICAKPiAgIHZvaWQgZHdfcGNpZV9yZW1vdmVfZXh0X2NhcGFiaWxpdHkoc3RydWN0IGR3X3Bj
aWUgKnBjaSwgdTggY2FwKQo+ICAgewo+IC0JaW50IGNhcF9wb3MsIG5leHRfcG9zLCBwcmVfcG9z
Owo+ICsJdTE2IGNhcF9wb3MsIHByZV9wb3M7Cj4gKwlpbnQgbmV4dF9wb3M7Cj4gICAJdTMyIHBy
ZV9oZWFkZXIsIGhlYWRlcjsKPiAgIAo+ICAgCWNhcF9wb3MgPSBQQ0lfRklORF9ORVhUX0VYVF9D
QVAoZHdfcGNpZV9yZWFkX2NmZywgMCwgY2FwLCAmcHJlX3BvcywgcGNpKTsKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWls
aW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
