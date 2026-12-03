Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE4E606A322
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 02:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RJBlUPLj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jKdNF+wx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Message-ID:Date:
	Mime-Version:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vsXrU22aBurNyrcKAh5/7P4rZvRB7LCfESqHb/by7/E=; b=RJBlUPLjRSK/vFdkqy4/Uqf7cB
	qZqs07dluw5EVAyETmIlBjNhb/1kqOWm6/0+ovx4dsaP5YNKX3AfuBjbdjoyxK0w7iRANdaCcgfxA
	W/kFE8XmldRZdGgN6xQRg6E51JKSO2K16ZsUlwaZ9RboKiT6vFAGGEobGjV79233dkdQOBxzWvT4S
	KHTsCwS4uZY5ow7V0CIRceoAvDVVab4WkvBub2kLhih4+B6SNjUy/mo+i2VIr3KE0hso6a8v5lAQL
	/OB8JCxo1Kv5m9VCzWr8zucgcLvgi5G/ZhLf5VuMNA7Fu06OetIHsLXNyFl4mQX+mkF+M+PsWbuHs
	RaYn7eDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwFR-0000000DC8D-0kia;
	Thu, 03 Dec 2026 02:08:37 +0000
Received: from out162-62-57-49.mail.qq.com ([162.62.57.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwFK-0000000DC67-3CsU
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 02:08:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796263700; bh=l0iB4f2ZudrlLUO4GtFN9AhmSt/bmBlP63My24t+IP4=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=jKdNF+wxmsrUF/9CSA3hB61WO2/4dgO3seEAgdN1KeyYnZiHn4XU1wFQ0Z0USu8ZJ
	 h9QN+zuhDI7VrC2jtpyIJu48/eUCyBQUM06MW0whOFTTEFpVhlO5AASbsFYt7BW/1o
	 PflzwaDY0iYrr1A6gHF8cXN3mkQyown4DDfUhOYI=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-XMAILINFO: Mu+Hfrw4jSMCskG3LciT+tEvOqKSFt3hMD/53FsOydrYS1mobHmaQB82SedfTZ
	 xeDI65aODkvZcRHa/enT1Zhin2gSuH5h+7siTsIUyS5NdINkp9XaaBpYkXbNjIxxiFmJ5MPPrHJqI
	 RE6OhkeedvDH5lMIr/0ZG9ojCm/IksqKshZYtjFmuN/E1j6BhAbeM+SdBn7ATWdBr7DG/MskaFQLA
	 THOBeAuVu59JFpH/V4hrI41E3SybTL2iG8SD3VSodmRTE7XJCiyirrg6V3rwWs++TFFQhTMm8vcOM
	 gkEm3Ir2P11M8xN1I+SegM8Swa2EKbFuKysv6MnSSi7a1kmCLP7+PJKobiWZ0zjqGjES6QWIOZ1LF
	 nS1NldTi4Tq1QtDkjZYNrelIQgFz9cC8VZ6fMsgdRL9mhx8xxy0K+V8tyfuNPBWhmc/QW29/778Z/
	 dlUYHQDyM0EHmQS6Em7rIO6/qFjv7xatwgTD+hMX/JDxa2UgQR9i20mncJhQ19Ghn9CENsOpZbgVs
	 lnmuGqPcRYnItxCK6fya+/LameZv6gQ36qdyZkjUabUxb/nHRuGpmhvIW0zYjyPR/WM1MgDJQNB5v
	 5XcKtEC5s7zmPFhDFqLAWhzcoPtRVqjBdcf1kB7mKMoXRtrd5B6kXPUAY8iofju5pOK/3E+/Qa2wF
	 DtKEFJuVLp9lZe9OPcg1ky29hGrhUu+/rGjPfCOoSa5SYoWIQpLd+KqUeLNWLDAmDPE0QU/xpPFZ6
	 cGcITghJWbREesctz+81hMBSjZEBfh+YJtLFoSEh0ypC0JLHIF7IRyXHiyPmX9idKuZILzy2KxtjW
	 weZXKDZrPABLwWwYsxD3IBcTbJzPjM45Tbje60Eshzy21J5CtvdB/Dylp8J9yRmEosBnVVZfHMdBT
	 OSTeElpRcAENTVOoqnexQoAFOud54zPcO4er1ytqyhrmGyETj1Mfp5rLpBcJ/68nG9N3+Bf8o8O23
	 /hjJCZWu/1gSBalbtNPkzt0igWrl/p/TBGU/tDHlUgSbKuePvCgbbDODgDNdunSDF0nIsG7HyGrO2
	 p7fUluWsUGlMXeGk1ixYuR+oxzXQAokcCfY5EnudJ4wydzXEVd9NQyzF7pFL2nxo8c+fER3mQJlPG
	 Eyo=
From: "=?utf-8?B?Q3VuaGFvIEx1?=" <1579567540@qq.com>
To: "=?utf-8?B?Um9iIEhlcnJpbmc=?=" <robh@kernel.org>, "=?utf-8?B?TGludXMgV2FsbGVpag==?=" <linusw@kernel.org>
Cc: "=?utf-8?B?U3RlcGhlbiBCb3lk?=" <sboyd@kernel.org>, "=?utf-8?B?QnJpYW4gTWFzbmV5?=" <bmasney+clk@redhat.com>, "=?utf-8?B?SmVyb21lIEJydW5ldA==?=" <jbrunet+clk@baylibre.com>, "=?utf-8?B?S3J6eXN6dG9mIEtvemxvd3NraQ==?=" <krzk+dt@kernel.org>, "=?utf-8?B?Q29ub3IgRG9vbGV5?=" <conor+dt@kernel.org>, "=?utf-8?B?SGVpa28gU3R1ZWJuZXI=?=" <heiko@sntech.de>, "=?utf-8?B?UGhpbGlwcCBaYWJlbA==?=" <p.zabel@pengutronix.de>, "=?utf-8?B?RWxhaW5lIFpoYW5n?=" <zhangqing@rock-chips.com>, "=?utf-8?B?TGVlIEpvbmVz?=" <lee@kernel.org>, "=?utf-8?B?QmFydG9zeiBHb2xhc3pld3NraQ==?=" <brgl@kernel.org>, "=?utf-8?B?UmljaGFyZCBDb2NocmFu?=" <richardcochran@gmail.com>, "=?utf-8?B?VWxmIEhhbnNzb24=?=" <ulfh@kernel.org>, "=?utf-8?B?QW5kaSBTaHl0aQ==?=" <andi.shyti@kernel.org>, 
	"=?utf-8?B?R3JlZyBLcm9haC1IYXJ0bWFu?=" <gregkh@linuxfoundation.org>, "=?utf-8?B?SmlyaSBTbGFieQ==?=" <jirislaby@kernel.org>, "=?utf-8?B?SmlzaGVuZyBaaGFuZw==?=" <jszhang@kernel.org>, "=?utf-8?B?QW5kcmV3IEx1bm4=?=" <andrew+netdev@lunn.ch>, "=?utf-8?B?RGF2aWQgUy4gTWlsbGVy?=" <davem@davemloft.net>, "=?utf-8?B?RXJpYyBEdW1hemV0?=" <edumazet@kernel.org>, "=?utf-8?B?SmFrdWIgS2ljaW5za2k=?=" <kuba@kernel.org>, "=?utf-8?B?UGFvbG8gQWJlbmk=?=" <pabeni@redhat.com>, "=?utf-8?B?RGF2aWQgV3U=?=" <david.wu@rock-chips.com>, "=?utf-8?B?UmFmYWVsIEouIFd5c29ja2k=?=" <rafael@kernel.org>, "=?utf-8?B?RGFuaWVsIExlemNhbm8=?=" <daniel.lezcano@kernel.org>, "=?utf-8?B?WmhhbmcgUnVp?=" <rui.zhang@intel.com>, "=?utf-8?B?THVrYXN6IEx1YmE=?=" <lukasz.luba@arm.com>, 
	"=?utf-8?B?TWF4aW1lIENoZXZhbGxpZXI=?=" <maxime.chevallier@bootlin.com>, "=?utf-8?B?TWF4aW1lIENvcXVlbGlu?=" <mcoquelin.stm32@gmail.com>, "=?utf-8?B?QWxleGFuZHJlIFRvcmd1ZQ==?=" <alexandre.torgue@foss.st.com>, "=?utf-8?B?Vmlub2QgS291bA==?=" <vkoul@kernel.org>, "=?utf-8?B?TmVpbCBBcm1zdHJvbmc=?=" <neil.armstrong@linaro.org>, "=?utf-8?B?TWFuaXZhbm5hbiBTYWRoYXNpdmFt?=" <mani@kernel.org>, "=?utf-8?B?VGhpbmggTmd1eWVu?=" <Thinh.Nguyen@synopsys.com>, "=?utf-8?B?SmFlaG9vbiBDaHVuZw==?=" <jh80.chung@samsung.com>, "=?utf-8?B?U2hhd24gTGlu?=" <shawn.lin@rock-chips.com>, "=?utf-8?B?bGludXgtY2xr?=" <linux-clk@vger.kernel.org>, "=?utf-8?B?ZGV2aWNldHJlZQ==?=" <devicetree@vger.kernel.org>, "=?utf-8?B?bGludXgtYXJtLWtlcm5lbA==?=" <linux-arm-kernel@lists.infradead.org>, 
	"=?utf-8?B?bGludXgtcm9ja2NoaXA=?=" <linux-rockchip@lists.infradead.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?bWZk?=" <mfd@lists.linux.dev>, "=?utf-8?B?bGludXgtZ3Bpbw==?=" <linux-gpio@vger.kernel.org>, "=?utf-8?B?bmV0ZGV2?=" <netdev@vger.kernel.org>, "=?utf-8?B?bGludXgtcG0=?=" <linux-pm@vger.kernel.org>, "=?utf-8?B?bGludXgtaTJj?=" <linux-i2c@vger.kernel.org>, "=?utf-8?B?bGludXgtc2VyaWFs?=" <linux-serial@vger.kernel.org>, "=?utf-8?B?bGludXgtbW1j?=" <linux-mmc@vger.kernel.org>, "=?utf-8?B?bGludXgtc3RtMzI=?=" <linux-stm32@st-md-mailman.stormreply.com>, "=?utf-8?B?bGludXgtcGh5?=" <linux-phy@lists.infradead.org>, "=?utf-8?B?bGludXgtdXNi?=" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH 08/27] pinctrl: rockchip: Add RK3572 support
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Thu, 3 Dec 2026 10:08:16 +0800
X-Priority: 3
Message-ID: <tencent_CFD1DAAFB52980E65FA63981748425801305@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com>
 <20261022-add-board-ok3572-c-v1-8-0b0fd85a31ee@qq.com>
	<20261202164130.GA3326332-robh@kernel.org>
In-Reply-To: <20261202164130.GA3326332-robh@kernel.org>
X-QQ-mid: xmsezb41-0t1796263696tlqvvevjc
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_180831_339527_DDB3AC0B 
X-CRM114-Status: GOOD (  15.12  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_EXCESS_BASE64,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgo+IE9uwqBUaHUswqBPY3TCoDIyLMKgMjAyNsKgYXTCoDEyOjExOjA1QU3CoCswODAwLMKg
Q3VuaGFvwqBMdcKgdmlhwqBCNMKgUmVsYXnCoHdyb3RlOgo+ID7CoEZyb206wqBDdW5oYW/CoEx1
wqA8MTU3OTU2NzU0MEBxcS5jb20+Cj4gPsKgCj4gPsKgU3VwcG9ydMKgUkszNTcywqBwaW5tdXgs
wqBiaWFzLMKgZHJpdmUtc3RyZW5ndGgswqBhbmTCoFNjaG1pdHTCoGNvbnRyb2xzLgo+ID7CoEVu
YWJsZcKgaW5wdXTCoGJ1ZmZlcnPCoGR1cmluZ8KgbXV4wqBjaGFuZ2VzwqBmb3LCoHRoZcKgUkdN
SUnCoHJlY2VpdmXCoGNsb2Nrcy4KPiA+wqAKPiA+wqBTaWduZWQtb2ZmLWJ5OsKgQ3VuaGFvwqBM
dcKgPDE1Nzk1Njc1NDBAcXEuY29tPgo+ID7CoC0tLQo+ID7CoMKgZHJpdmVycy9waW5jdHJsL3Bp
bmN0cmwtcm9ja2NoaXAuY8KgfMKgMjMwwqArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKystCj4gPsKgwqBkcml2ZXJzL3BpbmN0cmwvcGluY3RybC1yb2NrY2hpcC5owqB8wqDCoMKg
McKgKwo+ID7CoMKgMsKgZmlsZXPCoGNoYW5nZWQswqAyMzDCoGluc2VydGlvbnMoKykswqAxwqBk
ZWxldGlvbigtKQo+IAo+IAo+ID7CoEBAwqAtNDI5Niw2wqArNDUwMyw3wqBAQMKgc3RhdGljwqBj
b25zdMKgc3RydWN0wqBwaW5jb25mX29wc8Kgcm9ja2NoaXBfcGluY29uZl9vcHPCoD3CoHsKPiA+
wqDCoAo+ID7CoMKgc3RhdGljwqBjb25zdMKgc3RydWN0wqBvZl9kZXZpY2VfaWTCoHJvY2tjaGlw
X2JhbmtfbWF0Y2hbXcKgPcKgewo+ID7CoMKgIHvCoC5jb21wYXRpYmxlwqA9wqAicm9ja2NoaXAs
Z3Bpby1iYW5rIsKgfSwKPiA+wqArIHvCoC5jb21wYXRpYmxlwqA9wqAicm9ja2NoaXAscmszNTcy
LWdwaW8tYmFuayLCoH0sCj4KPiBUaGlzIG5vdyB3YXJucyBhcyB1bmRvY3VtZW50ZWQgaW4gbGlu
dXgtbmV4dCBiZWNhdXNlIHRoZSBHUElPIGJpbmRpbmcKPiBjaGFuZ2UgaGFzIG5vdCBiZWVuIHBp
Y2tlZCB1cC4KClNvcnJ5IGFib3V0IHRoYXQuIEknbGwgcmVzZW5kIHRoZSBSSzM1NzIgR1BJTyBi
aW5kaW5nIHBhdGNoIHJpZ2h0IGF3YXkuCgpCZXN0IHJlZ2FyZHMsCkN1bmhhbyBMdQpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBt
YWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
