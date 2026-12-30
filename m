Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF6E606A335
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 03:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W7rDgSXB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jCURPy0Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:MIME-Version:
	Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TjxfWC4Ahyibx2ra/DLUHrG2ibi7l+JXl7peFlVuyY8=; b=W7rDgSXBsO7PhLhSSSXF6E5D3V
	1YubralmqKohYk4YuGKIFocLONuewPyNCpj18Llb3SRwTgZhm243DxpoYsJhz6Ea2WsCcahsMqDfi
	JTSmxw9AHEXU4nedMTWjMPfBsAhpkPyx3g821o8yyookF3AR4cFAHszv3RUK091Ss0EDa1xXIL6Gl
	cbVQdhSm6P2yhCrWmtux7LrtOe9WpBkZIHe6zDTK+b/x1m4kE6ReVk6RYP/cVLriyMejboXI1HYyF
	H90aEV4TyjRSXcBc7H1lliQi+E//qsweB8V6gfzAN7QeoWdWW+317/3OYEpY1TGVvI6wvl9+v97Ix
	az07sZuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikdu-000000050w0-1w4p;
	Wed, 30 Dec 2026 03:46:26 +0000
Received: from mail-m128194.netease.com ([103.209.128.194])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikdq-000000050vL-2XhC;
	Wed, 30 Dec 2026 03:46:24 +0000
Received: from [172.16.12.74] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72af2250c;
	Wed, 30 Dec 2026 11:46:17 +0800 (GMT+08:00)
Message-ID: <0550ca11-6118-4ec4-b5b6-9cb7aecffa4a@rock-chips.com>
Date: Wed, 30 Dec 2026 11:46:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
From: Damon Ding <damon.ding@rock-chips.com>
To: Alexey Charkov <alchark@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
 <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
 <CAKTNdwF75OXU5xPn1cceN67GEMjbSYztPy9tJXTkqAmiS_Q+Bw@mail.gmail.com>
 <25e71205-00ae-457a-9ea5-6de4672f47c1@rock-chips.com>
Content-Language: en-US
In-Reply-To: <25e71205-00ae-457a-9ea5-6de4672f47c1@rock-chips.com>
X-HM-Tid: 0aa2c50e49d103a8kunm81c585d354aba
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQk1DQlZNTk0eTU1MGU
	xIT01WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEtNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=jCURPy0QIFaMxiWUm0mXLipuuvqiMT52InaB7YsFOkpc6jpRHBrz+9Q2eUVcCqRxw+mk9e1TRQgwTSqH/BtyCE1MO0CXEGbjAL5VaF5KsJx2US3H9UGX7Dgi2cHXFOI0MxqR1DW+CB6ZuPA8fgT5cr6nZjMKBt8Pw/FO8DBa57I=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=VVZtTBN3xBNKg9P0B5uHRIDvCuagQNuFb+XvTqQcfNw=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_194623_228380_452CF694 
X-CRM114-Status: GOOD (  23.85  )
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
Cc: Simona Vetter <simona@ffwll.ch>, Neil Armstrong <neil.armstrong@linaro.org>, Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, dri-devel@lists.freedesktop.org, Manivannan Sadhasivam <mani@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Sandy Huang <hjc@rock-chips.com>, Maxime Ripard <mripard@kernel.org>, Andy Yan <andyshrk@163.com>, linux-phy@lists.infradead.org, Vinod Koul <vkoul@kernel.org>, linux-arm-kernel@lists.infradead.org, Thomas Zimmermann <tzimmermann@suse.de>, linux-rockchip@lists.infradead.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, David Airlie <airlied@gmail.com>, devicetree@vger.kernel.org
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMzAvMjAyNiAxMTozNSBBTSwgRGFtb24gRGluZyB3cm90ZToKPiBIaSBBbGV4ZXksCj4g
Cj4gT24gMTIvMjkvMjAyNiA1OjU0IFBNLCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToKPj4gSGkgRGFt
b24sCj4+Cj4+IE9uIFR1ZSwgRGVjIDI5LCAyMDI2IGF0IDE6MzbigK9QTSBEYW1vbiBEaW5nIDxk
YW1vbi5kaW5nQHJvY2stY2hpcHMuY29tPiAKPj4gd3JvdGU6Cj4+Pgo+Pj4gSGkgQWxleGV5LAo+
Pj4KPj4+IE9uIDEyLzI0LzIwMjYgOTowNiBQTSwgQWxleGV5IENoYXJrb3Ygd3JvdGU6Cj4+Pj4g
VGhlIFBIWSBzdXBwbGllcyBoYXZlIHNvIGZhciBvbmx5IHN0YXllZCBvbiBiZWNhdXNlIGJvYXJk
cyBtYXJrIHRoZW0gYXMKPj4+PiBhbHdheXMtb24gb3IgYm9vdC1vbiwgb3IgYmVjYXVzZSB0aGUg
cmVndWxhdG9yIGRyaXZlciBmYWlsZWQgdG8gcmVwb3J0Cj4+Pj4gdGhlbSBhcyBlbmFibGVkLiBP
bmNlIGEgc3VwcGx5IHJhaWwgaXMgcmVwb3J0ZWQgY29ycmVjdGx5IGFuZCBub3RoaW5nCj4+Pj4g
aG9sZHMgaXQsIHRoZSB1bnVzZWQgcmVndWxhdG9yIGNsZWFudXAgc3dpdGNoZXMgaXQgb2ZmLCBl
dmVuIHdoaWxlIHRoZQo+Pj4+IFBIWSBkcml2ZXMgYSBkaXNwbGF5LiBPbiBSSzM1NzYgRVZCMSB0
aGlzIGN1dHMgdGhlIFBIWSdzIDAuNzVWIHJhaWwKPj4+PiB1bmRlciBhbiBhY3RpdmUgSERNSSBs
aW5rOiB0aGUgZGlzcGxheSBsb3NlcyBpdHMgc2lnbmFsIGZvciBnb29kLCBhbmQKPj4+PiB0aGUg
c3lzdGVtIGxvY2tzIHVwIG9uY2UgdGhlIGRpc3BsYXkgZ2V0cyBzd2l0Y2hlZCBvZmYuCj4+Pj4K
Pj4+PiBHZXQgdGhlIHN1cHBsaWVzIGF0IHByb2JlLCBhbmQga2VlcCB0aGVtIGVuYWJsZWQgd2hp
bGUgdGhlIFBIWSBpcyBpbgo+Pj4+IHVzZSwgaS5lLiBydW50aW1lIHJlc3VtZWQgYWxvbmcgd2l0
aCBpdHMgY2xvY2tzLiBCZXNpZGVzIHRoZSBQSFkgY29yZSwKPj4+PiB0aGUgY2xvY2sgZnJhbWV3
b3JrIHJlc3VtZXMgdGhlIFBIWSBhcm91bmQgaXRzIGNhbGxiYWNrcywgc28gdGhpcyBhbHNvCj4+
Pj4gY292ZXJzIHRoZSBQTEwgYmVpbmcgdXNlZCBhcyBhIGNsb2NrIHJlZ2FyZGxlc3Mgb2YgdGhl
IFBIWSBvcHMsCj4+Pj4gaW5jbHVkaW5nIHJhdGUgY2hhbmdlcyBvbiBhbiB1bnByZXBhcmVkIGNs
b2NrLgo+Pj4+Cj4+Pj4gQWRkaXRpb25hbGx5IGtlZXAgdGhlIHN1cHBsaWVzIGVuYWJsZWQgd2hp
bGUgdGhlIFBIWSBpcyBpbml0aWFsaXplZCwgCj4+Pj4gZm9yCj4+Pj4gY29uc3VtZXJzIHdoaWNo
IGRlcGVuZCBvbiB0aGVtIGV2ZW4gd2hpbGUgdGhlIFBIWSBzaXRzIGlkbGUsIHN1Y2ggYXMgCj4+
Pj4gdGhlCj4+Pj4gSERNSSBjb250cm9sbGVyLCB3aXRob3V0IGtlZXBpbmcgdGhlIFBIWSBjbG9j
a3MgcnVubmluZyBmb3IgdGhlbS4KPj4+Pgo+Pj4+IFNpZ25lZC1vZmYtYnk6IEFsZXhleSBDaGFy
a292IDxhbGNoYXJrQGZsaXBwZXIubmV0Pgo+Pj4+IC0tLQo+Pj4+IMKgwqAgZHJpdmVycy9waHkv
cm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNhbXN1bmctaGRwdHguYyB8IDQ3ICsrKysrKysrKysgCj4+
Pj4gKysrKysrKysrKysrLQo+Pj4+IMKgwqAgMSBmaWxlIGNoYW5nZWQsIDQ2IGluc2VydGlvbnMo
KyksIDEgZGVsZXRpb24oLSkKPj4+Pgo+Pj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9yb2Nr
Y2hpcC9waHktcm9ja2NoaXAtc2Ftc3VuZy1oZHB0eC5jIGIvIAo+Pj4+IGRyaXZlcnMvcGh5L3Jv
Y2tjaGlwL3BoeS1yb2NrY2hpcC1zYW1zdW5nLWhkcHR4LmMKPj4+PiBpbmRleCA1MTU2NDZmOWNi
NjQuLmRiZmE3ZThlNTNjOSAxMDA2NDQKPj4+PiAtLS0gYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9w
aHktcm9ja2NoaXAtc2Ftc3VuZy1oZHB0eC5jCj4+Pj4gKysrIGIvZHJpdmVycy9waHkvcm9ja2No
aXAvcGh5LXJvY2tjaGlwLXNhbXN1bmctaGRwdHguYwo+IAo+IFtza2lwXQo+IAo+Pj4+IEBAIC0y
NTU3LDYgKzI1OTcsMTEgQEAgc3RhdGljIGludCBya19oZHB0eF9waHlfcHJvYmUoc3RydWN0IAo+
Pj4+IHBsYXRmb3JtX2RldmljZSAqcGRldikKPj4+PiDCoMKgwqDCoMKgwqAgaWYgKHJldCkKPj4+
PiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwg
cmV0LCAiRmFpbGVkIHRvIGdldCAKPj4+PiByZXNldHNcbiIpOwo+Pj4+Cj4+Pj4gK8KgwqDCoMKg
IHJldCA9IGRldm1fcmVndWxhdG9yX2J1bGtfZ2V0X2NvbnN0KGRldiwgCj4+Pj4gQVJSQVlfU0la
RShya19oZHB0eF9waHlfc3VwcGxpZXMpLAo+Pj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBy
a19oZHB0eF9waHlfc3VwcGxpZXMsIAo+Pj4+ICZoZHB0eC0+c3VwcGxpZXMpOwo+Pj4+ICvCoMKg
wqDCoCBpZiAocmV0KQo+Pj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcmV0dXJuIGRldl9l
cnJfcHJvYmUoZGV2LCByZXQsICJGYWlsZWQgdG8gZ2V0IAo+Pj4+IHN1cHBsaWVzXG4iKTsKPj4+
PiArCj4+Pgo+Pj4gSSdkIHByZWZlciB0byBlbmFibGUgdGhlIHN1cHBsaWVzIGF0IHByb2JlIHRp
bWUsIG5vdCBpbiBydW50aW1lIG9wcyBvcgo+Pj4gcGh5X2luaXQvZXhpdC4gVGhlIEhEUFRYIFBI
WSBQTEwgY2FuIGJlIHVzZWQgYXMgYSBWT1AgY2xvY2sgc291cmNlIGV2ZW4KPj4+IHdoZW4gSERN
SSBpcyBub3QgZW5hYmxlZC4KPj4KPj4gVGhhdCdzIGludGVyZXN0aW5nLiBJIHByZXN1bWVkIHRo
ZSBIRE1JIFBIWSBQTEwgaXMgdGlnaHRseSBjb3VwbGVkIHRvCj4+IHRoZSByZXN0IG9mIHRoZSBI
RE1JIHBpcGVsaW5lLiBXb3VsZCBpdCBhbHNvIHdvcmsgZm9yIGRyaXZpbmcgdGhlIFZPUAo+PiBw
aXhlbCBjbG9jayB3aGlsZSBvdXRwdXR0aW5nIHZpYSBEUCwgd2l0aCBIRE1JIGVpdGhlciBkaXNh
YmxlZCBvcgo+PiBkcml2aW5nIGEgVE1EUyBkaXNwbGF5IHdpdGggYSBzeXN0ZW0gUExMIGFzIGl0
cyBkY2xrIHNvdXJjZT8KCkhETUkgVE1EUyBtb2RlIGNhbm5vdCB1c2UgdGhlIHN5c3RlbSBQTEwg
YXMgaXRzIGRjbGsgc291cmNlIGJ5IGRlc2lnbi4KCj4+Cj4+IE5vbmUgb2YgdGhlIGV4aXN0aW5n
IGJvYXJkcyBlbmFibGUgdGhpcyBzY2VuYXJpby4gSWYgaXQncyBwb3RlbnRpYWxseQo+PiB3b3Jr
YWJsZSBJJ2QgbG92ZSB0byBnaXZlIGl0IGEgdHJ5LCBhcyB0aGF0IHdvdWxkIG9wZW4gdXAgc29t
ZSBtdWNoCj4+IG5lZWRlZCBmbGV4aWJpbGl0eSBmb3IgRFAgKGVzcGVjaWFsbHkgb25jZSB3ZSBn
ZXQgdG8gdGhlIE1TVCBzdXBwb3J0Cj4+IGVuYWJsZW1lbnQpLgo+Pgo+IAo+IFllcywgaXQgY2Fu
IHdvcmsgYXMgVk9QIGNsb2NrIHNvdXJjZSBmb3IgUkszNTc2IGFuZCBSSzM1ODguCj4gCj4gSSBo
YXZlIHRlc3RlZCBEUCBkaXNwbGF5IG9uIFZQMSB3aXRoIG15IFJLMzU3NiBib2FyZCB1c2luZyB0
aGUgbmV3Cj4gcGF0Y2hbMF0uIFRoZSBEVCBjb25maWcgaXMgYXMgYmVsb3c6Cj4gCj4gJnZvcCB7
Cj4gIMKgwqDCoMKgYXNzaWduZWQtY2xvY2tzID0gPCZjcnUgRENMS19WUDE+Owo+ICDCoMKgwqDC
oGFzc2lnbmVkLWNsb2NrLXBhcmVudHMgPSA8JmhkcHR4cGh5PjsKPiAgwqDCoMKgwqBzdGF0dXMg
PSAib2theSI7Cj4gfTsKPiAKPiAmaGRwdHhwaHkgewo+ICDCoMKgwqDCoHN0YXR1cyA9ICJva2F5
IjsKPiB9Owo+IAo+IEFuZCB0aGUgY2xrIHRyZWUgdG9wb2xvZ3k6Cj4gCj4geGluMjRtCj4gIMKg
IC0+IGNsa19waHlfcmVmX3NyYwo+ICDCoMKgwqAgLT4gY2xrX2hkbWlwaHlfcGl4ZWwwCj4gIMKg
wqDCoMKgwqAgLT4gZGNsa192cDEKPiAKPiBCZXN0IHJlZ2FyZHMsCj4gRGFtb24KPiAKPiBbMF0g
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMjMwMDMyMTUwLjMxNjU2NS0xLWRhbW9u
LmRpbmdAcm9jay0gCj4gY2hpcHMuY29tLwo+IAo+IAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51
eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
