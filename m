Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F69606A684
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 01:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SS4EOHeW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=J42AXLVT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HrqKA7drb/6RVY2KPlmycv12NIKMSt59v02lk2tmrxs=; b=SS4EOHeW8rB77NWi7fCLDFTPIB
	mInjmBAIIdIBEGs6wzRviv+dys83BVwitiG0xWsXtOHF7D8IvL08QL4+VYltkZmxy37f8xVMffd7L
	AYRXVLamjJM5swxF8E5R39oBHsuqP20dO6ycvJEP07rbC1kAGzRYgwA1HVgKZwWpCfw/LJAiyRtCE
	X82z44+eONU6zqGTz5cZiWxnGXvTvHCG31YwQYCrkrz4LS2kmKSEy/D4Nw+Y2wxbU3dOKKLvWefKT
	5nqmFyZmakVwB2o5S7aigpH6wtHjcrmU2oX0cN/8O0xxvLwdpO4J+QLudG4mSLhv/o7ASDA4qojFl
	rUJAzrPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeA-00000004KmN-05zR;
	Mon, 07 Dec 2026 01:36:06 +0000
Received: from mail-m8234.xmail.ntesmail.com ([156.224.82.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNe1-00000004Kl4-3zb1;
	Mon, 07 Dec 2026 01:36:04 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fe9e9932;
	Mon, 7 Dec 2026 09:35:53 +0800 (GMT+08:00)
Message-ID: <0b0469e5-e47c-4ac5-aa89-4e1fb7639f87@rock-chips.com>
Date: Mon, 7 Dec 2026 09:35:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] drm/rockchip: vop: Use the RK3126 LVDS output bits
 for LVDS
To: matemolnar88@gmail.com
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Albert Esteve <aesteve@redhat.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
 <20261206-rk3128-lvds-v1-3-09543f8e1e9f@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261206-rk3128-lvds-v1-3-09543f8e1e9f@gmail.com>
X-HM-Tid: 0aa24e24a16803a7kunm060c6ceb41e6db
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSUtCVkoeS04eS0JLHkhJH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=J42AXLVTqAREG5f18P+RpjneBVUlsW+oDE8ZX+jGJs7WnG4YspJoDjQe+rNEK45n2UetpuyFUaghiFubNa/IUjy26BcOQUfva57udQXAkEBy8zcdkY8M/NGBBe7VFv7+WXMKdcGhjtKTbesqeeSvZLwKdoiitykZUoSXRqv58mA=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=0XNmbbLFuVCEdyaDXAwK98ij6Y8Rje4xXWS/fWs9nuY=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_173558_847083_C6EC0CA8 
X-CRM114-Status: GOOD (  18.47  )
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

SGksCgpPbiAxMi82LzIwMjYgMTE6MDggQU0sIE1vbG7DoXIgTcOhdMOpIHZpYSBCNCBSZWxheSB3
cm90ZToKPiBGcm9tOiBNb2xuw6FyIE3DoXTDqSA8bWF0ZW1vbG5hcjg4QGdtYWlsLmNvbT4KPiAK
PiBPbiBSSzMxMjYvUkszMTI4IHRoZSBWT1AgaGFzIGEgc2VwYXJhdGUgb3V0cHV0IGVuYWJsZSBh
bmQgZGNsayBwb2xhcml0eQo+IGJpdCBmb3IgTFZEUyBpbiBBWElfQlVTX0NUUkwgKGJpdHMgMjYg
YW5kIDI3KSwgbmV4dCB0byB0aGUgUkdCIG9uZXMKPiAoYml0cyAyNCBhbmQgMjUpLiBUaGUgZHJp
dmVyIGN1cnJlbnRseSBkcml2ZXMgYW4gTFZEUyBjb25uZWN0b3IgdGhyb3VnaAo+IHRoZSBSR0Ig
Yml0cywgc28gdGhlIExWRFMgZGNsayBpcyBuZXZlciBpbnZlcnRlZC4KPiAKPiBUaGUgcGFuZWwg
dGhlbiBsYXRjaGVzIGRhdGEgb24gdGhlIHdyb25nIGNsb2NrIGVkZ2UuIE9uIGEgRGVudmVyCj4g
VEFRLTEwMTYyIHRhYmxldCB0aGlzIHNob3dzIHVwIGFzIHN0cmF5IGRhcmsgcGl4ZWxzIHdoZXJl
dmVyIGEgY2hhbm5lbAo+IGNyb3NzZXMgMHg3Zi8weDgwLCB3aGljaCBsb29rcyBsaWtlIGJhbmRp
bmcgb3IgYSAxNi1iaXQgcGljdHVyZS4gU2V0dGluZwo+IHRoZSBMVkRTIGJpdHMsIGFzIHRoZSB2
ZW5kb3IgVS1Cb290IGRvZXMgKEFYSV9CVVNfQ1RSTCA9IDB4MGMwMDAwMDApLAo+IGdpdmVzIGEg
Y2xlYW4gaW1hZ2UuCj4gCj4gRGVzY3JpYmUgdGhlIHR3byBiaXRzIGZvciBSSzMxMjYgYW5kIHVz
ZSB0aGVtIGZvciBMVkRTIG91dHB1dHMgd2hlbiB0aGUKPiBWT1AgaGFzIHRoZW0uIE90aGVyIFZP
UHMga2VlcCB1c2luZyB0aGUgUkdCIGJpdHMuCj4gCj4gU2lnbmVkLW9mZi1ieTogTW9sbsOhciBN
w6F0w6kgPG1hdGVtb2xuYXI4OEBnbWFpbC5jb20+Cj4gLS0tCj4gIGRyaXZlcnMvZ3B1L2RybS9y
b2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wLmMgfCA2ICsrKysrKwo+ICBkcml2ZXJzL2dwdS9kcm0v
cm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcC5oIHwgMiArKwo+ICBkcml2ZXJzL2dwdS9kcm0vcm9j
a2NoaXAvcm9ja2NoaXBfdm9wX3JlZy5jIHwgMiArKwo+ICAzIGZpbGVzIGNoYW5nZWQsIDEwIGlu
c2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3Jv
Y2tjaGlwX2RybV92b3AuYyBiL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1f
dm9wLmMKPiBpbmRleCA2OWU3MjcyN2QuLjk1ZGQ3ZWIxMyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJz
L2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcC5jCj4gKysrIGIvZHJpdmVycy9ncHUv
ZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AuYwo+IEBAIC0xNDA3LDYgKzE0MDcsMTIgQEAg
c3RhdGljIHZvaWQgdm9wX2NydGNfYXRvbWljX2VuYWJsZShzdHJ1Y3QgZHJtX2NydGMgKmNydGMs
Cj4gIAo+ICAJc3dpdGNoIChzLT5vdXRwdXRfdHlwZSkgewo+ICAJY2FzZSBEUk1fTU9ERV9DT05O
RUNUT1JfTFZEUzoKPiArCQkvKiBSSzMxMjYvUkszMTI4IGhhdmUgc2VwYXJhdGUgTFZEUyBvdXRw
dXQgZW5hYmxlIGFuZCBkY2xrIHBvbGFyaXR5IGJpdHMgKi8KCkRyb3AgdGhpcyBjb21tZW50LgoK
PiArCQlpZiAoVk9QX0hBU19SRUcodm9wLCBvdXRwdXQsIGx2ZHNfZW4pKSB7CgpUaGUgVk9QX0hB
U19SRUcgY2hlY2sgaXMgbm90IG5lY2Vzc2FyeS4KCj4gKwkJCVZPUF9SRUdfU0VUKHZvcCwgb3V0
cHV0LCBsdmRzX2RjbGtfcG9sLCAxKTsKPiArCQkJVk9QX1JFR19TRVQodm9wLCBvdXRwdXQsIGx2
ZHNfZW4sIDEpOwo+ICsJCQlicmVhazsKPiArCQl9Cj4gIAkJVk9QX1JFR19TRVQodm9wLCBvdXRw
dXQsIHJnYl9kY2xrX3BvbCwgMSk7Cj4gIAkJVk9QX1JFR19TRVQodm9wLCBvdXRwdXQsIHJnYl9w
aW5fcG9sLCBwaW5fcG9sKTsKPiAgCQlWT1BfUkVHX1NFVCh2b3AsIG91dHB1dCwgcmdiX2VuLCAx
KTsKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92
b3AuaCBiL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wLmgKPiBpbmRl
eCBmMDRjOTczMWEuLjRjOTE3MmU3MyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vcm9j
a2NoaXAvcm9ja2NoaXBfZHJtX3ZvcC5oCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlw
L3JvY2tjaGlwX2RybV92b3AuaAo+IEBAIC0xMDYsNiArMTA2LDggQEAgc3RydWN0IHZvcF9vdXRw
dXQgewo+ICAJc3RydWN0IHZvcF9yZWcgbWlwaV9lbjsKPiAgCXN0cnVjdCB2b3BfcmVnIG1pcGlf
ZHVhbF9jaGFubmVsX2VuOwo+ICAJc3RydWN0IHZvcF9yZWcgcmdiX2VuOwo+ICsJc3RydWN0IHZv
cF9yZWcgbHZkc19lbjsKPiArCXN0cnVjdCB2b3BfcmVnIGx2ZHNfZGNsa19wb2w7Cj4gIH07Cj4g
IAo+ICBzdHJ1Y3Qgdm9wX2NvbW1vbiB7Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9y
b2NrY2hpcC9yb2NrY2hpcF92b3BfcmVnLmMgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9j
a2NoaXBfdm9wX3JlZy5jCj4gaW5kZXggNzIzMDFlMGEzLi4wN2Y0NmVjZWMgMTAwNjQ0Cj4gLS0t
IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX3ZvcF9yZWcuYwo+ICsrKyBiL2Ry
aXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF92b3BfcmVnLmMKPiBAQCAtMjMzLDYgKzIz
Myw4IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgdm9wX291dHB1dCByazMxMjZfb3V0cHV0ID0gewo+
ICAJLmhkbWlfZGNsa19wb2wgPSBWT1BfUkVHKFJLMzAzNl9BWElfQlVTX0NUUkwsIDB4MSwgMjMp
LAo+ICAJLnJnYl9lbiA9IFZPUF9SRUcoUkszMDM2X0FYSV9CVVNfQ1RSTCwgMHgxLCAyNCksCj4g
IAkucmdiX2RjbGtfcG9sID0gVk9QX1JFRyhSSzMwMzZfQVhJX0JVU19DVFJMLCAweDEsIDI1KSwK
PiArCS5sdmRzX2VuID0gVk9QX1JFRyhSSzMwMzZfQVhJX0JVU19DVFJMLCAweDEsIDI2KSwKPiAr
CS5sdmRzX2RjbGtfcG9sID0gVk9QX1JFRyhSSzMwMzZfQVhJX0JVU19DVFJMLCAweDEsIDI3KSwK
PiAgCS5taXBpX2VuID0gVk9QX1JFRyhSSzMwMzZfQVhJX0JVU19DVFJMLCAweDEsIDI4KSwKPiAg
CS5taXBpX2RjbGtfcG9sID0gVk9QX1JFRyhSSzMwMzZfQVhJX0JVU19DVFJMLCAweDEsIDI5KSwK
PiAgfTsKPiAKCi0tIApCZXN0LCAKQ2hhb3lpCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJv
Y2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
