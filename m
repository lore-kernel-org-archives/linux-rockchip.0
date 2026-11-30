Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308F9606A33C
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 15:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lepuU05I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=35ssPZo+9v/8LjBvNQ2v0/1bbpPcqIA/um8GDW+cob0=; b=lepuU05I1WGz8oE/cjU0B44snt
	ioS0V341bgnHtIyFniaXDTtiEN+FtyR2Cz7KBnYAXHTXiYwLJPGdtozsRgbqn3tHUIrJSiTCW0QZo
	pYm5F7N4RcYbC1Tiy1ebV5Ke8kOhp+kK8lo8sOw/ztEvuUaK1I0COF7F++9Q/svQWKz7Df+s2etdE
	4bGw2iiM6EzgJgHZ4mwwj2qesd/AQvw4TVN3+yjalbHTymmiFQEeERJ/uhGUbPNcLZGnZ/E226zIL
	RXQIWaBGLXECv8X9T/1IFXbgvkjqkzPR7cqSvuPL0Zfx4kAeWCjS61WoBZ/SbhzcIELn7LVaqBd1x
	lU05q3Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ND-0000000534R-3Cpz;
	Mon, 30 Nov 2026 15:32:59 +0000
Received: from smtp21.cstnet.cn ([159.226.251.21] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3N7-0000000531K-1Gyj;
	Mon, 30 Nov 2026 15:32:58 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.102.207])
	by APP-01 (Coremail) with SMTP id qwCowADXA_4Nlw1rTCwHAg--.12502S2;
	Mon, 30 Nov 2026 23:32:31 +0800 (CST)
Message-ID: <f18cf9cee3d2a4bc106bf0f9b0623e7fd0568c4e.camel@iscas.ac.cn>
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the
 hcomponent lbcc
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong	
 <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, Laurent
 Pinchart	 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>,  Simona Vetter <simona@ffwll.ch>, Sandy Huang
 <hjc@rock-chips.com>, Heiko =?ISO-8859-1?Q?St=FCbner?=	 <heiko@sntech.de>,
 Andy Yan <andy.yan@rock-chips.com>, Liu Ying	 <victor.liu@nxp.com>, Chaoyi
 Chen <chaoyi.chen@rock-chips.com>, 	dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 23:32:29 +0800
In-Reply-To: <20261128162913.2534854-1-romain.tisserand@gmail.com>
References: <20261101143031.880389-1-romain.tisserand@gmail.com>
	 <20261127095556.1794628-1-romain.tisserand@gmail.com>
	 <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
	 <20261128162913.2534854-1-romain.tisserand@gmail.com>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowADXA_4Nlw1rTCwHAg--.12502S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtFy5Ar18ZryUtFWDCrWrGrg_yoWkurX_u3
	W5ZasFyw18WanrJF4fKF1rZrWfKFWDur1xZw1rWryUC3s5CFs8tFykXayxZFySyrWfZFyY
	9F4Ygrs7K3sFgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbs8YjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF
	7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI
	8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AK
	xVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280
	aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43
	ZEXa7IUYsSdPUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_073253_818533_58FD1AAA 
X-CRM114-Status: GOOD (  15.44  )
X-Spam-Score: -4.2 (----)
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

5ZyoIDIwMjYtMTEtMjjlha3nmoQgMTc6MjkgKzAxMDDvvIxSb21haW4gVElTU0VSQU5E5YaZ6YGT
77yaCj4gSGkgSWNlbm93eSwKPiAKPiA+IEkgaGF2ZSB0byBjb3B5IHRoZSB1Z2x5IGV4dHJhIGxh
bmUgYmFuZHdpZHRoIGxvZ2ljIGZyb20gdGhlIHJvY2tjaGlwCj4gPiBnbHVlIHRvIG1ha2UgbXkg
cGFuZWwgd29yay4KPiAKPiBUaGVuIHRoZSBjYWxsYmFjayBzaG91bGQgaGVscCB5b3UgdG9vOiB3
aXRoIGl0LCB0aGUgVEgxNTIwIGdsdWUgY2FuCj4gcmV0dXJuIGl0cyBvd24gbGJjYyBmcm9tIGl0
cyBsYW5lIHJhdGUgaW5zdGVhZCBvZiB0aGUgY29yZSBndWVzc2luZyBpdAo+IGZyb20gdGhlIHBp
eGVsIGNsb2NrLiBJZiB5b3UgdHJ5IGl0IG9uIHRoZSBMaWNoZWUgQ29uc29sZSA0QSwgYQo+IFRl
c3RlZC1ieSBvciBhIGNvbW1lbnQgb24gd2hldGhlciB0aGUgaG9vayBmaXRzIHlvdXIgZ2x1ZSB3
b3VsZCBiZSB2ZXJ5Cj4gd2VsY29tZS4KPiAKPiBPbiB0aGUgR1BEIFhEIHBhbmVsIGJ1cnN0IG1v
ZGUgaXMgbm90IGFuIG9wdGlvbjogdGhlIElMSTk4ODFDIG9uIGl0Cj4gZ2l2ZXMgYSBibGFjayBz
Y3JlZW4gaW4gYnVyc3QgbW9kZSwgaXQgaGFzIHRvIHJ1biBub24tYnVyc3Qgd2l0aCBzeW5jCj4g
cHVsc2VzLCB3aGljaCBpcyB3aGVyZSB0aGUgbGJjYyBtaXNtYXRjaCBzaG93cyB1cC4KCkkgd29u
ZGVyIHdoZXJlIGlzIHRoZSBwYW5lbCBkcml2ZXIgYXZhaWxhYmxlIG5vdy4KCkkgb25seSBmb3Vu
ZCBNaXlvby9Qb2NrZXRHbyB0aGluZ3Mgd2hlbiBmaWx0ZXJpbmcgeW91ciBuYW1lIG9uIGRyaS1k
ZXZlbC4KClRoYW5rcywKSWNlbm93eQoKPiAKPiA+IEJUVyBpcyBpdCB3b3J0aCB0byBnZXQgYSBH
UEQgWEQgZm9yICQ1MC0/Cj4gCj4gRm9yIG1haW5saW5lIGhhY2tpbmcsIEknZCBzYXkgeWVzOiBS
SzMyODgsIDIgR0IsIDUiIDEyODB4NzIwIElMSTk4ODFDCj4gRFNJIHBhbmVsLCBSVDU2MzEgY29k
ZWMsIEVTUDgwODkgV2ktRmkuIERpc3BsYXksIHNvdW5kLCBwYWQsIFdpLUZpLAo+IHRvdWNoLCBh
Y2NlbGVyb21ldGVyLCBMRURzIGFuZCBzdXNwZW5kIHdvcmsgb24gYSBtYWlubGluZS1iYXNlZCBr
ZXJuZWwKPiAoNi4xOCArIGEgZmV3IHBhdGNoZXMpOyBoZWFkcGhvbmVzIGFuZCBIRE1JIGFyZSBz
dGlsbCBvcGVuLiBCb290IGlzCj4gZnJvbSBTRCB3aXRoIHRoZSB2ZW5kb3IgUksgbG9hZGVyLgo+
IAo+IFRoYW5rcywKPiBSb21haW4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
