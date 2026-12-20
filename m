Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8D7606A325
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 07:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r13ziQ1J;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Wa4rnLzO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CfhLJWUND/CUttpDPxjTWuP2n8DhU2D2Rl5IBd3XiTc=; b=r13ziQ1JfZY9yZrHbbVbemHPtD
	fN1PiKUg8WjsxWT34IhSV/LyLXvLSZMWnulg7Aqq+Di4ar4dNYYghqlWCshNWrKOENiiwuSpVZtmK
	2gowIsxq0ZXqULEavR+bzHTQpOP80C09GfMZNz1aiG20NR7P9TbWtKMKXqN9mG/XOe7PZkJFjQ9rw
	CaEmfFRl1LHnf+OIo7gL9XrnsLc1LMoEhXewfhcydURg796Ml8KRCjaj5Mb/uDWLqQ2DLD0r1b1Cp
	GMawLm6bE4ivAbthxAyRRfPXvk2UxDkTWdCvW6LHsG8KxVIKUqey/+006yP7Yz+ylNnPPucSsd4LD
	q6jCIbqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBaE-00000005ooM-3IWw;
	Sun, 20 Dec 2026 07:43:54 +0000
Received: from mail-m1602365341.xmail.ntesmail.com ([160.236.53.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBaC-00000005ons-1P93;
	Sun, 20 Dec 2026 07:43:53 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 718f7c18c;
	Sun, 20 Dec 2026 15:43:48 +0800 (GMT+08:00)
Message-ID: <cf9c5892-f123-4a40-8331-a1686a7fdb40@rock-chips.com>
Date: Sun, 20 Dec 2026 15:43:45 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] drm/rockchip: vop2: Extract HDMI PHY PLL parent
 selection helper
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
 <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
 <CAKTNdwGRN0V3WFTi1AMtM7KOn8sH2_KetcHHKHq3CyKc0AdxPA@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwGRN0V3WFTi1AMtM7KOn8sH2_KetcHHKHq3CyKc0AdxPA@mail.gmail.com>
X-HM-Tid: 0aa29268236503a7kunm4d4e969a2edbca
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGk9CVh8fHhoaS0gaQ0sYT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Wa4rnLzOwVKRgJSaaBE8+WeifD00SPo3JBYhWo6GIgpLhaoM/aAy84wuKoP0M8D+aSkR9UZCNgz8Km5AspWxvk/Sh5W7JZk1VZIQWehvAHnKa2y6ePDY6+htVY2ON+VQOMRzPauI7JNx2xMP7YhgAtEp5+hYZhBX4GgN1gWSJTw=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=x34Vap0JdfUQLdbXcfgRjdIhEho3/xPinKd9gtMS59s=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_234352_643768_C6E1EAFC 
X-CRM114-Status: GOOD (  13.52  )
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

SGkgQWxleGV5LAoKT24gMTIvMjAvMjAyNiAxMjozMCBQTSwgQWxleGV5IENoYXJrb3Ygd3JvdGU6
Cj4gSGkgQ2hhb3lpLAo+IAo+IE9uIFNhdCwgRGVjIDE5LCAyMDI2IGF0IDExOjMz4oCvQU0gQ2hh
b3lpIENoZW4gPGtlcm5lbEBhaXJreWkuY29tPiB3cm90ZToKPj4KPj4gRnJvbTogQ2hhb3lpIENo
ZW4gPGNoYW95aS5jaGVuQHJvY2stY2hpcHMuY29tPgo+Pgo+PiBNb3ZlIHRoZSBIRE1JIFBIWSBQ
TEwgcGFyZW50IHNlbGVjdGlvbiBvdXQgb2Ygdm9wMl9jcnRjX2F0b21pY19lbmFibGUoKQo+PiBp
bnRvIGEgaGVscGVyIGZvciByZXVzZS4KPj4KPj4gU2lnbmVkLW9mZi1ieTogQ2hhb3lpIENoZW4g
PGNoYW95aS5jaGVuQHJvY2stY2hpcHMuY29tPgo+PiAtLS0KPj4gIGRyaXZlcnMvZ3B1L2RybS9y
b2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wMi5jIHwgNDQgKysrKysrKysrKysrKysrKysrLS0tLS0t
LS0tLQo+PiAgMSBmaWxlIGNoYW5nZWQsIDI4IGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygt
KQo+Pgo+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2Ry
bV92b3AyLmMgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYwo+
PiBpbmRleCA3NmQxNTFiOGJjNTIuLmM3ZTY4OTgxNzA3ZCAxMDA2NDQKPj4gLS0tIGEvZHJpdmVy
cy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMKPj4gKysrIGIvZHJpdmVycy9n
cHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMKPj4gQEAgLTE4MTYsNiArMTgxNiwz
MyBAQCBzdGF0aWMgYm9vbCB2b3AyX2hkbWlfcGh5X3BsbF91c2FibGUoc3RydWN0IGRybV9hdG9t
aWNfY29tbWl0ICpzdGF0ZSwKPj4gICAgICAgICByZXR1cm4gcmF0ZSAmJiByYXRlIDw9IEhETUlf
Ml8wX1RNRFNfQ0hBUl9SQVRFX01BWF9IWjsKPj4gIH0KPj4KPj4gK3N0YXRpYyBpbmxpbmUgc3Ry
dWN0IGNsayAqdm9wMl9oZG1pX3BoeV9nZXRfcGFyZW50KHN0cnVjdCB2b3AyICp2b3AyLAo+PiAr
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3Qg
ZHJtX2NydGMgKmNydGMsCj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHN0cnVjdCBkcm1fYXRvbWljX2NvbW1pdCAqc3RhdGUsCj4+ICsgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fY3J0
Y19zdGF0ZSAqY3J0Y19zdGF0ZSkKPj4gK3sKPj4gKyAgICAgICBzdHJ1Y3QgY2xrICpwbGxfaGRt
aXBoeSA9IE5VTEw7Cj4+ICsgICAgICAgc3RydWN0IGRybV9lbmNvZGVyICplbmNvZGVyOwo+PiAr
Cj4+ICsgICAgICAgZHJtX2Zvcl9lYWNoX2VuY29kZXJfbWFzayhlbmNvZGVyLCBjcnRjLT5kZXYs
IGNydGNfc3RhdGUtPmVuY29kZXJfbWFzaykgewo+PiArICAgICAgICAgICAgICAgc3RydWN0IHJv
Y2tjaGlwX2VuY29kZXIgKnJrZW5jb2RlciA9IHRvX3JvY2tjaGlwX2VuY29kZXIoZW5jb2Rlcik7
Cj4+ICsKPj4gKyAgICAgICAgICAgICAgIGlmIChya2VuY29kZXItPmNydGNfZW5kcG9pbnRfaWQg
PT0gUk9DS0NISVBfVk9QMl9FUF9IRE1JMCkKPj4gKyAgICAgICAgICAgICAgICAgICAgICAgcGxs
X2hkbWlwaHkgPSB2b3AyLT5wbGxfaGRtaXBoeTA7Cj4+ICsgICAgICAgICAgICAgICBlbHNlIGlm
IChya2VuY29kZXItPmNydGNfZW5kcG9pbnRfaWQgPT0gUk9DS0NISVBfVk9QMl9FUF9IRE1JMSkK
Pj4gKyAgICAgICAgICAgICAgICAgICAgICAgcGxsX2hkbWlwaHkgPSB2b3AyLT5wbGxfaGRtaXBo
eTE7Cj4+ICsgICAgICAgICAgICAgICBlbHNlCj4+ICsgICAgICAgICAgICAgICAgICAgICAgIGNv
bnRpbnVlOwo+IAo+IEknbSB3b25kZXJpbmcgaWYgdGhpcyBjbG9jayBzb3VyY2UgaXMgYWxzbyBh
cHBsaWNhYmxlIHRvIGVEUD8KPiAKClRoZSBjdXJyZW50IGNvZGUgb25seSB3b3JrcyBmb3IgSERN
SSwgYnV0IEkgdGhpbmsgaXQgY2FuIGJlIGdlbmVyYWxpemVkIHRvIAphbnkgZGlzcGxheSBpbnRl
cmZhY2UuCgotLSAKQmVzdCwgCkNoYW95aQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2Nr
Y2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
