Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F699606A691
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fy7gZ63p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BvFCtmYW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LJixSrURwBk5eALi+UQLzgXHQKg7bGKsLBT5Jyw6VzU=; b=fy7gZ63prWQQ2CFE7mToK4nmPQ
	tI8NI/9ARi8yZXgDWRnz+r1Kx2BNoZN0+g4HV4TIFIf3ErMVE5S2hBwMjZtiX7J7ABPMo4Q3iLXs5
	gViDpvI/B3ZviDyFF7UypgqdnmiXWnMxWwcT3RvQc1u5AsTpf/DwpHL/dNfJxK5fyzQjxKPNbxkgM
	SDRJJRwlF2FRJjrEhHdpVFC6BGUl5zEf/66m+kQhpNdiJ691JkpVtYAaV8a897so8Nz3BHxWKegE8
	p1ezvsGIZsPR8S4Nbw4VpUsvu+Y/fsgB+JLj9d7bcXijrgyxufp1ZA3VAtjSI6Y0d8Rn1WxMX4qSL
	opISgEjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjzX-0000000CtDj-301E;
	Wed, 16 Dec 2026 08:04:03 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjzT-0000000CtC9-3qs0;
	Wed, 16 Dec 2026 08:04:01 +0000
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:a90e:9b50:4a3b:3407])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F2072205A5E;
	Wed, 16 Dec 2026 09:03:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797408238;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d660gw6BUjXZib0iRQ/E7dv45lkCIBs1RO61TW5bTUs=;
	b=BvFCtmYWIV9GEoSwP84cw/otOUVP0repsowG1yd7Mxar1cLBfZSgQaJfY+DHsUY6nWKB5s
	/WwAzl9JVVJfTVFkuGMXk89fKV3epjmxnHR2JxdQiE6tFbOy1/sc58hMF5pFX924dIf5dB
	A5U8xEQ53aSjZ/2FyfMjEvYXtNoDwdMhkztcehEutJek8rECk31nOEgfckxlWKjsXDui8B
	y4Fbs1K4jnjavDjaqOlqja/rhJEGDeE/WuP5ubT8WTgR4Pf+6iDSwVtUj5D1qgHJ0CQf5X
	QrEH30Vcl+GPFMeJXXp6ZNvWfwUDZMVkUyqBkfdidDBZ1AfrkNlyQYrAKs49+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797408238;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d660gw6BUjXZib0iRQ/E7dv45lkCIBs1RO61TW5bTUs=;
	b=BL0KCVd5AKIApw8lNmqGOIQKVbTGiFisDDOy0Yexmy5dEdh0/SdLBFLTFsxNtOPHxPbFo7
	X81daV42ZwojIt8etCoKDaY/06nilwcwUZzSWaCuvLVLqp0xhLpRmEX5F+Tds3KGC0osHj
	ZierG/JTGQ1MIUHu43l2ZgruX14x4lW80gi3DNV51SWGON2Mxr8FyR8eG3bm5x+kP/yVi6
	a3WE1evMo6gmHzbO9GYT1LrsEdxD06R4uo55QdLZF15QN3aVr5DeyRUK2azGiFyyK1qGLB
	3VoSxBctR5lPLMBDQDmKbvReMdsT2y5/+d5vSVNU0tCBRdl1+8xTua2G96TpFw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797408238; a=rsa-sha256;
	cv=none;
	b=H4Pk1FA/QFGH/rg2RbKgmBRGBuiN5rN/tpVoTazlNCsT2C+t9oytMpcQJvQV9zI4BDtyM4
	6dgZ//97ReOsMAvTNvOXL6fG9+FyYp05mRSqVYPn2/HwvI2BzsGKdhqYmk4L5rT+F23cvO
	cegYWCNxlWEP1Rp63u8g3LY8hCZ42kek8//WStMS1bnlivjPBfW0ZemYqEN2ACVkMFl3zk
	LJaBBmtNlS/zbiLvBsUFK7K4h9mIoRIzEhtzZzlyQotfmJ838g9EeU0gnAZuoz7nB8rLvu
	nKfXUBXhGovNTtphnj5xn+OhWVPtf5ExEfl2ZN0RIHcF+L04Mi/79jbgmgHYfw==
From: Freimut Diener <f.diener@pengutronix.de>
To: Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@linux.intel.com>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
In-Reply-To: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
Date: Wed, 16 Dec 2026 09:03:57 +0100
Message-ID: <87a4m5tzwy.fsf@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_000400_109249_15CC8369 
X-CRM114-Status: GOOD (  17.10  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRGksIERleiAxNSwgMjAyNiBhdCAxMjo0Nzo0MyArMDEwMCwgSGVpa28gU3TDvGJuZXIgd3Jv
dGU6Cj4gQW0gRGllbnN0YWcsIDE1LiBEZXplbWJlciAyMDI2LCAxMjoyMzoxMiBNaXR0ZWxldXJv
cMOkaXNjaGUgTm9ybWFsemVpdCBzY2hyaWViIENoZW4tWXUgVHNhaToKPj4gT24gVHVlLCBEZWMg
MTUsIDIwMjYgYXQgNzoxN+KAr1BNIEZyZWltdXQgRGllbmVyIDxmLmRpZW5lckBwZW5ndXRyb25p
eC5kZT4gd3JvdGU6Cj4+ID4KPj4gPiBSZW1vdmUgdGhlIERNQSBwcm9wZXJ0aWVzIGluaGVyaXRl
ZCBmcm9tIHRoZSBTb0MgZGV2aWNlIHRyZWUKPj4gPiB0byBhdm9pZCB1bm5lY2Vzc2FyeSBETUEg
c2V0dXAgZm9yIHRoZSBkZXNpZ25hdGVkIHNlcmlhbCBjb25zb2xlLgo+PiA+Cj4+ID4gVUFSVDIg
aXMgcm91dGVkIHRvIHRoZSBkZWJ1ZyBVQVJUIHBpbnMgb24gdGhlIEdQSU8gaGVhZGVyIG9mCj4+
ID4gdGhlc2UgYm9hcmRzIGFuZCBzZWxlY3RlZCBhcyB0aGUgc2VyaWFsIGNvbnNvbGUgdmlhIHRo
ZQo+PiA+IHN0ZG91dC1wYXRoIHByb3BlcnR5IGluIHRoZSBjaG9zZW4gbm9kZS4KPj4gPgo+PiA+
IFRoZSA4MjUwIGRyaXZlciBkZWxpYmVyYXRlbHkgZGlzYWJsZXMgRE1BIGZvciBrZXJuZWwgY29u
c29sZQo+PiA+IHBvcnRzLCByZXN1bHRpbmcgaW4gdGhlIGZvbGxvd2luZyB3YXJuaW5nIGR1cmlu
ZyBib290IG9uIHRoZQo+PiA+IFJPQ0sgNVQ6Cj4+ID4KPj4gPiAgIGR3LWFwYi11YXJ0IGZlYjUw
MDAwLnNlcmlhbDogZm9yYmlkIERNQSBmb3Iga2VybmVsIGNvbnNvbGUKPj4gCj4+IFlvdSBhcmUg
cHVzaGluZyB0aGUgb3BlcmF0aW5nIHN5c3RlbSdzIGRlY2lzaW9uIGludG8gdGhlIGRldmljZSB0
cmVlLgo+PiBEb2Vzbid0IHNlZW0gcmlnaHQuCj4KPiBZZWFoLCB0aGUgZGVzY3JpcHRpb24gaXMg
YWJvdXQgYSBrZXJuZWwtaXNzdWUgdGhhdCBpcyBub3QgaGFyZHdhcmUKPiByZWxhdGVkLgoKVGhh
bmtzIGZvciB0aGUgZmVlZGJhY2suCgpJZiBzZXJpYWw4MjUwX2RvX3N0YXJ0dXAoKSBpcyB0aGUg
YXBwcm9wcmlhdGUgcGxhY2UgdG8gZGVjaWRlIGFnYWluc3QKdXNpbmcgRE1BIGZvciBjb25zb2xl
IHBvcnRzLCB0aGlzIHNlZW1zIHRvIGJlIGV4cGVjdGVkIGRyaXZlciBiZWhhdmlvdXIKYW5kIG5v
dCBhbiBpbmRpY2F0aW9uIG9mIGEgcHJvYmxlbSBvciBtaXNjb25maWd1cmF0aW9uLgoKV291bGQg
aXQgbWFrZSBzZW5zZSB0byBkZW1vdGUgdGhlIGNvbnNvbGUgbWVzc2FnZSB0byBpbmZvIGxldmVs
IHdoaWxlCnJldGFpbmluZyB0aGUgd2FybmluZyBmb3IgRE1BIGNoYW5uZWwgYWNxdWlzaXRpb24g
ZmFpbHVyZXM/CgpUaGlzIHdvdWxkIHN0aWxsIGluZm9ybSB0aGUgdXNlciBvZiB0aGUgZGVsaWJl
cmF0ZSBkZWNpc2lvbiB0bwpkaXNhYmxlIERNQSB3aXRob3V0IGVtaXR0aW5nIGEgd2FybmluZyBv
biBhIGNvcnJlY3RseSBjb25maWd1cmVkCnN5c3RlbS4KCkJlc3QsCkZyZWltdXQKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1h
aWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
