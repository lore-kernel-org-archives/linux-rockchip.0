Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D285606A31C
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 17:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0csZZjKE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=m1XuqUWe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d6w5WQEcEEecf6KXGDouKJQ78J0ek8UEaE5YtBdvvqo=; b=0csZZjKEnozu6T8/HRNua+jZ69
	b5+iOXa+uUFo4+L5mZYmmqQKjC0YRc2N151QDDLHCThhMGr8iEH2fuAeC8lksdYPNcR3fFnkZOZ0/
	mMMd/ttSLLxrmyZ9nredXQRCnP1W8dqRywSipxzfuKceqM+77z6wUPaN4h9z33fqugcz7ZkL4CbiU
	14fqW4G031jhDa2cQlKl8rnQdwtdj5Fzeecyv2oeRiCVcRek26DbZPLruGLD8kPrnnoZSxDBGZNW5
	wfJhICsBiOHGrDsGYPQL3xP+YaV24/VW6akclYe8hdSl60Yf2ePiGtDD+YmsdDbIjd7eJ4r1FY8/2
	s53Aw5Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiW7-00000002IEa-3L0K;
	Sun, 29 Nov 2026 17:16:47 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiVr-00000002I96-0Uyb;
	Sun, 29 Nov 2026 17:16:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=afawuhb5iC6E3aec1Xe6RASZ1RJcYkWgtKKGdXe1p+8=; b=m1XuqUWeuNf2oVqk9AwNxdbNHn
	pPdFlYKoglI31yhIh5EtX7SFTu9XrUwqwQBoUcClImyfplxmT47ZmErebv2W/zp0qNbdDGi6dWfdA
	mOw6sMjvFwjpFjvMtEUKB1rRW71/Ba9cwWxt1MkS24lvENuDWWIVt2xttFVRatEAaNt13hWamS3HE
	W9ZwwgFThQ22f+Iu8s+/E1WQ7AGEgCPwiZAQsSg68bV7Gu04+CwCWV55VBV1yQ0xdVrD9IC8biDEa
	PSpcZ47Po73nx8HUhs7Vf3mYqXBhZQCT4wOHdC1DsiYFUW3c9UgT8QaIEeUkBjELIQ3sP8xUVl5kf
	tuIEkoAQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, aiyengar1990@gmail.com
Cc: Pranjal Shrivastava <praan@google.com>,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Finley Xiao <finley.xiao@rock-chips.com>,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject: Re: [PATCH v4 2/3] iommu/arm-smmu-v3: Enable an optional clock
Date: Sun, 29 Nov 2026 18:16:24 +0100
Message-ID: <pgU2399uR3Civ5ZQ_X0oqA@sntech.de>
In-Reply-To: <20261126-smmu-v3-pcie-pd-v4-2-c340c2dbd1d2@gmail.com>
References: <20261126-smmu-v3-pcie-pd-v4-0-c340c2dbd1d2@gmail.com>
 <20261126-smmu-v3-pcie-pd-v4-2-c340c2dbd1d2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_091631_176113_E2BF02D8 
X-CRM114-Status: UNSURE (   8.31  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRG9ubmVyc3RhZywgMjYuIE5vdmVtYmVyIDIwMjYsIDEwOjU0OjE0IE1pdHRlbGV1cm9ww6Rp
c2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQXJ1biBJeWVuZ2FyIHZpYSBCNCBSZWxheToKPiBGcm9t
OiBBcnVuIEl5ZW5nYXIgPGFpeWVuZ2FyMTk5MEBnbWFpbC5jb20+Cj4gCj4gT24gdGhlIFJLMzU4
OCB0aGUgUENJZSBTTU1VJ3MgY2xvY2sgaXMgZ2F0ZWQgYXMgdW51c2VkIHdoZW4gbm8gUENJZQo+
IGNvbnRyb2xsZXIgaG9sZHMgaXQsIGFuZCB0aGUgQ1IwIHdyaXRlIGF0IHNodXRkb3duIHRoZW4g
aGFuZ3MuIEVuYWJsZQo+IHRoZSBjbG9jayBmcm9tIHRoZSBmaXJtd2FyZSBub2RlLCBpZiBhbnks
IHdoaWxlIHRoZSBkcml2ZXIgaXMgYm91bmQuCj4gCj4gU2lnbmVkLW9mZi1ieTogQXJ1biBJeWVu
Z2FyIDxhaXllbmdhcjE5OTBAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IEhlaWtvIFN0dWVibmVy
IDxoZWlrb0BzbnRlY2guZGU+CgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcm9ja2NoaXAK
