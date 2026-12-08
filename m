Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A539606A33B
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 07:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=49CDr/+6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=YdaY63iX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:MIME-Version:
	Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tAyzDEdOwOODoSW2pSsVvewOqBeuZP+rYrGVigsDJkE=; b=49CDr/+63qLDvihbTFGQfOb/64
	U+UPPmPGY3Cu9UeWqvcGGcz65/ZCbm9oL5rgmLDsYUyT2Ev6H6fQtnLNQTeNBR08GNTjjvdP0mrVf
	L3FGz7pGa3T8g6yCwMmG/BMYqVkAopD3t60z9Qfzyxrg3PV2HzxtL6J5hUMzDep++3bvg2RgrdL/A
	CETtgrVcErHRoLcuPcEMbs5C8Rn69wfEUo8YDUGp6+kqnSJcDrxz6AJ5mPlPjR/jdfd54NrrFCmK3
	OUCL4T+m7pGcOaiDnhSfEAc6waG7lpKXxkjqjJ+sc4v5A/Ae5Ebmm4P2DkDdewKK8KWmh1Fe8EbmM
	wje1FOfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapEy-00000008MlB-1eXU;
	Tue, 08 Dec 2026 07:03:56 +0000
Received: from mail-m10157.netease.com ([154.81.10.157])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapEo-00000008Mjv-3x5j;
	Tue, 08 Dec 2026 07:03:54 +0000
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 701e73081;
	Tue, 8 Dec 2026 15:03:42 +0800 (GMT+08:00)
Message-ID: <47f2b246-8071-4c5a-a50b-8e9f962b5835@rock-chips.com>
Date: Tue, 8 Dec 2026 15:03:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/5] counter: Add rockchip-pwm-capture driver
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-5-damon.ding@rock-chips.com>
 <axbZ5LkpUfREBjRu@monoceros>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <axbZ5LkpUfREBjRu@monoceros>
X-HM-Tid: 0aa254771d3d03a8kunm7d6ebb5e2cbca4
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkNMVhodQkhCGh0eTxlKT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=YdaY63iXvcHS1jnUoWkoWDc2oN0NbU9MAz1pmX/ZRhV+sfEB2qgFSlRWYA+22hKaG7BORzCQ8j5U9AdavLGRGJeUMWVYFs0PIkmj25fbcLfeFu2WxwZvVunityx8c44OCqFbFkC1Ms34mFmiY/j96QwEnpvlM9n+7NGUg+YTUp8=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=fRd5bh+0dde4zmrFm/G9n+CD6arltGeFKUVKmm2nTzc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_230350_479943_C20F22EF 
X-CRM114-Status: UNSURE (   8.29  )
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
Cc: Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, linux-iio@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>, Lee Jones <lee@kernel.org>, Sebastian Reichel <sebastian.reichel@collabora.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Detlev Casanova <detlev.casanova@collabora.com>, mfd@lists.linux.dev, Amin Gattout <amin.gattout@gmail.com>, Alexey Charkov <alchark@flipper.net>, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Michael Riesch <michael.riesch@collabora.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, William Breathitt Gray <wbg@kernel.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVXdlLAoKT24gMTIvOC8yMDI2IDEyOjA5IEFNLCBVd2UgS2xlaW5lLUvDtm5pZyB3cm90ZToK
PiBIZWxsbywKPiAKPiBPbiBNb24sIERlYyAwNywgMjAyNiBhdCAwODozMDoyNVBNICswODAwLCBE
YW1vbiBEaW5nIHdyb3RlOgo+PiArI2luY2x1ZGUgPGxpbnV4L2Nsay5oPgo+PiArI2luY2x1ZGUg
PGxpbnV4L2NvdW50ZXIuaD4KPj4gKyNpbmNsdWRlIDxsaW51eC9pbnRlcnJ1cHQuaD4KPj4gKyNp
bmNsdWRlIDxsaW51eC9tZmQvcm9ja2NoaXAtcHdtLXY0Lmg+Cj4+ICsjaW5jbHVkZSA8bGludXgv
bW9kX2RldmljZXRhYmxlLmg+Cj4+ICsjaW5jbHVkZSA8bGludXgvb2YuaD4KPj4gKyNpbmNsdWRl
IDxsaW51eC9wbGF0Zm9ybV9kZXZpY2UuaD4KPiAKPiA8bGludXgvcGxhdGZvcm1fZGV2aWNlLmg+
IGFscmVhZHkgcHJvdmlkZXMgb2ZfZGV2aWNlX2lkLCBzbwo+IHBsZWFzZSBkb24ndCBpbmNsdWRl
IDxsaW51eC9tb2RfZGV2aWNldGFibGUuaD4uCj4gCj4+ICsjaW5jbHVkZSA8bGludXgvcmVnbWFw
Lmg+Cj4+IFsuLi5dCj4+ICsKPj4gK3N0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lkIHJv
Y2tjaGlwX3B3bV9jYXB0dXJlX29mX21hdGNoW10gPSB7Cj4+ICsJeyAuY29tcGF0aWJsZSA9ICJy
b2NrY2hpcCxyazM1NzYtcHdtLWNhcHR1cmUiIH0sCj4+ICsJeyAvKiBzZW50aW5lbCAqLyB9LAo+
IAo+IFBsZWFzZSBkcm9wIHRoZSB0cmFpbGluZyAsIGFmdGVyIHRoZSBsaXN0IHRlcm1pbmF0b3IK
PiAKPj4gK307Cj4+ICtNT0RVTEVfREVWSUNFX1RBQkxFKG9mLCByb2NrY2hpcF9wd21fY2FwdHVy
ZV9vZl9tYXRjaCk7CgoKV2lsbCBmaXggaW4gdjcuCgpCZXN0IHJlZ2FyZHMsCkRhbW9uCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2No
aXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
