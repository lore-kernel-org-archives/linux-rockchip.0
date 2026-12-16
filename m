Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1DB606A329
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3f0MDQyo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CFru4WEx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=km+EIHGz3QftEaKIf90qtU2SHNMo+C3eOK4gvoUDhG0=; b=3f0MDQyoZr4wrk7ljk4PpWr7b4
	+XMf0X+MMyfGQihbVwlqhL4ecwnj18nyBovfqoL8MNPKBqJrBuLrncUvxJN47n1tni5JxAmXw9XBW
	UFuOB3FuDWIE8fADwpQsKEr9aR1dKGG5zMW9JAktwfdjBcG3L5AY/RV48djC/knc2YNwMz2m4R+iq
	RbhmNsO/bd74hlETcBzWbQyR8t3/pFMlkXyOLWuQywiqd4LWZs6rRoOo1ILsMIp3hjgPQOwD8FqMT
	VnJFqmWJlbHcLTWeA43lQwKF39KKId3aYiDi0/VeIWcSCx4fh/5iYIx1kCp6tB0v0pWvz24K1zLJR
	/Z614kdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl9k-0000000D6nJ-2iI6;
	Wed, 16 Dec 2026 09:18:40 +0000
Received: from mail-m82204.xmail.ntesmail.com ([156.224.82.204])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl9d-0000000D6l4-25iL;
	Wed, 16 Dec 2026 09:18:38 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71244feef;
	Wed, 16 Dec 2026 17:18:28 +0800 (GMT+08:00)
Message-ID: <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
Date: Wed, 16 Dec 2026 17:18:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: Alexey Charkov <alchark@flipper.net>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan
 <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
 <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
 <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
 <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com>
X-HM-Tid: 0aa27e255ee403a7kunmc220c0c5930046
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT04YVklLQ0JNS0sfShhPTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=CFru4WExhDitRmnQLhR0PKhVD4GjfCb8DW2T5E4KADnfzbdNXsdcSsARD/KQ7zw5Dpqe4FCxjs4BWGnyqPPFCrJNFc5AWGmsKY1KIRSOlqQPOtHA9HquTK5pLJjarT72Z8coQ/g+l+hUJXnJFDScwHKD9qXZbVUzlPdXFlAh8mY=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=mo8+rNQrvQo/l2qujX97Iv5OIjkp7Cso6EFbsg5jLII=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011834_248092_E61C4722 
X-CRM114-Status: GOOD (  18.60  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMTYvMjAyNiA0OjU1IFBNLCBDaGFveWkgQ2hlbiB3cm90ZToKPiBPbiAxMi8xNi8yMDI2
IDQ6NDEgUE0sIEFsZXhleSBDaGFya292IHdyb3RlOgo+PiBPbiBXZWQsIERlYyAxNiwgMjAyNiBh
dCAxMjozMuKAr1BNIENoYW95aSBDaGVuIDxjaGFveWkuY2hlbkByb2NrLWNoaXBzLmNvbT4gd3Jv
dGU6Cj4+Pgo+Pj4gSGkgQWxleGV5LAo+Pj4KPj4+IE9uIDEyLzE2LzIwMjYgNDoyNCBQTSwgQWxl
eGV5IENoYXJrb3Ygd3JvdGU6Cj4+Pj4gSGkgQ2hhb3lpLAo+Pj4+Cj4+Pj4gT24gVHVlLCBEZWMg
MTUsIDIwMjYgYXQgMzo0NOKAr1BNIENoYW95aSBDaGVuIDxrZXJuZWxAYWlya3lpLmNvbT4gd3Jv
dGU6Cj4+Pj4+Cj4+Pj4+IEZyb206IENoYW95aSBDaGVuIDxjaGFveWkuY2hlbkByb2NrLWNoaXBz
LmNvbT4KPj4+Pj4KPj4+Pj4gSERNSSBhbmQgRFAgZ2VuZXJhbGx5IHJlcXVpcmUgYW4gYWNjdXJh
dGUgcGl4ZWwgY2xvY2ssIG90aGVyd2lzZSBpdAo+Pj4+PiBtYXkgY2F1c2UgZGlzcGxheSBnbGl0
Y2hlcy4KPj4+Pj4KPj4+Pj4gTGV0J3MgY2hlY2sgaXQgaW4gdm9wMl9jcnRjX2F0b21pY19jaGVj
aygpLgo+Pj4+Pgo+Pj4+PiBTaWduZWQtb2ZmLWJ5OiBDaGFveWkgQ2hlbiA8Y2hhb3lpLmNoZW5A
cm9jay1jaGlwcy5jb20+Cj4+Pj4+IC0tLQo+Pj4+PiAgZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlw
L3JvY2tjaGlwX2RybV92b3AyLmMgfCAyOSArKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4+
Pj4+ICAxIGZpbGUgY2hhbmdlZCwgMjkgaW5zZXJ0aW9ucygrKQo+Pj4+Pgo+Pj4+PiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMgYi9kcml2
ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYwo+Pj4+PiBpbmRleCA3NmQx
NTFiOGJjNTIuLjE2YzBlNGFlMjRkMSAxMDA2NDQKPj4+Pj4gLS0tIGEvZHJpdmVycy9ncHUvZHJt
L3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMKPj4+Pj4gKysrIGIvZHJpdmVycy9ncHUvZHJt
L3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMKPj4+Pj4gQEAgLTIwNTMsNiArMjA1MywzMSBA
QCBzdGF0aWMgaW50IHZvcDJfY3J0Y19hdG9taWNfY2hlY2tfZ2FtbWEoc3RydWN0IHZvcDJfdmlk
ZW9fcG9ydCAqdnAsCj4+Pj4+ICAgICAgICAgcmV0dXJuIDA7Cj4+Pj4+ICB9Cj4+Pj4+Cj4+Pj4+
ICtzdGF0aWMgaW50IHZvcDJfY3J0Y19hdG9taWNfY2hlY2tfZGNsayhzdHJ1Y3Qgdm9wMl92aWRl
b19wb3J0ICp2cCwKPj4+Pj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IHN0cnVjdCBkcm1fY3J0YyAqY3J0YywKPj4+Pj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHN0cnVjdCBkcm1fYXRvbWljX2NvbW1pdCAqc3RhdGUsCj4+Pj4+ICsgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZHJtX2NydGNfc3RhdGUg
KmNydGNfc3RhdGUpCj4+Pj4+ICt7Cj4+Pj4+ICsgICAgICAgc3RydWN0IHJvY2tjaGlwX2NydGNf
c3RhdGUgKnZjc3RhdGUgPSB0b19yb2NrY2hpcF9jcnRjX3N0YXRlKGNydGNfc3RhdGUpOwo+Pj4+
PiArICAgICAgIHVuc2lnbmVkIGxvbmcgcmVxdWVzdF9yYXRlLCByb3VuZF9yYXRlOwo+Pj4+PiAr
Cj4+Pj4+ICsgICAgICAgaWYgKGNydGNfc3RhdGUtPmFjdGl2ZSAmJgo+Pj4+PiArICAgICAgICAg
ICBkcm1fYXRvbWljX2NydGNfbmVlZHNfbW9kZXNldChjcnRjX3N0YXRlKSAmJgo+Pj4+PiArICAg
ICAgICAgICAodmNzdGF0ZS0+b3V0cHV0X3R5cGUgPT0gRFJNX01PREVfQ09OTkVDVE9SX0hETUlB
IHx8Cj4+Pj4+ICsgICAgICAgICAgICB2Y3N0YXRlLT5vdXRwdXRfdHlwZSA9PSBEUk1fTU9ERV9D
T05ORUNUT1JfRGlzcGxheVBvcnQpKSB7Cj4+Pj4+ICsgICAgICAgICAgICAgICByZXF1ZXN0X3Jh
dGUgPSBjcnRjX3N0YXRlLT5tb2RlLmNsb2NrOwo+Pj4+PiArICAgICAgICAgICAgICAgcm91bmRf
cmF0ZSA9IGNsa19yb3VuZF9yYXRlKHZwLT5kY2xrLCByZXF1ZXN0X3JhdGUgKiAxMDAwKSAvIDEw
MDA7Cj4+Pj4+ICsgICAgICAgICAgICAgICBpZiAocm91bmRfcmF0ZSAhPSByZXF1ZXN0X3JhdGUp
IHsKPj4+Pgo+Pj4+IFRoaXMgbG9va3Mgb3Zlcmx5IHN0cmljdC4gSSdtIHByZXR0eSBzdXJlIHRo
ZSBWRVNBIHNwZWMgYWxsb3dzIGZvciBhCj4+Pj4gfjAuNSUgdG9sZXJhbmNlIGFyb3VuZCB0aGUg
cmVxdWVzdGVkIHJhdGUsIHNvIHRoaXMgY2hlY2sgd2lsbCBmYWlsIG9uCj4+Pj4gcGVyZmVjdGx5
IHdvcmthYmxlIHBpeGVsIGNsb2NrcyBmb3Igd2VpcmQgZGlzcGxheSBtb2RlcyAoaS5lLiBub3Qg
NTk0LAo+Pj4+IG5vdCAxMTg4IGJ1dCBzb21lIG9ic2N1cmUgbm9uLXJvdW5kIHJhdGUgLSBJJ3Zl
IHJ1biBpbnRvIGEgbG90IG9mCj4+Pj4gdGhvc2Ugd2hlbiBzYW1wbGluZyBhIGRvemVuIG9mIGRp
ZmZlcmVudCBtb25pdG9ycyBteSBjb2xsZWFndWVzIGhhZAo+Pj4+IGFjY2VzcyB0bykuCj4+Pj4K
Pj4+PiBTaG91bGQgdGhlIGNoZWNrIGJlIG9uIGEgcmFuZ2UgYXJvdW5kIHRoZSByZXF1ZXN0ZWQg
cmF0ZSBpbnN0ZWFkPyBJbgo+Pj4+IG15IHRlc3RpbmcsIHVwIHRvIH4wLjIlIGRldmlhdGlvbiB3
b3JrZWQgZmluZSwgYnV0IG5vdCBuZWNlc3NhcmlseQo+Pj4+IDAuNSUuIFRoaXMgaXMgaW1wb3J0
YW50IGJlY2F1c2Ugd2Ugb25seSB1c2UgYSB0YWJsZSBsb29rdXAgZm9yIFBMTAo+Pj4+IHJhdGVz
IGluIExpbnV4LCBsYWNraW5nIHRoZSBhdXRvbWF0aWMgcGFyYW1ldGVyIGNhbGN1bGF0aW9uIHRo
YXQgdGhlCj4+Pj4gdmVuZG9yIGtlcm5lbCBhbmQgVS1Cb290IHVzZS4gV2UgY2Fubm90IHJlYWxp
c3RpY2FsbHkgYW50aWNpcGF0ZSB0aGUKPj4+PiBwYXJhbWV0ZXJzIGZvciBldmVyeSBzaW5nbGUg
b2JzY3VyZSBkY2xrIHJhdGUgdGhhdCBldmVyeSBkaXNwbGF5Cj4+Pj4gdmVuZG9yIGRlY2lkZWQg
dG8gaW5jbHVkZSBpbiB0aGVpciBFRElELgo+Pj4+Cj4+Pgo+Pj4gWWVzLCB0aGUgY3VycmVudCBp
bXBsZW1lbnRhdGlvbiBpcyBzdGlsbCBxdWl0ZSByb3VnaC4gVGhlIG1haW4gcmVhc29uCj4+PiBJ
IGRpZCB0aGlzIGlzIHRoYXQgdGhlIEhETUkgUExMIGNhbiBiYXNpY2FsbHkgZ2VuZXJhdGUgYW55
IGZyZXF1ZW5jaWVzCj4+PiB3ZSB3YW50IC4gSSB3aWxsIHJlbGF4IHRoZSByZXF1aXJlbWVudHMg
aW4gdGhlIG5leHQgdmVyc2lvbi4KPj4KPj4gSERNSSB5ZXMsIGJ1dCBEUCBsZXNzIHNvLCBhcyBp
dCByZWxpZXMgb24gYSBzeXN0ZW0gUExMIGZvciBpdHMgZGNsawo+PiBzb3VyY2luZy4gRnVydGhl
cm1vcmUsIG91ciBjdXJyZW50IGRlZmF1bHRzIGxlYXZlIHRoZSBkY2xrIHBhcmVudHMgYXQKPj4g
YSBzaGFyZWQgc3lzdGVtIFBMTCByYXRoZXIgdGhhbiBhIGRlZGljYXRlZCBmcmFjdGlvbmFsIFBM
TCwgd2hpY2gKPj4gZnVydGhlciBjb21wbGljYXRlcyB0aGluZ3MgZm9yIERQLiBJbiBteSBsb2Nh
bCBGbGlwcGVyIHRyZWUgSSdtCj4+IHJlcGFyZW50aW5nIFJLMzU3NiBWUDAvVlAxIGRjbGtzIG9u
dG8gVlBMTC4gVGhpcyBoYXMgYmVlbiB3b3JraW5nIGZpbmUKPj4gZm9yIHNvbWUgbW9udGhzIGlu
IG91ciB0ZXN0aW5nLCBzbyBJJ2xsIHByb2JhYmx5IHNlbmQgcGF0Y2hlcyBmb3IgdGhhdAo+PiBh
ZnRlciB0aGUgbWVyZ2Ugd2luZG93ICh0aG91Z2ggSSBjYW4ndCB2b3VjaCBmb3Igb3RoZXIgU29D
cykuCj4+Cj4gCj4gV2hhdCBwYXRjaCBhcmUgeW91IHJlZmVycmluZyB0bz8gRG8geW91IG1lYW4g
YWRkaW5nIHNvbWUgc3BlY2lhbAo+IGZyZXF1ZW5jeSBwb2ludHMgdG8gdGhlIFBMTCB0YWJsZT8K
PiAKPj4gRm9yIEhETUkgSSB3b3VsZCBleHBlY3QgdGhhdCB0aGlzIGNoZWNrIGFsd2F5cyBwYXNz
ZXMgYW55d2F5IC0gZG9lc24ndCBpdD8KPj4KPiAKPiBCYXNpY2FsbHkgeWVzLiBNb3JlIGdlbmVy
YWxseSwgaXQgZGVwZW5kcyBvbiB3aGV0aGVyIHRoZSBwYXJlbnQgY2xvY2sgY2FuIGJlCj4gYXNz
aWduZWQgdG8gdGhlIEhETUkgUExMLgo+IAoKQW5kIG5vLi4gSWYgcGl4ZWwgY2xvY2sgPiA2MDBN
SHrvvIx0aGUgSERNSSBQTEwgd2lsbCBiZSB1c2VkIGJ5IEZSTCwKc28gaW4gdGhhdCBjYXNlIHdl
IGhhdmUgdG8gdXNlIHRoZSBDUlUgbGlrZSBWUExMLgoKLS0gCkJlc3QsIApDaGFveWkKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hp
cCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
