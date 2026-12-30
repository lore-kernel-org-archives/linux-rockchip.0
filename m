Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C1C606A335
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 03:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hFV4hMpH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=LCxA5aOL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:MIME-Version:
	Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RmbHYrTZWNcGaP2RnY6ajA9ZpVHCaDKHf3Thj/wlwl8=; b=hFV4hMpHNGvF6HpROMJ2aEpwEa
	JNWYGErNbwMer1Zf5jWH/9fiyTcuHNi6E9999NYmVO1qITDisKIm1zzvg6sAZfw7lpCF68q/qH0PD
	u8v9TwoUmbAHeDH4erR6EZseJZdnDuaWT0+vufnZ3a62iHCoKKFIwW99GV1v2/m03Fk/i9DiAZCkS
	1dndUfMab8Dm9wkt9cys7Gyv40LTbfpL+21vqOIfr06qnVi0Iyswszp88/VKrBv/Q0Ksw/QOIT11s
	BL4O8rwFTFSSIgYtqriXt7Zh1H45o7NXhwDo4yC3dXo8MvSSSf5l8kjUA68426/4HYvnqJa24avQR
	6Xh0Wzgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikT8-000000050Pc-15BW;
	Wed, 30 Dec 2026 03:35:18 +0000
Received: from mail-m8148.xmail.ntesmail.com ([156.224.81.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikT4-000000050P2-2iDs;
	Wed, 30 Dec 2026 03:35:17 +0000
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72aebd62c;
	Wed, 30 Dec 2026 11:35:09 +0800 (GMT+08:00)
Message-ID: <25e71205-00ae-457a-9ea5-6de4672f47c1@rock-chips.com>
Date: Wed, 30 Dec 2026 11:35:09 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
To: Alexey Charkov <alchark@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
 <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
 <CAKTNdwF75OXU5xPn1cceN67GEMjbSYztPy9tJXTkqAmiS_Q+Bw@mail.gmail.com>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <CAKTNdwF75OXU5xPn1cceN67GEMjbSYztPy9tJXTkqAmiS_Q+Bw@mail.gmail.com>
X-HM-Tid: 0aa2c504183703a8kunm3aca317c5356f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTRkZVkNKTUxIGklNGkwfSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=LCxA5aOLNb9Yvhvk1xP64hsUPUiJxuHxhhmaoVXPQo1UMcD0GyXJIRJyLsi9p8ZzICgwcfg9+vYgiEmg/moixwlKiN7jRL4CW/JsnolEu1dzqaCnPZLwhf1LEkKEv0Ujwg3Q/RYUBJr3ypWxuJVpVFiD33T1FZm1dpy08af67iM=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=ujFHUmPtbwQ5T6/3M17DihLb0HDQGqX1mg2BsDWgFXI=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_193515_347523_C272D1F5 
X-CRM114-Status: GOOD (  21.78  )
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

SGkgQWxleGV5LAoKT24gMTIvMjkvMjAyNiA1OjU0IFBNLCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToK
PiBIaSBEYW1vbiwKPiAKPiBPbiBUdWUsIERlYyAyOSwgMjAyNiBhdCAxOjM24oCvUE0gRGFtb24g
RGluZyA8ZGFtb24uZGluZ0Byb2NrLWNoaXBzLmNvbT4gd3JvdGU6Cj4+Cj4+IEhpIEFsZXhleSwK
Pj4KPj4gT24gMTIvMjQvMjAyNiA5OjA2IFBNLCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToKPj4+IFRo
ZSBQSFkgc3VwcGxpZXMgaGF2ZSBzbyBmYXIgb25seSBzdGF5ZWQgb24gYmVjYXVzZSBib2FyZHMg
bWFyayB0aGVtIGFzCj4+PiBhbHdheXMtb24gb3IgYm9vdC1vbiwgb3IgYmVjYXVzZSB0aGUgcmVn
dWxhdG9yIGRyaXZlciBmYWlsZWQgdG8gcmVwb3J0Cj4+PiB0aGVtIGFzIGVuYWJsZWQuIE9uY2Ug
YSBzdXBwbHkgcmFpbCBpcyByZXBvcnRlZCBjb3JyZWN0bHkgYW5kIG5vdGhpbmcKPj4+IGhvbGRz
IGl0LCB0aGUgdW51c2VkIHJlZ3VsYXRvciBjbGVhbnVwIHN3aXRjaGVzIGl0IG9mZiwgZXZlbiB3
aGlsZSB0aGUKPj4+IFBIWSBkcml2ZXMgYSBkaXNwbGF5LiBPbiBSSzM1NzYgRVZCMSB0aGlzIGN1
dHMgdGhlIFBIWSdzIDAuNzVWIHJhaWwKPj4+IHVuZGVyIGFuIGFjdGl2ZSBIRE1JIGxpbms6IHRo
ZSBkaXNwbGF5IGxvc2VzIGl0cyBzaWduYWwgZm9yIGdvb2QsIGFuZAo+Pj4gdGhlIHN5c3RlbSBs
b2NrcyB1cCBvbmNlIHRoZSBkaXNwbGF5IGdldHMgc3dpdGNoZWQgb2ZmLgo+Pj4KPj4+IEdldCB0
aGUgc3VwcGxpZXMgYXQgcHJvYmUsIGFuZCBrZWVwIHRoZW0gZW5hYmxlZCB3aGlsZSB0aGUgUEhZ
IGlzIGluCj4+PiB1c2UsIGkuZS4gcnVudGltZSByZXN1bWVkIGFsb25nIHdpdGggaXRzIGNsb2Nr
cy4gQmVzaWRlcyB0aGUgUEhZIGNvcmUsCj4+PiB0aGUgY2xvY2sgZnJhbWV3b3JrIHJlc3VtZXMg
dGhlIFBIWSBhcm91bmQgaXRzIGNhbGxiYWNrcywgc28gdGhpcyBhbHNvCj4+PiBjb3ZlcnMgdGhl
IFBMTCBiZWluZyB1c2VkIGFzIGEgY2xvY2sgcmVnYXJkbGVzcyBvZiB0aGUgUEhZIG9wcywKPj4+
IGluY2x1ZGluZyByYXRlIGNoYW5nZXMgb24gYW4gdW5wcmVwYXJlZCBjbG9jay4KPj4+Cj4+PiBB
ZGRpdGlvbmFsbHkga2VlcCB0aGUgc3VwcGxpZXMgZW5hYmxlZCB3aGlsZSB0aGUgUEhZIGlzIGlu
aXRpYWxpemVkLCBmb3IKPj4+IGNvbnN1bWVycyB3aGljaCBkZXBlbmQgb24gdGhlbSBldmVuIHdo
aWxlIHRoZSBQSFkgc2l0cyBpZGxlLCBzdWNoIGFzIHRoZQo+Pj4gSERNSSBjb250cm9sbGVyLCB3
aXRob3V0IGtlZXBpbmcgdGhlIFBIWSBjbG9ja3MgcnVubmluZyBmb3IgdGhlbS4KPj4+Cj4+PiBT
aWduZWQtb2ZmLWJ5OiBBbGV4ZXkgQ2hhcmtvdiA8YWxjaGFya0BmbGlwcGVyLm5ldD4KPj4+IC0t
LQo+Pj4gICAgZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNhbXN1bmctaGRwdHgu
YyB8IDQ3ICsrKysrKysrKysrKysrKysrKysrKystCj4+PiAgICAxIGZpbGUgY2hhbmdlZCwgNDYg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Pj4KPj4+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc2Ftc3VuZy1oZHB0eC5jIGIvZHJpdmVycy9waHkv
cm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNhbXN1bmctaGRwdHguYwo+Pj4gaW5kZXggNTE1NjQ2Zjlj
YjY0Li5kYmZhN2U4ZTUzYzkgMTAwNjQ0Cj4+PiAtLS0gYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9w
aHktcm9ja2NoaXAtc2Ftc3VuZy1oZHB0eC5jCj4+PiArKysgYi9kcml2ZXJzL3BoeS9yb2NrY2hp
cC9waHktcm9ja2NoaXAtc2Ftc3VuZy1oZHB0eC5jCgpbc2tpcF0KCj4+PiBAQCAtMjU1Nyw2ICsy
NTk3LDExIEBAIHN0YXRpYyBpbnQgcmtfaGRwdHhfcGh5X3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9k
ZXZpY2UgKnBkZXYpCj4+PiAgICAgICAgaWYgKHJldCkKPj4+ICAgICAgICAgICAgICAgIHJldHVy
biBkZXZfZXJyX3Byb2JlKGRldiwgcmV0LCAiRmFpbGVkIHRvIGdldCByZXNldHNcbiIpOwo+Pj4K
Pj4+ICsgICAgIHJldCA9IGRldm1fcmVndWxhdG9yX2J1bGtfZ2V0X2NvbnN0KGRldiwgQVJSQVlf
U0laRShya19oZHB0eF9waHlfc3VwcGxpZXMpLAo+Pj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgcmtfaGRwdHhfcGh5X3N1cHBsaWVzLCAmaGRwdHgtPnN1cHBsaWVz
KTsKPj4+ICsgICAgIGlmIChyZXQpCj4+PiArICAgICAgICAgICAgIHJldHVybiBkZXZfZXJyX3By
b2JlKGRldiwgcmV0LCAiRmFpbGVkIHRvIGdldCBzdXBwbGllc1xuIik7Cj4+PiArCj4+Cj4+IEkn
ZCBwcmVmZXIgdG8gZW5hYmxlIHRoZSBzdXBwbGllcyBhdCBwcm9iZSB0aW1lLCBub3QgaW4gcnVu
dGltZSBvcHMgb3IKPj4gcGh5X2luaXQvZXhpdC4gVGhlIEhEUFRYIFBIWSBQTEwgY2FuIGJlIHVz
ZWQgYXMgYSBWT1AgY2xvY2sgc291cmNlIGV2ZW4KPj4gd2hlbiBIRE1JIGlzIG5vdCBlbmFibGVk
Lgo+IAo+IFRoYXQncyBpbnRlcmVzdGluZy4gSSBwcmVzdW1lZCB0aGUgSERNSSBQSFkgUExMIGlz
IHRpZ2h0bHkgY291cGxlZCB0bwo+IHRoZSByZXN0IG9mIHRoZSBIRE1JIHBpcGVsaW5lLiBXb3Vs
ZCBpdCBhbHNvIHdvcmsgZm9yIGRyaXZpbmcgdGhlIFZPUAo+IHBpeGVsIGNsb2NrIHdoaWxlIG91
dHB1dHRpbmcgdmlhIERQLCB3aXRoIEhETUkgZWl0aGVyIGRpc2FibGVkIG9yCj4gZHJpdmluZyBh
IFRNRFMgZGlzcGxheSB3aXRoIGEgc3lzdGVtIFBMTCBhcyBpdHMgZGNsayBzb3VyY2U/Cj4gCj4g
Tm9uZSBvZiB0aGUgZXhpc3RpbmcgYm9hcmRzIGVuYWJsZSB0aGlzIHNjZW5hcmlvLiBJZiBpdCdz
IHBvdGVudGlhbGx5Cj4gd29ya2FibGUgSSdkIGxvdmUgdG8gZ2l2ZSBpdCBhIHRyeSwgYXMgdGhh
dCB3b3VsZCBvcGVuIHVwIHNvbWUgbXVjaAo+IG5lZWRlZCBmbGV4aWJpbGl0eSBmb3IgRFAgKGVz
cGVjaWFsbHkgb25jZSB3ZSBnZXQgdG8gdGhlIE1TVCBzdXBwb3J0Cj4gZW5hYmxlbWVudCkuCj4g
CgpZZXMsIGl0IGNhbiB3b3JrIGFzIFZPUCBjbG9jayBzb3VyY2UgZm9yIFJLMzU3NiBhbmQgUksz
NTg4LgoKSSBoYXZlIHRlc3RlZCBEUCBkaXNwbGF5IG9uIFZQMSB3aXRoIG15IFJLMzU3NiBib2Fy
ZCB1c2luZyB0aGUgbmV3CnBhdGNoWzBdLiBUaGUgRFQgY29uZmlnIGlzIGFzIGJlbG93OgoKJnZv
cCB7Cglhc3NpZ25lZC1jbG9ja3MgPSA8JmNydSBEQ0xLX1ZQMT47Cglhc3NpZ25lZC1jbG9jay1w
YXJlbnRzID0gPCZoZHB0eHBoeT47CglzdGF0dXMgPSAib2theSI7Cn07CgomaGRwdHhwaHkgewoJ
c3RhdHVzID0gIm9rYXkiOwp9OwoKQW5kIHRoZSBjbGsgdHJlZSB0b3BvbG9neToKCnhpbjI0bQog
ICAtPiBjbGtfcGh5X3JlZl9zcmMKICAgICAtPiBjbGtfaGRtaXBoeV9waXhlbDAKICAgICAgIC0+
IGRjbGtfdnAxCgpCZXN0IHJlZ2FyZHMsCkRhbW9uCgpbMF0gCmh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL2FsbC8yMDI2MTIzMDAzMjE1MC4zMTY1NjUtMS1kYW1vbi5kaW5nQHJvY2stY2hpcHMuY29t
LwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgt
cm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hp
cAo=
