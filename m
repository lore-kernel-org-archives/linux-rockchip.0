Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12401606A320
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YB+reje4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EekKg5Zs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2JpHjSLWyokankvNW7ibOTFxVWv1Ywy38w0MbV/T0Oo=; b=YB+reje4+1NtFmvpoaGxfgwe2j
	h0yVf0BabV7ZkiBnsRFJwkgtmZn3zZXAkIkMDO03zobX3DkKNKGqMp05FSz5tiOujQWlQFFgbH7Ug
	RgM4m++d7EMc1/i3h7kt4EuphtIIV76GaYW34cvkIRwNCmshKBaBH9+NLeyy6qTZxc7wq12XV3Lfe
	WgJ7TyuxpEDtpEW7h1ZtP7mRVUaCtSOQJKIYRR1+61ptxZwE9h/wrwWqNmngE+knxmSuIAYb5s0Ov
	hfNen5QngysNzA3avtRivRUTiCz+9f9ubyS6qgQfkakH/S5OlJryDpXRF65X8rlYXoVNrBCUrEftd
	jC5u1zzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkn2-0000000D1c6-310Y;
	Wed, 16 Dec 2026 08:55:12 +0000
Received: from mail-m16023652124.xmail.ntesmail.com ([160.236.52.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkmx-0000000D1Zt-39Vv;
	Wed, 16 Dec 2026 08:55:11 +0000
Received: from [172.16.12.90] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71234308b;
	Wed, 16 Dec 2026 16:55:02 +0800 (GMT+08:00)
Message-ID: <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com>
Date: Wed, 16 Dec 2026 16:55:02 +0800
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
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
X-HM-Tid: 0aa27e0fedb803a7kunmbf5cd26c929d4a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGR0fH1ZPHkhNGRgfS0
	MeSxpWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=EekKg5ZsIcHztWZtg3CIcEbNnE+iGSP+REuIFAubJP3I8tOzLzI+o3wuVNtwg2xIRk49mR4XTjINvGQaG3Gs7nbvPncjsQvasenhiTfU+7T6Ki1KHSex9Z3cV0RKt2vJYkPVmHw4sl6OAiNrSQ/WzieSoinwQW3mhe7+Ye/8B2o=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=ziUj2PuMxYFLxWXv5zj/NwRXdO2lhUq0w2FhHDM4/OY=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_005509_234283_7D1E803F 
X-CRM114-Status: GOOD (  18.42  )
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

T24gMTIvMTYvMjAyNiA0OjQxIFBNLCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToKPiBPbiBXZWQsIERl
YyAxNiwgMjAyNiBhdCAxMjozMuKAr1BNIENoYW95aSBDaGVuIDxjaGFveWkuY2hlbkByb2NrLWNo
aXBzLmNvbT4gd3JvdGU6Cj4+Cj4+IEhpIEFsZXhleSwKPj4KPj4gT24gMTIvMTYvMjAyNiA0OjI0
IFBNLCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToKPj4+IEhpIENoYW95aSwKPj4+Cj4+PiBPbiBUdWUs
IERlYyAxNSwgMjAyNiBhdCAzOjQ04oCvUE0gQ2hhb3lpIENoZW4gPGtlcm5lbEBhaXJreWkuY29t
PiB3cm90ZToKPj4+Pgo+Pj4+IEZyb206IENoYW95aSBDaGVuIDxjaGFveWkuY2hlbkByb2NrLWNo
aXBzLmNvbT4KPj4+Pgo+Pj4+IEhETUkgYW5kIERQIGdlbmVyYWxseSByZXF1aXJlIGFuIGFjY3Vy
YXRlIHBpeGVsIGNsb2NrLCBvdGhlcndpc2UgaXQKPj4+PiBtYXkgY2F1c2UgZGlzcGxheSBnbGl0
Y2hlcy4KPj4+Pgo+Pj4+IExldCdzIGNoZWNrIGl0IGluIHZvcDJfY3J0Y19hdG9taWNfY2hlY2so
KS4KPj4+Pgo+Pj4+IFNpZ25lZC1vZmYtYnk6IENoYW95aSBDaGVuIDxjaGFveWkuY2hlbkByb2Nr
LWNoaXBzLmNvbT4KPj4+PiAtLS0KPj4+PiAgZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tj
aGlwX2RybV92b3AyLmMgfCAyOSArKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4+Pj4gIDEg
ZmlsZSBjaGFuZ2VkLCAyOSBpbnNlcnRpb25zKCspCj4+Pj4KPj4+PiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMgYi9kcml2ZXJzL2dwdS9k
cm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYwo+Pj4+IGluZGV4IDc2ZDE1MWI4YmM1Mi4u
MTZjMGU0YWUyNGQxIDEwMDY0NAo+Pj4+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9y
b2NrY2hpcF9kcm1fdm9wMi5jCj4+Pj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3Jv
Y2tjaGlwX2RybV92b3AyLmMKPj4+PiBAQCAtMjA1Myw2ICsyMDUzLDMxIEBAIHN0YXRpYyBpbnQg
dm9wMl9jcnRjX2F0b21pY19jaGVja19nYW1tYShzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwK
Pj4+PiAgICAgICAgIHJldHVybiAwOwo+Pj4+ICB9Cj4+Pj4KPj4+PiArc3RhdGljIGludCB2b3Ay
X2NydGNfYXRvbWljX2NoZWNrX2RjbGsoc3RydWN0IHZvcDJfdmlkZW9fcG9ydCAqdnAsCj4+Pj4g
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fY3J0YyAq
Y3J0YywKPj4+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0
IGRybV9hdG9taWNfY29tbWl0ICpzdGF0ZSwKPj4+PiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgc3RydWN0IGRybV9jcnRjX3N0YXRlICpjcnRjX3N0YXRlKQo+Pj4+ICt7
Cj4+Pj4gKyAgICAgICBzdHJ1Y3Qgcm9ja2NoaXBfY3J0Y19zdGF0ZSAqdmNzdGF0ZSA9IHRvX3Jv
Y2tjaGlwX2NydGNfc3RhdGUoY3J0Y19zdGF0ZSk7Cj4+Pj4gKyAgICAgICB1bnNpZ25lZCBsb25n
IHJlcXVlc3RfcmF0ZSwgcm91bmRfcmF0ZTsKPj4+PiArCj4+Pj4gKyAgICAgICBpZiAoY3J0Y19z
dGF0ZS0+YWN0aXZlICYmCj4+Pj4gKyAgICAgICAgICAgZHJtX2F0b21pY19jcnRjX25lZWRzX21v
ZGVzZXQoY3J0Y19zdGF0ZSkgJiYKPj4+PiArICAgICAgICAgICAodmNzdGF0ZS0+b3V0cHV0X3R5
cGUgPT0gRFJNX01PREVfQ09OTkVDVE9SX0hETUlBIHx8Cj4+Pj4gKyAgICAgICAgICAgIHZjc3Rh
dGUtPm91dHB1dF90eXBlID09IERSTV9NT0RFX0NPTk5FQ1RPUl9EaXNwbGF5UG9ydCkpIHsKPj4+
PiArICAgICAgICAgICAgICAgcmVxdWVzdF9yYXRlID0gY3J0Y19zdGF0ZS0+bW9kZS5jbG9jazsK
Pj4+PiArICAgICAgICAgICAgICAgcm91bmRfcmF0ZSA9IGNsa19yb3VuZF9yYXRlKHZwLT5kY2xr
LCByZXF1ZXN0X3JhdGUgKiAxMDAwKSAvIDEwMDA7Cj4+Pj4gKyAgICAgICAgICAgICAgIGlmIChy
b3VuZF9yYXRlICE9IHJlcXVlc3RfcmF0ZSkgewo+Pj4KPj4+IFRoaXMgbG9va3Mgb3Zlcmx5IHN0
cmljdC4gSSdtIHByZXR0eSBzdXJlIHRoZSBWRVNBIHNwZWMgYWxsb3dzIGZvciBhCj4+PiB+MC41
JSB0b2xlcmFuY2UgYXJvdW5kIHRoZSByZXF1ZXN0ZWQgcmF0ZSwgc28gdGhpcyBjaGVjayB3aWxs
IGZhaWwgb24KPj4+IHBlcmZlY3RseSB3b3JrYWJsZSBwaXhlbCBjbG9ja3MgZm9yIHdlaXJkIGRp
c3BsYXkgbW9kZXMgKGkuZS4gbm90IDU5NCwKPj4+IG5vdCAxMTg4IGJ1dCBzb21lIG9ic2N1cmUg
bm9uLXJvdW5kIHJhdGUgLSBJJ3ZlIHJ1biBpbnRvIGEgbG90IG9mCj4+PiB0aG9zZSB3aGVuIHNh
bXBsaW5nIGEgZG96ZW4gb2YgZGlmZmVyZW50IG1vbml0b3JzIG15IGNvbGxlYWd1ZXMgaGFkCj4+
PiBhY2Nlc3MgdG8pLgo+Pj4KPj4+IFNob3VsZCB0aGUgY2hlY2sgYmUgb24gYSByYW5nZSBhcm91
bmQgdGhlIHJlcXVlc3RlZCByYXRlIGluc3RlYWQ/IEluCj4+PiBteSB0ZXN0aW5nLCB1cCB0byB+
MC4yJSBkZXZpYXRpb24gd29ya2VkIGZpbmUsIGJ1dCBub3QgbmVjZXNzYXJpbHkKPj4+IDAuNSUu
IFRoaXMgaXMgaW1wb3J0YW50IGJlY2F1c2Ugd2Ugb25seSB1c2UgYSB0YWJsZSBsb29rdXAgZm9y
IFBMTAo+Pj4gcmF0ZXMgaW4gTGludXgsIGxhY2tpbmcgdGhlIGF1dG9tYXRpYyBwYXJhbWV0ZXIg
Y2FsY3VsYXRpb24gdGhhdCB0aGUKPj4+IHZlbmRvciBrZXJuZWwgYW5kIFUtQm9vdCB1c2UuIFdl
IGNhbm5vdCByZWFsaXN0aWNhbGx5IGFudGljaXBhdGUgdGhlCj4+PiBwYXJhbWV0ZXJzIGZvciBl
dmVyeSBzaW5nbGUgb2JzY3VyZSBkY2xrIHJhdGUgdGhhdCBldmVyeSBkaXNwbGF5Cj4+PiB2ZW5k
b3IgZGVjaWRlZCB0byBpbmNsdWRlIGluIHRoZWlyIEVESUQuCj4+Pgo+Pgo+PiBZZXMsIHRoZSBj
dXJyZW50IGltcGxlbWVudGF0aW9uIGlzIHN0aWxsIHF1aXRlIHJvdWdoLiBUaGUgbWFpbiByZWFz
b24KPj4gSSBkaWQgdGhpcyBpcyB0aGF0IHRoZSBIRE1JIFBMTCBjYW4gYmFzaWNhbGx5IGdlbmVy
YXRlIGFueSBmcmVxdWVuY2llcwo+PiB3ZSB3YW50IC4gSSB3aWxsIHJlbGF4IHRoZSByZXF1aXJl
bWVudHMgaW4gdGhlIG5leHQgdmVyc2lvbi4KPiAKPiBIRE1JIHllcywgYnV0IERQIGxlc3Mgc28s
IGFzIGl0IHJlbGllcyBvbiBhIHN5c3RlbSBQTEwgZm9yIGl0cyBkY2xrCj4gc291cmNpbmcuIEZ1
cnRoZXJtb3JlLCBvdXIgY3VycmVudCBkZWZhdWx0cyBsZWF2ZSB0aGUgZGNsayBwYXJlbnRzIGF0
Cj4gYSBzaGFyZWQgc3lzdGVtIFBMTCByYXRoZXIgdGhhbiBhIGRlZGljYXRlZCBmcmFjdGlvbmFs
IFBMTCwgd2hpY2gKPiBmdXJ0aGVyIGNvbXBsaWNhdGVzIHRoaW5ncyBmb3IgRFAuIEluIG15IGxv
Y2FsIEZsaXBwZXIgdHJlZSBJJ20KPiByZXBhcmVudGluZyBSSzM1NzYgVlAwL1ZQMSBkY2xrcyBv
bnRvIFZQTEwuIFRoaXMgaGFzIGJlZW4gd29ya2luZyBmaW5lCj4gZm9yIHNvbWUgbW9udGhzIGlu
IG91ciB0ZXN0aW5nLCBzbyBJJ2xsIHByb2JhYmx5IHNlbmQgcGF0Y2hlcyBmb3IgdGhhdAo+IGFm
dGVyIHRoZSBtZXJnZSB3aW5kb3cgKHRob3VnaCBJIGNhbid0IHZvdWNoIGZvciBvdGhlciBTb0Nz
KS4KPiAKCldoYXQgcGF0Y2ggYXJlIHlvdSByZWZlcnJpbmcgdG8/IERvIHlvdSBtZWFuIGFkZGlu
ZyBzb21lIHNwZWNpYWwKZnJlcXVlbmN5IHBvaW50cyB0byB0aGUgUExMIHRhYmxlPwoKPiBGb3Ig
SERNSSBJIHdvdWxkIGV4cGVjdCB0aGF0IHRoaXMgY2hlY2sgYWx3YXlzIHBhc3NlcyBhbnl3YXkg
LSBkb2Vzbid0IGl0Pwo+IAoKQmFzaWNhbGx5IHllcy4gTW9yZSBnZW5lcmFsbHksIGl0IGRlcGVu
ZHMgb24gd2hldGhlciB0aGUgcGFyZW50IGNsb2NrIGNhbiBiZQphc3NpZ25lZCB0byB0aGUgSERN
SSBQTEwuCgotLSAKQmVzdCwgCkNoYW95aQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tj
aGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
