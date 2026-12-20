Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA3B606A32F
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 00:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uvi6WXRr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Guvbafwx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:
	References:In-Reply-To:From:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=uF4IxN/LJVb+hmQHEu3wxMiHLqKJEIuK1TKplJNQgHI=; b=uvi6WXRreBx2jDRAmthavpIenK
	BRXq3U39IJkMEH9gwKHXez2XJoCgre2kJz5lKNl42U+f8XQD49926aYqoqNgEak9PtMSfdeIAAYQm
	2EKAd0clQtk8YMCR7QeZlA+o+f6+b4ZOng+2OwgJEpr8gnv0E/j5w2nSl3dYu8IvMlfqjaqCfnQQg
	zo20bc1se7FC0aKvtUsUAexnfvf17tkxW3TZP3DWC6bRnGWJZE3JQnymvTaDMykuWCtjsWHB0AoVd
	vTtq2WX8ANbqaMTYufpdnHKmWBfwnBFdC5aZYeUOT7s2xvVCUCxkxdhdv7Oe02RU8Ms1rt1wa3GlW
	3YGrOibA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf4he-00000005St2-1sQl;
	Sun, 20 Dec 2026 00:23:06 +0000
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf4hb-00000005SrH-1jT6
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 00:23:04 +0000
Received: by mail-qv1-xf35.google.com with SMTP id 6a1803df08f44-921d59aa5d2so20415316d6.0
        for <linux-rockchip@lists.infradead.org>; Sat, 19 Dec 2026 16:23:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797726182; cv=none;
        d=google.com; s=arc-20260327;
        b=mlM1aZDiOYhPEcCNOZuR/0d24JqrMxHXvvEQIfD/fxgKD4rX7plHm2QW6nbPA4CmXK
         EPYMBFcVHHu08PXejvD2K7HNQVBE9gWWwkI5+WP5OvOkB74ghgSMaEiRsGrakFl68iw+
         DuwXckrXvkv1zqbOc03bBhcGBIBWLt/g5waoSFEJmIMzoBEiwdMqZ/rwYuzRnFaQ0TQ+
         OQu16Myw60WFozQDsVcNiZrYrLno3xiAjp2sh3GTd9TuOO751yNVbF/ozJi8aDVXJYU1
         sxdGo/ZzQCxN4Ccs9JSfhP92GCF8dCSVcqYjmJpriEqGTDa8FtTcMlW7Ur4445zg8lmT
         VIWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        fh=Z9uvm1YbD19QhRO6ovSKR/crUpUDgm5O4o1lFwX4qTM=;
        b=CX3BvoBSZVcy9r5D6m0lVVTZghdIKCktObvP9UzwVX8b0sajONqsERZEBZ0qUGzwhj
         yXaiPbF1p9jbTyxduDVZuDgSQO1UHoLE6/wiNO29o689lzHmwy81r23Wtgd+LXu5c/xj
         qrBRq/fclEs800fQCyZPrDYfYx2lmM3CRYgWJuZ4eik4MThaGugB1EpCuacIN4W59jSX
         bpQ2Nc9MT5Gu6VmYnRagc+6Wqqfa2kQlJdGUESwQ8vLa9C0T4fhGF+9WxWoKlCaXIL92
         SevrCi1qGxnhaFy9a0kDUfNixmOYTQ6gpAORueY3/RpOlbEVepPc3cJbVJiMElJgkPjk
         yw4w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797726182; x=1798330982; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        b=GuvbafwxePaCZY/xFpobRZ+5ki82vFrO8u1YDfK26LpMWr5igEFtXjkha8UeugM/Uw
         qfb+7rP0txUJsuqY/X8nWhUzn0N0Y74IRllwBpiPyzd1DCpSeFlTjW9fu2c+AmnWrA+T
         8FjqUuejgmJkxO+U3Ao7ScLRDLhp+9dGOs60mlZlBHxMspMO8U/PsDiUEaLekSL5rriC
         zl6D8R03NL/Bd5aW4eD79jXw2X1SAhtk/H95kRHY3E1GWCQFmlEItUnFYom0uXr3hTpQ
         hOv/azU2LNhC+oHnO5vaw2BlTHDNn3uWL6DrKccSN4nHau+a7pgsx9JyO6YwhXBISh8J
         fmjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726182; x=1798330982;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        b=rBdNSe5TEdK1Cpe7VzME4P6ZzLHA7uQ1t7PmE95xHLtGyCXP4DKIhYeTLp/2lqnHKZ
         BhsdoPXkpgjkZhfc4x3NClgEw5UOsEJpauJBTTjuyseHOdgAjCKfA+Ya/8cwXV6tmC/a
         XJjG89gSi8c86MWaFyqMZFkdoQc9WMn6WsSyl7H9TlR278wlToK6tV0u9p9gfF2IrhfQ
         efYIQ8LBW6ksOvL9qNSCyLNLZ/0OyJzqLSRI5sF+PViInhObx9mYbfjJXm0fOveuWuD4
         A4L8VYkNNd8oCy8zYqKscTFBbsWqEuHbgLOHlfA7EQbwdGbJob8sbiK7OM5z3sqIOVjZ
         v7Kw==
X-Forwarded-Encrypted: i=1; AL+hErGuVGw5vXBXtuoWQFDuqinehFXJGkTFfYh/5exK+SUtqI8o51YiyWtS+tzGBraSB0BtEDVPHoXExSt2dEDyHw==@lists.infradead.org
X-Gm-Message-State: AB4q+uE7NFwUqE5Cfs3JQ5h4WRgYqPJFaWhMqkNOO0l40gSrF60/idah
	7oXkbrLlx6KVD1JUu3xAiup9czKuHL1LXY7gHpQoYz7S24AdrG8/y/l3MDIkcFTxHZ9xdic4g+d
	rAu+CvTgINH1/NlY32RZTJSFHW/jh0FA=
X-Gm-Gg: AZFdTZe3iH9LM6UawnYMZA6iouuzbOEMWRZXLTFXKj43vVisLKPQwf2dtfRA3c5nqQI
	YH4FtO0Fx6d/Zefd+6pT7d2SQ/a9d2axcWQCLUrC+FatOiHQEgf513A0W7zxOcUJOZyJgba97l0
	eQxT0QbR94iCiR1wn92RP/F8JlFdWDAjqbwVztotvyhVU5Ju3eEJ23k5tAEpRfey5UXpxP1eNC/
	u+aYKQuHJjgmLfq2XdL9qEgDuHsnvk/WAdToWkNTBiFcQcTvcMMR5hlBdFj71q8K0pczEPUx4XX
	pq9kGmDSja3dVfD13lMudlwfxWQ+46B5IMhZfkle99TdbxAFX0l4mR49vUXtLBUu5AG3ZmdA/dA
	G93fax2GXWks+Nx4vV9Hm8HGZ622GKQvOASllr0VR4BHaARxeTwTrq78ThWIRcpC6l2s6+24zgv
	GxoA==
X-Received: by 2002:ad4:5ae8:0:b0:924:7a40:6367 with SMTP id
 6a1803df08f44-9247a4063a1mr36794686d6.34.1797726181847; Sat, 19 Dec 2026
 16:23:01 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 19 Dec 2026 19:23:01 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: yaozhonguwl@gmail.com
In-Reply-To: <6900453.LvFx2qVVIh@diego>
References: <20261106061835.1316-1-yaozhonguwl@gmail.com> <6900453.LvFx2qVVIh@diego>
Date: Sat, 19 Dec 2026 19:23:01 -0500
X-Gm-Features: Aa3M54q6ZPw5gQP7oMQMF15as1zuf0xz8Nvo-baRqMYW3NEv6PPlAfHwVvGhCGA
Message-ID: <CAMMoWhc1o+Y0hAZn9-6K76ZHyaFiK3SuH2CT6OTHZH7foL0Kfg@mail.gmail.com>
Subject: Re: [PATCH v3] arm64: dts: rockchip: enable SD UHS-I on Firefly-RK3399
To: heiko@sntech.de
Cc: robh@kernel.org, shawn.lin@rock-chips.com, jonas@kwiboo.se, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_162303_478148_6235EC4B 
X-CRM114-Status: GOOD (  26.16  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSGVpa28sCgpUaGFua3MgZm9yIGNhdGNoaW5nIHRoaXMuIEkgbWlzcmVhZCB0aGUgc2NoZW1h
dGljLiBHUElPNF9ENiBnb2VzIHRvCkFUMThfUlNULCBzbyB0aGUgR1BJTy1jb250cm9sbGVkIHN1
cHBseSBpbiB2MyBpcyB3cm9uZy4KClNoZWV0IDIwIHNob3dzIFUyMCB0YWtpbmcgVkNDM1YzX1NZ
UyBhbmQgc3VwcGx5aW5nIHRoZSBzb2NrZXQgd2l0aAphbiBhbHdheXMtb24gMy4wIFYgcmFpbCwg
VkNDM1YwX1NELiBJJ20gdGVzdGluZyBhIGZpeGVkIDMuMCBWCnJlZ3VsYXRvciB3aXRoIFZDQzNW
M19TWVMgYXMgaXRzIGlucHV0IHNvIHRoYXQgdGhlIE1NQyBjb3JlIHNlZXMKdGhlIHNvY2tldCB2
b2x0YWdlLiBUaGUgV2ktRmkgbW9kdWxlJ3MgVkJBVCB1c2VzIFZDQzNWM19TWVMuCgpXaXRoIGEg
dGVzdCBEVEIgYmFzZWQgb24gdGhlIGluc3RhbGxlZCBBcm1iaWFuIHRyZWUgdGhlIHZvbHRhZ2UK
d2FybmluZyB3ZW50IGF3YXkuIFN1c3RhaW5lZCByZWFkcyBzdGFsbGVkIHdpdGggYm90aCB0aGUg
aW5zdGFsbGVkCmFuZCB0ZXN0IERUQnMgb24gdGhlIHNhbWUgY2FyZC4gSSdsbCBjaGVjayB3aXRo
IGFub3RoZXIgY2FyZCBhbmQKa2VlcCBTRFIxMDQgc2VwYXJhdGUgZnJvbSB0aGUgc3VwcGx5IGNo
YW5nZXMuCgpUaGFua3MsCllhb3pob25nCgoKCk9uIEZyaSwgMDYgTm92IDIwMjYgMDk6MDk6MzAg
KzAxMDAsIEhlaWtvIFN0w7xibmVyIDxoZWlrb0BzbnRlY2guZGU+IHdyb3RlOgo+IEhpLAo+Cj4g
QW0gRnJlaXRhZywgNi4gTm92ZW1iZXIgMjAyNiwgMDc6MTg6MzUgTWl0dGVsZXVyb3DDpGlzY2hl
IE5vcm1hbHplaXQgc2NocmllYiBZYW96aG9uZyBMaToKPiBbLi4uXQo+ID4gLSBEZXNjcmliZSB0
aGUgc2xvdCdzIG93biBzdXBwbHksIHZjY19zZCwgYW5kIHVzZSBpdCBhcyB0aGUgc2RtbWMKPiA+
ICAgdm1tYy1zdXBwbHkgKEhlaWtvKS4gSXQgaXMgZmVkIGZyb20gdmNjM3YzX3N5cywgYW5kIEdQ
SU80X0Q2IGNvbnRyb2xzCj4gPiAgIHRoZSBzbG90IHBvd2VyIHN3aXRjaDogaG9sZGluZyB0aGUg
cGluIGxvdyBsZWF2ZXMgdGhlIGNhcmQgdW5wb3dlcmVkLgo+ID4gICBUaGlzIGlzIHRoZSBzYW1l
IGFycmFuZ2VtZW50IGFzIHZjYzN2MF9zZCBvbiB0aGUgUk9DLVBDLiBUaGUgZXhpc3RpbmcsCj4g
PiAgIHVucmVmZXJlbmNlZCBsY2RfcGFuZWxfcmVzZXQgcGluY3RybCBlbnRyeSBhbHNvIG5hbWVz
IEdQSU80X0Q2OyB0aGUKPiA+ICAgdmVuZG9yIHRyZWUgdXNlcyB0aGUgcGluIG9ubHkgZm9yIHZj
Y19zZC4KPgo+IEkgeW91J3JlIHJlYWRpbmcgdGhlIHNjaGVtYXRpY3MsIHRoaXMgaXMgd3Jvbmcu
Cj4KPiBJbiB0aGUgc2NoZW1hdGljcyBmaWxlIFNoYXduIGxpbmtlZCB0byBlYXJsaWVyIChhbmQg
YWxzbyB0aGUgb25lIEkgaGF2ZSksCj4gR1BJTzRfRDYgaXMgY29ubmVjdGVkIHRvIHRoZSByZXNl
dC1waW4gb2YgYW4gQVQxOC4KPgo+IFdoaWxlIHRoZSB2Y2MzdjBfc2QgaXMgYW4gYWx3YXlzIG9u
IHJlZ3VsYXRvciBjb21pbmcgZnJvbSB2Y2MzdjNfc3lzLgo+IEFzIHN0YXRlZCBpbiB2Miwgc2Vl
IHBhZ2UgMjAgb2YgeW91ciBzY2hlbWF0aWNzLgo+Cj4gU28geW91IGVzc2VudGlhbGx5IGp1c3Qg
c2V0IHZtbWMtc3VwcGx5IHRvIHZjYzN2M19zeXMuIEFzIEkgc2FpZCB0aGF0IGlzCj4gbWVyZWx5
IGRlc2NyaXB0aXZlLgo+Cj4KPiBIZWlrbwo+Cj4gPiAtIExpbmsgdG8gdjI6IGh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2FsbC8yMDI2MTEwNTEwMjU1Ni4xMzY1LTEteWFvemhvbmd1d2xAZ21haWwu
Y29tLwo+ID4KPiA+IENoYW5nZXMgaW4gdjI6Cj4gPiAtIFBvaW50IHRoZSBzZGlvMCB2bW1jLXN1
cHBseSBhdCB2Y2MzdjNfc3lzLCB0aGUgV2lGaSBtb2R1bGUncyBWQkFUIGlucHV0LAo+ID4gICBp
bnN0ZWFkIG9mIGRyb3BwaW5nIGl0IChIZWlrbykKPiA+IC0gUmV3cml0ZSB0aGUgY29tbWl0IG1l
c3NhZ2UgKEhlaWtvKQo+ID4gLSBMaW5rIHRvIHYxOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9h
bGwvMjAyNjA5MjIwNTUwMTEuMTQ5NzItMS15YW96aG9uZ3V3bEBnbWFpbC5jb20vCj4gPgo+ID4g
T24gdGhlIGJvb3QtdGltZSBpc3N1ZSBkZXNjcmliZWQgaW4gdjI6IHdpdGggdGhlIHZtbWMtc3Vw
cGx5IGluIHBsYWNlCj4gPiB0aGUgc2RtbWMgY29udHJvbGxlciBub3cgcHJvYmVzIGFmdGVyIHRo
ZSBHUkYgaW8tZG9tYWluIGhlcmUsIGFuZCBhIGNhcmQKPiA+IHByZXNlbnQgYXQgYm9vdCBjYW1l
IHVwIGluIFNEUjEwNCBpbiA1IG9mIDUgd2FybSBib290cywgYWdhaW5zdCAwIG9mIDgKPiA+IGJl
Zm9yZS4gVGhhdCBpcyBhIGNoYW5nZSBpbiBwcm9iZSBvcmRlciByYXRoZXIgdGhhbiBhIGZpeCBm
b3IgdGhlCj4gPiBvcmRlcmluZyBwcm9ibGVtIGl0c2VsZi4KPiA+Cj4gPiAgLi4uL2Jvb3QvZHRz
L3JvY2tjaGlwL3JrMzM5OS1maXJlZmx5LmR0cyAgICAgIHwgMjQgKysrKysrKysrKysrKysrKysr
LQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyMyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4g
Pgo+ID4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszMzk5LWZp
cmVmbHkuZHRzIGIvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazMzOTktZmlyZWZseS5k
dHMKPiA+IGluZGV4IDA1NjhkZmEuLjAzODU4YTQgMTAwNjQ0Cj4gPiAtLS0gYS9hcmNoL2FybTY0
L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzM5OS1maXJlZmx5LmR0cwo+ID4gKysrIGIvYXJjaC9hcm02
NC9ib290L2R0cy9yb2NrY2hpcC9yazMzOTktZmlyZWZseS5kdHMKPiA+IEBAIC0yMzMsNiArMjMz
LDE5IEBAIHZjYzV2MF90eXBlYzogcmVndWxhdG9yLXZjYzV2MC10eXBlYyB7Cj4gPiAgCQl2aW4t
c3VwcGx5ID0gPCZ2Y2Nfc3lzPjsKPiA+ICAJfTsKPiA+Cj4gPiArCXZjY19zZDogcmVndWxhdG9y
LXZjYy1zZCB7Cj4gPiArCQljb21wYXRpYmxlID0gInJlZ3VsYXRvci1maXhlZCI7Cj4gPiArCQll
bmFibGUtYWN0aXZlLWhpZ2g7Cj4gPiArCQlncGlvID0gPCZncGlvNCBSS19QRDYgR1BJT19BQ1RJ
VkVfSElHSD47Cj4gPiArCQlwaW5jdHJsLW5hbWVzID0gImRlZmF1bHQiOwo+ID4gKwkJcGluY3Ry
bC0wID0gPCZ2Y2Nfc2RfZW4+Owo+ID4gKwkJcmVndWxhdG9yLW5hbWUgPSAidmNjX3NkIjsKPiA+
ICsJCXJlZ3VsYXRvci1ib290LW9uOwo+ID4gKwkJcmVndWxhdG9yLW1pbi1taWNyb3ZvbHQgPSA8
MzMwMDAwMD47Cj4gPiArCQlyZWd1bGF0b3ItbWF4LW1pY3Jvdm9sdCA9IDwzMzAwMDAwPjsKPiA+
ICsJCXZpbi1zdXBwbHkgPSA8JnZjYzN2M19zeXM+Owo+ID4gKwl9Owo+ID4gKwo+ID4gIAl2Y2Nf
c3lzOiByZWd1bGF0b3ItdmNjLXN5cyB7Cj4gPiAgCQljb21wYXRpYmxlID0gInJlZ3VsYXRvci1m
aXhlZCI7Cj4gPiAgCQlyZWd1bGF0b3ItbmFtZSA9ICJ2Y2Nfc3lzIjsKPiA+IEBAIC03MzEsNiAr
NzQ0LDEyIEBAIHdpZmlfZW5hYmxlX2g6IHdpZmktZW5hYmxlLWggewo+ID4gIAkJfTsKPiA+ICAJ
fTsKPiA+Cj4gPiArCXNkbW1jIHsKPiA+ICsJCXZjY19zZF9lbjogdmNjLXNkLWVuIHsKPiA+ICsJ
CQlyb2NrY2hpcCxwaW5zID0gPDQgUktfUEQ2IFJLX0ZVTkNfR1BJTyAmcGNmZ19wdWxsX25vbmU+
Owo+ID4gKwkJfTsKPiA+ICsJfTsKPiA+ICsKPiA+ICAJdXNiLXR5cGVjIHsKPiA+ICAJCXZjYzV2
MF90eXBlY19lbjogdmNjNXYwX3R5cGVjX2VuIHsKPiA+ICAJCQlyb2NrY2hpcCxwaW5zID0gPDEg
UktfUEEzIFJLX0ZVTkNfR1BJTyAmcGNmZ19wdWxsX3VwPjsKPiA+IEBAIC03NzcsNyArNzk2LDcg
QEAgJnNkaW8wIHsKPiA+Cj4gPiAgCS8qIFBvd2VyIHN1cHBseSAqLwo+ID4gIAl2cW1tYy1zdXBw
bHkgPSA8JnZjYzF2OF9zMz47CS8qIElPIGxpbmUgKi8KPiA+IC0Jdm1tYy1zdXBwbHkgPSA8JnZj
Y19zZGlvPjsJLyogY2FyZCdzIHBvd2VyICovCj4gPiArCXZtbWMtc3VwcGx5ID0gPCZ2Y2MzdjNf
c3lzPjsJLyogY2FyZCdzIHBvd2VyICovCj4gPgo+ID4gIAkjYWRkcmVzcy1jZWxscyA9IDwxPjsK
PiA+ICAJI3NpemUtY2VsbHMgPSA8MD47Cj4gPiBAQCAtODA0LDYgKzgyMyw5IEBAICZzZG1tYyB7
Cj4gPiAgCW1heC1mcmVxdWVuY3kgPSA8MTUwMDAwMDAwPjsKPiA+ICAJcGluY3RybC1uYW1lcyA9
ICJkZWZhdWx0IjsKPiA+ICAJcGluY3RybC0wID0gPCZzZG1tY19jbGsgJnNkbW1jX2NtZCAmc2Rt
bWNfYnVzND47Cj4gPiArCXNkLXVocy1zZHIxMDQ7Cj4gPiArCXZtbWMtc3VwcGx5ID0gPCZ2Y2Nf
c2Q+Owo+ID4gKwl2cW1tYy1zdXBwbHkgPSA8JnZjY19zZGlvPjsKPiA+ICAJc3RhdHVzID0gIm9r
YXkiOwo+ID4gIH07Cj4gPgo+ID4KPiA+IGJhc2UtY29tbWl0OiA5NDBkZTU5MGI4MzlmNzFkNmRj
ODQ2MTYwNTM0YmYyMDI0MDFiOGI3Cj4gPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tj
aGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
