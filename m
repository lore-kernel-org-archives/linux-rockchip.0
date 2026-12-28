Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEF5606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 22:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qOOD9s2z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JfAIPeUVa+MFgfRI4njuTk4+t8gQE2jUzonGES/AOwc=; b=qOOD9s2zlk+Hk8xzEnAjTfII54
	EEp5SKCgjNCMk/0+WKs1wpk/pyxsCG/4M/WcsP+7EVTANGpzhhm5ov17UrZbeF6LPWLhEO1PWB/6E
	qCTjnwxbiS9IzIWUyI7+g0kgP9bU5yofQdvvH1l0TxKrOCbwsQ5ptZMBM01FUUxSms5WkjIbV3WqA
	DbITOcEKIAptW0IPZY5nSUmdY11V0iBeqOfSEcqTok7qBtjo/bBtQhCkfBJsTO6I+fxLte7dPRUt6
	Ci1ArOYuPWAcVhkdZ5bO57okQLv95tUjRWOzzD8VDgNC7yfRWNlZqxRa4Lh4uykOvnyP6QV3tXS7G
	+yfxaQOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIlh-00000002wY2-07nS;
	Mon, 28 Dec 2026 22:00:37 +0000
Received: from mail-yx1-f48.google.com ([74.125.224.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIla-00000002wXD-3SJA
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 22:00:35 +0000
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6821834c848so3924983d50.1
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 14:00:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495229; cv=none;
        d=google.com; s=arc-20260327;
        b=C8FIkW3g6K16RziuINMX8oNKY4VLXwOnw8nSpECdUAtnexpGfD666MNf3LEYlQ3Jjd
         gGc18ovDVSQeESiH1lAmDT8UOWfrQajOjVsbB5KrBt1SZNbYM3xQa/RwVdMwimEIw/v2
         IE8JARYEi39om2KJtc8ckC2zHOQ9GI2wpmZ1YT16ExdX25bUDyjcjrUkHAkmu2PKJI2Y
         6F1U0PXnZmNvnyqLe/e0qN9RilaUc8IoGGhBBR/vAnlDZsoHmxX8aWcosv3uV3NSZ68f
         rO7lFIA4Mx3vw7fgMnbbMkkufzJuiuDFwsGg8dOhyARHoc0VcpjvjLxsIhsTH1n8QN3C
         +yeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=JWLUK5DoTN3f+VKb+RZHK5pl6xwGevq+buR1Ici3fX0=;
        fh=7XbCrXZjfHsbs3xWi7tCUTELNYY9Hklob6rjwwTikv0=;
        b=B6nx/FAhv6wYXwMLsP9trR+pfF6PMghiDm1f1ep2ZYmTdTqZpXy+ifgirjIgVffK7x
         tm4gQux6JYf8o7vIuI+ta8hhwcwkDF6279VuAsdNHhjaE5IbgxAUvzI2fbNKxSALGmdZ
         kCA2cyVU9U+OSoVGGQbTBHeGKEgMDJfVPTC/6i2YKLYnU5F5QY6lynKVCQzFIZTLI+Il
         J+6Z6J7u2e8Y1YghEJIHYM5RxeU1TJY2guvVqe1S5mP8J3bug6N52qWsFJnMtsr2Q8Jf
         ASnkwTd8jcIbE956wcC2v6S9QnMPhm7Yhjva2rKxJsZ7rR8e8ZsGkD5qxYcEhlEjR2Pj
         F6wA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495229; x=1799100029;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWLUK5DoTN3f+VKb+RZHK5pl6xwGevq+buR1Ici3fX0=;
        b=AOY6CXZgrsZymDOyU/XoeHlhIA8qejZpvYMdnTazfJEbB0aiRIkcQ+78IrtiBj/WTz
         4sjQusucGwT49dunjeKzp4SlBBzHdopvAkHaSYIBb7BY9PANu/FiEuJzjMKEYlwilIkI
         NwNP66vCa+R0TGVEn1J/T11odn3Hwbf9fWB0zBPs7KtAdZnOjj7pRzgDJrgYP24ptz1S
         eLB3XkFZ5TiI2pmF7SNR9s3wWl3QnlLk5VcCH7rkCF2hOdBxDYJZPX39b3gE+sSnCaVJ
         lNwymdhKLd6HO68mkAq0koqZ2c0F/xFccFVDmZUVd2BY0GKo28s/B9xt86Ae6oSYMeai
         EFIw==
X-Forwarded-Encrypted: i=1; AL+hErH2ESh3LMP1/U3i6lW5mKf6u8bH0xGpemYshpvOUpyhjAC08ss+nRuFMRBM9UGdr2KLff5D64juBwost+AUxA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHyGmCdakBqoeyr4XgH9ZjcVagEvt6rwaUBbhTki+53/UyK5FcU
	doD82+xG3yb/iYEBd7JAVnHXTMuftgw0ZCUygQDTvlr7nFoN/cqOpXbNspBiD+MhWK6jtRd030Y
	txGt4Nw6+PJl7GhVtn0AKa7hqH29E1CY=
X-Gm-Gg: AZFdTZfRTFOzZFaL12s45npraEkaqb2FTpT9Rsyyqs/iJOC5HMEfBzR3Z4TdlR7BNk4
	KKaOc8RUhZEOIsjlnoV4I3YI8uSmqOYGQwfEehnWXDhMzGflhLKD9+g2CaIZvLBUtE7lYvyvHQA
	fKyOxtO3R64pvQ9mrXDBqjRjr2XpHK193DnThAVdchGLXbLtZOjxyb9wojRZvz2Kkcppj3f4bnk
	Gg7G5ggX0dBSAS8a0h2Z/mxzIRNpT0xKXxDCO8ASA03uWweM6IcI2cXJj97QdZNCmpVitDLjgya
	WB+zOhDwnN+zs7WEAvSlQASYyoCtgM8Ht1SEHUc/kvwv0TDPJ+vW9xbdkl8TB5pPfw0u+6SSj+o
	H8bIWeXJDEw0dm9norH1DR60B8yLf44xGsxEBPYIVKlVOWbRYIjUiqB/Zh4KMoG9ctBkwiPGPAd
	BoS1vijghHiIDncieosLetB6aPGDW5fSGxDRnOc4oIOeJgrcbVcB1ESDif9e/bhGxyb1s=
X-Received: by 2002:a05:690e:128b:b0:682:1040:ea69 with SMTP id
 956f58d0204a3-6821040f627mr4874632d50.139.1798495228573; Mon, 28 Dec 2026
 14:00:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com> <14db8565-390a-4f6b-8841-db5e9e991a54@rock-chips.com>
In-Reply-To: <14db8565-390a-4f6b-8841-db5e9e991a54@rock-chips.com>
From: Brad Fitzpatrick <brad@danga.com>
Date: Mon, 28 Dec 2026 14:00:15 -0800
X-Gm-Features: Aa3M54pieVlu4RcTgm85otEe9cpue1I0jfdJYnsgwBeYzoqMl9WtOdUfzZs1Z0k
Message-ID: <CAKPOmqNFA12TXr_KGP4eG5y8WoMbtRFwgM5NRJctxbT_EAQOew@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_140033_704294_74DF1604 
X-CRM114-Status: GOOD (  25.17  )
X-Spam-Score: -1.8 (-)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: brad@danga.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBEZWMgMjcsIDIwMjYgYXQgNToxOeKAr1BNIENoYW95aSBDaGVuIDxjaGFveWkuY2hl
bkByb2NrLWNoaXBzLmNvbT4gd3JvdGU6Cj4KPiBIaSBCcmFkLAo+Cj4gT24gMTIvMjgvMjAyNiAx
MjoxNCBBTSwgQnJhZCBGaXR6cGF0cmljayB2aWEgQjQgUmVsYXkgd3JvdGU6Cj4gPiBGcm9tOiBC
cmFkIEZpdHpwYXRyaWNrIDxicmFkQGRhbmdhLmNvbT4KPiA+Cj4gPiBUaGUgcmVnIG9mIGFuIGVu
ZHBvaW50IHVuZGVyIGEgVk9QMiB2aWRlbyBwb3J0IGlzIHRoZSBvdXRwdXQgaW50ZXJmYWNlCj4g
PiBpZCAoUk9DS0NISVBfVk9QMl9FUF8qIGZyb20gaW5jbHVkZS9kdC1iaW5kaW5ncy9zb2Mvcm9j
a2NoaXAsdm9wMi5oKSwKPiA+IG5vdCBhbiBlbmRwb2ludCBpbmRleC4gcm9ja2NoaXBfZHJtX2Vu
Y29kZXJfc2V0X2NydGNfZW5kcG9pbnRfaWQoKQo+ID4gcGFyc2VzIGl0IHRvIGRlY2lkZSB3aGlj
aCBpbnRlcmZhY2UgbXV4IHRvIHByb2dyYW0sIGFuZCBpZCAwIGlzIG5vdCBhCj4gPiB2YWxpZCBp
bnRlcmZhY2UuCj4gPgo+ID4gVGhlIE5hbm9QaSBSM1MgKFJLMzU2NikgZHRzIHNoaXBzIGl0cyBI
RE1JIHBvcnQgZGlzYWJsZWQgd2l0aCBubwo+ID4gZW5kcG9pbnRzLCBzbyBJIHdpcmVkIGl0IHVw
IG15c2VsZiBhbmQgZ290IHRoZSB2cDAgZW5kcG9pbnQgd3Jvbmc6Cj4gPiByZWcgPSA8MD4gaW5z
dGVhZCBvZiB0aGUgaW50ZXJmYWNlIGlkLiBJdCBwYXNzZXMgZHRic19jaGVjaywgYnV0IGF0Cj4g
PiBydW50aW1lIHRoZSBpbnRlcmZhY2UgbXV4IGlzIG5ldmVyIHByb2dyYW1tZWQgYW5kIHRoZSBy
ZWFsIGNhdXNlIGhpZGVzCj4gPiBiZWhpbmQgIkludmFsaWQgaW50ZXJmYWNlIGlkIDAgb24gdnAw
IiBmb2xsb3dlZCBieSBwb3J0IG11eCBkb25lCj4gPiB0aW1lb3V0cyBhbmQgZmxpcF9kb25lIHdh
cm5pbmdzIHRoYXQgbG9vayBsaWtlIGEgVk9QMiB0aW1pbmcgYnVnLgo+ID4KPiA+IEkgdmVyaWZp
ZWQgZHRic19jaGVjayBzdGlsbCBwYXNzZXMgb24gdGhlIDEzMCBpbi10cmVlIGFybTY0IGR0YnMg
d2l0aAo+ID4gYSB2b3AyLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEJyYWQgRml0enBhdHJpY2sg
PGJyYWRAZGFuZ2EuY29tPgo+ID4gLS0tCj4gPiAgLi4uL2JpbmRpbmdzL2Rpc3BsYXkvcm9ja2No
aXAvcm9ja2NoaXAtdm9wMi55YW1sICAgICAgIHwgMTggKysrKysrKysrKysrKysrKysrCj4gPiAg
MSBmaWxlIGNoYW5nZWQsIDE4IGluc2VydGlvbnMoKykKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvcm9ja2NoaXAvcm9ja2NoaXAt
dm9wMi55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvcm9j
a2NoaXAvcm9ja2NoaXAtdm9wMi55YW1sCj4gPiBpbmRleCA5M2RhMWZiOWFkYzQ3Li40ODA1YjRh
NDllN2Y3IDEwMDY0NAo+ID4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L2Rpc3BsYXkvcm9ja2NoaXAvcm9ja2NoaXAtdm9wMi55YW1sCj4gPiArKysgYi9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZGlzcGxheS9yb2NrY2hpcC9yb2NrY2hpcC12b3AyLnlh
bWwKPiA+IEBAIC0xMTIsNiArMTEyLDI0IEBAIHByb3BlcnRpZXM6Cj4gPiAgICAgICAgICAkcmVm
OiAvc2NoZW1hcy9ncmFwaC55YW1sIy9wcm9wZXJ0aWVzL3BvcnQKPiA+ICAgICAgICAgIGRlc2Ny
aXB0aW9uOiBPdXRwdXQgZW5kcG9pbnQgb2YgVlAwLzEvMi8zLgo+ID4KPiA+ICsgICAgICAgIHBh
dHRlcm5Qcm9wZXJ0aWVzOgo+ID4gKyAgICAgICAgICAiXmVuZHBvaW50KEBbMC05YS1mXSspPyQi
Ogo+ID4gKyAgICAgICAgICAgICRyZWY6IC9zY2hlbWFzL2dyYXBoLnlhbWwjL3Byb3BlcnRpZXMv
ZW5kcG9pbnQKPiA+ICsgICAgICAgICAgICBkZXNjcmlwdGlvbjogfAo+ID4gKyAgICAgICAgICAg
ICAgQ29ubmVjdGlvbiB0byBvbmUgb2YgdGhlIFZPUDIgb3V0cHV0IGludGVyZmFjZXMuIFRoZSBy
ZWcKPiA+ICsgICAgICAgICAgICAgIHZhbHVlIGlzIHRoZSBpbnRlcmZhY2UgaWQsIG9uZSBvZiB0
aGUgUk9DS0NISVBfVk9QMl9FUF8qCj4gPiArICAgICAgICAgICAgICBkZWZpbmVzIGZyb20gZHQt
YmluZGluZ3Mvc29jL3JvY2tjaGlwLHZvcDIuaCwgYW5kIG5vdCBhbgo+Cj4gPiArICAgICAgICAg
ICAgICBlbmRwb2ludCBpbmRleDogdGhlIHJvY2tjaGlwIERSTSBjb2RlIHBhcnNlcyBpdCB0byBk
ZWNpZGUKPiA+ICsgICAgICAgICAgICAgIHdoaWNoIGludGVyZmFjZSBtdXggdG8gcHJvZ3JhbS4g
SW50ZXJmYWNlIGlkIDAgaXMgbm90Cj4gPiArICAgICAgICAgICAgICB2YWxpZCwgYW5kIGEgbWlz
c2luZyByZWcgcGFyc2VzIGFzIDAsIHNvIGJvdGggbGVhdmUgdGhlCj4gPiArICAgICAgICAgICAg
ICBpbnRlcmZhY2UgbmV2ZXIgZW5hYmxlZCBiZWhpbmQgYSBtaXNsZWFkaW5nIHBvcnQgbXV4Cj4g
PiArICAgICAgICAgICAgICB0aW1lb3V0Lgo+Cj4gUGxlYXNlIGRyb3AgdGhlc2UgY29tbWVudC4K
Pgo+IFlvdSBkb24ndCBuZWVkIHRvIGV4cGxhaW4gd2hhdCBoYXBwZW5zIGlmIGFuIGluY29ycmVj
dCB2YWx1ZSBpcyBlbnRlcmVkLgoKV2lsbCBkby4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1y
b2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
