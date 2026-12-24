Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21496606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 12:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QgYFwzIg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fHsvtAFs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Mime-Version:
	From:Cc:Subject:To:Message-Id:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iCKBUqAOGc0JJ5seYx1P9W9CFez8jXOz+ohF1EIVNAA=; b=QgYFwzIgXGSeqttCG0kQ5qVyvT
	qtoW2eyhCBZzbY6nq/HvUiUgJXYSdMOxe/MgDYkg5X9t4A8x6pOO77zrZ+PzgQVqU8NyuF6nRqt3V
	OohlDH8Uc5bIWmZLz/pnbcdc+ArbNNx4Dbq/lj1dxWuCMbgFXX031gyXTq+KWfpEaxx7RYRcxw2AN
	Ny30bF1awqtOue9GZKPZAdMOuRirVvu2WiEHSC6vw9xNoDrE8J8ig1W4ABhu82j5gA3R84UFpndJy
	QO7kGPo9jHfiCw1v6Gw91nqLDuRYneiTqYnOdCe8dUQeMwxejbLOD2owsAkvFOB2qrj6tOWxxKD0R
	vxzj3E7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghew-0000000F1oo-3JFt;
	Thu, 24 Dec 2026 12:11:02 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghet-0000000F1nz-3qn6
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 12:11:01 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C37504E41A44;
	Thu, 24 Dec 2026 12:10:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8847B604ED;
	Thu, 24 Dec 2026 12:10:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 65F6D103C13C8;
	Thu, 24 Dec 2026 13:10:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798114254; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=B3YqMgFIjnBFZmRItPqepDOisIf57nSLhPtT7IKUl0o=;
	b=fHsvtAFsg66XWJdnNSV1Ndp4W7TUy7mprqIEDv5c4weqLuPSant/OU7HJubVVPS79DecOO
	dK9qULnQl/w9tPzMqubq2o4xHAh/1aoNop5/xC0Xy1C9JN/FJWJsI42vGWmQ+gIHvGKAp8
	gMiH7VuEmJXabvZax+SqjVrNYlvycGHi8W6RmzqgTBhAiHEw31NZvguux0F1YIaaUMEai6
	4gOVWoZnQ7c2XY93Nja+I00pNpQEY67SA0x9Sl/8tgBi2RcqBAOLmk1WK/H9A2nLAyqoJQ
	8l+Zydi2tgiCkAwWbxOzue8mPkLn3QjDebsldWvTLCWh8rP7z4Bxb5rNJw7WzQ==
Date: Thu, 24 Dec 2026 13:10:47 +0100
Message-Id: <DNSYAXUFVX3H.3VID7KTMYRQDV@bootlin.com>
To: "Vant0m" <vantom@protonmail.ch>, "Daniel Bozeman" <daniel@orb.net>
Subject: Re: [PATCH 1/2] pmdomain/rockchip: skip QoS operations for
 idle-only domains
Cc: "Jonas Karlman" <jonas@kwiboo.se>, "Shawn Lin"
 <shawn.lin@rock-chips.com>, "finley.xiao@rock-chips.com"
 <finley.xiao@rock-chips.com>, "Ulf Hansson" <ulfh@kernel.org>, "Heiko
 Stuebner" <heiko@sntech.de>, =?utf-8?q?Alexis_Lothor=C3=A9?=
 <alexis.lothore@bootlin.com>, "linux-pm@vger.kernel.org"
 <linux-pm@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
From: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <G8-TLDaldDaTO-Pj_cGftoKbL9bUhh-e__rNgwAlmWy84F9ns8v3MogyunVsnY5_wiv1O-9SuMzX8dUjJbZM6fuvhrNhClKBcxgygxM0w9o=@protonmail.ch>
In-Reply-To: <G8-TLDaldDaTO-Pj_cGftoKbL9bUhh-e__rNgwAlmWy84F9ns8v3MogyunVsnY5_wiv1O-9SuMzX8dUjJbZM6fuvhrNhClKBcxgygxM0w9o=@protonmail.ch>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_041100_091758_EC3D6946 
X-CRM114-Status: GOOD (  14.45  )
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

SGkgYWxsLAoKT24gVHVlIERlYyA4LCAyMDI2IGF0IDY6MTEgUE0gQ0VULCBWYW50MG0gd3JvdGU6
Cj4gSGkgRGFuaWVsLCBhbGwsCj4KPiBPbiBUdWUsIDI4IEFwciAyMDI2IDAxOjMyOjE3ICswMDAw
LCBEYW5pZWwgQm96ZW1hbiB3cm90ZToKClsuLi5dCgo+IEFsZXhpcyBMb3Rob3LDqSAoQ2MnZWQp
IHJlcG9ydGVkIHRoZSBzYW1lIGZhdWx0IG9uIHY3LjMuNSBpbiBOb3ZlbWJlcjoKPiBodHRwczov
L2xvcmUua2VybmVsLm9yZy9saW51eC1yb2NrY2hpcC9ETjFTVTBWQ1ZGWDYuSU1OSUlBM0k2TjRF
QGJvb3RsaW4uY29tLwoKVGhhbmtzIFN5bHZhaW4gZm9yIGluY2x1ZGluZyBtZSBpbiB0aGlzIHRo
cmVhZCwgSSBkZWZpbml0ZWx5IG1pc3NlZCBpdAp3aGVuIGludmVzdGlnYXRpbmcgdGhpcyBpc3N1
ZS4KClsuLi5dCgo+IEkgZG9uJ3Qga25vdyB3aGljaCBvZiBwYXRjaCAxIGFuZCBKb25hcydzIGNo
YW5nZSBpcyB0aGUgYmV0dGVyIGZpeDsKPiB0aGF0IGlzIGZvciB5b3UgdG8ganVkZ2UuIEkgbW9z
dGx5IHdhbnRlZCB0byBzYXkgdGhhdCBhIFplcm8yIHdpdGgKPiB0aGUgbWFpbmxpbmUgRFQgbm93
IG5lZWRzIG9uZSBvZiB0aGVtLCBhbmQgdGhhdCBib3RoIHdvcmsgaGVyZS4gSWYgYQo+IG5ldyB2
ZXJzaW9uIGNvbWVzLCBJJ2xsIGdsYWRseSB0ZXN0IGl0IG9uIGJvdGggYm9hcmRzOiBhZnRlciB0
aGUgbGFzdAo+IGZldyB3ZWVrcywgdGhleSBhcmUgdXNlZCB0byBpdC4KClNhbWUgYXMgU3lsdmFp
biwgdGhpcyBpc3N1ZSBoYXMgYmVlbiBib3RoZXJpbmcgbWUgZm9yIG1hbnkgbW9udGhzLCBzbwpJ
J2QgYmUgdmVyeSBnbGFkIHRvIHNlZSBhIGZpeCBtZXJnZWQgZm9yIHRoaXMgaXNzdWUsIGFzIGl0
IGN1cnJlbnRseQpjb21wbGV0ZWx5IHByZXZlbnRzIG15IHBsYXRmb3JtIGZyb20gYm9vdGluZy4K
CkkganVzdCBwdWxsZWQgbGludXgtNy40LnkgYW5kIHRlc3RlZCBib3RoOgotIHRoZSB0d28gb3Jp
Z2luYWwgcGF0Y2hlcyBmcm9tIHRoaXMgdGhyZWFkCi0gdGhlIHNtYWxsIEdFTlBEX0ZMQUdfTk9f
U1RBWV9PTiB0dW5pbmcgZnJvbSBKb25hcyAoKyB0aGUgYWRkaXRpb25hbAogIGNvbnRpbnVlIG9u
IEVQUk9CRV9ERUZFUiBmcm9tIERhbmllbCwgb3RoZXJ3aXNlIEkgZ2V0IHRoZSBzYW1lIGNyYXNo
KQoKQW5kIGJvdGggdmVyc2lvbnMgYWxsb3cgbWUgdG86Ci0gYm9vdCBteSBuYW5vcGktemVybzIg
c3VjY2Vzc2Z1bGx5Ci0gbWFrZSBhIFVTQiB3aXJlbGVzcyBhZGFwdGVyIHByb2JlIGFuZCBjb25u
ZWN0IHRvIG15IGhvbWUgcm91dGVyCgpTbyBmb3IgZWl0aGVyIG9uZSBzb2x1dGlvbiBvciB0aGUg
b3RoZXIsIG9uIHRvcCBvZiBMaW51eCA3LjQuMDoKClRlc3RlZC1ieTogQWxleGlzIExvdGhvcsOp
IDxhbGV4aXMubG90aG9yZUBib290bGluLmNvbT4KClRoYW5rcywgYW5kIG1lcnJ5IGVuZCBvZiB5
ZWFyLApBbGV4aXMKCj4gRm9yIGJvdGggcGF0Y2hlcywgYXMgcmViYXNlZCBvbiB2Ny4zLjc6Cj4g
VGVzdGVkLWJ5OiBTeWx2YWluIExFIEZMT0NIIDx2YW50b21AcHJvdG9ubWFpbC5jaD4KPgo+IFRo
YW5rcywKPiBTeWx2YWluCgotLSAKQWxleGlzIExvdGhvcsOpLCBCb290bGluCkVtYmVkZGVkIExp
bnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1h
aWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
