Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3586E606A68A
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 17:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0mXRIAMV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJjAlSqb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m6hA7erOo5aRC0AXyRVgtiROc7tr8nPUI9fkqHAPA6Q=; b=0mXRIAMVjoYgkVfxjy2nVSnqc/
	ksvlaSuRvq/JzHNJNBV91UKLujWtQ5RffVbRy0h3sGDVeNk3ne+m8bgO3pfFIxTx9Q73nWvJDP64l
	PO7oI9sIeji4wUw5JwAyMe4r+LKmT9AlSxRvvBo8UFZJ0jHOJpto1mhdDo8K56a6SFD0SVIje+ciK
	vPO/tbZvfGyBSbNaqX/kgFtHqzCfmYNFj9ubYSawhIvf6uyYajRCALZDzqkvR1d8YObsAOsTBtk7r
	qMmaGPonHrYQW3YoxoAyUyDrfc425pP/IoKWnPp+6vmVKOIEVS5sUPRVmDeLFaVW6m3m6XOEXC5E6
	AOd3fe2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLYB-0000000CrVY-0THF;
	Wed, 09 Dec 2026 17:33:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLY9-0000000CrUS-2pww;
	Wed, 09 Dec 2026 17:33:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6EC7542AD4;
	Wed,  9 Dec 2026 17:33:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787061F00936;
	Wed,  9 Dec 2026 17:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837633;
	bh=Age4nQoxUEIyyVN75VHw9RdRznUoFfSLiqby24vDUDs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oJjAlSqb9go4h6PTSKcNVzf8/M0/xpprEA0CSt5QdfyEbBVBLJhBfSWjF+zsMBRNv
	 dY5Y9VxbjKZuTgsrP2rewNfbFXnN6Icq7BqgNh0teDM6s7gu2qNiez+tm6p4kglPPs
	 AHu2XcvwunlDm1VrNLSPw0HAJ/jc+cINMNm9jm/G7yyl3GLpmxrtI3kwbOa771R3hk
	 9sKQt8esC3fM8ZSH44AucZCgR3QzXPPK24mYwh1kUG3uhN13dSbEfJH/gER5lphT9h
	 Z0hpVC4Kk/53W4b0eJtnzegYfQ5IGejHxCLp7CfJOeLTqOx8GQT/W6ANTM2aE3Ksyo
	 t9d0ONo+OAEoA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: lpieralisi@kernel.org, kwilczynski@kernel.org, bhelgaas@google.com, 
 heiko@sntech.de, Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: robh@kernel.org, maz@kernel.org, pgwipeout@gmail.com, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org
In-Reply-To: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
References: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
Subject: Re: [PATCH] PCI: rockchip-dw: Fix potential stale INTx handler on
 probe failure
Message-Id: <179683762895.688010.15361759140694055216.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:48 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIFR1ZSwgMDEgRGVjIDIwMjYgMjA6Mjk6NTAgKzA4MDAsIEd1YW5nc2h1byBMaSB3cm90ZToK
PiBJZiBob3N0IGluaXRpYWxpemF0aW9uIGZhaWxzLCBwcm9iZSBjbGVhbnVwIHJlbGVhc2VzIHRo
ZSBSb2NrY2hpcAo+IGNvbnRyb2xsZXIgYnV0IGxlYXZlcyB0aGUgY2hhaW5lZCBJTlR4IGhhbmRs
ZXIgYW5kIGl0cyBkb21haW4KPiByZWdpc3RlcmVkLiBCb3RoIHJldGFpbiBwb2ludGVycyB0byB0
aGUgZnJlZWQgY29udHJvbGxlci4KPiAKPiBDbGVhciB0aGUgY2hhaW5lZCBoYW5kbGVyIGFuZCBy
ZW1vdmUgdGhlIHVudXNlZCBkb21haW4gYmVmb3JlIHJldHVybmluZwo+IHRoZSBob3N0IGluaXRp
YWxpemF0aW9uIGVycm9yLgo+IAo+IFsuLi5dCgpBcHBsaWVkLCB0aGFua3MhCgpbMS8xXSBQQ0k6
IHJvY2tjaGlwLWR3OiBGaXggcG90ZW50aWFsIHN0YWxlIElOVHggaGFuZGxlciBvbiBwcm9iZSBm
YWlsdXJlCiAgICAgIGNvbW1pdDogY2M3NDRhYTgyOWZhOTdjZDljNjk4Y2FmN2NjNmUzMjdhN2Ix
NGRlOQoKQmVzdCByZWdhcmRzLAotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCu
pOCuvuCumuCuv+CuteCuruCvjQoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
