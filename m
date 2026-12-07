Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B9C606A339
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 01:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bQWNWjxJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CJxf+Oj8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UJmH3BXgDD8W1T3RXaTAjIuNWu4BbSEFUv5GpoOm7+g=; b=bQWNWjxJknHDbTK/2cjOpe3VWw
	QUerzXqMq42eBNQQrG3eT9a8abz87rFX4GrT0JTVdi2OhThBO6l8qw0eF6KxxKy3iMYtOqR82d3if
	SKsTrYA3kZifDifjqUtchoBsEYu2AHyXazVCUjBbBOK9SvRIrAl08HL1TWRejGRYqwOn37w6pmCXT
	rK/T1C28LiLCQdpnwwSfd8ThriTeIS2iOe8lkqiEZIU8NQ1GVTJ6V6ZmojmwUKwnYldBK7Q9bglCL
	dsd8FRrs7McHfOBHUZi4j3vhKol+uESmUiNi6nlHCc7w/JUkiOIhVCZ5HpK6SL8DhvqHp2eWU83cQ
	hpKVArrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNfg-00000004Ls5-0NlY;
	Mon, 07 Dec 2026 01:37:40 +0000
Received: from mail-m16023652147.xmail.ntesmail.com ([160.236.52.147])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNfb-00000004Lqe-2CHs;
	Mon, 07 Dec 2026 01:37:37 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fe9fa295;
	Mon, 7 Dec 2026 09:37:31 +0800 (GMT+08:00)
Message-ID: <8b64b7ae-71db-4df8-9f1d-16321e762ae7@rock-chips.com>
Date: Mon, 7 Dec 2026 09:37:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] drm/rockchip: lvds: Do not override the panel bridge
 funcs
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
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
 <20261206-rk3128-lvds-v1-1-09543f8e1e9f@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261206-rk3128-lvds-v1-1-09543f8e1e9f@gmail.com>
X-HM-Tid: 0aa24e26203f03a7kunm8563840b41ed97
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGRkfVkgdQ0pDSh9CGBlIGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=CJxf+Oj8DMqcG7x4IYBwJZk/BhS97XNeOn4GSDBFHZZuAN6koj72m+ilNFZsiGtGE4ePkINIPve4Z72D9x5UjjTwTl+Ad45l7YdNfkK4RWod0uF7GkNm8+sznrJmbpxQUXL3oDfpAgHjHAY28IsEcaq8HfelRLpb0y7/dLOfoZU=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=6lfgOQ0QhjD6TBri7qRxhaiAWv+H+tDYQL1LKF3dNYM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_173735_860826_610808B1 
X-CRM114-Status: GOOD (  17.33  )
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

T24gMTIvNi8yMDI2IDExOjA4IEFNLCBNb2xuw6FyIE3DoXTDqSB2aWEgQjQgUmVsYXkgd3JvdGU6
Cj4gRnJvbTogTW9sbsOhciBNw6F0w6kgPG1hdGVtb2xuYXI4OEBnbWFpbC5jb20+Cj4gCj4gcm9j
a2NoaXBfbHZkc19iaW5kKCkgd3JhcHMgdGhlIHBhbmVsIGluIGEgcGFuZWwgYnJpZGdlIGFuZCB0
aGVuIHJlcGxhY2VzCj4gdGhhdCBicmlkZ2UncyBmdW5jcywgb3BzIGFuZCBkcml2ZXJfcHJpdmF0
ZSB3aXRoIGl0cyBvd24sIHdoaWNoIG9ubHkKPiBpbXBsZW1lbnQgZ2V0X21vZGVzKCkgdGhyb3Vn
aCBsdmRzLT5wYW5lbC4gU2luY2UgY29tbWl0IGI3MWE2MjM1OThkMwo+ICgiZHJtL3BhbmVsOiBv
Zl9kcm1fZmluZF9wYW5lbCgpIHJldHVybiBhIGNvdW50ZWQgcmVmZXJlbmNlIiksIGx2ZHMtPnBh
bmVsCj4gaXMgY2xlYXJlZCByaWdodCBhZnRlciB0aGUgcGFuZWwgYnJpZGdlIGlzIGNyZWF0ZWQs
IHNvOgo+IAo+ICAtIHRoZSBwYW5lbCBicmlkZ2UncyBvd24gcHJlX2VuYWJsZS9lbmFibGUvZGlz
YWJsZS9wb3N0X2Rpc2FibGUgYXJlCj4gICAgZ29uZSwgYW5kIG5vdGhpbmcgY2FsbHMgdGhlIHBh
bmVsJ3MgcHJlcGFyZS9lbmFibGUgYW55IG1vcmU7Cj4gIC0gdGhlIGRybV9wYW5lbF9wcmVwYXJl
KCkvZHJtX3BhbmVsX2VuYWJsZSgpIGNhbGxzIGxlZnQgaW4gdGhlIFJLMzI4OAo+ICAgIGFuZCBQ
WDMwIGVuY29kZXIgaG9va3Mgbm93IGdldCBhIE5VTEwgcGFuZWwgYW5kIGRvIG5vdGhpbmcuCj4g
Cj4gVGhlIHBhbmVsIHN1cHBseSBpcyBuZXZlciBlbmFibGVkIGFuZCB0aGUgcGFuZWwgc3RheXMg
ZGFyay4gT24gYW4gUkszMTI2Cj4gYm9hcmQgd2l0aCBhIHBhbmVsLWx2ZHMgcGFuZWwsIHZjY19s
Y2QgaXMgc3dpdGNoZWQgb2ZmIGJ5IHRoZSByZWd1bGF0b3IKPiBjb3JlJ3MgdW51c2VkLXJlZ3Vs
YXRvciBjbGVhbnVwIHdoaWxlIHRoZSBDUlRDIGlzIGFjdGl2ZS4KPiAKPiBUaGUgcGFuZWwgYnJp
ZGdlIGFscmVhZHkgcHJvdmlkZXMgbW9kZXMsIGF0b21pYyBzdGF0ZSBoYW5kbGluZyBhbmQgdGhl
Cj4gcGFuZWwgcG93ZXIgc2VxdWVuY2UsIHNvIGRyb3AgdGhlIG92ZXJyaWRlIGFuZCB0aGUgbm93
IHVudXNlZAo+IHJvY2tjaGlwX2x2ZHNfYnJpZGdlX2Z1bmNzLgo+IAo+IEZpeGVzOiBiNzFhNjIz
NTk4ZDMgKCJkcm0vcGFuZWw6IG9mX2RybV9maW5kX3BhbmVsKCkgcmV0dXJuIGEgY291bnRlZCBy
ZWZlcmVuY2UiKQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2lnbmVkLW9mZi1ieTog
TW9sbsOhciBNw6F0w6kgPG1hdGVtb2xuYXI4OEBnbWFpbC5jb20+Cj4gLS0tCj4gIGRyaXZlcnMv
Z3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9sdmRzLmMgfCAyNiAtLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgMjYgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdp
dCBhL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9sdmRzLmMgYi9kcml2ZXJzL2dw
dS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfbHZkcy5jCj4gaW5kZXggNmI1MWZhYjQ0Li4yMzEyNTg5
NzQgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2x2ZHMu
Ywo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9sdmRzLmMKPiBAQCAt
NjAsMTEgKzYwLDYgQEAgc3RydWN0IHJvY2tjaGlwX2x2ZHMgewo+ICAJc3RydWN0IGRldl9waW5f
aW5mbyAqcGluczsKPiAgfTsKPiAgCj4gLXN0YXRpYyBpbmxpbmUgc3RydWN0IHJvY2tjaGlwX2x2
ZHMgKmJyaWdlX3RvX2x2ZHMoc3RydWN0IGRybV9icmlkZ2UgKmJyaWRnZSkKPiAtewo+IC0JcmV0
dXJuIChzdHJ1Y3Qgcm9ja2NoaXBfbHZkcyAqKWJyaWRnZS0+ZHJpdmVyX3ByaXZhdGU7Cj4gLX0K
PiAtCj4gIHN0YXRpYyBpbmxpbmUgc3RydWN0IHJvY2tjaGlwX2x2ZHMgKmVuY29kZXJfdG9fbHZk
cyhzdHJ1Y3QgZHJtX2VuY29kZXIgKmVuY29kZXIpCj4gIHsKPiAgCXN0cnVjdCByb2NrY2hpcF9l
bmNvZGVyICpya2VuY29kZXIgPSB0b19yb2NrY2hpcF9lbmNvZGVyKGVuY29kZXIpOwo+IEBAIC0x
MDUsMjMgKzEwMCw2IEBAIHN0YXRpYyBpbmxpbmUgaW50IHJvY2tjaGlwX2x2ZHNfbmFtZV90b19v
dXRwdXQoY29uc3QgY2hhciAqcykKPiAgCXJldHVybiAtRUlOVkFMOwo+ICB9Cj4gIAo+IC1zdGF0
aWMgaW50Cj4gLXJvY2tjaGlwX2x2ZHNfYnJpZGdlX2dldF9tb2RlcyhzdHJ1Y3QgZHJtX2JyaWRn
ZSAqYnJpZGdlLCBzdHJ1Y3QgZHJtX2Nvbm5lY3RvciAqY29ubmVjdG9yKQo+IC17Cj4gLQlzdHJ1
Y3Qgcm9ja2NoaXBfbHZkcyAqbHZkcyA9IGJyaWdlX3RvX2x2ZHMoYnJpZGdlKTsKPiAtCXN0cnVj
dCBkcm1fcGFuZWwgKnBhbmVsID0gbHZkcy0+cGFuZWw7Cj4gLQo+IC0JcmV0dXJuIGRybV9wYW5l
bF9nZXRfbW9kZXMocGFuZWwsIGNvbm5lY3Rvcik7Cj4gLX0KPiAtCj4gLXN0YXRpYyBjb25zdAo+
IC1zdHJ1Y3QgZHJtX2JyaWRnZV9mdW5jcyByb2NrY2hpcF9sdmRzX2JyaWRnZV9mdW5jcyA9IHsK
PiAtCS5hdG9taWNfZHVwbGljYXRlX3N0YXRlID0gZHJtX2F0b21pY19oZWxwZXJfYnJpZGdlX2R1
cGxpY2F0ZV9zdGF0ZSwKPiAtCS5hdG9taWNfZGVzdHJveV9zdGF0ZSA9IGRybV9hdG9taWNfaGVs
cGVyX2JyaWRnZV9kZXN0cm95X3N0YXRlLAo+IC0JLmF0b21pY19jcmVhdGVfc3RhdGUgPSBkcm1f
YXRvbWljX2hlbHBlcl9icmlkZ2VfY3JlYXRlX3N0YXRlLAo+IC0JLmdldF9tb2RlcyA9IHJvY2tj
aGlwX2x2ZHNfYnJpZGdlX2dldF9tb2RlcywKPiAtfTsKPiAtCj4gIHN0YXRpYyBpbnQKPiAgcm9j
a2NoaXBfbHZkc19lbmNvZGVyX2F0b21pY19jaGVjayhzdHJ1Y3QgZHJtX2VuY29kZXIgKmVuY29k
ZXIsCj4gIAkJCQkgICBzdHJ1Y3QgZHJtX2NydGNfc3RhdGUgKmNydGNfc3RhdGUsCj4gQEAgLTYx
OCwxMCArNTk2LDYgQEAgc3RhdGljIGludCByb2NrY2hpcF9sdmRzX2JpbmQoc3RydWN0IGRldmlj
ZSAqZGV2LCBzdHJ1Y3QgZGV2aWNlICptYXN0ZXIsCj4gIAl9Cj4gIAo+ICAJaWYgKGx2ZHMtPmJy
aWRnZSkgewo+IC0JCWx2ZHMtPmJyaWRnZS0+ZHJpdmVyX3ByaXZhdGUgPSBsdmRzOwo+IC0JCWx2
ZHMtPmJyaWRnZS0+b3BzID0gRFJNX0JSSURHRV9PUF9NT0RFUzsKPiAtCQlsdmRzLT5icmlkZ2Ut
PmZ1bmNzID0gJnJvY2tjaGlwX2x2ZHNfYnJpZGdlX2Z1bmNzOwo+IC0KPiAgCQlyZXQgPSBkcm1f
YnJpZGdlX2F0dGFjaChlbmNvZGVyLCBsdmRzLT5icmlkZ2UsIE5VTEwsIERSTV9CUklER0VfQVRU
QUNIX05PX0NPTk5FQ1RPUik7Cj4gIAkJaWYgKHJldCkKPiAgCQkJZ290byBlcnJfZnJlZV9icmlk
Z2U7Cj4gCgpSZXZpZXdlZC1ieTogQ2hhb3lpIENoZW4gPGNoYW95aS5jaGVuQHJvY2stY2hpcHMu
Y29tPgoKLS0gCkJlc3QsIApDaGFveWkKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2No
aXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
