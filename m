Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B6F606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 16:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=diMKkDUq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMIUoqYS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9K4nxhQBQ/2TkRTZFjPTUhYD1RGiyQUGBuXUqJD+oqk=; b=diMKkDUqKpMI4zB01tSr94XZh5
	BZtcWA1O2sLUqNgq/f64Q0UnKLbzJMJzNQr7RbYHVL4nZBsj58sjcikmmtLme9mftLTamLPi7dZ7H
	/o+Q5F/VhFRSnO1H10LTATj7h952920zKWR8oHCd5mQGK+VpOl08XT/QGhhu2KPQCKFuQRSqM2aph
	pIv3FOlCJsWj0IlLfUGft8aFBJDO4/c1R7Q+/Zal3b1Gk0DwojfWcvO5UTaaGvaCt1469dvwjigV1
	dw7qqoyfWdH0PoaNm+c3wrxNXGxaGEf9K9hHju/oIwXKtpg4LcU34Bm1jfXQN1ODYuiaLuxdXN5G6
	DODqz42w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPK5-0000000DpE4-0nws;
	Wed, 23 Dec 2026 16:36:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPK0-0000000DpD4-1GUD;
	Wed, 23 Dec 2026 16:36:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C365D43687;
	Wed, 23 Dec 2026 16:36:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5691F000D9;
	Wed, 23 Dec 2026 16:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043771;
	bh=qzF7Ok9go71s8uOkh0Oyk/6ZmGjqv0nWrofZbiMFLhE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lMIUoqYSQREXNJjFAUSz2koMh3ylEIGs+Jk0vBV3pn1wgK6MMElYnlQk+MPCBe/qZ
	 UznFPxFh/uF3e2iVXKNQmRt4pycxFE0to58fqp8krFwY7XkSkG2fEcQed9sHnt8V0A
	 TdGPqHwjJ5GtvODTpni9pujWgHbnOzClKGW9wnTWYH8mOGQgf0iSBwnTxKHHTxRiqG
	 EorKk/K8nAl0jIP2GitMUHh+vZYqJFIqKNmSd1f5iOZyhX7FpAE+f6bk/HrMcpcZVo
	 EnX2qUvOV09uhY5hUk2xcnTpklS1spNSpqpB5zmfVzKzoL2oHaLWqfwK2XVV9x9Ukz
	 qJ2eEfTjynP3Q==
Date: Wed, 23 Dec 2026 22:06:01 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
Message-ID: <ayv4JCcGhThoD6Zk@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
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

T24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMTE6MTg6NTRBTSArMDgwMCwgSmFzb24gWWFuZyB3cm90
ZToKPiBUaGUgbGFuZSB0aW1pbmcgaW5pdCBmdW5jdGlvbnMgd3JpdGUgRFBIWV9NQ19BTkFfQ09O
MSwgdGhlIGZvdXIgZGF0YQo+IGxhbmUgQU5BX0NPTjEgcmVnaXN0ZXJzIGFuZCBEUEhZX01DX0RF
U0tFV19DT04wIG9ubHkgYWJvdmUgYSBkYXRhCj4gcmF0ZSB0aHJlc2hvbGQsIGFuZCB0aGUgcmVn
aXN0ZXJzIGhhdmUgdG8gYmUgemVybyBiZWxvdyBpdCBbMV0uCj4gCj4gVG9kYXkgdGhlIEFQQiBy
ZXNldCBhdCB0aGUgc3RhcnQgb2YgZXZlcnkgcG93ZXJfb24gcHJvdmlkZXMgdGhlIHplcm8uCj4g
Cj4gQSBsYXRlciBjaGFuZ2UgbW92ZXMgdGhhdCByZXNldCB0byBydW50aW1lIHJlc3VtZSwgc28g
YSBwb3dlcl9vbiBhdCBhCj4gbG93ZXIgcmF0ZSBhZnRlciBhIGhpZ2hlciBvbmUgd291bGQga2Vl
cCB0aGUgb2xkIHZhbHVlcy4KPiAKPiBXcml0ZSB0aGUgcmVnaXN0ZXJzIG9uIGV2ZXJ5IHBvd2Vy
X29uLCB3aXRoIHplcm8gYmVsb3cgdGhlIHRocmVzaG9sZC4KPiAKPiBbMV0gUkszNTg4IFRSTTog
c2VjdGlvbnMgMjIuNC4yIChyZXNldCB2YWx1ZXMpIGFuZCAyMi40LjMKPiAgICAgKERQSFlfTUNf
QU5BX0NPTjEsIERQSFlfTUNfREVTS0VXX0NPTjApCj4gCj4gU2lnbmVkLW9mZi1ieTogSmFzb24g
WWFuZyA8amFzb245ODE2NkBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRo
YXNpdmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoK
LS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJv
Y2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
