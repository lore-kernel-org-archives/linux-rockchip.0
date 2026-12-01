Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26565606A33F
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 09:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GL4oSUt6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Dwk34XQE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YMELBMbb5HXGfhs7sgs/K8BAW/xmjqgeW+qhcvRkrm0=; b=GL4oSUt6N3A1ixL2xYlFRLSOCd
	rvQTa8oEWIp/l2OJyEYCGQCGSeCoLbRHgFDtXRwvpt+Ur1WSSNF72mLdBcGZm/HxIbi3qPUyAWMJa
	6ik8+cCPpnJ70a2qpQD4n2ZVwD7D9QtaRiyPW/tt8hfreuFBxOX4pVy8LVUM6pSgv+HUT41lgv6qa
	IPyGIDJtRNWF9aQXHuj7rpw0vwh7XHwqLkwKcVGBzNazMs8VUzyGY0CagsaB4wteQYUp/S2M9b+Dm
	dI9RerbWf4b7uvCFoWBRsso2JQanqP1ClzTN60BYfOziyGCScIoA0wDW3Oeyq06uJrDJbFp8tT4ZO
	WDdQY61g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK8Y-00000007ByP-283Q;
	Tue, 01 Dec 2026 09:26:58 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK8W-00000007Bx8-0euh;
	Tue, 01 Dec 2026 09:26:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=CP3UohAqI7HqyE/xvkU7GEkUI0tRdOlPow1ndRd8z9s=; b=Dwk34XQEb3JAh+N8FXwb9L6KkZ
	2Nlj/Gh06+S4xgP8KUTxjrsIeB9nFzuAJc0yXAJ5XE4x38fddUtjpUQm1xQE0kXfTf/fUaW/Qf8ed
	knEPJ0fOCip75aEovpbva4Rdhsx1D7A2q1ad+RFSIasODGL0vIdtGODzeyMWU2ien9RxIB69UQ1Yq
	zDigZMUqsp22WaZ5VZTyOnQ/4hc/11zLSjIZ6p3t6coyCDE/VD0S5Kq0D7ecSpgrnOnFxcQ/KeHMQ
	hVkYWprm4P71Ar5gS0Z/YuaPAkcXXO4IhOA3izRCfYVGj6LmepkOwePl15QkZkKFoJqcjv9g8qO4I
	bhyl3vqA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Igor Velkov <iav@iav.lv>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Artem Shimko <a.shimko.dev@gmail.com>,
 Guenter Roeck <linux@roeck-us.net>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Add the watchdog reset to RK3399
Date: Tue, 01 Dec 2026 10:26:38 +0100
Message-ID: <dMeC7SNnRIS1C0G4nfH53g@sntech.de>
In-Reply-To: <20261201-ping-rk3399-wdt-reset-1@iav.lv>
References: <20261027-rk3399-wdt-reset-v1-1-de9615abb0ec@iav.lv>
 <edacd4f1-1124-4439-9eda-633c7a4a6f8c@rock-chips.com>
 <20261201-ping-rk3399-wdt-reset-1@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_012656_234565_3A390A8E 
X-CRM114-Status: UNSURE (   8.42  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGV5LAoKQW0gRGllbnN0YWcsIDEuIERlemVtYmVyIDIwMjYsIDAzOjI2OjIwIE1pdHRlbGV1cm9w
w6Rpc2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgSWdvciBWZWxrb3Y6Cj4gSGkgSGVpa28sCj4gCj4g
R2VudGxlIHBpbmcgb24gdGhpcyBvbmUuCgphcyBTaGF3biwgcG9pbnRlZCB0aGF0IGF0IHNvbWUg
b3RoZXIgUm9ja2NoaXAtZGV2LCBJIHdhcyBzb3J0IG9mCndhaXRpbmcgaWYgdGhlcmUgd2FzIHNv
bWUgc29ydCBvZiBhZGRpdGlvbmFsIGlucHV0LCBidXQgSSBndWVzcyBub3QsCnNvIGl0IHNob3Vs
ZCBiZSBmaW5lIDotKQoKCkhlaWtvCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hp
cEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcm9ja2NoaXAK
