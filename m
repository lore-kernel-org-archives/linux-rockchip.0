Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363B9606A327
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 07:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zGP9RP2k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5nJdTFl5cj7fI0SNox+lvXsTVoY9bzLOAXeq9D0ZDZk=; b=zGP9RP2kJfDBDHtnAnqbYzxjKd
	2PJarsh+bo4GsEf/yMt/opEAbt2yz9CAxxqjdRguCP9YTkXSjfSG4b0g6Kpzyi6zui3XnSxr+auST
	v1b9hzEfvbpYV5421Ep2d1owkdgXzS9FFZnqQUV3FEDxPpnnJZ4ev5EsFh8AZ2zspqGcMqrS3633Y
	dtPuMsM/4qmhZbvmcsg2ld25UBRiZ7xNAG/Dusfnca9r61xzMEMFpNhGMVs26tHD/Ylxa+rBWGCxg
	HAgLRT9gbtnOLiAci20fkq2vTfxSI1sfhL76eb1t3v5z+lE/4kG8o9vTrKHDHF99oyk2zEF397G/3
	TTb1DvAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYtk-00000001dNV-1vWg;
	Sun, 29 Nov 2026 07:00:32 +0000
Received: from smtp81.cstnet.cn ([159.226.251.81] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYtg-00000001dN2-0MNV;
	Sun, 29 Nov 2026 07:00:30 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.102.207])
	by APP-03 (Coremail) with SMTP id rQCowADX5ZZzzQtrCDkJAg--.28148S2;
	Sun, 29 Nov 2026 15:00:05 +0800 (CST)
Message-ID: <d6ce12d1fe788a227f034232c4c69c9d396669ae.camel@iscas.ac.cn>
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
Date: Sun, 29 Nov 2026 15:00:03 +0800
In-Reply-To: <20261128162913.2534854-1-romain.tisserand@gmail.com>
References: <20261101143031.880389-1-romain.tisserand@gmail.com>
	 <20261127095556.1794628-1-romain.tisserand@gmail.com>
	 <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
	 <20261128162913.2534854-1-romain.tisserand@gmail.com>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowADX5ZZzzQtrCDkJAg--.28148S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtFy5Ar18ZryUtFWDCrWrGrg_yoWkurb_X3
	W5Z3Wqy348WanrJFs7tF4rZrWfWFWUWF1xZw1rGr18u3s3KFs8XFy8Ja4xZryfArWfCFWS
	9rs0qrs2k3sFqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbsAYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7
	MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r
	4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
	67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2I
	x0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2
	z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnU
	UI43ZEXa7IUYsSdPUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_230028_523845_F7A36BBF 
X-CRM114-Status: GOOD (  13.13  )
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
cHVsc2VzLCB3aGljaCBpcyB3aGVyZSB0aGUgbGJjYyBtaXNtYXRjaCBzaG93cyB1cC4KCkl0J3Mg
c3RyYW5nZS4uLgoKTGV0IG1lIGNoZWNrIElMSTk4ODFDIGRhdGFzaGVldCBmb3IgYW55IHBvc3Np
YmxlIGNvbmZpZ3VyYXRpb24gZmxhZ3MuCgo+IAo+ID4gQlRXIGlzIGl0IHdvcnRoIHRvIGdldCBh
IEdQRCBYRCBmb3IgJDUwLT8KPiAKPiBGb3IgbWFpbmxpbmUgaGFja2luZywgSSdkIHNheSB5ZXM6
IFJLMzI4OCwgMiBHQiwgNSIgMTI4MHg3MjAgSUxJOTg4MUMKPiBEU0kgcGFuZWwsIFJUNTYzMSBj
b2RlYywgRVNQODA4OSBXaS1GaS4gRGlzcGxheSwgc291bmQsIHBhZCwgV2ktRmksCgpBaCBFU1A4
MDg5Li4uCgp+QSBsaXR0bGUgdHJhdW1hfgoKVGhhbmtzLApJY2Vub3d5Cgo+IHRvdWNoLCBhY2Nl
bGVyb21ldGVyLCBMRURzIGFuZCBzdXNwZW5kIHdvcmsgb24gYSBtYWlubGluZS1iYXNlZCBrZXJu
ZWwKPiAoNi4xOCArIGEgZmV3IHBhdGNoZXMpOyBoZWFkcGhvbmVzIGFuZCBIRE1JIGFyZSBzdGls
bCBvcGVuLiBCb290IGlzCj4gZnJvbSBTRCB3aXRoIHRoZSB2ZW5kb3IgUksgbG9hZGVyLgo+IAo+
IFRoYW5rcywKPiBSb21haW4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXJvY2tjaGlwCg==
