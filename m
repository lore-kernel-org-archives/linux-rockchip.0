Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EADF606A322
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 14:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D9b/lxXw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=IlY206td
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z6/2/uZ8RdF9rqebOEX7I2c4OT/T4hviCrEcDjIFK38=; b=D9b/lxXwAn28MR5eDUxUMEUUSz
	DVoVSrkmkX4kcH44PIgwLBeEBQ/Ugy0x+tfkpQTcOBAOm9bWVSMt52fB6GLTctbP/XfRxqalYpKOy
	6YLVDBEFgBzgJGasgM4k368W3gBiGrjJgsEmGljs6m2DYDmHbzbhKQi1T7B3riVQpPob95XVeFXCh
	J7sFqYLs/yZOYu0PD9gGcuIJDSITZCj72UJlOuWZpu/98LsVog93csL7N4DKt0kl5CZiACW0qKXRg
	qsGGpnERoOrbMBYKCRAMMWj+0bFeday5mpelvQHeuUh8qyBZTllmAKwRG1AeaxJ+8dXYVhqtlTatR
	79wJVDWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Cq-0000000F1qh-2qeV;
	Thu, 03 Dec 2026 14:54:44 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Cm-0000000F1or-1EHd
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 14:54:42 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso387466066b.2
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 06:54:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796309677; cv=none;
        d=google.com; s=arc-20260327;
        b=UCpN2CbHRUOkkyPBIMqhIyUbRx90fH1k/iKRrm5n6M4CTl0giDFxnGkF77wX4IsXs5
         18yPg84HRYuMnVhw6VNBdrHZ2bWn27189HUGwOlKP685PpWO2HPnqdBvUg9Hq+jfcyfY
         D9j9Re/XQwmWshAKK0OFWgdHZHrQUhFVWnry43tse8RpUxpPUF1ILLRUES0tn+rgSbjO
         oJmuoTGl6pmYlIo/rLCH6tsFzXK+/nPlw++7Ho0u98CUCM1kCelAhBG+Bt8u7guJ7h2n
         sDaqsRc5Ek1/VMkqsNA5MIM1xkcyDhdp7fd+sk4j533TSGNtBEZ8Y3qIkShK2qYE1oV+
         qVyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=;
        fh=OyxwLbqdI5D79ecLuZJSWkpnioF8L5g98IUuLP9/L50=;
        b=Q34pzWYclxIkUJ32YStHLcQB0F55l77SK1CGEKoD3R70G/5pnzZ7KsYnkYADjBioyI
         hT0YjGjtdSNB1KG9qKAW4XOs4+SKod5Jev3jY6dxdYxUyYTAGXtGECwF1Rqlu/Qxy8NY
         C6qxR+6eqsAC4+Win6icEyt/PEZYVjOisw4p4b7D2QgNvmb+YuPaUNltfbwzeTi/7tiC
         iGpl/1BelJkIwquqdpHuqzdjh3de16g7B/gWRdMJnjBcpomciaxLDFUk/FC1fY2xvxPq
         /PyCKLen5o2IWn435Y5m/zENorBoPpIeV0vOAGSe4JwPgJO2EjoamI1HBXJVHJBtHlKc
         b3aw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796309677; x=1796914477; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=;
        b=IlY206tdmBelHcDBqxxq2+V2vNvV9sOtKxtNabNYrsZrOMD3ZFt1OcuHcR5z4qHLF9
         iCSYR5qx/A0BiD5CsIXWjDKASYXzS+8LfdzVGq7miqjDpi4MAL7Jqg8yV7xCfRv6ivFF
         MF+BC+k8AyPSPoyLkG7E4lQ1qcCWBKA0kuUKr09r1PwM0sGlEGgv66RDod8Dys59uK6n
         mKCALtWTx/dhLhab6/wAp9aXfTkGVqIGKpI2+mFpTByLRRIBCeoQ4rKINYi/Skdj8iGq
         MR8Afj14b10YznkfbEvwvLj5GBeQ5dGE24YHa3wnA3wPULqQYfbqmR24dEO+0KH+LO9W
         Orow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309677; x=1796914477;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=;
        b=AynAj33X7eCtm9chPSdwKVbXfDg+u47dF/Q3+uQe8zO12DOp5WFVde/haAXoMNMi6T
         GhvdkuXrnnm2yxyHPw0Nw0i7kPqfhsw4rqEFDZ7SMtN8x+PWkReSHneo/cGR36HBLEqQ
         LxgvJFQUJmYym5r/DemIhk4B/GMmOLY4AIG2dgZH+4YA52vpQw1YzBCVH3rb4151dYOb
         rkZEWtRFKBQKIUf2y6g6KKErSftUhSLQBN0MwuDUCPyPmWK9Si95BUUwwvaAxOwibgsD
         IDdwd/uEjvb4hxhtMdCcnDDYbtsCpBNkpu33xKWsAHsyaTtNB0uzpwhn2maU4NbE9gN5
         Xz/A==
X-Forwarded-Encrypted: i=1; AL+hErF4x2tIJAttgSkIqug4SiUIaGfRxz+w5MKUtexeOyHYG89ANj80lf6GY6Yp8pRx1Me/NG7xIARqYIel5m9/PQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/3WFji+Wl80QTfm7nOChmOthPLtOA/daz0Kfj1dMr4x3dS5CJN
	Yedw+VI9E183+CkaAwq4tPFzfTB0BGvBvIK3Xnu+gL8pas18I7RWgIgnLcgU2tMMiU7nZtaYUWt
	fWvb6+hYR20TS4aL43KxAB7SEUdCAKAie3x5QiCRvhA==
X-Gm-Gg: AZFdTZeIj79QF07DdMA9I3NOgCJXsf4hHW/kR0GmR0Nlo7cNknOKWq7MfyQwxfZ3Y/7
	bZvcwfHH/6/Dw2lXjKT0iGXcuQUPWK1U4p9cXKzAUd9Av59cfgg7lR73mBSLVzoPCAZE0VMUJZJ
	C/FtAxMxDsLh0CnWhYDMHU2qZ0LU/SoaDdifKTESYBnb9WW7L4+FaoZt+lQ6IMls1SPQFCReJO3
	q64AGPN0rp9Wz6fOtn8pJljQgbwPev8/7rmuY5kUJbBuTiFOiewlK4nMEVSWKUrC4SbIeCqptrL
	ON7W266Fb/Dl4HXPFmc6dP+REAIbWSNNYip6XlZKB/DV92SXpVItM/iIGM09fExTiD9XFZK1/7b
	HuH9rIOGHucPS+Z68j2tKoUNpD6IDu3C35+if6UTfpRiWq+UVGEIqMEq1UJ09BuohGp0klg==
X-Received: by 2002:a17:906:9fcd:b0:c52:5426:7efc with SMTP id
 a640c23a62f3a-c52542680c8mr49913466b.10.1796309667929; Thu, 03 Dec 2026
 06:54:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-rk3576-phys-v1-0-6382cd14e3dc@flipper.net>
 <179563805247.3885553.6358930861216631692.b4-ty@b4> <CAKTNdwFrQErYOgG9gnCc3g6JOGoimKa2AOKMs3LAcBVYuDuE0w@mail.gmail.com>
 <Cu3H0uEZRa63R-pg_rJRCw@sntech.de>
In-Reply-To: <Cu3H0uEZRa63R-pg_rJRCw@sntech.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 3 Dec 2026 18:54:17 +0400
X-Gm-Features: Aa3M54oSJgRjZ2RMesD3iHfPXQVBZcqU-F017iMsNJOiUrzH56mlcpqoJxpdcC0
Message-ID: <CAKTNdwG470DfHBHOxsDs=dtoYT6_DHCEnYLuq9s1PmHn5mOKiw@mail.gmail.com>
Subject: Re: [PATCH 0/7] arm64: dts: rockchip: Updates to RGMII PHYs on Sige5
 and NanoPi M5
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, John Clark <inindev@gmail.com>, 
	Detlev Casanova <detlev.casanova@collabora.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_065440_451864_2E0B88B0 
X-CRM114-Status: GOOD (  17.02  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSGVpa28sCgpPbiBUaHUsIE5vdiAyNiwgMjAyNiBhdCAyOjA44oCvQU0gSGVpa28gU3TDvGJu
ZXIgPGhlaWtvQHNudGVjaC5kZT4gd3JvdGU6Cj4KPiBIZXkgQWxleGV5LAo+Cj4gQW0gTWl0dHdv
Y2gsIDI1LiBOb3ZlbWJlciAyMDI2LCAyMjo1ODowOSBNaXR0ZWxldXJvcMOkaXNjaGUgTm9ybWFs
emVpdCBzY2hyaWViIEFsZXhleSBDaGFya292Ogo+ID4gT24gVGh1LCBOb3YgMjYsIDIwMjYgYXQg
MTI6MjHigK9BTSBIZWlrbyBTdHVlYm5lciA8aGVpa29Ac250ZWNoLmRlPiB3cm90ZToKPiA+ID4K
PiA+ID4KPiA+ID4gT24gRnJpLCAyMCBOb3YgMjAyNiAxNDo0ODowOCArMDQwMCwgQWxleGV5IENo
YXJrb3Ygd3JvdGU6Cj4gPiA+ID4gQm90aCBBcm1Tb00gU2lnZTUgYW5kIE5hbm9QaSBNNSBib2Fy
ZHMgdXNlIHRoZSBzYW1lIFJlYWx0ZWsgUkdNSUkgUEhZcwo+ID4gPiA+IHdoaWNoIGN1cnJlbnRs
eSBzaGFyZSBhbiBpc3N1ZSBwcmV2ZW50aW5nIHRoZW0gZnJvbSBlbnVtZXJhdGlvbiB1bmxlc3Mg
YW4KPiA+ID4gPiBlYXJsaWVyIGJvb3Qgc3RhZ2UgbGVmdCB0aGVtIG91dCBvZiByZXNldDogYXQg
cG93ZXItb24sIHRoZWlyIHJlc2V0IGxpbmVzCj4gPiA+ID4gYXJlIGFzc2VydGVkLCBzbyB0aGV5
IGNhbm5vdCBhbnN3ZXIgYW4gTURJTyBwcm9iZS4gVW50aWwgdGhleSBhbnN3ZXIsIHRoZQo+ID4g
PiA+IE9TIGNhbm5vdCBsb29rIHVwIHRoZSBJRCB0byBtYXRjaCBhIGRyaXZlci4gQW5kIHVudGls
IHRoZSBPUyBoYXMgYSBkcml2ZXIsCj4gPiA+ID4gbm90aGluZyByZWxlYXNlcyB0aGVpciByZXNl
dCBsaW5lLgo+ID4gPiA+Cj4gPiA+ID4gWy4uLl0KPiA+ID4KPiA+ID4gQXBwbGllZCwgdGhhbmtz
IQo+ID4gPgo+ID4gPiBbMS83XSBhcm02NDogZHRzOiByb2NrY2hpcDogRGVzY3JpYmUgTmFub1Bp
IE01IEV0aGVybmV0IFBIWXMgYnkgdGhlaXIgSUQKPiA+ID4gICAgICAgY29tbWl0OiA2OTNlMGM0
ZjAwMzg5YTA5N2Q3MTA1NzdlZDVjMjRjNGFjM2Y3NWE3Cj4gPiA+IFsyLzddIGFybTY0OiBkdHM6
IHJvY2tjaGlwOiBEZXNjcmliZSBTaWdlNSBFdGhlcm5ldCBQSFlzIGJ5IHRoZWlyIElECj4gPiA+
ICAgICAgIGNvbW1pdDogNWQ4MzlhZDk1NTNmOTBjNzI3MTU3YzQ1NDcxYTkxMWY2NGNkMDY3YQo+
ID4gPiBbMy83XSBhcm02NDogZHRzOiByb2NrY2hpcDogRHJvcCBOYW5vUGkgTTUgUEhZIHJlZmVy
ZW5jZSBjbG9ja3MKPiA+ID4gICAgICAgY29tbWl0OiA5YzgzYjUzZTZjODU4YTlhOGYwMGNhODJl
Y2QxZjQ2ZDJkNzIzYjcwCj4gPiA+IFs0LzddIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBFbmFibGUg
QUxEUFMgb24gTmFub1BpIE01IEV0aGVybmV0IFBIWXMKPiA+ID4gICAgICAgY29tbWl0OiA2MjBh
ZDViMDliZWM1YWJkODNkMzViZjIzYzFhZjFmYjY4ZWVkODBiCj4gPiA+IFs1LzddIGFybTY0OiBk
dHM6IHJvY2tjaGlwOiBFbmFibGUgQUxEUFMgb24gU2lnZTUgRXRoZXJuZXQgUEhZcwo+ID4gPiAg
ICAgICBjb21taXQ6IGU0OGYxZDMwNGY3YjY5YjQ3YzZmOThiNzAxYWE2ZjhjODRmZmJiOWEKPiA+
ID4gWzYvN10gYXJtNjQ6IGR0czogcm9ja2NoaXA6IFNob3J0ZW4gTmFub1BpIE01IEV0aGVybmV0
IFBIWSByZXNldCB0byBkYXRhc2hlZXQgdGltaW5nCj4gPiA+ICAgICAgIGNvbW1pdDogNWVmYWI5
ZTdjMjg0NDhmNjAzNWU3MjE2MjU1ZjdiNzZiMjhmZjk3Ygo+ID4gPiBbNy83XSBhcm02NDogZHRz
OiByb2NrY2hpcDogU2hvcnRlbiBTaWdlNSBFdGhlcm5ldCBQSFkgcmVzZXQgdG8gZGF0YXNoZWV0
IHRpbWluZwo+ID4gPiAgICAgICBjb21taXQ6IGEyYTM5MGU3ZmE5ZTczZmYwN2QyYTlmYzAwMjEx
NGUyOTk0ODMyMDIKPiA+Cj4gPiBXb3VsZCB5b3UgbWluZCBkcm9wcGluZyB0aGUgbGFzdCB0d28g
cGF0Y2hlcyBoZXJlPyBTYXNoaWtvIHBvaW50ZWQgb3V0Cj4gPiB0aGF0IGEgbGF0ZXIgcmV2aXNp
b24gb2YgdGhlIGRhdGFzaGVldCBwcmVzY3JpYmVzIGxvbmdlciByZXNldCB0aW1pbmdzCj4gPiB2
cy4gdGhvc2UgaW4gdGhlIHJldmlzaW9uIEkgaGFkLCBhbmQgd2l0aCB0aG9zZSBpbiBtaW5kIGl0
J3Mgbm90IHdvcnRoCj4gPiB0aGUgY2h1cm4uCj4gPgo+ID4gVGhlIHJlc3Qgc2hvdWxkIGJlIGZp
bmUuCj4KPiBJJ3ZlIG5vdyBkcm9wcGVkCj4gYTJhMzkwZTdmYTllIGFybTY0OiBkdHM6IHJvY2tj
aGlwOiBTaG9ydGVuIFNpZ2U1IEV0aGVybmV0IFBIWSByZXNldCB0byBkYXRhc2hlZXQgdGltaW5n
Cj4gNWVmYWI5ZTdjMjg0IGFybTY0OiBkdHM6IHJvY2tjaGlwOiBTaG9ydGVuIE5hbm9QaSBNNSBF
dGhlcm5ldCBQSFkgcmVzZXQgdG8gZGF0YXNoZWV0IHRpbWluZwo+Cj4gZm9yY2UtcHVzaGVkIHRo
ZSBicmFuY2ggYW5kIHJlLWNyZWF0ZWQgbXkgZm9yLW5leHQgYnJhbmNoLCBzbyB0aGV5Cj4gc2hv
dWxkIGJlIGdvbmUgbm93IDotKQoKU29ycnkgZm9yIHRoZSBiYWNrIGFuZCBmb3J0aCBoZXJlLiBJ
J3ZlIGp1c3QgcnVuIGludG8gYSBTaWdlNSBib2FyZAp3aGljaCBjYXJyaWVzIE1vdG9yY29tbSBQ
SFlzIGluc3RlYWQgb2YgUmVhbHRlaywgc28gcGF0Y2ggMiBicmVha3MgaXRzCkV0aGVybmV0IGNv
bm5lY3Rpb24uIEl0J3MgcmV2aXNpb24gMS4zIGFuZCB0aGUgc2NoZW1hdGljIHN0aWxsIG5hbWVz
ClJUTDgyMTFGLUNHIChsaWtlIHRoZSBvbmUgSSBoYXZlIG9uIG15ICJtYWluIiBTaWdlNSksIGJ1
dCBhcHBhcmVudGx5CkFybVNvTSBzd2FwcyB0aGVtIHJhbmRvbWx5LgoKQ291bGQgeW91IHBsZWFz
ZSBkcm9wICJbMi83XSBhcm02NDogZHRzOiByb2NrY2hpcDogRGVzY3JpYmUgU2lnZTUKRXRoZXJu
ZXQgUEhZcyBieSB0aGVpciBJRCIgYW5kICJbNS83XSBhcm02NDogZHRzOiByb2NrY2hpcDogRW5h
YmxlCkFMRFBTIG9uIFNpZ2U1IEV0aGVybmV0IFBIWXMiLCB0b28/CgpCZXN0IHJlZ2FyZHMsCkFs
ZXhleQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2Nr
Y2hpcAo=
