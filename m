Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963FC606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uIXKQNiF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fRbOgyAj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JiQouXUObrp2ebItYqjnmahAMmjuHdeLVOJgnx4DXyU=; b=uIXKQNiFzHinOY7p84ifa6BkgE
	W7ORnpPEMHVGmbzvTaOnRh8+nmxvI8uAEuKZaidp9SCfhK9VOvxo+LlZCLKMOLtlrATbCfCT1BhzU
	F3rrZotZf4dscWDb8z7LdY/u+plkAR8artQC2A9K/LbmYHv6keN93eVv00DKBheecboELBT6pn6U7
	9QIZOWof/tcWQ65qYhJDKgBz28I+VwVpcytRMevoiv4G2OpVj1vEr3a10wGA0JawEegn4J3n8bIlA
	P7oefxYEmgxQzdZIA0FnLb8Zljhh4cNLGD7L3un0mQMwScU7NIhNlfFjlNuVpx5ty0nXCc/xSvWy8
	pqHkqVdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkQg-0000000CxEF-26Cs;
	Wed, 16 Dec 2026 08:32:06 +0000
Received: from mail-m16023652136.xmail.ntesmail.com ([160.236.52.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkQc-0000000CxD2-3N43;
	Wed, 16 Dec 2026 08:32:05 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7122372bb;
	Wed, 16 Dec 2026 16:31:57 +0800 (GMT+08:00)
Message-ID: <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
Date: Wed, 16 Dec 2026 16:31:57 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in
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
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
X-HM-Tid: 0aa27dfacba203a7kunm35a4229b923bfc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ0JNVkJKHkweQh0dQxgYSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=fRbOgyAjXlXVKedEkJr1QGzsGqcs0r+YCy27nzlJeE3Fdx9bwoz7yEYY+1arVsDGd82egvM/rOQdr6qXWzzSeO4UIVY/c6gklc4RdinF7BJPR2JmmtMSKw2NjsHCoM5SAXVn8+69br+Bj3smfPYY8ACXzwK/wF//7dspqwjeCnY=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=BUlEtGayn6wTN2pCxUEessVm1BtXKdXbYi1IMY5pADQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_003203_505466_9DF3F93C 
X-CRM114-Status: GOOD (  17.62  )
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

SGkgQWxleGV5LAoKT24gMTIvMTYvMjAyNiA0OjI0IFBNLCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToK
PiBIaSBDaGFveWksCj4gCj4gT24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgMzo0NOKAr1BNIENoYW95
aSBDaGVuIDxrZXJuZWxAYWlya3lpLmNvbT4gd3JvdGU6Cj4+Cj4+IEZyb206IENoYW95aSBDaGVu
IDxjaGFveWkuY2hlbkByb2NrLWNoaXBzLmNvbT4KPj4KPj4gSERNSSBhbmQgRFAgZ2VuZXJhbGx5
IHJlcXVpcmUgYW4gYWNjdXJhdGUgcGl4ZWwgY2xvY2ssIG90aGVyd2lzZSBpdAo+PiBtYXkgY2F1
c2UgZGlzcGxheSBnbGl0Y2hlcy4KPj4KPj4gTGV0J3MgY2hlY2sgaXQgaW4gdm9wMl9jcnRjX2F0
b21pY19jaGVjaygpLgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBDaGFveWkgQ2hlbiA8Y2hhb3lpLmNo
ZW5Acm9jay1jaGlwcy5jb20+Cj4+IC0tLQo+PiAgZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3Jv
Y2tjaGlwX2RybV92b3AyLmMgfCAyOSArKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4+ICAx
IGZpbGUgY2hhbmdlZCwgMjkgaW5zZXJ0aW9ucygrKQo+Pgo+PiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMgYi9kcml2ZXJzL2dwdS9kcm0v
cm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYwo+PiBpbmRleCA3NmQxNTFiOGJjNTIuLjE2YzBl
NGFlMjRkMSAxMDA2NDQKPj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlw
X2RybV92b3AyLmMKPj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2Ry
bV92b3AyLmMKPj4gQEAgLTIwNTMsNiArMjA1MywzMSBAQCBzdGF0aWMgaW50IHZvcDJfY3J0Y19h
dG9taWNfY2hlY2tfZ2FtbWEoc3RydWN0IHZvcDJfdmlkZW9fcG9ydCAqdnAsCj4+ICAgICAgICAg
cmV0dXJuIDA7Cj4+ICB9Cj4+Cj4+ICtzdGF0aWMgaW50IHZvcDJfY3J0Y19hdG9taWNfY2hlY2tf
ZGNsayhzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwKPj4gKyAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fY3J0YyAqY3J0YywKPj4gKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fYXRvbWljX2NvbW1pdCAqc3Rh
dGUsCj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZHJt
X2NydGNfc3RhdGUgKmNydGNfc3RhdGUpCj4+ICt7Cj4+ICsgICAgICAgc3RydWN0IHJvY2tjaGlw
X2NydGNfc3RhdGUgKnZjc3RhdGUgPSB0b19yb2NrY2hpcF9jcnRjX3N0YXRlKGNydGNfc3RhdGUp
Owo+PiArICAgICAgIHVuc2lnbmVkIGxvbmcgcmVxdWVzdF9yYXRlLCByb3VuZF9yYXRlOwo+PiAr
Cj4+ICsgICAgICAgaWYgKGNydGNfc3RhdGUtPmFjdGl2ZSAmJgo+PiArICAgICAgICAgICBkcm1f
YXRvbWljX2NydGNfbmVlZHNfbW9kZXNldChjcnRjX3N0YXRlKSAmJgo+PiArICAgICAgICAgICAo
dmNzdGF0ZS0+b3V0cHV0X3R5cGUgPT0gRFJNX01PREVfQ09OTkVDVE9SX0hETUlBIHx8Cj4+ICsg
ICAgICAgICAgICB2Y3N0YXRlLT5vdXRwdXRfdHlwZSA9PSBEUk1fTU9ERV9DT05ORUNUT1JfRGlz
cGxheVBvcnQpKSB7Cj4+ICsgICAgICAgICAgICAgICByZXF1ZXN0X3JhdGUgPSBjcnRjX3N0YXRl
LT5tb2RlLmNsb2NrOwo+PiArICAgICAgICAgICAgICAgcm91bmRfcmF0ZSA9IGNsa19yb3VuZF9y
YXRlKHZwLT5kY2xrLCByZXF1ZXN0X3JhdGUgKiAxMDAwKSAvIDEwMDA7Cj4+ICsgICAgICAgICAg
ICAgICBpZiAocm91bmRfcmF0ZSAhPSByZXF1ZXN0X3JhdGUpIHsKPiAKPiBUaGlzIGxvb2tzIG92
ZXJseSBzdHJpY3QuIEknbSBwcmV0dHkgc3VyZSB0aGUgVkVTQSBzcGVjIGFsbG93cyBmb3IgYQo+
IH4wLjUlIHRvbGVyYW5jZSBhcm91bmQgdGhlIHJlcXVlc3RlZCByYXRlLCBzbyB0aGlzIGNoZWNr
IHdpbGwgZmFpbCBvbgo+IHBlcmZlY3RseSB3b3JrYWJsZSBwaXhlbCBjbG9ja3MgZm9yIHdlaXJk
IGRpc3BsYXkgbW9kZXMgKGkuZS4gbm90IDU5NCwKPiBub3QgMTE4OCBidXQgc29tZSBvYnNjdXJl
IG5vbi1yb3VuZCByYXRlIC0gSSd2ZSBydW4gaW50byBhIGxvdCBvZgo+IHRob3NlIHdoZW4gc2Ft
cGxpbmcgYSBkb3plbiBvZiBkaWZmZXJlbnQgbW9uaXRvcnMgbXkgY29sbGVhZ3VlcyBoYWQKPiBh
Y2Nlc3MgdG8pLgo+IAo+IFNob3VsZCB0aGUgY2hlY2sgYmUgb24gYSByYW5nZSBhcm91bmQgdGhl
IHJlcXVlc3RlZCByYXRlIGluc3RlYWQ/IEluCj4gbXkgdGVzdGluZywgdXAgdG8gfjAuMiUgZGV2
aWF0aW9uIHdvcmtlZCBmaW5lLCBidXQgbm90IG5lY2Vzc2FyaWx5Cj4gMC41JS4gVGhpcyBpcyBp
bXBvcnRhbnQgYmVjYXVzZSB3ZSBvbmx5IHVzZSBhIHRhYmxlIGxvb2t1cCBmb3IgUExMCj4gcmF0
ZXMgaW4gTGludXgsIGxhY2tpbmcgdGhlIGF1dG9tYXRpYyBwYXJhbWV0ZXIgY2FsY3VsYXRpb24g
dGhhdCB0aGUKPiB2ZW5kb3Iga2VybmVsIGFuZCBVLUJvb3QgdXNlLiBXZSBjYW5ub3QgcmVhbGlz
dGljYWxseSBhbnRpY2lwYXRlIHRoZQo+IHBhcmFtZXRlcnMgZm9yIGV2ZXJ5IHNpbmdsZSBvYnNj
dXJlIGRjbGsgcmF0ZSB0aGF0IGV2ZXJ5IGRpc3BsYXkKPiB2ZW5kb3IgZGVjaWRlZCB0byBpbmNs
dWRlIGluIHRoZWlyIEVESUQuCj4gCgpZZXMsIHRoZSBjdXJyZW50IGltcGxlbWVudGF0aW9uIGlz
IHN0aWxsIHF1aXRlIHJvdWdoLiBUaGUgbWFpbiByZWFzb24gCkkgZGlkIHRoaXMgaXMgdGhhdCB0
aGUgSERNSSBQTEwgY2FuIGJhc2ljYWxseSBnZW5lcmF0ZSBhbnkgZnJlcXVlbmNpZXMKd2Ugd2Fu
dCAuIEkgd2lsbCByZWxheCB0aGUgcmVxdWlyZW1lbnRzIGluIHRoZSBuZXh0IHZlcnNpb24uCgot
LSAKQmVzdCwgCkNoYW95aQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1yb2NrY2hpcAo=
