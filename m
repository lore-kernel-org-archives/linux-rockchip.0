Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 651A4606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 10:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u07nlgh7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uOk2AZkI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mo3D32/Qr9C7zuWa/6XtQdJLEscu9g+ICcCokKU1uas=; b=u07nlgh7iEyLmj5xIBM4pG2RHe
	YjDuIZ2eX2/2ZxpKLFmIDluolSNDdVfclu07JDPDpZvaEZi1zJKP1WKAePIQxJC+d8137mLPfiQf3
	+SMEenxlCC4r/KC0scIU44oh0ohDcNLRkOJvVYcIrt3BskIJCtVY66VxqS8KzeQY6h37fxaT+x8tW
	6jrebq2KkqotOH6+PN3Li1QS9ArxIrZQYy48Q4Vec9hbDsN/SgTKISws4EnEP2aO0xDzCtkJarKvu
	WnN2ShgWqZzg0sruSqKpxgldTlHdXex8+c13+PLqOwNgS7zOfbjMEiqaz1Ge07QTe4h5cFbkm5J+P
	W/11JU9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEo9-0000000BXaU-1mG7;
	Wed, 09 Dec 2026 10:21:57 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEnj-0000000BXVh-2e2p;
	Wed, 09 Dec 2026 10:21:43 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 21A5BC08CA3;
	Wed,  9 Dec 2026 10:21:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 09CC1601DE;
	Wed,  9 Dec 2026 10:21:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0419911ED0890;
	Wed, 09 Dec 2026 11:21:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796811683; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ZSy/P0YKzepfwVOjC8y+N1u+0JwMC+Yj2ct56RHyeMo=;
	b=uOk2AZkIiuhFizqFgg4Kb4tLzPOzoGtjdOW16kdttqU+qNild4ldEAlywlKZemCZQ5XpmZ
	ZlFuemJzursQVgFvBJX1UXpljPV+1q2UScnzbn6oE3W3lWH/oP07gWczEWgkBGKTl80uCP
	BGJNfxSRhoLam9hgFPfr84ZiABK4pZc9r4bLUb1afvKwFrn0bftq+dtrOROfayO+gyO5Jt
	IUz5uY65qYSAg+M68ti0SbhnkD8gybsHNKgVxN+XiWmQFpsEUzhgbQKfXafRXeEyJs6aCY
	FejARa8DlSdcQ0rp4IYVDqnV841kvAefi+8UxXyBqWSsSJIY9OIF1WmF7210/Q==
Message-ID: <747cf809-3b0e-4718-a223-3f57cd2d48f5@bootlin.com>
Date: Wed, 9 Dec 2026 11:20:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Christian Marangi <ansuelsmth@gmail.com>,
 Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>,
 Andi Shyti <andi.shyti@kernel.org>,
 Abdurrahman Hussain <abdurrahman@nexthop.ai>, linux-i2c@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, imx@lists.linux.dev,
 openbmc@lists.ozlabs.org, linux-omap@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Michal Simek <michal.simek@amd.com>, Jochen Friedrich <jochen@scram.de>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Nirujogi Pratap <pratap.nirujogi@amd.com>, Bin Du <bin.du@amd.com>,
 Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>,
 Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>,
 Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Alain Volmat <alain.volmat@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Ard Biesheuvel <ardb@kernel.org>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
 <179673403185.1250497.15124791351020476700.b4-review@b4>
 <axkmC28zw2eCITcj@monoceros>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <axkmC28zw2eCITcj@monoceros>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_022135_019736_CBE944BB 
X-CRM114-Status: GOOD (  16.27  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVXdlLAoKT24gMTIvOS8yNiAxMTowNyBBTSwgVXdlIEtsZWluZS1Lw7ZuaWcgKFRoZSBDYXBh
YmxlIEh1Yikgd3JvdGU6Cj4gSGVsbG8gVGhvbWFzLAo+IAo+IE9uIFR1ZSwgRGVjIDA4LCAyMDI2
IGF0IDAxOjQ3OjExUE0gKzAxMDAsIFRob21hcyBSaWNoYXJkIChjb25nYXRlYyBHbWJIKSB3cm90
ZToKPj4+IFtzdHJpcHBlZCA2IGxpbmVzIG9mIGNvbW1pdCBsb2ddCj4+Pgo+Pj4gW3N0cmlwcGVk
IDk5IGxpbmVzIG9mIHBhdGNoIGNvbnRlbnQgdGhhdCBpcyBpcnJlbGV2YW50IHRvIHRoaXMgbWFp
bF0KPj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2kyYy9idXNzZXMvaTJjLWNnYmMuYyBiL2RyaXZl
cnMvaTJjL2J1c3Nlcy9pMmMtY2diYy5jCj4+PiBpbmRleCAxNjRiZTliOTllYjMuLjVmNTk5NjM3
Mjc1ZCAxMDA2NDQKPj4+IC0tLSBhL2RyaXZlcnMvaTJjL2J1c3Nlcy9pMmMtY2diYy5jCj4+PiAr
KysgYi9kcml2ZXJzL2kyYy9idXNzZXMvaTJjLWNnYmMuYwo+Pj4gW3N0cmlwcGVkIDUyIGxpbmVz
IG9mIGNoYW5nZXMgdG8gaTJjLWNnYmMuY10KPj4+IFtzdHJpcHBlZCBhbm90aGVyIDc0OSBsaW5l
cyBvZiBpcnJlbGV2YW50IHBhdGNoIGNvbnRlbnQKPj4KPj4gUmV2aWV3ZWQtYnk6IFRob21hcyBS
aWNoYXJkIChjb25nYXRlYyBHbWJIKSA8dGhvbWFzLnJpY2hhcmRAYm9vdGxpbi5jb20+ICMgaTJj
LWNnYmMuYwo+IAo+IEl0J3Mgbm90IGhlbHBmdWwgdG8ga2VlcCB0aGUgY29tcGxldGUgcGF0Y2gg
KHRvdWNoaW5nIDI0IGZpbGVzKSBqdXN0IHRvCj4gYWRkIGEgUi1iIGxpbmUgZm9yIGEgc2luZ2xl
IGZpbGUgbm90IGV2ZW4gbmVhciB0aGUgcmV2aWV3ZWQgZmlsZS4gUGxlYXNlCj4gc3RyaXAgeW91
ciByZXBsaWVzIGluIHRoZSBmdXR1cmUsIHRoYXQgc2F2ZXMgcHJlY2lvdXMgaW50ZXJuZXQgYml0
cyBhbmQKPiAobW9yZSBpbXBvcnRhbnRseSkgYWxsb3dzIGFsbCB0aGUgcmVhZGVycyBvZiB5b3Vy
IHJlcGx5IHRvIHF1aWNrIGdldAo+IHlvdXIgaW50ZW50aW9uIHdpdGhvdXQgc2Nyb2xsaW5nIHRo
cm91Z2ggb3ZlciA4MDAgbGluZXMgdG8gZmluZCB5b3VyIG5ldwo+IGNvbnRlbnQuCj4gCj4gSWYg
eW91IHdhbnQga2VlcCB0aGUgZGlmZiBmb3IgaTJjLWNnYmMuYyB0aGF0J3MgZmluZSBmb3IgbWUs
IGJ1dCB0aGUgcGFydHMKPiB0aGF0IHlvdSBkb24ndCByZWZlciB0byBzaG91bGQgZGVmaW5pdGl2
ZWx5IGdldCBkcm9wcGVkIG9uIHJlcGx5Lgo+IAo+IFRoYW5rcwo+IFV3ZQoKWWVzIEkga25vdywg
SSBqdXN0IGRpZCB1c2UgYjQgcmV2aWV3IGFuZCBpdCBkaWQgbm90IHN0cmlwIGZvciBhbiB1bmtu
b3duCnJlYXNvbiwgYmVjYXVzZSB1c3VhbGx5IGl0IGRvZXMuIFNvcnJ5IGZvciB0aGVzZSB1c2Vs
ZXNzIDgwMCBsaW5lcy4KCkJlc3QgUmVnYXJkcywKVGhvbWFzCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QK
TGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
