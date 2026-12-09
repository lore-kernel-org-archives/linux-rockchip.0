Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDBE606A681
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 14:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ccGbNcMS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slct7fg5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UcWgTSXZayDgwOYrClCyNuRpegG3DQKQFpF0YBGV2zw=; b=ccGbNcMS2gIurKr5NQM+zyIYa/
	7CxXSSMvFt65t9zT0Qa6j3qAKYjxOwbaJx1Q+UuE80zfldJVdL8fOX83DOEkbkiPEICXNTEqbt0q1
	pAZS70Ws2SzvU/5vRPOYOdou7KHMOoSGIjen09m7swtvnF1fEBSzAB9It8q6smTtXvDE7R4zMrQ1T
	IesXs2Vug/cpPSN9rNfHeN2a3z1L51GHei6V2sR7tbcFdZP1Gf3X6aW3OJ+aLsLpF6MtR398tLlkG
	VHCVrIvruybM6OVGLqX2tpHr/0fIU6AZruyAJmj4eeYN0Er37DnQCr9qUBQRlDiiMdRqTRpujCFeo
	JtU+LMDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ0K-0000000CLNg-1TeJ;
	Wed, 09 Dec 2026 14:50:48 +0000
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ0G-0000000CLMY-43it
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 14:50:46 +0000
Received: by mail-qk1-x732.google.com with SMTP id af79cd13be357-94999a08973so100420785a.0
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 06:50:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796827843; cv=none;
        d=google.com; s=arc-20260327;
        b=WVbeX1OM4SLHoZf6CVVPCCXaFbAo9kJIEoNNBrqyyLfRDPG1o1xpJ8XDENRJGu2xqX
         KFt7KJohYdSGXodb9BMWtPZiD9jRvOIjDraxWB9k8Gs+2EgUGYis5ZULk5yZMrhH9EcL
         Ayxl4Me70qovKdCSsVvQnkhgCU1Y2w5EpG4fiLTtpXpmoo9QkV23/rkCXT6S9fJv4afl
         +85IUZ4dOJYPU024qDsJznydVpQ2r0/fLjze+j6X7z+CHDfp4/3ki6RV+Taews5T9M1W
         Td905fIRZ0xufbnvw2VWs/5wZi+GDxngsrc8nhgZkUZG05aES/Vx5Nc7IoT88OQzA93t
         Vzxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=;
        fh=unbASATNgt6OZ2DxL4i7TOylwpwZRMybrRH4ztcL364=;
        b=FmC6jxFy0StaqrtnwtnZI/yL3U2SvJALjTQx1r0GgNBqxLf5dMEwiAml7+Bs88+/dT
         ik8OIVsLAF7f5swm7DkgAYksJiLCM/s60MPf9pkjOefLlXB8ymsM7IolDUDT4m7M2Zlg
         H7QS0Q1Wh1TEqKjkPKxMLcnuEU7xS9TFVABsEDk2xgkxiB2D9QkXqpo6gvaso+JzA/Ml
         OR19i3y3+FjhlET6+Qv0FOi7fnWXPJETpZ0EyM4tjjYFLm1Y1IIvH5aIIKfETQkuFfLy
         vJAiGpy1G8ufc2a7ZmR4U9UAeKRlfljPt6sDBKQZfcKmOVw18cz7PsXDJ1vq4b0H1zEO
         kdjg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827843; x=1797432643; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=;
        b=slct7fg5IwW6rtvoy1Mte26I4IyAU30D565Y/Qk+UF9NGkkToV8P2NvkpkxPd+/XpZ
         U8RuLn6V5/ZrWdysfcZqhDe/1LjEP/hp1CWBcz5IuXTk53rR3wO1bZXMOYy4SPFty3XZ
         MUHVJ+9KC7PERHYtZwx08EPYjAuhEabBFMzDe40YE6bWjCWpFkB9RLs6YU68GX+Pw8Yk
         0DZwmZXYQhL3Q9IL9v8lc/VPIEyYgXGBHphftZvNhlIbQx3cCM8czqJVKzwzLdG2cWlo
         34OO0zvczWbxQk7ByoqJXVx4ZJ3WVgM/QOb5Kw2Ucgwidvk8ensXfIrkophYcE3tbwHE
         ODkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827843; x=1797432643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=;
        b=KgXKo+IvrcHTdW1K4uhr1FUl/bIeTcdJCFGp2ZSUDueCuuZzMBbR0lDZVw1a3AyX1z
         ThYSaxoObjUDvOSQXm17BXQthvxUyTw/ha3xeuGXGfCZ8V2T/v7Kk2aXMvkHE/dG3NUD
         XEy87ZOa/IorKQrmqWKgOvjuNMsLeXj1LOF029YGBOzclxw107m5m2pHlPZCyQasbSLM
         cbkB29nOTVRsVeliXv2NX3jgs+hzfNKz8AtEapQIK9CUq/L0eAc8Dm0uzjvPfvJ/bXi9
         438wFVOa9CykbJ6dOH8JR7XWiH1yCicQ8cfFInIMHVTDFk15GjAKzN/BCRhxUn0mCnFi
         zYTA==
X-Forwarded-Encrypted: i=1; AL+hErG2hXjW5EREoy17tICnet24oL3tvCXuyz3KAwU6ir2OL1bBN2GVVwKRvl1902pteWCg5ZE+sVrFuwBTA7GMuQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8bhYlkQ6KdZvvi2hTl+rt+fUQcAItH/TahY2GKLHCCGnu1/diO
	81D5dJU6JQlXZFteqsFbStYC4GZhGriMgnes9yaJRlm0H9ytnt5a5e9lKo8KemUzZssjJ0dnNVB
	7xVN6rjR60ZKc3e8f8/lDlH9xvxRSTfM=
X-Gm-Gg: AZFdTZef26SQHTKVP6MD+nKiPrDK7eIyZnIszxwRGwOVJD/swJ0yJf3WYMiQPSVi6ua
	ArhRd+dY4zUl0o5kvcIIqAxvoVWiQO8GtDmPGrAyWKKE59UhsAXQcyUvU9EQJsItXCuFqV38ZvI
	fETKg7VK0UkfF7DCwXBJOQy2NAUDHWZ6ip27FhQg52S08oNKkqmUn/Vs9Qoszp6V6ekBx+sXLeC
	ETa5sMbdhw7bvQAqXNt9v2IfkUaurpDL1eLfX5BKfCQ2mDsK/i8nss+PU2T41vzACghP23+DIEZ
	TiFyRJ6DQQNbMhR3T5bMgPgBWl59x42F+4IPYh/PxtMJ2WZF7D9BrkOJ7eGGJ+oXDLI3ARtMfBc
	pwyVyrSLx7dvPaKityTn+wAfcye620xjvAlu0xi28bXiEbFBO3NhDKBjPB0pyqj69XuUupw==
X-Received: by 2002:a05:620a:4153:b0:93f:1936:b229 with SMTP id
 af79cd13be357-94ac2eb6aa3mr513412185a.77.1796827842959; Wed, 09 Dec 2026
 06:50:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com> <pog4hyl6QQitKUftOCKfUw@sntech.de>
In-Reply-To: <pog4hyl6QQitKUftOCKfUw@sntech.de>
From: Alexey Charkov <alchark@gmail.com>
Date: Wed, 9 Dec 2026 18:50:31 +0400
X-Gm-Features: Aa3M54oVXTs8xxolDKVFHZC2z53PUO7qrFEWJpNq7GJOoIEtcp5LuNsuTVWQtyc
Message-ID: <CABjd4YzgB20ZVu_XcYd=sYgx37nYCUb_68ucZFmd0AvnfL69Bg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Viktor Oreshkin <imselfish@stek29.rocks>, joachim.eastwood@gmail.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_065045_008329_88EA722D 
X-CRM114-Status: GOOD (  19.56  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgOSwgMjAyNiBhdCA2OjM24oCvUE0gSGVpa28gU3TDvGJuZXIgPGhlaWtvQHNu
dGVjaC5kZT4gd3JvdGU6Cj4KPiBBbSBNb250YWcsIDcuIERlemVtYmVyIDIwMjYsIDIyOjU3OjE1
IE1pdHRlbGV1cm9ww6Rpc2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgSm9hY2hpbSBFYXN0d29vZCB2
aWEgQjQgUmVsYXk6Cj4gPiBGcm9tOiBKb2FjaGltIEVhc3R3b29kIDxqb2FjaGltLmVhc3R3b29k
QGdtYWlsLmNvbT4KPiA+Cj4gPiBGaXggSERNSSBFRElEIHJlYWRpbmcgYnkgZW5hYmxpbmcgcHVs
bC11cHMgb24gRERDIFNDTCBhbmQgU0RBIHBpbnMuIFdpdGgKPiA+IHB1bGwtdXBzIGVuYWJsZWQg
cmVhZGluZyBFRElEIHdvcmtzIGZpbmUgb24gdHdvIHRlc3RlZCBUVnMuIEV4YWN0bHkgd2h5Cj4g
PiB0aGlzIGlzIG5lY2Vzc2FyeSBmb3IgdGhpcyBib2FyZCBpcyBub3Qga25vd24uIEJ1dCB0aGVy
ZSBtdXN0IGJlIHNvbWUKPiA+IGtpbmRhIGRlc2lnbiBmbGF3Lgo+ID4KPiA+IEZpeGVzOiBiNTM4
NjQ4MTFiMzUgKCJhcm02NDogZHRzOiByb2NrY2hpcDogQWRkIEg5NiBNYXggVjU4IFRWIEJveCBi
YXNlZCBvbiBSSzM1ODggU29DIikKPiA+IFN1Z2dlc3RlZC1ieTogVmlrdG9yIE9yZXNoa2luIDxp
bXNlbGZpc2hAc3RlazI5LnJvY2tzPgo+ID4gU2lnbmVkLW9mZi1ieTogSm9hY2hpbSBFYXN0d29v
ZCA8am9hY2hpbS5lYXN0d29vZEBnbWFpbC5jb20+Cj4gPiAtLS0KPiA+ICBhcmNoL2FybTY0L2Jv
b3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1oOTYtbWF4LXY1OC5kdHMgfCA4ICsrKysrKysrCj4gPiAg
MSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9hcmNo
L2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1oOTYtbWF4LXY1OC5kdHMgYi9hcmNoL2Fy
bTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1oOTYtbWF4LXY1OC5kdHMKPiA+IGluZGV4IGU4
NjlmN2VjZjkzY2UuLjg4MzNkMDQ0ODBkYTUgMTAwNjQ0Cj4gPiAtLS0gYS9hcmNoL2FybTY0L2Jv
b3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1oOTYtbWF4LXY1OC5kdHMKPiA+ICsrKyBiL2FyY2gvYXJt
NjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LWg5Ni1tYXgtdjU4LmR0cwo+ID4gQEAgLTM0OCw2
ICszNDgsMTQgQEAgaGRtaSB7Cj4gPiAgICAgICAgICAgICAgIGhkbWkwX3R4X29uX2g6IGhkbWkw
LXR4LW9uLWggewo+ID4gICAgICAgICAgICAgICAgICAgICAgIHJvY2tjaGlwLHBpbnMgPSA8NCBS
S19QQjEgUktfRlVOQ19HUElPICZwY2ZnX3B1bGxfbm9uZT47Cj4gPiAgICAgICAgICAgICAgIH07
Cj4gPiArCj4gPiArICAgICAgICAgICAgIGhkbWltMF90eDBfc2NsOiBoZG1pbTAtdHgwLXNjbCB7
Cj4gPiArICAgICAgICAgICAgICAgICAgICAgcm9ja2NoaXAscGlucyA9IDw0IFJLX1BCNyA1ICZw
Y2ZnX3B1bGxfdXBfZHJ2X2xldmVsXzU+Owo+ID4gKyAgICAgICAgICAgICB9Owo+ID4gKwo+ID4g
KyAgICAgICAgICAgICBoZG1pbTBfdHgwX3NkYTogaGRtaW0wLXR4MC1zZGEgewo+ID4gKyAgICAg
ICAgICAgICAgICAgICAgIHJvY2tjaGlwLHBpbnMgPSA8NCBSS19QQzAgNSAmcGNmZ19wdWxsX3Vw
X2Rydl9sZXZlbF8xPjsKPiA+ICsgICAgICAgICAgICAgfTsKPgo+IGhtbSwgbm90IHN1cmUgaWYg
dGhhdCB3b24ndCBjYXVzZSBwcm9ibGVtcyBkb3duIHRoZSByb2FkLiBXaXRoIHRoaXMgY2hhbmdl
LAo+IHRoZSBib2FyZCBoYXMgdHdvIGRlZmluaXRpb25zIGhlcmUgYW5kIGluIHJrMzU4OC1iYXNl
LXBpbmN0cmwuZHRzaSAuCj4KPiBBbmQgaWYgZm9yIHdoYXRldmVyIHJlYXNvbiB0aGUgbm9kZS1u
YW1lIGluIHRoZSBwaW5jdHJsLmR0c2kgY2hhbmdlcywgYWxsCj4gaGVsbCBicmVha3MgbG9va3Mg
Oy0pIC4KPgo+IFNvIEknZCB0aGluayB0aGUgcGluY3RybCBvdmVycmlkZSBzaG91bGQgZG8gaXQg
dmlhCj4KPiAmaGRtaW0wX3R4MF9zY2wgewo+ICAgICAgICAgcm9ja2NoaXAscGlucyA9IDw0IFJL
X1BCNyA1ICZwY2ZnX3B1bGxfdXBfZHJ2X2xldmVsXzU+Owo+IH07Cj4KPiAmaGRtaW0wX3R4MF9z
ZGEgewo+ICAgICAgICAgcm9ja2NoaXAscGlucyA9IDw0IFJLX1BDMCA1ICZwY2ZnX3B1bGxfdXBf
ZHJ2X2xldmVsXzE+Owo+IH07Cj4KPiB0byBwcmV2ZW50IGFueSBzdWNoIGNvbmZsaWN0cy4KCkkn
bSBhbHNvIHdvbmRlcmluZyBpZiB0aGUgZHJpdmUgc3RyZW5ndGggb3ZlcnJpZGVzIGFyZSB3YXJy
YW50ZWQuIFRvbwpzdHJvbmcgZHJpdmUgb24gYW4gSTJDIGJ1cyBvbmNlIGNhdXNlZCBleHRyYSBy
aW5naW5nIGFuZCBzcHVyaW91cwplZGdlcyBmb3IgbWUgb24gYSBkaWZmZXJlbnQgUksgYm9hcmQs
IHdoaWNoIGlzIHByZXR0eSBoYXJkIHRvIGNhdGNoCndpdGhvdXQgYSBzY29wZSwgc3BlY3MgYW5k
IGxvdHMgb2YgcGF0aWVuY2UuCgpCZXN0IHJlZ2FyZHMsCkFsZXhleQoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
