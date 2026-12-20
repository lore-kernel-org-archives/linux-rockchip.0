Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1732606A32F
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 00:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JKzVmsjA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CX9J7x8O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:
	References:In-Reply-To:From:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=x89fg7cBPU9Y20B609e7gZNs7VV119thS3eOktn+lpU=; b=JKzVmsjAIHs+6SqQok/SnyG/fT
	zPtK+2IiUpWfT+6bpRWsqxBTq+0sOb42AOfro4tWY89vJBGvQ/O5qqF+MYEIEmJ8BuInA7fRWW3+A
	slJ5gd+uXOtQ+Tq4gkbO4N8hg9IloJBPVPV4zj0cUHa+A9tIAfqpmsAlKGI3txJ/nRlH4scz7LWr1
	rM+EQnDALKdRVet6nEJv9G1Uv7kjauuI1ZYQ95RGYdAA2j+o6oSw2AXABKcd2HgmwQggYxPRrZeHL
	qrGvgJkFNIqhcEbP4cDKN48G85bFprrhJhVEdWWhP1thbr8b8ilQGRpvlxFiAULoZAtpAiSVwhMRI
	f8UcF55A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf4hW-00000005Sq4-3H9A;
	Sun, 20 Dec 2026 00:22:58 +0000
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf4hR-00000005Soz-0HXd
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 00:22:57 +0000
Received: by mail-qv1-xf32.google.com with SMTP id 6a1803df08f44-924234c90b7so32124606d6.2
        for <linux-rockchip@lists.infradead.org>; Sat, 19 Dec 2026 16:22:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797726171; cv=none;
        d=google.com; s=arc-20260327;
        b=JNs07z9LcobNlHRZDtqZkLom2iUpf3IRhp7WsQ1xuanPRyDhXZtWi49lgU4ui4ASq8
         y5OS2uFANrD1fuqn7INzxctungRQf+sF6MCXec0L2qHH05Y2IERxNHfsbpMkKtoqeWlr
         5qf/nQBIlTqnkSoPdpFfhSzJ4fKY82QSSAGhIf8teAh7GT2Bw9DloWsffaSg6I/PzLXl
         g5GRbgc6tjzLOv6fl137T8eRFVnzo3Mh0dYA976icAGstpvzKTGNXDb4rZc9MYHCGbpf
         PIiilHpfF7bXhDn/I4Vajd50jKMyQXG9qlhZScJbU+UP2rvep5Is9/OogIG8ekAQ8eZI
         xIEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        fh=8R++ci3STbzG8ZYm/eZuOawdwtL93STupTP8RNjgnI0=;
        b=E4Z8LBzhJNiyMNQqu6Jh6eUFKTXYQReqmaSqXHnd/rkke4+OotPwmzlqs5OcWaNfWi
         iBKR3NSsWt62s7Y6o/O/Mz8frjR3T2EpJoh0nosDPgguapHiDJlxbwScQEOsx4WiL/Gt
         X0Hiiks/du73epiD0CoCvXdBSKzCv8hl67qxcIVVKo/2cIBhiAAgWKWFSuwOZUBK+1aG
         6Cr3w42KWGItw9kdnTUAyEsy4G/4CENW2i7x+Ad6f3kVrgzbXUO5m6MnhzHDut4N2mlq
         3dOGvzKTTz7x2lw+CAHDICn6YtHmoSuypuc7M2j/QL/FTnM5gxpGqvvzhENGSxZ+eDVL
         kbEw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797726171; x=1798330971; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        b=CX9J7x8Ob7gHkM74+3gDcz1HvESYLv6UWAtS7OEIHqE003+4XcMM8lwOzTZAjHAs7D
         XvlAwiB3k6P2bZzaqmbpdBgMr3ifkP9HWq02Pr24w9zHPRlvMIHAxPLkugkoAb4UwRWW
         xlvjf74dVhAtXYWkIObbYO6LQGhuJvHsTR9UN7bVnw0a6hVGLGDcqWqj4v2GLWH0h2rZ
         OCIFqk5s9X3NzOo6c/7sqliMIbU0Hsblo22Nx3kVqC0vKILNR4fpfeRmyUPYTYnwrty7
         N+wqgoAWngGOnO+YE+kNwn1cNZxSwVY/F4hBCKWGx41NeXrqvSyyGG2KjmR1+wjkE+pu
         5R+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726171; x=1798330971;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        b=Q898na0rhcbzooK/Zuq/NIyzM3bBlifMfU+jtE6/Die6WWou3lymg6eSp3tlcFeXwv
         rffmJvFD9Y1Aw6CX+ybVGdlo2s7542RcV8jCfwYhmReisylKK53Ks3TVew+RUO9MczLr
         3ylyipEZ63P1+WXMSBpVWrqusp+kB1pZDHRHEKahdz0go7U/rXLon6ERlErcMOWvEa+t
         WH6kWyRorn8OMTon9sY/VUYzNaKt9CtOkEby70ITmQnG5plEYOXrWPPp9i5ravsc31zM
         mcw2cBDCtQT65pdUFPSBjT73ks4kSWQccilv7NUAidFX8p0/4BvxSg1lQUDB0F7P6VBi
         qgiQ==
X-Forwarded-Encrypted: i=1; AL+hErG6YPcAs3YiVIVdxDijVfMY8R5ATgYBuCtKpCQkW7RsPqb54dXXxeHIVIZN5qTelnRVuXoQrliCekQ7nu4n9w==@lists.infradead.org
X-Gm-Message-State: AB4q+uEOfJUF2sNXM7Tn4U6JmzKYuiaCbE1/LeCUUSU3Ap5MXooY3iy4
	Gk2DpIrW2fo/9Cp2kDLhk/m2sFFHhQZHxb924YfumRm6P0YpXPPgYVlIgM2JOHpGSWolaR1vCg2
	4RjgNgXR4a9nTrXAyjBO1ppGtR9jRsUI=
X-Gm-Gg: AZFdTZeoEpl+7BsSMy8TgSwQBYnJl3i+dLjb97XEZMcAMflzjPzCcBANK20x/tDRYpd
	/YCuuqW+qbCdQWp/EaWmoidHTWsUELaF3WIr8BRSiNXtNnTZOBUhFdtjRJPHaKrBI1yTT1STCzD
	RQ/Wwv16TqGQOKJaP1/okhKoo6PaQPA2ZimzrNQLg4KjFIXWSMuEwUyq1edl/zfxtEk4p5dpjFH
	qSPOddKWrxPiiIBtAQzAfu2nagVv5+/8phfcL06I1EWCwp29ZqsmwLZb8rBWDpcmothz/fRtaTx
	rPZnqdP7VuVZXSk6mMvcBrGA/s4kAZqDeHLiTCVU8ZCI7XtpLTve1lBE1yaQnNAr+PhgDpCRmc6
	2yw9ZTb1ZBMC0f7hZe6go4YxQQePg+fVu5Vkld3SgVWYS39UATbu9aGG0
X-Received: by 2002:a05:6214:3bc3:b0:921:1632:1f8f with SMTP id
 6a1803df08f44-92471d7d8afmr55842736d6.51.1797726171062; Sat, 19 Dec 2026
 16:22:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 19 Dec 2026 19:22:50 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: yaozhonguwl@gmail.com
In-Reply-To: <sashiko-outbox-274462@kernel.org>
References: <20261217041427.926-1-yaozhonguwl@gmail.com> <20261217041427.926-4-yaozhonguwl@gmail.com>
 <sashiko-outbox-274462@kernel.org>
Date: Sat, 19 Dec 2026 19:22:50 -0500
X-Gm-Features: Aa3M54o1ckAMM4IAKRSf0UqRxZYIfkEYYyAxi7GS8n2jQx01jh9YuYFaAEwEfbs
Message-ID: <CAMMoWhd7styOyN4_tMQSZ-gBK7SgDMdNauAwyUZYUgwMJFCq_Q@mail.gmail.com>
Subject: Re: [PATCH v7 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
To: mfd@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	lee@kernel.org, heiko@sntech.de, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_162253_124586_BA8F8A0E 
X-CRM114-Status: GOOD (  18.48  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmtzIGZvciBwb2ludGluZyB0aGlzIG91dC4gUGxlYXNlIGhvbGQgb2ZmIG9uIGFwcGx5aW5n
IDMvMyB3aGlsZQpJIGNoZWNrIHRoZSBHUElPIGFzc2lnbm1lbnRzLgoKSW4gdGhlIHYzIGRpc2N1
c3Npb24gSSBrZXB0IEdQSU8xX0I1IHdpdGggdGhlIGJhY2tsaWdodCBiZWNhdXNlIEkKZGlkbid0
IGhhdmUgYSBzY2hlbWF0aWMgc2hvd2luZyB0aGF0IHRoZSBhc3NpZ25tZW50IHdhcyB3cm9uZy4K
SSd2ZSBub3cgY2hlY2tlZCB0aGUgRmlyZWZseS1SSzMzOTkgcmV2LiAxLjAgc2NoZW1hdGljIFsx
XS4KClNoZWV0IDE0IGxhYmVscyBHUElPMV9CNSBhcyBQV1JfSE9MRC4gSXQgZmVlZHMgUFdSX0VO
IHRocm91Z2ggUjc4CmFuZCBEMyBvbiBzaGVldCAxNSwgYW5kIFBXUl9FTiBnb2VzIHRvIHRoZSBS
SzgwOCBWREMgaW5wdXQgb24Kc2hlZXQgMTcuIEJMX0VOIGlzIEdQSU8xX0ExLiBHUElPMV9EMCBp
cyBDUFVfREVUIGFuZCBnb2VzIHRvIHRoZQpNQ1Ugb24gc2hlZXQgMTYuCgpJbiBlYXJsaWVyIHRl
c3RzIHdpdGggcHdtLWJhY2tsaWdodCB1bmJvdW5kLCBCNSB3YXMgYW4gaW5wdXQKcmVhZGluZyBs
b3cuIFRoYXQgZG9lc24ndCBjb3ZlciBmaXJtd2FyZSBsZWF2aW5nIGl0IGRyaXZlbiBoaWdoLgpU
aGUgdjcgcG93ZXItb2ZmIHRlc3QgZGlkbid0IHJlY29yZCBCNSBhdCBzaHV0ZG93biBlaXRoZXIu
CgpJJ20gY29uc2lkZXJpbmcgbW92aW5nIHRoZSBiYWNrbGlnaHQgZW5hYmxlIHRvIEdQSU8xX0Ex
IGFuZApsaXN0aW5nIEdQSU8xX0QwIGZvbGxvd2VkIGJ5IEdQSU8xX0I1IGluIHBvd2VyLWhvbGQt
Z3Bpb3MsIGluIHRoZQpvcmRlciB1c2VkIGJ5IHRoZSBCU1AuIFRoaXMgd291bGQgZ2l2ZSBCNSBh
IHNpbmdsZSBvd25lci4gSSBzdGlsbApuZWVkIHRvIGNoZWNrIHRoZSBib2FyZCByZXZpc2lvbiBh
bmQgdGVzdCB0aGUgY2hhbmdlIG9uIGhhcmR3YXJlLgoKWzFdIGh0dHBzOi8vZ2l0aHViLmNvbS9h
cm1iaWFuL2FybWJpYW4uZ2l0aHViLmlvL2Jsb2IvbWFpbi9ib2FyZC1zY2hlbWF0aWNzL2ZpcmVm
bHktcmszMzk5LnBkZgoKVGhhbmtzLApZYW96aG9uZwoKCgpPbiBUaHUsIDE3IERlYyAyMDI2IDA0
OjI0OjU1ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3RlOgo+IFRoYW5rIHlvdSBm
b3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDEgcG90ZW50aWFs
Cj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTWVkaXVtXSBhcm02NDogZHRzOiByb2NrY2hpcDog
cmszMzk5LWZpcmVmbHkgb21pdHMgR1BJTzFfQjUgZnJvbQo+ICAgcG93ZXItaG9sZC1ncGlvcwo+
IC0tCj4KPiBjb21taXQgZDYzNjlhOTJlNGVlZDAzNDFmMDcwZjc4YzM2MjU4ZjhmMDFjZmUyMQo+
IEF1dGhvcjogWWFvemhvbmcgTGkgPHlhb3pob25ndXdsQGdtYWlsLmNvbT4KPgo+IGFybTY0OiBk
dHM6IHJvY2tjaGlwOiBmaXggcG93ZXItb2ZmIG9uIEZpcmVmbHktUkszMzk5Cj4KPiBUaGlzIGNv
bW1pdCBhZGRzIHBvd2VyLWhvbGQtZ3Bpb3MgKEdQSU8xX0QwKSBhbmQgcG93ZXItaG9sZC1kZWxh
eS1tcyB0bwo+IHRoZSBSSzgwOCBQTUlDIG5vZGUgaW4gdGhlIEZpcmVmbHktUkszMzk5IGRldmlj
ZXRyZWUgc28gdGhlIGhvbGQgcGluIGlzCj4gcmVsZWFzZWQgYmVmb3JlIHNodXRkb3duLgo+Cj4g
PiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazMzOTktZmlyZWZs
eS5kdHMgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzM5OS1maXJlZmx5LmR0cwo+
ID4gaW5kZXggM2QyMmFlNjRiMjM0Zi4uNGRlOWFkYWQ5Yzc4NCAxMDA2NDQKPiA+IC0tLSBhL2Fy
Y2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszMzk5LWZpcmVmbHkuZHRzCj4gPiArKysgYi9h
cmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzM5OS1maXJlZmx5LmR0cwo+ID4gQEAgLTM0
Myw2ICszNDMsOCBAQCByazgwODogcG1pY0AxYiB7Cj4gPiAgCQlwaW5jdHJsLW5hbWVzID0gImRl
ZmF1bHQiOwo+ID4gIAkJcGluY3RybC0wID0gPCZwbWljX2ludF9sPjsKPiA+ICAJCXN5c3RlbS1w
b3dlci1jb250cm9sbGVyOwo+ID4gKwkJcG93ZXItaG9sZC1ncGlvcyA9IDwmZ3BpbzEgUktfUEQw
IEdQSU9fQUNUSVZFX0hJR0g+Owo+ID4gKwkJcG93ZXItaG9sZC1kZWxheS1tcyA9IDwyMDA+Owo+
ID4gIAkJd2FrZXVwLXNvdXJjZTsKPiA+Cj4gPiAgCQl2Y2MxLXN1cHBseSA9IDwmdmNjX3N5cz47
Cj4KPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBDYW4gb21pdHRpbmcgR1BJTzFfQjUgZnJvbSBwb3dl
ci1ob2xkLWdwaW9zIHN0aWxsIGxlYXZlIHBvd2Vyb2ZmIGJyb2tlbgo+IHdoZW4gcHdtLWJhY2ts
aWdodCBpcyBub3QgYm91bmQ/Cj4KPiBJbiBhcm02NCBkZWZjb25maWcsIENPTkZJR19NRkRfUks4
WFhfSTJDIGlzIGJ1aWx0LWluIHdoaWxlCj4gQ09ORklHX0JBQ0tMSUdIVF9QV00gaXMgYSBtb2R1
bGUuICBXaGVuIHB3bS1iYWNrbGlnaHQgaXMgbm90IGxvYWRlZCwKPiBub3RoaW5nIGRlYXNzZXJ0
cyBHUElPMV9CNSBhbmQgcms4MDhfcG93ZXJfb2ZmX3ByZXBhcmUoKSBvbmx5IHJlbGVhc2VzCj4g
R1BJT3MgaW4gcG93ZXItaG9sZC1ncGlvcy4KPgo+IElmIGZpcm13YXJlIG9yIHRoZSBib290bG9h
ZGVyIGxlYXZlcyBHUElPMV9CNSBoaWdoLCBwb3dlcm9mZiB3aWxsIHN0aWxsCj4gcmVib290IHRo
ZSBib2FyZCBpbnN0ZWFkIG9mIGtlZXBpbmcgaXQgb2ZmLgo+Cj4gU2hhcmluZyBHUElPMV9CNSBi
ZXR3ZWVuIHBvd2VyLWhvbGQtZ3Bpb3MgYW5kIGJhY2tsaWdodCBlbmFibGUtZ3Bpb3MKPiB3b3Vs
ZCBkZWZlciBvciBmYWlsIHJrODA4IHByb2JpbmcgKENPTkZJR19HUElPX1NIQVJFRF9QUk9YWSBp
cyBtb2R1bGFyKQo+IGFuZCBjb25mbGljdCB3aXRoIGJhY2tsaWdodCB0b2dnbGluZywgc28gY2hl
Y2tpbmcgdGhlIHNjaGVtYXRpYyB0byBzZWUKPiBpZiBHUElPMV9CNSBiZWxvbmdzIGluIHBvd2Vy
LWhvbGQtZ3Bpb3MgaW5zdGVhZCBtYXkgYmUgbmVlZGVkLgo+Cj4gLS0KPiBTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTcwNDE0MjcuOTI2
LTEteWFvemhvbmd1d2xAZ21haWwuY29tP3BhcnQ9MwoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4
LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
