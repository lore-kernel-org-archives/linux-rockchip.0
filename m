Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838D5606A32F
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 11:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iJJkNZ9r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gihU1/7B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qnUNnOQMPeVSCApJtFTspWKOAZPgbEj2O1tDEEj/DlQ=; b=iJJkNZ9rRaewWSAgwLVhuX5JgU
	LDy/ntbsROSHSWCP5h9Qm1GnqtySSQJTYi3C4EthvtkOqPodwfNLSUvqv5UNu30zH913aDLhNGLyg
	m5W1AyzqDIumMXnwIHTnnEbqySqF00ZRWpNIkEXwtVZvTag0TOORD2uQCs7dION61gSmMZnIC7ZB9
	CC1srAOUYy2nG0h857fCDD3HuLZsOo71c8IRv2OB8H0DqkOUaSmdJK9Josq4yEeW6t+Ilsg9f7Qg+
	X0PJvbgxfCDlijsmk+IB60OfkuLWTzeJB9HiqryQ3PRkCYC9m1smJZkZfheiwTSwl6A8JwsSwLzDp
	NQMjEWTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9rt-0000000GcuX-0K7E;
	Thu, 17 Dec 2026 11:41:53 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9rp-0000000GcsM-3ijQ;
	Thu, 17 Dec 2026 11:41:51 +0000
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:b1aa:19a7:7038:191f])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 38A402004F0;
	Thu, 17 Dec 2026 12:41:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797507706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Us/LtKWqM9Py2uMe7mPhyfH0ILDMi7i0+31qscTLdhc=;
	b=gihU1/7Bnw952XH0ysFzzPWEK6qKw4qHydSCU7mJhtj/9OiOFaP20bgBh1BJI7VvH2mdER
	iRX+Dz7ThY3Aqo/7+7ykYOeJE/UK+w3fI2IngtvvAiPhb+CObmZdUDxsKjMILdMPckNjmI
	BLw44fh/hM7lExXTTW7dySzpzJWRrVlRNlAyo4hx6vOsNoPCS3n9H2rnUIRunXjmvJZA3S
	XKJwZd+IU5Kl50Ys5CWs1c5NvyxoyZMME0cExyKUOAgiHqAw1AODVAzXYnpcRMe21boye4
	8Z57smAfqdD6lrSZf/DAJ8L1z6ITgfTLatWRj69QPftRMlveMT+PtIoIawaemw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797507706; a=rsa-sha256;
	cv=none;
	b=VqUREd6jut098I2BUfwHSr6X6v1D+BTqaUYFH++sKuwP5DmxhxJUVlEabdcHHxKBD1g/l8
	x+GcrmBKcW92lfTFf3M1zSdCjuUlTspa/kH1GkpakkeNQRxd+yxiKQY8CtzMK0IBCSgwzN
	eoRge+rc0D7NXISoYyungtbGKuaclSVRCnVydkn/JPlhR+PIEDmQ14pe/xKbFEAx8TdLld
	a7pkHXHslcU4sAAv2DjAv6aR81FtaEFPyIdEAI1XF9XYTAy0nx0tRWLlY+5INzsE5C6Bol
	O1cxRfpYbi2vSgZtKts0pqJh3olvlRws9CikmjupcYJlrHRk1yCpe4+iODmUnw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797507706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Us/LtKWqM9Py2uMe7mPhyfH0ILDMi7i0+31qscTLdhc=;
	b=WCY+z+vBQ5JeBvUtdXwK5xrRWiRJ7qON1fRI6jIgSxf2NsDOTYiuN29/9dYS6k1BiNyhvG
	24dgXI/qnpOh9Yx6y16qEaVI0+5ihOqmLzVpq13HRVfK/FZ2WTtE81Ecm9VUoz+LnI9vAR
	OGQtmRGhHvD1dQ2I9+m2Md1a8PvCes04ne/O+V5kZeGQTtCuV4robLx1kwH9bFtxa7qhnq
	+uA+wQcGs9doQeM9g2SA5wgNxXCXnt3BLDN82eIWvicTe0n1hynDTlErwkGI6uRTWrcu6u
	LutC2M0j7APf158lbLje8OBPuk8DLe5M+GELmgMXKQI3Jjpl9WCIYGegMekVew==
From: Freimut Diener <f.diener@pengutronix.de>
To: wens@kernel.org
Cc: Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Rob Herring
 <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@linux.intel.com>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
In-Reply-To: <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de> <87a4m5tzwy.fsf@pengutronix.de>
 <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
Date: Thu, 17 Dec 2026 12:41:45 +0100
Message-ID: <877bh8t9qe.fsf@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_034150_070948_2F59149B 
X-CRM114-Status: GOOD (  12.34  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTWksIERleiAxNiwgMjAyNiBhdCAwNDoxOToxMCArMDgwMCwgQ2hlbi1ZdSBUc2FpIHdyb3Rl
Ogo+IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0IDQ6MDTigK9QTSBGcmVpbXV0IERpZW5lciA8Zi5k
aWVuZXJAcGVuZ3V0cm9uaXguZGU+IHdyb3RlOgo+Pgo+PiBXb3VsZCBpdCBtYWtlIHNlbnNlIHRv
IGRlbW90ZSB0aGUgY29uc29sZSBtZXNzYWdlIHRvIGluZm8gbGV2ZWwgd2hpbGUKPj4gcmV0YWlu
aW5nIHRoZSB3YXJuaW5nIGZvciBETUEgY2hhbm5lbCBhY3F1aXNpdGlvbiBmYWlsdXJlcz8KPj4K
Pj4gWy4uLl0KPgo+IEkgd291bGQgZ28gZnVydGhlciBhbmQgYWxzbyBkZW1vdGUgdGhlIERNQSBj
aGFubmVsIGZhaWx1cmUgbWVzc2FnZSB0bwo+IGluZm8gbGV2ZWwuIFRoZXJlIGFyZSBwbGF0Zm9y
bXMgd2l0aCBkdy1hYnAtdWFydCB0aGF0IHNob3VsZCBoYXZlIERNQQo+IGJ1dCBkb24ndCBoYXZl
IGl0IHdpcmVkIHVwIGR1ZSB0byByZWFzb25zICgqY291Z2gqIFJLMzM5OSkuIEl0IGRvZXNuJ3QK
PiBpbXBhY3QgYWN0dWFsIHVzYWdlIHNvIGl0IHNob3VsZG4ndCBhbGFybSB0aGUgdXNlci4KClJl
Z2FyZGluZyB0aGUgc2Vjb25kIHdhcm5pbmcsIGlmIHRoZSBSSzMzOTkgZXhhbXBsZSByZWZlcnMg
dG8gdGhlClBMMzMwIGxpbWl0YXRpb25zIGRpc2N1c3NlZCBpbiAyMDIxIFsxXSwgSSB3b25kZXIg
d2hldGhlciBhIGNoYW5nZQphbG9uZyB0aGUgbGluZXMgb2YgbXkgODI1MF9kdyBwYXRjaCBjb3Vs
ZCBhZGRyZXNzIHRoaXMgY2FzZSBhcyB3ZWxsLgoKV2l0aCBhIGZpcm13YXJlLWluZGVwZW5kZW50
IHdheSB0byBjaGVjayBmb3IgbmFtZWQgRE1BIG1hcHBpbmdzIHZpYQphIERNQWVuZ2luZSBBUEkg
ZXh0ZW5zaW9uLCBhcyBkaXNjdXNzZWQgd2l0aCBBbmR5IFsyXSwgd2UgY291bGQgYXZvaWQKdGhl
IHdhcm5pbmcgb24gc3lzdGVtcyB3aXRob3V0IERNQSBtYXBwaW5ncyB3aGlsZSByZXRhaW5pbmcg
aXQgZm9yCmZhaWx1cmVzIHRvIGFjcXVpcmUgZGVzY3JpYmVkIGNoYW5uZWxzLgoKV291bGQgdGhh
dCBiZSBhIHJlYXNvbmFibGUgYXBwcm9hY2g/CgpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcv
bGludXgta2VybmVsLzIxNjM1MTYuWHM0WHl1dU03U0BwaGlsLwpbMl0gaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvYWxsL2F5RXNmc2ZIS2drT2R2YUpAYXNoZXZjaGUtZGVzay5sb2NhbC8KCkZyZWlt
dXQKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2No
aXAK
