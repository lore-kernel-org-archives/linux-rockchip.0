Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2640E606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 14:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SDPCjvEf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ig3QUy79
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bcs5BRxbZUqn61CIZMQFbCLEvU7TEVesQyeGp5XaQHI=; b=SDPCjvEfokjpGS8TT3fBjkPtFW
	rcdgIdPqfl7nFX56Sd3Y+MFwQvhiX4fCL6BEyo/pJeJ0RV6CdaZplfftLOnU8wFDmhMFCcby2Sotp
	FW9ZwdZzaibZ9nqDt4U2NpfOrmG6/lnKbKyvo0TlD1wqehenVCddXnXxWWvv9M/VccjC4c1+DhyqI
	EdH6hdKVdrsez6+318AEFZwtA47auw18bgKsuwEWNpiLe2z3q+Jvz7jxlK+HF+OFidm7gonMnC04T
	xKLLCzRP/Nz02OeLzBTbBgKVNDR7JXl1+4EBpOEx+wtzxzLIZ43yX7rIyqSdh9xAGIsG9k4WvGzVu
	Kb/NWumg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgja4-0000000FG5O-28UM;
	Thu, 24 Dec 2026 14:14:08 +0000
Received: from mail-ej1-x641.google.com ([2a00:1450:4864:20::641])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgja1-0000000FG4h-3GGv
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 14:14:07 +0000
Received: by mail-ej1-x641.google.com with SMTP id a640c23a62f3a-c56bf0629c1so510545066b.1
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 06:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798121644; cv=none;
        d=google.com; s=arc-20260327;
        b=M7zjFxhgCnCAXcrvxH5jdPVVDlM1uegrt0gAX163nJvW7xMWUZnKcmfoZDk6wFLRWQ
         1a2yfnPlFZB7tcxelvnsKA4xXeyVgK3F9Kb3fyTM/eN7eVv7FcXsFlbfWa409Vn5rkbN
         vwGlb5G6mzs4wWG7yJbpmIPUqP6kd5GwxtHEhmZyDtzaaQ3H0Rc7AXjlyXSvL+L+f112
         hon+I8MHgBmy+R0IyZMhmeTXJg84bwIN4aFCjlTfAsP0cctMKjxbOwZgo7bOMM9RE51I
         OUxLK2iu6a7pBbJHkcYFPslnJDV8fPQB26qhWzrFcdkuldet06/y3zA7bciuDOiN6T4w
         i9aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=;
        fh=IqEGedoaIbx7zKzu01qjBWfgK0GbDxLSWmZ1uzPZUjE=;
        b=bVwW7tI6Wcwj1z0RkXsF9vyD+a0JmcIctIQXjJgKEuTagcZvujdpqsOaEARFcjEKXt
         GySBRWpAZibSEDCNhjTTzpzQ13sBfJYy/2agfyRDfRmHTncMzSgC602N4tX01c5nHGOi
         bxXaA2piCJLEed+e9HDD2ES9nkkojIvryhKmE4wQKjgI9bHMLHTmA2VQxjFRs/W/zsHy
         WSLUReUhvllFceCsYn+izYK12Ri+nmp7y0PtUs4LHIipQaWhD2tIduOgW2xBno01tV/N
         SXSv78SmjsuJ0ofKvulEsq7Tii7BvogdJbxlTSOKXY5XC/COraZQnEv8teRBZNyesko/
         Ad5w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121644; x=1798726444; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=;
        b=Ig3QUy790E95GHXlG0wcesFV03VK5rI9TmOcRY3ol8xeFr51V8FcubFKfUG1PzsEuj
         ZRGiTFh3MAAvbpyKCiheRoGhQbfEtoZu80Z5SS2S9ICeJ2MOxzUYV4tcizpSpCbf8PUH
         P96Qyja+IaZ0/uwDth+kPZuPl6a3fxVIqqFiWLPD1K21iEh2osHquAOlb4QBpFYpc2RR
         wKiHHb9mQaHREI6PG4BVoDzr75QZVUEPuwCcDCsaml4UP4DEJKLxUqv2/vMZ+tBoYlv7
         Bu9S1eThYBk4YwbsbJg8ugsUXGEhTofXIifIu2E3W8UfFKvFjJczlLk4HImQeKR+mqZ/
         HgKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121644; x=1798726444;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=;
        b=nGSrnGdEJiLp+2ucSycbPbEzw3kuSByWuNE8xplvY8mHdmR5FoEZCYThOPNAjWkBwX
         JA5+IAahsngrOfMn0bck2EewoCZC1VHOTVw0sYxAysDysHkIrUpoFwl4JIcZLg7IBilq
         8zoFtzNRDovzi/LBMzmwvEus2teTv87LipTsnt+G3kKv9yIvKHSMHqPavB4eblS4fzDf
         9FzcS84+L/TSN2AuAYMI+0JHUwgq/2FpVz3v8fOYwn4oqaGpywgkaoRrdk4rNeffydMu
         YvGStwewvvOY9A4B9r9wn0c8e1eQeKxAvOnaKjEAMERC/nDEJRLX/pJRma9eJ5wb2ZGF
         kKfQ==
X-Forwarded-Encrypted: i=1; AL+hErHJSLwScZ8qNoAqTbmSk83+YGwftohusu1HzjkoJg+xN7fFvWqaAoP2VbdMEjIR3LixCfQcWEPEfmbBvQrV2Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uH+jgkTZoeINFjOJkjtaz3e4hUZbmeNUKWYThTzPcFrm1mxG9Tq
	4i8J9gzeRCy8ene5Vhz08ExdmbFUcj3Qs9R4yUZPnIarztP+yxo0uisd+JaIwY0FJVbAU/p1Umk
	790cvNn6c2YENjsQ2bd0jkPq13p0ZUpw=
X-Gm-Gg: AZFdTZeIIV2zymzoSXW2hRrXFmtCJDmf/Gi1Cwaek8mjz742BXxZr1rZN16zPAsKPkJ
	Ic+r4jhPlMRoJjJQYNX35gvXWDZMXfGjZrHRlpP8Msk/tionzux8d4IQXfq51JXEvsC6WGLx1rI
	ctFEFRyfRZpurMo1i2O+/fDS6OoLg2onkSXuIDIx9E10GMWd9Wr13cIiqoMF5RM09cyt8CuRfhO
	3oeaKP5FypD/CXDXSZ/m/1gw+2svL7lhYcLCetFFZsZaR79hhlwdliUGclnLM1cswbDIEYmNcH8
	Xljnc/7yR6wU9h0iugG+KOgX9an2qg76lSPVGXw9Rkk+2FX7USGGYHBJA5n8TEz8MeUI2OKwile
	PQm0Yup/6W+6IJciCCpouCFQQpovpluAbpp4b5qdZdylqwDy6eDqoacCMKsedLK0sv0NsWGbd4i
	76AV/u+oOos0+88ZWCYQj+DbbIW5pFor+A
X-Received: by 2002:a17:907:d13:b0:c55:88ad:b5 with SMTP id
 a640c23a62f3a-c59e1320a44mr676231566b.19.1798121643506; Thu, 24 Dec 2026
 06:14:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com> <ay0l+bar8oBmrjYD@GRAPHRT>
In-Reply-To: <ay0l+bar8oBmrjYD@GRAPHRT>
From: Coia Prant <coiaprant@gmail.com>
Date: Thu, 24 Dec 2026 22:13:52 +0800
X-Gm-Features: Aa3M54rWcYEintMBkipw7kopDLlh4Q1hEWqkMtSGKX8EjLAWmRycR9NIDw0fSSk
Message-ID: <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
To: Marius Dinu <marius@psihoexpert.ro>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
	Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_061405_854429_E626BA8F 
X-CRM114-Status: GOOD (  26.06  )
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

TWFyaXVzIERpbnUgPG1hcml1c0Bwc2lob2V4cGVydC5ybz4g5LqOMjAyNuW5tDEy5pyIMjTml6Xl
kajlm5sgMjI6MDLlhpnpgZPvvJoKPgo+IE9uIFRodSwgMjAyNi0xMi0yNCAxOS4yNy4zNyArKzA4
MDAsIFNoYXduIExpbiB3cm90ZToKPiA+IFBDU19YUENTX1JPQ0tDSElQIHNlbGVjdHMgUE1fR0VO
RVJJQ19ET01BSU5TIGlmIFBNLiBTaW5jZQo+ID4gRFdNQUNfUk9DS0NISVAgbm93IHNlbGVjdHMg
UENTX1hQQ1NfUk9DS0NISVAgb24gYWxsIFJvY2tjaGlwIHBsYXRmb3JtcywKPiA+IGVuYWJsaW5n
IERXTUFDIG9uIDMyLWJpdCBSSzMyODggdHVybnMgb24gUE1fR0VORVJJQ19ET01BSU5TIGFuZAo+
ID4gUE1fR0VORVJJQ19ET01BSU5TX09GLgo+ID4KPiA+IFJLMzI4OCBoYXMgbm8gdXNhYmxlIGdl
bnBkIHByb3ZpZGVyIGJlY2F1c2UgUk9DS0NISVBfUE1fRE9NQUlOUyBkZXBlbmRzIG9uCj4gPiBI
QVZFX0FSTV9TTUNDQ19ESVNDT1ZFUlksIHdoaWxlIFJLMzI4OCB1c2VzIHJvY2tjaGlwLHJrMzA2
Ni1zbXAgaW5zdGVhZCBvZgo+ID4gUFNDSS4gQWxsIGRldmljZXMgd2l0aCBwb3dlci1kb21haW5z
IHRoZW4gZmFpbCB0byBhdHRhY2ggdG8gYSBkb21haW4gYW5kCj4gPiBmYWlsIHByb2JlIHdoZW4g
Q09ORklHX01PRFVMRVM9bjoKPiA+Cj4gPiAgIHJvY2tjaGlwLXJnYSBmZjkyMDAwMC5yZ2E6IGln
bm9yaW5nIGRlcGVuZGVuY3kgZm9yIGRldmljZSwKPiA+ICAgYXNzdW1pbmcgbm8gZHJpdmVyCj4g
PiAgIC4uLgo+ID4gICBwYW5mcm9zdCBmZmEzMDAwMC5ncHU6IGlnbm9yaW5nIGRlcGVuZGVuY3kg
Zm9yIGRldmljZSwKPiA+ICAgYXNzdW1pbmcgbm8gZHJpdmVyCj4gPgo+ID4gRHJvcCB0aGUgc2Vs
ZWN0IGZyb20gUENTX1hQQ1NfUk9DS0NISVAgaW5zdGVhZCBvZiBwdWxsaW5nIGdlbnBkIGluLiBU
aGUKPiA+IGRyaXZlciBvbmx5IHVzZXMgZGV2X3BtX2dlbnBkX3JwbV9hbHdheXNfb24oKSwgd2hp
Y2ggaGFzIGEgc3R1YiByZXR1cm5pbmcKPiA+IC1FT1BOT1RTVVBQIHdoZW4gQ09ORklHX1BNX0dF
TkVSSUNfRE9NQUlOUyBpcyBkaXNhYmxlZCwgc28gbm8gS2NvbmZpZwo+ID4gZGVwZW5kZW5jeSBp
cyBuZWVkZWQuIFJLMzU2eCBzdGlsbCBnZXRzIFBNX0dFTkVSSUNfRE9NQUlOUyBmcm9tCj4gPiBS
T0NLQ0hJUF9QTV9ET01BSU5TLCB3aGljaCBwcm92aWRlcyB0aGUgUERfUElQRSBkb21haW4gdGhl
IFhQQ1MgcmVxdWlyZXMuCj4gPgo+ID4gT24gUkszMjg4LCBEV01BQ19ST0NLQ0hJUCBzdGlsbCBz
ZWxlY3RzIFBDU19YUENTX1JPQ0tDSElQIGFuZCBidWlsZHMgdGhlCj4gPiBnbHVlIGRyaXZlciwg
YnV0IGl0IG5vIGxvbmdlciBmb3JjZXMgZ2VucGQgb24uIElmIHRoZSBYUENTIGRldmljZSBpcyBu
ZXZlcgo+ID4gaW5zdGFudGlhdGVkIHRoZSBkcml2ZXIgc2ltcGx5IG5ldmVyIHByb2JlczsgaWYg
aXQgaXMgcHJvYmVkIHdpdGhvdXQgZ2VucGQsCj4gPiBkZXZfcG1fZ2VucGRfcnBtX2Fsd2F5c19v
bigpIGZhaWxzIGFuZCBwcm9iZSBleGl0cyBjbGVhbmx5Lgo+ID4KPiA+IEZpeGVzOiBiOWU3Y2I4
OWFhYzggKCJuZXQ6IHBjczogeHBjczogYWRkIFJvY2tjaGlwIFJLMzU2OCBwbGF0Zm9ybSBnbHVl
IGRyaXZlciIpCj4gPiBSZXBvcnRlZC1ieTogTWFyaXVzIERpbnUgPG1hcml1c0Bwc2lob2V4cGVy
dC5ybz4KPiA+IENsb3NlczogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtcm9ja2NoaXAv
YXlxbU9yQU9SRWJ0emdkWkBHUkFQSFJULwo+ID4gU2lnbmVkLW9mZi1ieTogU2hhd24gTGluIDxz
aGF3bi5saW5Acm9jay1jaGlwcy5jb20+Cj4gPgo+ID4gLS0tCj4gPgo+ID4gQ2hhbmdlcyBpbiB2
MjoKPiA+IC0gT25seSBkcm9wIHRoZSBQTV9HRU5FUklDX0RPTUFJTlMgc2VsZWN0IGZyb20gUENT
X1hQQ1NfUk9DS0NISVAgaW5zdGVhZCBvZgo+ID4gICBhZGRpbmcgYSBLY29uZmlnIGRlcGVuZGVu
Y3ksIGEgY29uZGl0aW9uYWwgc2VsZWN0IGFuZCBhbiB4cGNzX3JrX2NyZWF0ZSgpCj4gPiAgIHN0
dWIuCj4gPgo+ID4gIGRyaXZlcnMvbmV0L3Bjcy9LY29uZmlnIHwgMSAtCj4gPiAgMSBmaWxlIGNo
YW5nZWQsIDEgZGVsZXRpb24oLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvcGNz
L0tjb25maWcgYi9kcml2ZXJzL25ldC9wY3MvS2NvbmZpZwo+ID4gaW5kZXggMTA4ZDQ3MjU3YmVl
Li4xOWFlNWFmMjMzNWEgMTAwNjQ0Cj4gPiAtLS0gYS9kcml2ZXJzL25ldC9wY3MvS2NvbmZpZwo+
ID4gKysrIGIvZHJpdmVycy9uZXQvcGNzL0tjb25maWcKPiA+IEBAIC0yNyw3ICsyNyw2IEBAIGNv
bmZpZyBQQ1NfWFBDU19ST0NLQ0hJUAo+ID4gICAgICAgdHJpc3RhdGUgIlJvY2tjaGlwIFhQQ1Mg
Y29udHJvbGxlciBzdXBwb3J0Igo+ID4gICAgICAgZGVwZW5kcyBvbiBPRiAmJiAoQVJDSF9ST0NL
Q0hJUCB8fCBDT01QSUxFX1RFU1QpCj4gPiAgICAgICBzZWxlY3QgR0VORVJJQ19QSFkKPiA+IC0g
ICAgIHNlbGVjdCBQTV9HRU5FUklDX0RPTUFJTlMgaWYgUE0KPiA+ICAgICAgIGhlbHAKPiA+ICAg
ICAgICAgU3VwcG9ydCBmb3IgWFBDUyBjb250cm9sbGVyIG9uIFJvY2tjaGlwIFJLMzU2eCBTb0Mu
Cj4gPgo+ID4gLS0KPiA+IDIuMjUuMQo+Cj4gVGVzdGVkIG9uIFJLMzI4OCAoQXN1cyBUaW5rZXJi
b2FyZCBTKS4gVGhpcyB3b3JrcyB0b28sIGJ1dCBJIGRvbid0IGFncmVlIHdpdGgKPiB0aGUgZGVw
ZW5kZWN5LiBJdCBmb3JjZXMgUkszMjg4IGtlcm5lbHMgdG8gaW5jbHVkZSBhIGRyaXZlciB0aGF0
IHdpbGwgbmV2ZXIKPiBiZSB1c2VkLgo+Cj4gTWFyaXVzCgpUaGFua3MgZm9yIHRlc3Rpbmcgb24g
UkszMjg4LgoKQWdyZWVkIHRoYXQgUkszMjg4IHNob3VsZG4ndCBidWlsZCBhIGRyaXZlciBpdCBj
YW4gbmV2ZXIgdXNlLiBCdXQgZm9yIHRoaXMKcmVncmVzc2lvbiBmaXggSSdkIGxpa2UgdG8ga2Vl
cCB0aGUgY2hhbmdlIG1pbmltYWw6IGp1c3QgZHJvcCB0aGUgc2VsZWN0LApzbyB3ZSBkb24ndCBw
dWxsIFBNX0dFTkVSSUNfRE9NQUlOUyBpbnRvIFJLMzI4OCBjb25maWdzLgoKVGhlICJkb24ndCBi
dWlsZCBQQ1NfWFBDU19ST0NLQ0hJUCBvbiBSSzMyODgiIHBhcnQgbmVlZHMgYSBjb25kaXRpb25h
bApzZWxlY3QgaW4gRFdNQUNfUk9DS0NISVAgcGx1cyBhIHN0dWIgZm9yIHhwY3NfcmtfY3JlYXRl
KCksIGFuZCB0aGF0IGlzIGEKc2VwYXJhdGUgbmV0LW5leHQgcGF0Y2ggcmF0aGVyIHRoYW4gc29t
ZXRoaW5nIHRvIGZvbGQgaW50byB0aGUgZml4LgoKLSBDb2lhCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QK
TGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
