Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2111606A32F
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 17:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L5Vv9sS9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzy8IvOv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HanBwNGJeGvr1Qt3asmL6XbXMgRl9GLDTfCnGKhtU1g=; b=L5Vv9sS9w3IClsX5xZc5RME9p2
	vyObpDTixIAJXMFBomfDLPqSEKPHzl4E5NxdKct2XIqBrOR+xsPiivRVfTIC/kiUDS/Z37TRwro+M
	52qP9Z6qqwxqpwjT6olQ6PQlTY8t2RGMU4ZOj7fcNbvVLzS2Is64zNXNiFrc55uzdXm6Hx/5Jv7gr
	0prUIw82ICJwVtskqtveJEpAH/CeaCIgYScjqv+u0xiaD4cT+pz+4CJ1/fc9rJEe7sHSyePxMxdZt
	ACKoVL6UzDtcrYQRBJFmrCKMLSBvVaD5RYhCceeMx2bzaLoWvqXsJOJzAoI7LZx5FUda3nE5dzKVB
	J4INsV+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLI4-0000000Cohc-2Uij;
	Wed, 09 Dec 2026 17:17:16 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLHy-0000000CogM-3bVS
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 17:17:12 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso457954a12.3
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 09:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796836629; cv=none;
        d=google.com; s=arc-20260327;
        b=gseM/vvHqN18PrWfzmWeT0TOThR5zW0uVKr997wYDMW/OjHiOAmrzOXCwaqkYBmnFi
         YF7b+qgLq2LbMH1zINnaynrfhu0AXBuTJOQ+NkHsn+c7KED4y5+abcLUdu0/b3ynnknC
         PbAC3ERzzIeM6kmb2dGsM6yHZCynJ45jl2sziRU4i2exc+ZTSK3r69cspLkcEWtcD/hS
         nNfhfw+EqtJaRbGI5jhQyR9E8ru6Scjoiwr13BjFOcAdIQsSnKW+at77O8PnWWjBEiNq
         CNq8qhwTFgwPU9I2KovrU7phlDhjnEYwsSJehgDdozJNlNMKV+qWgVf9R9ysiPkr5I9B
         eZKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=;
        fh=fWXSkH77wSynk0SLlVAARoCjo4+vHcjn7bEqsnoL6u0=;
        b=TIVQj8P8FAef8TrnEbpdqYJTLqGc3V40Moi+Sc5/P1V9JFf5gH+zlVJKFLWO6qeQkK
         WMtpJ02FsTEoDZJQ0MS/ffSTjxgftVHGR4iG2XcFBt7C6mnGjE8pDH2Uyqw4t61xip3z
         1rClNQelcwiRpyjzsa0dahyMl/+dzJJMdmHtH7z61s9T8AczdHuQigpKTlFVLQGQ3IQn
         5vassU+qkSbeKdo/tKUiYE9lA4DtWHeSDSGqhBrU2sPoBvkfKH0pz+4am8gq3MRaDph/
         +V+kisgDNZ1LCA3TY7XP3lR72R3t4q8+EmVTy75gWjSbKFli7+SFaOAM0UPExM5NVI8f
         qyWQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836629; x=1797441429; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=;
        b=Fzy8IvOvxUGF9coCJU53t4Ep9puY8MQyFvenyJV0rNiVMh5Jet4IKRmSpg7DKMRoy8
         tA3vZWflXfh2DeqAWDabW7BvmFuG2MGFOpPaQTaZJiz9ooFYOWRJTBIyiKGm1mqjMZhP
         +xEYJQaqkp/ysG7pGHU0gulDmxzCh2higy7XAYjBZp8F02DObVd7rdUba+fNU0yXXJUt
         ipaQKUxIrzP7hkbtfH/hLARqKyO3G0yRBVD6O5u06NHPPXl34t+q/U1Q+uRiNxo7ctt0
         pGJpl/ZWn/O/GDNSy9SzxibAuUG6geRi3oHNfcudx1Wt41asptEjVKHAqjZ0MgITTLjv
         V8kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836629; x=1797441429;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=;
        b=BVESDPoNCaxpDlmuL9kygzO0vgxf6brC36tiHmHP2idldzWHpIvoo7HNqDPxZONF8u
         +kTYD2azcT2qb6/7SQVAJOAfXE8+Ugc8fgfCOafav3SpHuDUjjHhdhz3uUfJB1K60azQ
         L+OCRUJiIc95bC2zlx7zFIbKseyWljLRiN28JwRmD1c3qcWDWMxplqTaKAAvfRacHQv+
         CJ0e9gfYe/5caM8TTLA4DClJS1c1vBRVFL3UdLur4YXhUSv+FTK1Xs4mDleZ/ypUQk8K
         4TWgRWCQj87W+u9y/kqXGPoKzfDGj7VUjDM5Aj7PHBq/tXvoKc6ngZ1JsXhclKYhdLJX
         NEVw==
X-Forwarded-Encrypted: i=1; AL+hErEJqjBDSOC221E1X/ATgZwYBdfZkNDqhhiqibwjkKfG98vWk2rnR7DWQw69Kz/3+CbhdixfWA0WrmyqPRCDfw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH3WDQpQXOu/m0fG8uEog6H7+SNNvnLi0+/PYoN9BBofME5+MWr
	EcQPqadLcy6WCT91NcRMfx6wHPcNvgWsbcrnVUqytlrQi2HmnyWzre3Uze1zy5Xc1L6oeoScI3+
	r2tTZcYSrLScUc6HHvogJHuSl9OWrhe4=
X-Gm-Gg: AZFdTZfRJ2Py1JQYn6no84elZUSoAzumFNUUCmhTKbdis2j6/WP8O1h36jBlcTDCpeP
	Otk0lmqfDYZcJjih1mWVDTyIvWXSGqqdr9bnFLRprAWj5lg6PyzkpUkPARZQ962Qsl7HLGfKJZB
	WFImS1vwrRzUQZWt1FQdvRVVlTF4J+GWQeRVj29OGlCfa3Kegw8wKBnB+OQkCsyHcA0nPYgwqDn
	VQsggXhCKsEt2Y1TdWXoRg9/uNf8AcjMXV0Egt3/L71vBUjWP3IdTCoscTzv703WyzUZnDdIuaw
	zqzdXN4XHoW+JwmTOYosZXfLj73ptEkmyclZW54Yz1sTqVZMDyg6T4A9GIySHFrdqVhbap2p4+B
	JFNcopkVF8qDJfND8+x5mYEd0AOpSGnbvwcKbfcRRAVIjGrpkk2yXMP4LtjOvj83zOegVapvHLH
	M1wHLlA82IhKKIcJygsYeZ+YddRkE5MNisDEOc0EXp1tpTqw3ADiSqpRcK+WE2iWFgR98+sAUpa
	iqWw9xFKfOzBXUN+uGwiOi0tjkKluaCUJPWud0E
X-Received: by 2002:a17:90b:1dc4:b0:3b0:e2a9:3466 with SMTP id
 98e67ed59e1d1-3b86f59701cmr3460199a91.16.1796836629170; Wed, 09 Dec 2026
 09:17:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com> <pog4hyl6QQitKUftOCKfUw@sntech.de>
In-Reply-To: <pog4hyl6QQitKUftOCKfUw@sntech.de>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 9 Dec 2026 18:16:57 +0100
X-Gm-Features: Aa3M54rNc6bsmGs70tCnVOnKRHJR53ImbJNb3cHM5SJgLAww5SKJtOHydnD5Deg
Message-ID: <CAPSPb=uX8A0Q2WwXYSqxU=oEnBEDc04FWz5KzqdjnGJpO6bPqQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
	Viktor Oreshkin <imselfish@stek29.rocks>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_091710_934209_EE0EB352 
X-CRM114-Status: GOOD (  21.17  )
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

SGkgSGVpa28sCgpPbiBXZWQsIDkgRGVjIDIwMjYgYXQgMTU6MzYsIEhlaWtvIFN0w7xibmVyIDxo
ZWlrb0BzbnRlY2guZGU+IHdyb3RlOgo+Cj4gQW0gTW9udGFnLCA3LiBEZXplbWJlciAyMDI2LCAy
Mjo1NzoxNSBNaXR0ZWxldXJvcMOkaXNjaGUgTm9ybWFsemVpdCBzY2hyaWViIEpvYWNoaW0gRWFz
dHdvb2QgdmlhIEI0IFJlbGF5Ogo+ID4gRnJvbTogSm9hY2hpbSBFYXN0d29vZCA8am9hY2hpbS5l
YXN0d29vZEBnbWFpbC5jb20+Cj4gPgo+ID4gRml4IEhETUkgRURJRCByZWFkaW5nIGJ5IGVuYWJs
aW5nIHB1bGwtdXBzIG9uIEREQyBTQ0wgYW5kIFNEQSBwaW5zLiBXaXRoCj4gPiBwdWxsLXVwcyBl
bmFibGVkIHJlYWRpbmcgRURJRCB3b3JrcyBmaW5lIG9uIHR3byB0ZXN0ZWQgVFZzLiBFeGFjdGx5
IHdoeQo+ID4gdGhpcyBpcyBuZWNlc3NhcnkgZm9yIHRoaXMgYm9hcmQgaXMgbm90IGtub3duLiBC
dXQgdGhlcmUgbXVzdCBiZSBzb21lCj4gPiBraW5kYSBkZXNpZ24gZmxhdy4KPiA+Cj4gPiBGaXhl
czogYjUzODY0ODExYjM1ICgiYXJtNjQ6IGR0czogcm9ja2NoaXA6IEFkZCBIOTYgTWF4IFY1OCBU
ViBCb3ggYmFzZWQgb24gUkszNTg4IFNvQyIpCj4gPiBTdWdnZXN0ZWQtYnk6IFZpa3RvciBPcmVz
aGtpbiA8aW1zZWxmaXNoQHN0ZWsyOS5yb2Nrcz4KPiA+IFNpZ25lZC1vZmYtYnk6IEpvYWNoaW0g
RWFzdHdvb2QgPGpvYWNoaW0uZWFzdHdvb2RAZ21haWwuY29tPgo+ID4gLS0tCj4gPiAgYXJjaC9h
cm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtaDk2LW1heC12NTguZHRzIHwgOCArKysrKysr
Kwo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKykKPiA+Cj4gPiBkaWZmIC0tZ2l0
IGEvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtaDk2LW1heC12NTguZHRzIGIv
YXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtaDk2LW1heC12NTguZHRzCj4gPiBp
bmRleCBlODY5ZjdlY2Y5M2NlLi44ODMzZDA0NDgwZGE1IDEwMDY0NAo+ID4gLS0tIGEvYXJjaC9h
cm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtaDk2LW1heC12NTguZHRzCj4gPiArKysgYi9h
cmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1oOTYtbWF4LXY1OC5kdHMKPiA+IEBA
IC0zNDgsNiArMzQ4LDE0IEBAIGhkbWkgewo+ID4gICAgICAgICAgICAgICBoZG1pMF90eF9vbl9o
OiBoZG1pMC10eC1vbi1oIHsKPiA+ICAgICAgICAgICAgICAgICAgICAgICByb2NrY2hpcCxwaW5z
ID0gPDQgUktfUEIxIFJLX0ZVTkNfR1BJTyAmcGNmZ19wdWxsX25vbmU+Owo+ID4gICAgICAgICAg
ICAgICB9Owo+ID4gKwo+ID4gKyAgICAgICAgICAgICBoZG1pbTBfdHgwX3NjbDogaGRtaW0wLXR4
MC1zY2wgewo+ID4gKyAgICAgICAgICAgICAgICAgICAgIHJvY2tjaGlwLHBpbnMgPSA8NCBSS19Q
QjcgNSAmcGNmZ19wdWxsX3VwX2Rydl9sZXZlbF81PjsKPiA+ICsgICAgICAgICAgICAgfTsKPiA+
ICsKPiA+ICsgICAgICAgICAgICAgaGRtaW0wX3R4MF9zZGE6IGhkbWltMC10eDAtc2RhIHsKPiA+
ICsgICAgICAgICAgICAgICAgICAgICByb2NrY2hpcCxwaW5zID0gPDQgUktfUEMwIDUgJnBjZmdf
cHVsbF91cF9kcnZfbGV2ZWxfMT47Cj4gPiArICAgICAgICAgICAgIH07Cj4KPiBobW0sIG5vdCBz
dXJlIGlmIHRoYXQgd29uJ3QgY2F1c2UgcHJvYmxlbXMgZG93biB0aGUgcm9hZC4gV2l0aCB0aGlz
IGNoYW5nZSwKPiB0aGUgYm9hcmQgaGFzIHR3byBkZWZpbml0aW9ucyBoZXJlIGFuZCBpbiByazM1
ODgtYmFzZS1waW5jdHJsLmR0c2kgLgo+Cj4gQW5kIGlmIGZvciB3aGF0ZXZlciByZWFzb24gdGhl
IG5vZGUtbmFtZSBpbiB0aGUgcGluY3RybC5kdHNpIGNoYW5nZXMsIGFsbAo+IGhlbGwgYnJlYWtz
IGxvb2tzIDstKSAuCj4KPiBTbyBJJ2QgdGhpbmsgdGhlIHBpbmN0cmwgb3ZlcnJpZGUgc2hvdWxk
IGRvIGl0IHZpYQo+Cj4gJmhkbWltMF90eDBfc2NsIHsKPiAgICAgICAgIHJvY2tjaGlwLHBpbnMg
PSA8NCBSS19QQjcgNSAmcGNmZ19wdWxsX3VwX2Rydl9sZXZlbF81PjsKPiB9Owo+Cj4gJmhkbWlt
MF90eDBfc2RhIHsKPiAgICAgICAgIHJvY2tjaGlwLHBpbnMgPSA8NCBSS19QQzAgNSAmcGNmZ19w
dWxsX3VwX2Rydl9sZXZlbF8xPjsKPiB9Owo+Cj4gdG8gcHJldmVudCBhbnkgc3VjaCBjb25mbGlj
dHMuCgpJIGFncmVlLiBTYXNoaWtvIGNvbXBsYWluZWQgYWJvdXQgdGhpcyBpcyB3ZWxsLgpXaWxs
IGNoYW5nZSBpdCBhcyBhYm92ZSBhbmQgYWRkIGEgc21hbGwgY29tbWVudCBvbiB0aGVzZSBvdmVy
cmlkZXMuCgpTYXNoaWtvIGFsc28gY29tcGxhaW5lZCBhYm91dCBpbnB1dC1zY2htaXR0LWVuYWJs
ZSBiZWluZyByZW1vdmVkLgpDdXJyZW50bHkgdGhlcmUgaXMgbm90ICJwY2ZnX3B1bGxfdXBfZHJ2
X2xldmVsX3hfc210IiBkZWZpbmUsIHNvIEkKZ3Vlc3MgdGhhdCBuZWVkcyB0byBiZSBhZGRlZCBh
cyB3ZWxsLgoKCmJlc3QgcmVnYXJkcywKSm9hY2hpbSBFYXN0d29vZAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
