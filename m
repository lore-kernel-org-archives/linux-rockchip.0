Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76509606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 21:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oRBoJWEM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=aqfEGiUK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GmOjqN1xzZ1iCZhZR4gl2h6EWdjQb7thMZW9qyL377A=; b=oRBoJWEMGJHFY83fLrNH1zk/2g
	SHQX5YaesP8WuOs/fdsmHsEN864LK0HUUHy1BIEXEL9AhuuGh9qZR+9oAVc0sg08nkDDwOxTeK+sz
	HzTmNplq6cGClTjKMiLH3EynHKWc/8PMs4pd8uHAep4wqIxoK61EgGBjBPwMA6ejyhYXY0dxd/1HJ
	8JV2PmkTK24ru6lgV+tNAuofqyx6LHAXzrkodEtBm6PephOH8yaz/MwbCsX7bkk0XxRL/HeXVYsFI
	6jcbZWOpLB4k7RhI7ILmAwqll922TFwePNBokE4nnBh0l5mtugK4NAbWjJH8tJ4wxfXAp+xHfMuAA
	j2Pi8Lqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagZ6-00000007WPZ-2JoG;
	Mon, 07 Dec 2026 21:48:08 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagZ1-00000007WNl-0oze;
	Mon, 07 Dec 2026 21:48:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=us00uDXyYKrxwf+LMdKEyV4+58HU+D0hy/eOnnsthH0=; b=aqfEGiUKuo48hIfnQGV9rJNt26
	2b5lOtgsGTL+UwlyHggP9I+l9rymH/ZeJJ6DSvBqmmZul2lG4wVJ+DYwEbyrdBf6BBmr2qt8raO5E
	KfpwufRZj0RrEBjdm+GE2oPIYI5P+o1BFRkzIfYbIrLsTFH4ZYax1P/J2oKwaxp9lqVV4T1ggZjQb
	6uV31Z5AQjUdvq0DkXhLpRl6+6UtMNCAkyEwU3/jQ6OZstDaSbyJ8HUn9k+rg6kKKmsFLqX/mxIB/
	/nOUYEBr+yB1FD/ySvhlT7OkHyT9Fw/EhKC0S24WRPsKTzyUurqWBDc5yJlpZgnRCgUPATJTFwfMQ
	tKj+S8vg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 Christopher Hoover <ch@murgatroid.com>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Christopher Hoover <ch@murgatroid.com>
Subject: Re: [PATCH 2/4] thermal/drivers/rockchip: Support RK3308 SoC in the thermal
 driver
Date: Mon, 07 Dec 2026 22:47:55 +0100
Message-ID: <XKIKNX7RSZuS3B2Klkaitg@sntech.de>
In-Reply-To: <20261130060147.4048953-3-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
 <20261130060147.4048953-3-ch@murgatroid.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134803_237734_5ED68117 
X-CRM114-Status: UNSURE (   9.11  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gTW9udGFnLCAzMC4gTm92ZW1iZXIgMjAyNiwgMDc6MDE6NDUgTWl0dGVsZXVyb3DDpGlzY2hl
IE5vcm1hbHplaXQgc2NocmllYiBDaHJpc3RvcGhlciBIb292ZXI6Cj4gVGhlIFJLMzMwOCBUU0FE
QyBoYXMgdHdvIGNoYW5uZWxzOiBjaGFubmVsIDAgc2Vuc2VzIHRoZSBsb2dpYyBkb21haW4KPiBh
bmQgY2hhbm5lbCAxIHRoZSBDUFUsIGFzIHVzZWQgYnkgdGhlIFJvY2tjaGlwIHZlbmRvciBrZXJu
ZWwuICBJdCB1c2VzCj4gdGhlIHNhbWUgcmVnaXN0ZXIgbGF5b3V0IGFuZCBjb2RlIHRhYmxlIGFz
IHRoZSBSSzMzMjggVFNBREMuCj4gCj4gQWRkIHRoZSBSSzMzMDggZGF0YSwgYmFzZWQgb24gdGhl
IFJLMzMyOCBkYXRhIHdpdGggdHdvIGNoYW5uZWxzLgo+IAo+IFNpZ25lZC1vZmYtYnk6IENocmlz
dG9waGVyIEhvb3ZlciA8Y2hAbXVyZ2F0cm9pZC5jb20+CgpSZXZpZXdlZC1ieTogSGVpa28gU3R1
ZWJuZXIgPGhlaWtvQHNudGVjaC5kZT4KCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tj
aGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
