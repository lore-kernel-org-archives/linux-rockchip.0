Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2EA606A325
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 12:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eOW5nNeV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=EGuIhTU9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ohwbvve6KvPgvPHZyhy9tXM/9EhzaMH6FXfXdq30HFA=; b=eOW5nNeVs1C8vStTpHHRCEILnP
	BoofoMSKHj8lGLKSbZK4/H7kyDvOzdLHsPwrmqWhgnGKdTSWos/5zcQLMH3eyuoIrzEBJ4xA/JH56
	CMhdOEj0No7Ht5wxtiTSV7Zijawt2adjNc83JILh8qygg32x/AR8lbuLORksUHLgfZf7Ago/l/puq
	SL7ffUTG5JEE5f9h6D1IasLvwtSQR3v1qZF9+0PS/Pqbl+s3rZD/GClpF5Yc/yw3ptr7cg4jU0+m0
	Htl+zRvCgtKoLkj/kBd4uMiojtRSZFNZMw5aEwLa6vMsr0afI3kwvA/HC1qsmGGxM4q20UEZusYiO
	NF4BxYRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFvl-000000069Gs-0cmY;
	Sun, 20 Dec 2026 12:22:25 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFvg-000000069G3-2WX4;
	Sun, 20 Dec 2026 12:22:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=M48zzLKSFHcdJZ2qqtqKymEUxgTWeqBmadMBC2bjOz0=; b=EGuIhTU9Ju82BIQjIca8Fe0ZmE
	wd/zS67u0wZFkq5yc0vrnD0bkXPT7sMk9WEDi1EkHoJQk2HZxt4B4nH3rRaYyMgU6KOPB2IwnqpLb
	j3I3OJhkeoHsC3jYnTztXEaNa4fYjhS9rt5NyWPleUZjXXvSs0Sv8mlQabjijBm6pYapgZ0K3KSJm
	VJbkJYohwGvixwjRpLA87rp+qHapvIK3FtrK4xAtKJOip9rzbNaSq1jMr6+pKehGGFyKUmP3gylNc
	QHDiMX01TFRkhQ+gFFuAbWFbS30otlXVdO7Dmd1PXzmZTI2oZNCQ6JI4eyO4yrPmKsI9Ne+rZMvd8
	1c8Sy0cg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Alexey Charkov <alchark@flipper.net>, Chaoyi Chen <kernel@airkyi.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
Date: Sun, 20 Dec 2026 13:21:53 +0100
Message-ID: <WY2Ag41-T0yqBpDmyUmJhw@sntech.de>
In-Reply-To: <e7cb57d0-08c7-4d54-a31c-866340b7a774@rock-chips.com>
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
 <e7cb57d0-08c7-4d54-a31c-866340b7a774@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042220_695631_B4C33D3E 
X-CRM114-Status: GOOD (  21.01  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gU29ubnRhZywgMjAuIERlemVtYmVyIDIwMjYsIDA4OjU4OjA4IE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQ2hhb3lpIENoZW46Cj4gSGkgQWxleGV5LAo+IAo+IE9uIDEy
LzIwLzIwMjYgMTI6NDQgUE0sIEFsZXhleSBDaGFya292IHdyb3RlOgo+ID4gSGkgQ2hhb3lpLAo+
ID4gCj4gPiBPbiBTYXQsIERlYyAxOSwgMjAyNiBhdCAxMTozNOKAr0FNIENoYW95aSBDaGVuIDxr
ZXJuZWxAYWlya3lpLmNvbT4gd3JvdGU6Cj4gPj4KPiA+PiBGcm9tOiBDaGFveWkgQ2hlbiA8Y2hh
b3lpLmNoZW5Acm9jay1jaGlwcy5jb20+Cj4gPj4KPiA+PiBIRE1JIGFuZCBEUCBnZW5lcmFsbHkg
cmVxdWlyZSBhbiBhY2N1cmF0ZSBwaXhlbCBjbG9jaywgb3RoZXJ3aXNlIGl0Cj4gPj4gbWF5IGNh
dXNlIGRpc3BsYXkgZ2xpdGNoZXMuCj4gPj4KPiA+PiBMZXQncyBjaGVjayBpdCBpbiB2b3AyX2Ny
dGNfYXRvbWljX2NoZWNrKCkuCj4gPj4KPiA+PiBTaWduZWQtb2ZmLWJ5OiBDaGFveWkgQ2hlbiA8
Y2hhb3lpLmNoZW5Acm9jay1jaGlwcy5jb20+Cj4gPj4gLS0tCj4gPj4gQ2hhbmdlcyBpbiB2MjoK
PiA+PiAtIFJlbGF4IHRoZSBmcmVxdWVuY3kgdG9sZXJhbmNlIHRvIDAuNSUoQWxleGV5KS4KPiA+
PiAtIFRyeSB0byBnZXQgcmVhbCBmcmVxdWVuY3kgb2YgZGNsayhzYXNoaWtvKS4KPiA+PiAtIFVz
ZSBkcm1fZGJnKCkgaW5zdGVhZCBvZiBkcm1fd2FybigpKHNhc2hpa28pLgo+ID4+IC0tLQo+ID4+
ICBkcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYyB8IDU5ICsrKysr
KysrKysrKysrKysrKysrKysrKysrKysKPiA+PiAgMSBmaWxlIGNoYW5nZWQsIDU5IGluc2VydGlv
bnMoKykKPiA+Pgo+ID4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9j
a2NoaXBfZHJtX3ZvcDIuYyBiL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1f
dm9wMi5jCj4gPj4gaW5kZXggYzdlNjg5ODE3MDdkLi43NTM4OWIxOTBhZjUgMTAwNjQ0Cj4gPj4g
LS0tIGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMKPiA+PiAr
KysgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYwo+ID4+IEBA
IC0yMDY1LDYgKzIwNjUsNjEgQEAgc3RhdGljIGludCB2b3AyX2NydGNfYXRvbWljX2NoZWNrX2dh
bW1hKHN0cnVjdCB2b3AyX3ZpZGVvX3BvcnQgKnZwLAo+ID4+ICAgICAgICAgcmV0dXJuIDA7Cj4g
Pj4gIH0KPiA+Pgo+ID4+ICtzdGF0aWMgaW50IHZvcDJfY3J0Y19hdG9taWNfY2hlY2tfZGNsayhz
dHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwKPiA+PiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBzdHJ1Y3QgZHJtX2NydGMgKmNydGMsCj4gPj4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IGRybV9hdG9taWNfY29tbWl0ICpzdGF0ZSwK
PiA+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZHJtX2Ny
dGNfc3RhdGUgKmNydGNfc3RhdGUpCj4gPj4gK3sKPiA+PiArICAgICAgIHN0cnVjdCB2b3AyICp2
b3AyID0gdnAtPnZvcDI7Cj4gPj4gKyAgICAgICBzdHJ1Y3Qgcm9ja2NoaXBfY3J0Y19zdGF0ZSAq
dmNzdGF0ZSA9IHRvX3JvY2tjaGlwX2NydGNfc3RhdGUoY3J0Y19zdGF0ZSk7Cj4gPj4gKyAgICAg
ICBzdHJ1Y3QgZHJtX2VuY29kZXIgKmVuY29kZXI7Cj4gPj4gKyAgICAgICBsb25nIHJlcXVlc3Rf
cmF0ZSA9IDAsIHJvdW5kX3JhdGU7Cj4gPj4gKwo+ID4+ICsgICAgICAgaWYgKCFjcnRjX3N0YXRl
LT5lbmFibGUgfHwgIWRybV9hdG9taWNfY3J0Y19uZWVkc19tb2Rlc2V0KGNydGNfc3RhdGUpKQo+
ID4+ICsgICAgICAgICAgICAgICByZXR1cm4gMDsKPiA+PiArCj4gPj4gKyAgICAgICBpZiAodmNz
dGF0ZS0+b3V0cHV0X3R5cGUgIT0gRFJNX01PREVfQ09OTkVDVE9SX0hETUlBICYmCj4gPj4gKyAg
ICAgICAgICAgdmNzdGF0ZS0+b3V0cHV0X3R5cGUgIT0gRFJNX01PREVfQ09OTkVDVE9SX0Rpc3Bs
YXlQb3J0KQo+ID4+ICsgICAgICAgICAgICAgICByZXR1cm4gMDsKPiA+IAo+ID4gRG9lcyB0aGUg
c2FtZSBsb2dpYyBhcHBseSB0byBlRFAsIHRvbywgZXNwZWNpYWxseSBnaXZlbiB0aGF0IGl0IGNh
bgo+ID4gZHJpdmUgYSByZWd1bGFyIERQIGNvbm5lY3RvciB2aWEgYW4gb25ib2FyZCBhZGFwdGVy
LCBhcyBJIGJlbGlldmUgc29tZQo+ID4gQ2hlcnJ5IGNhcnJpZXIgYm9hcmQgZG9lcz8KPiA+Cj4g
Cj4gWWVzLCB0aGF0IGNvdWxkIGJlIHRoZSBjYXNlLiBARGFtb24gbWF5IGtub3cgbW9yZSBkZXRh
aWxzLgoKeWVwLCBlRFAgY2FuIGRyaXZlIGEgX3JlYWxfIERQIGRpc3BsYXkgWzBdIGp1c3QgZmlu
ZSAoSSBldmVuIGdldCBuaWNlIDRLKS4KQW5kIHdpdGggRGFtb24ncyBydW5uaW5nIGhvdHBsdWcg
c2VyaWVzLCB0aGlzIHdvcmtzIHJlYWxseSBuaWNlIHBsdWdnaW5nCmluIGRpZmZlcmVudCBtb25p
dG9ycy4KClNlZSByazM1ODgtdGlnZXItZGlzcGxheXBvcnQtY2Fycmllci5kdHMgWzFdIC4KCgpI
ZWlrbwoKClswXSBIRE1JIHRvIERQIGFkYXB0ZXJzIHVzZSB0aGUgRFArIG1vZGUsIHdoZXJlIHRo
ZSBEUCBjb250cm9sbGVyIHNvcnQgb2YKZW1iZWRkZWRzIGhkbWkgc2lnbmFscyB3aGVyZSBhIHNp
bXBsZSBwYXNzaXZlIGFkYXB0ZXIgY2FuIGp1c3QgYWRqdXN0IHRoZQp2b2x0YWdlcy4gU28gdGhl
IGVEUCBqdXN0IGNhbm5vdCBkbyB0aGlzIERQKyAuClsxXSBodHRwczovL2dpdC5rZXJuZWwub3Jn
L3B1Yi9zY20vbGludXgva2VybmVsL2dpdC90b3J2YWxkcy9saW51eC5naXQvdHJlZS9hcmNoL2Fy
bTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC10aWdlci1kaXNwbGF5cG9ydC1jYXJyaWVyLmR0
cwoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tj
aGlwCg==
