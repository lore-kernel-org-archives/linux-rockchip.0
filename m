Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896F3606A333
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 06:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XH6X9Dbz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fDtAfuEL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9hJpYTOZyZ5BJvu9D8HdYJMN0KRYgP3G2j1/HmdQtrI=; b=XH6X9DbzEIFYTF6M/sUJ+W6XWS
	ulHY9EFiRhzjEwBcBf2qdahd5GXJT+1gBBT/EPDyXmiuBAOPzuLaBbM3RRBKT3NTZ51pP2VLUSmW1
	jGso+GLOWK6TOBH5KEq4DA8yugV/pzf5hfYQJAbLC4ZgwWnNQVfHF6yc0pYr1QgjGVrNBaEBrRSNM
	oDVPf6rIX3g8y6CtfZ98eY1cXiTSMuZ/bIQjyzHh19wCFfWqUR9uKNbpKaNmmi9vR73y9DbD7M0cd
	5yWbUSUwPx1rtY0XWAzcmRZIH1pX2re0SSPHPIoKYcH6dLCxyty48GfmB2OyMXQJBOg+T+D38Suyp
	ikiGwKzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfX0p-00000007HXI-1sep;
	Mon, 21 Dec 2026 06:36:47 +0000
Received: from mail-m60127.netease.com ([210.79.60.127])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfX0i-00000007HWP-2KqG;
	Mon, 21 Dec 2026 06:36:44 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71a58db6c;
	Mon, 21 Dec 2026 14:36:35 +0800 (GMT+08:00)
Message-ID: <76fdce25-391c-4ea0-9de3-39a1198bcdc3@rock-chips.com>
Date: Mon, 21 Dec 2026 14:36:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Alexey Charkov <alchark@flipper.net>, Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
 <e7cb57d0-08c7-4d54-a31c-866340b7a774@rock-chips.com>
 <WY2Ag41-T0yqBpDmyUmJhw@sntech.de>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <WY2Ag41-T0yqBpDmyUmJhw@sntech.de>
X-HM-Tid: 0aa29750f51c03a7kunme812bd243fe838
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTEtMVh9KTR4eQkpLSRkeH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=fDtAfuELOJW4QKZl1nRjO7rli2ICfHZiHb+lHhzn6+RIXGmp32Ls0TI4xLlASbQqaSqq2cDGTsuRvQ5OlXdhJD+b0kyqvSGHwYTBUaYeveOd8PK+8dRm8YeqnAzCHo+Nuq3oFiXrKsxZHLuKIb7LCqjyrpHEo901mepT3g0YIBY=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=GTo/7Liaca2dPmPb/oCQQETRKrP7322CVODpi3aRsHQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_223641_427212_648F898E 
X-CRM114-Status: GOOD (  13.24  )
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMjAvMjAyNiA4OjIxIFBNLCBIZWlrbyBTdMO8Ym5lciB3cm90ZToKPiBBbSBTb25udGFn
LCAyMC4gRGV6ZW1iZXIgMjAyNiwgMDg6NTg6MDggTWl0dGVsZXVyb3DDpGlzY2hlIE5vcm1hbHpl
aXQgc2NocmllYiBDaGFveWkgQ2hlbjoKPj4gSGkgQWxleGV5LAo+Pgo+PiBPbiAxMi8yMC8yMDI2
IDEyOjQ0IFBNLCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToKPj4+IEhpIENoYW95aSwKPj4+Cj4+PiBP
biBTYXQsIERlYyAxOSwgMjAyNiBhdCAxMTozNOKAr0FNIENoYW95aSBDaGVuIDxrZXJuZWxAYWly
a3lpLmNvbT4gd3JvdGU6Cj4+Pj4KPj4+PiBGcm9tOiBDaGFveWkgQ2hlbiA8Y2hhb3lpLmNoZW5A
cm9jay1jaGlwcy5jb20+Cj4+Pj4KPj4+PiBIRE1JIGFuZCBEUCBnZW5lcmFsbHkgcmVxdWlyZSBh
biBhY2N1cmF0ZSBwaXhlbCBjbG9jaywgb3RoZXJ3aXNlIGl0Cj4+Pj4gbWF5IGNhdXNlIGRpc3Bs
YXkgZ2xpdGNoZXMuCj4+Pj4KPj4+PiBMZXQncyBjaGVjayBpdCBpbiB2b3AyX2NydGNfYXRvbWlj
X2NoZWNrKCkuCj4+Pj4KPj4+PiBTaWduZWQtb2ZmLWJ5OiBDaGFveWkgQ2hlbiA8Y2hhb3lpLmNo
ZW5Acm9jay1jaGlwcy5jb20+Cj4+Pj4gLS0tCj4+Pj4gQ2hhbmdlcyBpbiB2MjoKPj4+PiAtIFJl
bGF4IHRoZSBmcmVxdWVuY3kgdG9sZXJhbmNlIHRvIDAuNSUoQWxleGV5KS4KPj4+PiAtIFRyeSB0
byBnZXQgcmVhbCBmcmVxdWVuY3kgb2YgZGNsayhzYXNoaWtvKS4KPj4+PiAtIFVzZSBkcm1fZGJn
KCkgaW5zdGVhZCBvZiBkcm1fd2FybigpKHNhc2hpa28pLgo+Pj4+IC0tLQo+Pj4+ICBkcml2ZXJz
L2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYyB8IDU5ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysKPj4+PiAgMSBmaWxlIGNoYW5nZWQsIDU5IGluc2VydGlvbnMoKykKPj4+
Pgo+Pj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJt
X3ZvcDIuYyBiL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wMi5jCj4+
Pj4gaW5kZXggYzdlNjg5ODE3MDdkLi43NTM4OWIxOTBhZjUgMTAwNjQ0Cj4+Pj4gLS0tIGEvZHJp
dmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMKPj4+PiArKysgYi9kcml2
ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYwo+Pj4+IEBAIC0yMDY1LDYg
KzIwNjUsNjEgQEAgc3RhdGljIGludCB2b3AyX2NydGNfYXRvbWljX2NoZWNrX2dhbW1hKHN0cnVj
dCB2b3AyX3ZpZGVvX3BvcnQgKnZwLAo+Pj4+ICAgICAgICAgcmV0dXJuIDA7Cj4+Pj4gIH0KPj4+
Pgo+Pj4+ICtzdGF0aWMgaW50IHZvcDJfY3J0Y19hdG9taWNfY2hlY2tfZGNsayhzdHJ1Y3Qgdm9w
Ml92aWRlb19wb3J0ICp2cCwKPj4+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBzdHJ1Y3QgZHJtX2NydGMgKmNydGMsCj4+Pj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgc3RydWN0IGRybV9hdG9taWNfY29tbWl0ICpzdGF0ZSwKPj4+PiArICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZHJtX2NydGNfc3RhdGUg
KmNydGNfc3RhdGUpCj4+Pj4gK3sKPj4+PiArICAgICAgIHN0cnVjdCB2b3AyICp2b3AyID0gdnAt
PnZvcDI7Cj4+Pj4gKyAgICAgICBzdHJ1Y3Qgcm9ja2NoaXBfY3J0Y19zdGF0ZSAqdmNzdGF0ZSA9
IHRvX3JvY2tjaGlwX2NydGNfc3RhdGUoY3J0Y19zdGF0ZSk7Cj4+Pj4gKyAgICAgICBzdHJ1Y3Qg
ZHJtX2VuY29kZXIgKmVuY29kZXI7Cj4+Pj4gKyAgICAgICBsb25nIHJlcXVlc3RfcmF0ZSA9IDAs
IHJvdW5kX3JhdGU7Cj4+Pj4gKwo+Pj4+ICsgICAgICAgaWYgKCFjcnRjX3N0YXRlLT5lbmFibGUg
fHwgIWRybV9hdG9taWNfY3J0Y19uZWVkc19tb2Rlc2V0KGNydGNfc3RhdGUpKQo+Pj4+ICsgICAg
ICAgICAgICAgICByZXR1cm4gMDsKPj4+PiArCj4+Pj4gKyAgICAgICBpZiAodmNzdGF0ZS0+b3V0
cHV0X3R5cGUgIT0gRFJNX01PREVfQ09OTkVDVE9SX0hETUlBICYmCj4+Pj4gKyAgICAgICAgICAg
dmNzdGF0ZS0+b3V0cHV0X3R5cGUgIT0gRFJNX01PREVfQ09OTkVDVE9SX0Rpc3BsYXlQb3J0KQo+
Pj4+ICsgICAgICAgICAgICAgICByZXR1cm4gMDsKPj4+Cj4+PiBEb2VzIHRoZSBzYW1lIGxvZ2lj
IGFwcGx5IHRvIGVEUCwgdG9vLCBlc3BlY2lhbGx5IGdpdmVuIHRoYXQgaXQgY2FuCj4+PiBkcml2
ZSBhIHJlZ3VsYXIgRFAgY29ubmVjdG9yIHZpYSBhbiBvbmJvYXJkIGFkYXB0ZXIsIGFzIEkgYmVs
aWV2ZSBzb21lCj4+PiBDaGVycnkgY2FycmllciBib2FyZCBkb2VzPwo+Pj4KPj4KPj4gWWVzLCB0
aGF0IGNvdWxkIGJlIHRoZSBjYXNlLiBARGFtb24gbWF5IGtub3cgbW9yZSBkZXRhaWxzLgo+IAo+
IHllcCwgZURQIGNhbiBkcml2ZSBhIF9yZWFsXyBEUCBkaXNwbGF5IFswXSBqdXN0IGZpbmUgKEkg
ZXZlbiBnZXQgbmljZSA0SykuCj4gQW5kIHdpdGggRGFtb24ncyBydW5uaW5nIGhvdHBsdWcgc2Vy
aWVzLCB0aGlzIHdvcmtzIHJlYWxseSBuaWNlIHBsdWdnaW5nCj4gaW4gZGlmZmVyZW50IG1vbml0
b3JzLgo+IAo+IFNlZSByazM1ODgtdGlnZXItZGlzcGxheXBvcnQtY2Fycmllci5kdHMgWzFdIC4K
PiAKClRoYW5rcyBmb3Igc2hhcmluZyB0aGlzIGluZm9ybWF0aW9uLiBJIGp1c3QgYXNrZWQgRGFt
b24sIGFuZCBoZSB0b2xkIG1lCnRoYXQgZXZlbiBpZiB0aGUgZURQIGNsb2NrIGhhcyBhIHJlbGF0
aXZlbHkgbGFyZ2UgZGV2aWF0aW9uLCB0aGUgb25seSAKY29uc2VxdWVuY2UgbWF5IGJlIGEgZnJh
bWUgcmF0ZSBtaXNtYXRjaC4gCgpUaGVyZWZvcmUsIEkgcHJlZmVyIHRvIGxlYXZlIHRoaXMgYXMg
aXMuCgo+IAo+IEhlaWtvCj4gCj4gCj4gWzBdIEhETUkgdG8gRFAgYWRhcHRlcnMgdXNlIHRoZSBE
UCsgbW9kZSwgd2hlcmUgdGhlIERQIGNvbnRyb2xsZXIgc29ydCBvZgo+IGVtYmVkZGVkcyBoZG1p
IHNpZ25hbHMgd2hlcmUgYSBzaW1wbGUgcGFzc2l2ZSBhZGFwdGVyIGNhbiBqdXN0IGFkanVzdCB0
aGUKPiB2b2x0YWdlcy4gU28gdGhlIGVEUCBqdXN0IGNhbm5vdCBkbyB0aGlzIERQKyAuCj4gWzFd
IGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L3RvcnZhbGRz
L2xpbnV4LmdpdC90cmVlL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LXRpZ2Vy
LWRpc3BsYXlwb3J0LWNhcnJpZXIuZHRzCgotLSAKQmVzdCwgCkNoYW95aQoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGlu
ZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
