Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3965B606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 14:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f4tAoz5M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9BABFBc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UswodNnOJRzB20HrXaOTNSk5skJ5OsXiIjWDJniN8e8=; b=f4tAoz5M6D5EsjjrLAlj5S1R1M
	jM61b9YydIp9DLoQsMRUE2nh5QbUUfdZWvV0C8+ouUzfJf2FrQwNrOHcofgTBNc2X2o//sKKGtjbF
	2RDhJ48hs7oaYr8Mmt0B7K4Ag4+OmIM9kKDQ+8dxmQcqY7LMWwTAPESgAx74b3f0wIfg+WU3f9cfn
	1JeWPKpdfCgB+JM9sfRcs8nWKdstx/hG5yEx6X/i9CpuiEpus4IX4wb0euAkltPafjGmePfx9vm76
	iJ6FpaaErd2bp8UE+MbNGtnlAc+i+50W832EsraSDRA/mX8DHEQpcBPWQMegTssPhkHkWxFrYYBdq
	FrMCxECw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7h-0000000Dbkk-1wdF;
	Wed, 23 Dec 2026 14:15:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7f-0000000Dbif-14Wa;
	Wed, 23 Dec 2026 14:15:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC91D44092;
	Wed, 23 Dec 2026 14:15:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88C261F000D9;
	Wed, 23 Dec 2026 14:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035318;
	bh=sJ014y4hrzmd1e22EhOe+BxP1/EkGt6G1cKRdhuEvLc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W9BABFBcncuIA2XEdohEnc+p/Twky13WhA+FInHPdhINeXkm8L9tOrFk3GHrP8uVA
	 S9Avf4rOioF1kHS7xYUDqs+BulQ1dvcvuN/W7KXxcC28oHnRzQeoljQlRjtU4iTo2S
	 2wwHsR1MtV4BOxuG4MMzNdBXsMpTzpcFt3O7k+je3w7sYhBZG0GGtRWQ4sfmSwhDvl
	 cjUjpyK+zxOTjZ7J9icEHUsGZZxQUvwxwMc/zTuXRIs6a+ay92+p8Uy3XgmF3P2n2e
	 Jmg7VFQW8PyrQUsdgIFkh9JLo+ywyYgmhsgve0BVCwOGmqACJyk/+h8uMvz4UfLKab
	 MhMP1wyy/4k6A==
Date: Wed, 23 Dec 2026 19:45:11 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, heiko@sntech.de, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: rockchip: inno-hdmi: select REGMAP_MMIO
Message-ID: <ayvXX4UYhk4kosx3@debian>
References: <20261130131307.80770-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130131307.80770-1-hppiscas@163.com>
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

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDk6MTM6MDdQTSArMDgwMCwgUGVuZ3BlbmcgSG91IHdy
b3RlOgo+IHBoeS1yb2NrY2hpcC1pbm5vLWhkbWkuYyBpbml0aWFsaXplcyBhbiBNTUlPIHJlZ21h
cCB1c2luZwo+IGRldm1fcmVnbWFwX2luaXRfbW1pbygpLCBidXQgUEhZX1JPQ0tDSElQX0lOTk9f
SERNSSBkb2VzIG5vdCBzZWxlY3QKPiBSRUdNQVBfTU1JTy4gVGhlIGRyaXZlciBjYW4gdGhlcmVm
b3JlIGJlIGVuYWJsZWQgd2l0aG91dCB0aGUKPiByZXF1aXJlZCByZWdpc3Rlci10cmFuc3BvcnQg
aW1wbGVtZW50YXRpb24gYW5kIGZhaWwgdG8gYnVpbGQuCj4gCj4gU2VsZWN0IFJFR01BUF9NTUlP
IHNvIHRoZSBiYWNrZW5kIGlzIGVuYWJsZWQgYXQgdGhlIGxpbmthZ2UgbGV2ZWwKPiByZXF1aXJl
ZCBieSB0aGlzIGNvbnN1bWVyLCByYXRoZXIgdGhhbiByZWx5aW5nIG9uIGFub3RoZXIgZHJpdmVy
IHRvCj4gcHVsbCBpdCBpbi4KPiAKPiBUaGUgaXNzdWUgd2FzIGZvdW5kIGJ5IG91ciBzdGF0aWMt
YW5hbHlzaXMgdG9vbCBhbmQgbWFudWFsbHkgcmV2aWV3ZWQuCj4gCj4gRml4ZXM6IDUzNzA2YTEx
Njg2MyAoInBoeTogYWRkIFJvY2tjaGlwIElubm9zaWxpY29uIGhkbWkgcGh5IikKPiBTaWduZWQt
b2ZmLWJ5OiBQZW5ncGVuZyBIb3UgPGhwcGlzY2FzQDE2My5jb20+CgpSZXZpZXdlZC1ieTogTWFu
aXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNv
bT4KCi0gTWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprg
rr/grrXgrq7gr40KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcm9ja2NoaXAK
