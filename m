Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE34606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 27 Dec 2026 14:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s9dha+HS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xM3M0Aip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p4oeEhYEIZCy8kVjZJz3dmZso6x96chMcFCqFVWQloQ=; b=s9dha+HSFJjWv34VR8EQvR+BFx
	YjH4BwSoSCOxKuOd2Bc0OdoEv76vKCMsMdZ25kuHehsm/XZT8DXvSvf9aFr6/ADAWr+EucKRNpDqe
	u+AovCht4POhcfaL3ejqllJSdGT7Z7g9jsw5WoMKEXIRN7Yj/bJJS/lDwv6Vr2/ZDbopS0qVlQ924
	47UC3NasYg8sxHwDfc6LOSJt/X2UyMnyiE2gMCulQKlezg2KbNx12ROa5tZeO1Is6t241hWhJERXP
	BjaJuTDddv1dy7/Ctdyne1uVp7yUENO77Y1PTVz3RIF96eq63geH0F/kQPNWYLrOGg6ySnAc1Q5Yo
	t6//hrLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhp54-00000000l0z-2Tsg;
	Sun, 27 Dec 2026 14:18:38 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhp51-00000000l0Y-2xBn;
	Sun, 27 Dec 2026 14:18:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=9fYqv1wSbuI3eg+1kZ077YCBVl3qX75s1EQKAr2pjA0=; b=xM3M0AipqkniCpeB6LS77yLJt2
	IuLpC5ObMCUk8h7PUTuAKdc1hcnc/axMIHNMOHFICopkpwNKgCLfKFMUNm3mwdWhweYYLhEaTf0BA
	WwO7caKoIx/1rmKLClUKEJdRxmP4Ky6OQjDfUFAfLXwQMDqnmR/qyShVDT8W5t4KA7N/Fwq5aNg5L
	pjQuizgfh+3JVbD9QwNCWuOH9KA6E5ifjcfAd7K/MfkIx0JGbtH85+4vck9jgmMyGfXuumUoXM2MO
	FjLHdF7wkEui2NXAeImtkug6BJ2TfXlYAkLHnV5+6xQ1oylhQaJPhr/S5bt4zp6wM5LXQE6H9tpxN
	X2DsyNnQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org,
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Sugar Zhang <sugar.zhang@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 cassiogabrielcontato@gmail.com, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bui duc phuc <phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only
 mode on sync failure
Date: Sun, 27 Dec 2026 15:18:17 +0100
Message-ID: <F9tUe_UBTYuvqZyeu4I4tA@sntech.de>
In-Reply-To: <20261223125105.4862-2-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
 <20261223125105.4862-2-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_061835_742465_CF651485 
X-CRM114-Status: UNSURE (   8.13  )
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gTWl0dHdvY2gsIDIzLiBEZXplbWJlciAyMDI2LCAxMzo1MTowMyBNaXR0ZWxldXJvcMOkaXNj
aGUgTm9ybWFsemVpdCBzY2hyaWViIHBodWNkdWMuYnVpQGdtYWlsLmNvbToKPiBGcm9tOiBidWkg
ZHVjIHBodWMgPHBodWNkdWMuYnVpQGdtYWlsLmNvbT4KPiAKPiBJZiByZWdjYWNoZV9zeW5jKCkg
ZmFpbHMgZHVyaW5nIHJ1bnRpbWUgcmVzdW1lLCB0aGUgZHJpdmVyIGRpc2FibGVzIG1jbGsKPiBh
bmQgcmV0dXJucyBhbiBlcnJvci4gSG93ZXZlciwgcmVnbWFwIGNhY2hlLW9ubHkgbW9kZSBpcyBu
b3QgcmUtZW5hYmxlZC4KPiAKPiBSZS1lbmFibGUgY2FjaGUtb25seSBtb2RlIGluIHRoZSBlcnJv
ciBwYXRoIHNvIHN1YnNlcXVlbnQgcmVnaXN0ZXIKPiBhY2Nlc3NlcyB1c2UgdGhlIGNhY2hlIGlu
c3RlYWQgb2YgYWNjZXNzaW5nIGhhcmR3YXJlIHdoaWxlIG1jbGsgYXJlCj4gZGlzYWJsZWQuCj4g
Cj4gRml4ZXM6IGYwNDQ3ZjZjYmIyMCAoIkFTb0M6IHJvY2tjaGlwOiBpMnM6IHJlc3RvcmUgcmVn
aXN0ZXIgZHVyaW5nIHJ1bnRpbWVfc3VzcGVuZC9yZXN1bWUgY3ljbGUiKQo+IFNpZ25lZC1vZmYt
Ynk6IGJ1aSBkdWMgcGh1YyA8cGh1Y2R1Yy5idWlAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IEhl
aWtvIFN0dWVibmVyIDxoZWlrb0BzbnRlY2guZGU+CgoKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGlu
dXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
