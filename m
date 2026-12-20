Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AAC606A332
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 07:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LpgoTIpm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=T7tICZhs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uy/7FMzq9xpSVVdjXyZZTh30jjAAhXggGLbh9n/xJCk=; b=LpgoTIpmVDeqfhn1aYVicCDFSz
	JJVqXgXA2M/udr96g3tCNEoB6rNulVZxK7JZvglssLDXy5bSaH/2Com9CSoxph/fSnP/Ok+ftAjYp
	QDsrKWrbhh8SbErALMD9qbeKOLg0bQnc6l+lyjkURQmFoBHZ9zsC/C/MEsS0h//J4WGurfb7Yee1S
	hqhlSqaUOMT83kKPnLHtJ1iQ4dQyKQXgMnTwTGGc4SpdW3rZOr5UC8pRhG3zLlPgRAC6kx75Tr/+O
	E+ctou2B4cuyp+TqxyQkN6r27PM2mtA+SlN0Sq2xd5+H2rTI5+ydvcH9MjRA4PLBbUxLzIIYOB8eE
	4YHfT8qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBoB-00000005q42-2YxI;
	Sun, 20 Dec 2026 07:58:19 +0000
Received: from mail-m16023653153.xmail.ntesmail.com ([160.236.53.153])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBo7-00000005q3d-2PDZ;
	Sun, 20 Dec 2026 07:58:17 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 718f9a55a;
	Sun, 20 Dec 2026 15:58:11 +0800 (GMT+08:00)
Message-ID: <e7cb57d0-08c7-4d54-a31c-866340b7a774@rock-chips.com>
Date: Sun, 20 Dec 2026 15:58:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: Alexey Charkov <alchark@flipper.net>, Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
 <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
X-HM-Tid: 0aa292754e1b03a7kunm4c35cdd82f0576
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSBlNVkpKQ00aSxkdGhlLT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=T7tICZhsEd6fFZJ5iI4XPlvbBaW9T5oLawgC41SrQkXnw+DBt4MX7XdNFYsWQZH0y+P4hJH0iI7lgpqH5kizERZg+PEQjAR919Bw079+23FcXouk3BkSYnV5eiZoEjfAUkkCXy11N9hfe0YaKIEMTnP9QkVwC9MnEwXbUueARxs=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=+Umkt+daQDdy97sLHDu+pquXuRSQqG+0Fs4BcEG/3ro=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_235816_355701_14100D52 
X-CRM114-Status: GOOD (  23.53  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWxleGV5LAoKT24gMTIvMjAvMjAyNiAxMjo0NCBQTSwgQWxleGV5IENoYXJrb3Ygd3JvdGU6
Cj4gSGkgQ2hhb3lpLAo+IAo+IE9uIFNhdCwgRGVjIDE5LCAyMDI2IGF0IDExOjM04oCvQU0gQ2hh
b3lpIENoZW4gPGtlcm5lbEBhaXJreWkuY29tPiB3cm90ZToKPj4KPj4gRnJvbTogQ2hhb3lpIENo
ZW4gPGNoYW95aS5jaGVuQHJvY2stY2hpcHMuY29tPgo+Pgo+PiBIRE1JIGFuZCBEUCBnZW5lcmFs
bHkgcmVxdWlyZSBhbiBhY2N1cmF0ZSBwaXhlbCBjbG9jaywgb3RoZXJ3aXNlIGl0Cj4+IG1heSBj
YXVzZSBkaXNwbGF5IGdsaXRjaGVzLgo+Pgo+PiBMZXQncyBjaGVjayBpdCBpbiB2b3AyX2NydGNf
YXRvbWljX2NoZWNrKCkuCj4+Cj4+IFNpZ25lZC1vZmYtYnk6IENoYW95aSBDaGVuIDxjaGFveWku
Y2hlbkByb2NrLWNoaXBzLmNvbT4KPj4gLS0tCj4+IENoYW5nZXMgaW4gdjI6Cj4+IC0gUmVsYXgg
dGhlIGZyZXF1ZW5jeSB0b2xlcmFuY2UgdG8gMC41JShBbGV4ZXkpLgo+PiAtIFRyeSB0byBnZXQg
cmVhbCBmcmVxdWVuY3kgb2YgZGNsayhzYXNoaWtvKS4KPj4gLSBVc2UgZHJtX2RiZygpIGluc3Rl
YWQgb2YgZHJtX3dhcm4oKShzYXNoaWtvKS4KPj4gLS0tCj4+ICBkcml2ZXJzL2dwdS9kcm0vcm9j
a2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYyB8IDU5ICsrKysrKysrKysrKysrKysrKysrKysrKysr
KysKPj4gIDEgZmlsZSBjaGFuZ2VkLCA1OSBpbnNlcnRpb25zKCspCj4+Cj4+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYyBiL2RyaXZlcnMv
Z3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wMi5jCj4+IGluZGV4IGM3ZTY4OTgxNzA3
ZC4uNzUzODliMTkwYWY1IDEwMDY0NAo+PiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAv
cm9ja2NoaXBfZHJtX3ZvcDIuYwo+PiArKysgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9j
a2NoaXBfZHJtX3ZvcDIuYwo+PiBAQCAtMjA2NSw2ICsyMDY1LDYxIEBAIHN0YXRpYyBpbnQgdm9w
Ml9jcnRjX2F0b21pY19jaGVja19nYW1tYShzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwKPj4g
ICAgICAgICByZXR1cm4gMDsKPj4gIH0KPj4KPj4gK3N0YXRpYyBpbnQgdm9wMl9jcnRjX2F0b21p
Y19jaGVja19kY2xrKHN0cnVjdCB2b3AyX3ZpZGVvX3BvcnQgKnZwLAo+PiArICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZHJtX2NydGMgKmNydGMsCj4+ICsgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fYXRvbWljX2NvbW1p
dCAqc3RhdGUsCj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVj
dCBkcm1fY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSkKPj4gK3sKPj4gKyAgICAgICBzdHJ1Y3Qgdm9w
MiAqdm9wMiA9IHZwLT52b3AyOwo+PiArICAgICAgIHN0cnVjdCByb2NrY2hpcF9jcnRjX3N0YXRl
ICp2Y3N0YXRlID0gdG9fcm9ja2NoaXBfY3J0Y19zdGF0ZShjcnRjX3N0YXRlKTsKPj4gKyAgICAg
ICBzdHJ1Y3QgZHJtX2VuY29kZXIgKmVuY29kZXI7Cj4+ICsgICAgICAgbG9uZyByZXF1ZXN0X3Jh
dGUgPSAwLCByb3VuZF9yYXRlOwo+PiArCj4+ICsgICAgICAgaWYgKCFjcnRjX3N0YXRlLT5lbmFi
bGUgfHwgIWRybV9hdG9taWNfY3J0Y19uZWVkc19tb2Rlc2V0KGNydGNfc3RhdGUpKQo+PiArICAg
ICAgICAgICAgICAgcmV0dXJuIDA7Cj4+ICsKPj4gKyAgICAgICBpZiAodmNzdGF0ZS0+b3V0cHV0
X3R5cGUgIT0gRFJNX01PREVfQ09OTkVDVE9SX0hETUlBICYmCj4+ICsgICAgICAgICAgIHZjc3Rh
dGUtPm91dHB1dF90eXBlICE9IERSTV9NT0RFX0NPTk5FQ1RPUl9EaXNwbGF5UG9ydCkKPj4gKyAg
ICAgICAgICAgICAgIHJldHVybiAwOwo+IAo+IERvZXMgdGhlIHNhbWUgbG9naWMgYXBwbHkgdG8g
ZURQLCB0b28sIGVzcGVjaWFsbHkgZ2l2ZW4gdGhhdCBpdCBjYW4KPiBkcml2ZSBhIHJlZ3VsYXIg
RFAgY29ubmVjdG9yIHZpYSBhbiBvbmJvYXJkIGFkYXB0ZXIsIGFzIEkgYmVsaWV2ZSBzb21lCj4g
Q2hlcnJ5IGNhcnJpZXIgYm9hcmQgZG9lcz8KPgoKWWVzLCB0aGF0IGNvdWxkIGJlIHRoZSBjYXNl
LiBARGFtb24gbWF5IGtub3cgbW9yZSBkZXRhaWxzLgoKPj4gKyAgICAgICAvKgo+PiArICAgICAg
ICAqIFdoZW4gdGhlIEhETUkgUExMIGlzIGF2YWlsYWJsZSwgd2UgYXNzdW1lZCB0aGF0IGFueSBm
cmVxdWVuY2llcyBjYW4gYmUgb2J0YWluZWQuCj4+ICsgICAgICAgICogT3RoZXJ3aXNlLCB1c2Ug
dGhlIHN5c3RlbSBDUlUgYW5kIGNoZWNrIGlmIHRoZSBmcmVxdWVuY3kgaXMgYXZhaWxhYmxlLgo+
PiArICAgICAgICAqLwo+PiArICAgICAgIGlmICh2b3AyLT5wbGxfaGRtaXBoeTAgfHwgdm9wMi0+
cGxsX2hkbWlwaHkxKSB7Cj4gCj4gQ2FuIHdlIGFsc28gY2hlY2sgdGhlIGxpbmsgdHlwZSwgc28g
dGhhdCB0aGUgbG9naWMgZG9lc24ndCBicmVhayBvbmNlCj4gRlJMIGlzIGludHJvZHVjZWQsIHdo
aWNoIHVzZXMgdGhlIFBIWSBQTEwgZm9yIHRoZSBsaW5rIGNsb2NrIGluc3RlYWQKPiBvZiB0aGUg
cGl4ZWwgY2xvY2s/Cj4gCgpJJ3ZlIGNvbnNpZGVyZWQgdGhpcyBwcm9ibGVtLiBNYXliZSB3ZSBj
b3VsZCBhZGQgc29tZSBsb2dpYyBpbgp2b3AyX2hkbWlfcGh5X2dldF9wYXJlbnQoKS4gQnV0IHRo
aXMgbWF5IGludm9sdmUgc29tZSBkZXRhaWxzLApzbyBJIHRoaW5rIGl0IHdvdWxkIGJlIGJldHRl
ciB0byByZXZpc2l0IHRoaXMgd2hlbiB3ZSBhZGQgRlJMIHN1cHBvcnQuCgo+PiArICAgICAgICAg
ICAgICAgc3RydWN0IGNsayAqcGxsX2hkbWlwaHk7Cj4+ICsKPj4gKyAgICAgICAgICAgICAgIHBs
bF9oZG1pcGh5ID0gdm9wMl9oZG1pX3BoeV9nZXRfcGFyZW50KHZvcDIsIGNydGMsIHN0YXRlLCBj
cnRjX3N0YXRlKTsKPj4gKyAgICAgICAgICAgICAgIGlmIChwbGxfaGRtaXBoeSkKPj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgcmV0dXJuIDA7Cj4+ICsgICAgICAgfQo+PiArCj4+ICsgICAgICAg
ZHJtX2Zvcl9lYWNoX2VuY29kZXJfbWFzayhlbmNvZGVyLCBjcnRjLT5kZXYsIGNydGNfc3RhdGUt
PmVuY29kZXJfbWFzaykgewo+PiArICAgICAgICAgICAgICAgc3RydWN0IHJvY2tjaGlwX2VuY29k
ZXIgKnJrZW5jb2RlciA9IHRvX3JvY2tjaGlwX2VuY29kZXIoZW5jb2Rlcik7Cj4+ICsKPj4gKyAg
ICAgICAgICAgICAgIHJlcXVlc3RfcmF0ZSA9IHZvcDItPm9wcy0+Z2V0X2RjbGtfcmF0ZSh2cCwg
cmtlbmNvZGVyLT5jcnRjX2VuZHBvaW50X2lkLAo+PiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNydGNfc3RhdGUpOwo+PiArICAgICAgIH0K
Pj4gKwo+PiArICAgICAgIGlmIChjcnRjX3N0YXRlLT5hZGp1c3RlZF9tb2RlLmZsYWdzICYgRFJN
X01PREVfRkxBR19EQkxDTEspCj4+ICsgICAgICAgICAgICAgICByZXF1ZXN0X3JhdGUgKj0gMjsK
Pj4gKwo+PiArICAgICAgIGlmICghcmVxdWVzdF9yYXRlKQo+PiArICAgICAgICAgICAgICAgcmV0
dXJuIC1FSU5WQUw7Cj4+ICsKPj4gKyAgICAgICByb3VuZF9yYXRlID0gY2xrX3JvdW5kX3JhdGUo
dnAtPmRjbGssIHJlcXVlc3RfcmF0ZSk7Cj4+ICsgICAgICAgaWYgKHJvdW5kX3JhdGUgPCAwKQo+
PiArICAgICAgICAgICAgICAgcmV0dXJuIC1FSU5WQUw7Cj4+ICsgICAgICAgaWYgKGFicyhyb3Vu
ZF9yYXRlIC0gcmVxdWVzdF9yYXRlKSA+IHJlcXVlc3RfcmF0ZSAvIDIwMCkgewo+IAo+IENhbiB0
aGlzIHRydW5jYXRpbmcgZGl2aXNpb24gbWlzZmlyZSBmb3IgYW55IG5vbi1yb3VuZCByYXRlcz8g
SXQncwo+IHBlcmhhcHMgdW5saWtlbHksIGJ1dCBzd2FwcGluZyB0aGUgZXhwcmVzc2lvbiBhcm91
bmQgdG8gbWFrZSB0aGUgMjAwIGEKPiBtdWx0aXBsaWVyIGluc3RlYWQgb2YgYSBkaXZpc29yIG1p
Z2h0IGJlIGdvb2QgcmVnYXJkbGVzcywgZ2l2ZW4gdGhhdAo+IHRoaXMgb25seSBydW5zIG9uIEFB
cmNoNjQgYW5kIHRodXMgd29uJ3Qgb3ZlcmZsb3cgdGhlIGxvbmcgdHlwZS4KPiAKCkl0IG1ha2Vz
IHNlbnNlLiBNdWx0aXBsaWVyIGlzIGFsc28gZmFzdGVyIHRoYW4gZGl2aXNvci4KCi0tIApCZXN0
LCAKQ2hhb3lpCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXJvY2tjaGlwCg==
