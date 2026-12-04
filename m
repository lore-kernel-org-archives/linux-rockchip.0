Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A4B606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 01:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ezfNNH7r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=bb+8zF2g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0OH05IfqZzeUhQDFH18uMfls/YoFlYtXvZ65ShMP8ao=; b=ezfNNH7rT/+3IrJ39dLYPdBc2v
	nUxlI5EluQlZ/tbFexOhJ2zNEFUUXRMwot9rND9k0jo1x8oBRpXj+DGDJcc3M05QpxKKjgBL8xHt5
	7gWTSkoYkNuOP6k5uv3B1piKCOLxro4Q/EOSifUAN5Zt3ZDSZ4k9c1SiqzK9J52/vg83J+URdO2cj
	m2QFMVvV7p7bOZ6rSjwPZVv15qxcCXN6/4Z/V/M/2hnoqAV/vsMnej0ECWW+mQqI5OlXHyVBMY/AS
	H7DnQqnCTeBUDMQqiH0RRuB8iDm1s9rYG72de6e5XwSGd9AqPVp7KsOqYIPJ5OMCYNG/g97VJa7XO
	FYZnrl+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHrT-0000000GJkE-0FfD;
	Fri, 04 Dec 2026 01:13:19 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHrP-0000000GJja-47ip
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 01:13:17 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c51a14bd405so62657666b.2
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 17:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796346794; x=1796951594; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=;
        b=bb+8zF2g5+DH9xT0V1StSoSaISCiOJizZRahDsgl8uOb4AircR+A3WzS0eMTiGQxwr
         9fm8VtIJSgYmPwlfTbO4ueO0vDhO2U2EtW+7oWrlwFa6W5/GwFUPRz94UrjQiupHVpZ2
         W2MKhv2dZ+94h1ENUJemkOo0aoBsnqFmeprjcxUVd6V2DnC5xT0jAaCCiOaJE9HkQSwE
         PnQqd+j+t1/C5hiTZ+mCHPjNNefD4eykBYWLI/cdZzJJQFXyRO3rN/GFDlZJHKRkz2wu
         p+0q5bTo5m5Db/bJ2UJ20bjv0gW9mPzawMPz/jJiB1qckpR8zEs3GE418QbGyQIfmIKr
         aXnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346794; x=1796951594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=;
        b=U6z/SLJ7E5m2dr97tgt91EQY1fcoCoWwwu6Qvx/v9jCq7SeRUZg/rraYogH0JqENBq
         OvlxrgbyPcLV3AusN+QmZTsA+ULasUJlK7qJ5K2o9Yy738IoyxkR310rHJpvML7CSYwW
         OBjAEvOi4pEMeM8CJ9bDlzUNri0/ABWZaQvOY5an0ipgUjv1V3oprPOYVeVYtrIzRgAX
         Qr9LcWat0RMYK2ZCBrSgrIZTVs36imZIa2laKoitt7ws1RPEsYtaW2EWVRgfQjTVS0gl
         aZY3GOWZIuoFbEKXufPN5Vu44VnGrPAt+Oao+i4IcuSqh9n8biZZPRT1Og0gqPqQNrOK
         BiSw==
X-Forwarded-Encrypted: i=1; AL+hErGv6jbWuJa+SRND6oOb6sQZQuGK091vuyusy7Oiw56+wlHqW4Sa8QCW0l9TnT8UYUp464gVkZywhmvoxPXq5g==@lists.infradead.org
X-Gm-Message-State: APuU4Z8cpADrBAp0ItZVm1yyBL0biLu5NNR8kl7W3U2ob5vRRS+YfLOv
	/V5F+t9BDJzD3lTaZ38ad3WPXOzXcIZEu//7y+ECCyfgVAQq0uJHNtGfJydcibupuA==
X-Gm-Gg: AZFdTZc6zRF/YAWW0arZLRF+ioIur97wm4SZSrABBJVzt2w3ILjM4oweH+RwXZSsmpz
	VQ+rY/poNOLwu2dCwJtaR//q3zB4oYf7x0CDCw7Fs3tRclxunbarZ/wykaBBue5u8xUCASk4gUA
	+/kfO1YSTbkS63bMvjiRL6CaXdSknwhiQEUj45TbGELNWdCLybPiFbp2jOWmWS7meS+bGacG1f5
	OOW8Glsc4fxmTpjtB6CG8D1ZoYWWq/JEZDdDYUCijr3tKN1e5Nie3j1Eg0ngK7PXjQqyW6DXMKC
	Xxc0qrXd9m+8HvzZid+6TUr7U3jmNTBV9iI10YCsUp7pWGYasPTVyLjTkJmjxD2/ydD2HAO17LU
	bB5fiaqL9xoERbXv8r0/JYkO68HajyaoLt2Pt+vK9s+Kli9ie4+R4QrOkz5TqTJ/TTYsOMM3zz4
	h4O/bn7A1N3pwIfS0qfDAQ2qDaF5YnPQHJPuccWg6pS3lDa8TSwVxgwl44f/YBH7PLEPIy8KSpW
	I5NCL3c3/zgMz2f/HT8sieea5E7zWrw/2lDE0Kuw6Wj+YGSjQCfdyItKWBN3PUpn0Iy6Qx+1ied
	pLqI6v+uLWArkdWwZSyLL1sIzZFnKyHhC8Map8eT3QuVAkuwcAchvy2mIU+A0VbYNgRdzebFY0T
	KGpc7Cas6ESBfMcPt8ORxoWuIg0q7pnnqq0lQrqmfFBuUjFHhuqr4VrUxEK8oAqQTNNcUHJhFOq
	o=
X-Received: by 2002:a17:906:794f:b0:c42:e6c8:e494 with SMTP id a640c23a62f3a-c52624ab0d6mr19624766b.37.1796346793637;
        Thu, 03 Dec 2026 17:13:13 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:e97d:7def:c516:347a? (2a02-a466-4d7a-0-e97d-7def-c516-347a.fixed6.kpn.net. [2a02:a466:4d7a:0:e97d:7def:c516:347a])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd01sm45000066b.16.2026.12.03.17.13.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 17:13:12 -0800 (PST)
Message-ID: <fc865afc-8813-4127-a512-7f20d1b7ca23@pardini.net>
Date: Fri, 4 Dec 2026 02:13:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: Add Seeed Studio reComputer
 RK3576 Dev Kit
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Zhangqun Ming <north_sea@qq.com>
References: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
 <20261201-rk3576-recomputer-devkit-v1-2-afd8fb9d7d4d@pardini.net>
 <8e4cd322-a3f3-40ac-8c4e-3531f0851251@rock-chips.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <8e4cd322-a3f3-40ac-8c4e-3531f0851251@rock-chips.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_171316_024945_D9E5C271 
X-CRM114-Status: UNSURE (   8.50  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDEvMTIvMjAyNiAxNToxMSwgU2hhd24gTGluIHdyb3RlOgo+PiArCj4+ICsmc2RtbWMgewo+
PiArwqDCoMKgIGJ1cy13aWR0aCA9IDw0PjsKPj4gK8KgwqDCoCBjYXAtc2QtaGlnaHNwZWVkOwo+
PiArwqDCoMKgIGRpc2FibGUtd3A7Cj4+ICvCoMKgwqAgbWF4LWZyZXF1ZW5jeSA9IDwyMDAwMDAw
MDA+Owo+PiArwqDCoMKgIG5vLW1tYzsKPj4gK8KgwqDCoCBuby1zZGlvOwo+PiArwqDCoMKgIHBp
bmN0cmwtbmFtZXMgPSAiZGVmYXVsdCI7Cj4+ICvCoMKgwqAgcGluY3RybC0wID0gPCZzZG1tYzBf
Y2xrICZzZG1tYzBfY21kICZzZG1tYzBfZGV0ICZzZG1tYzBfYnVzND47Cj4+ICvCoMKgwqAgc2Qt
dWhzLXNkcjEwNDsKPj4gK8KgwqDCoCB2bW1jLXN1cHBseSA9IDwmdmNjM3YzX3NkX3MwPjsKPj4g
K8KgwqDCoCB2cW1tYy1zdXBwbHkgPSA8JnZjY2lvX3NkX3MwPjsKPj4gK8KgwqDCoCBzdGF0dXMg
PSAib2theSI7Cj4+ICt9Owo+IAo+IFBsZWFzZSBjaGFuZ2UgdG8gdXNlIGNkLWdwaW9zIG1ldGhv
ZCBmb3IgaG90LXBsdWcgc3VwcG9ydC4KCkhpIFNoYXduLAoKVGhhbmtzIGZvciB0aGUgcmV2aWV3
LiBJJ2xsIGFkZAoKCWNkLWdwaW9zID0gPCZncGlvMCBSS19QQTcgR1BJT19BQ1RJVkVfTE9XPjsK
CnRoZSBzYW1lIHdheSBhcyBvbiB0aGUgUkszNTc2IEVWQjEgYW5kIHRoZSBOYW5vUGkgUjc2Uzog
c2RtbWMwX2RldApzdGF5cyBpbiBwaW5jdHJsLTAuCgpXaXRoIHRoaXMgSSd2ZSB0ZXN0ZWQgd2l0
aCB0aGUgY29udHJvbGxlciBydW50aW1lLXN1c3BlbmRlZCAoaWRsZSBmb3IKc2V2ZXJhbCBtaW51
dGVzKSwgY2FyZCByZW1vdmFsIGFuZCBpbnNlcnRpb24gYXJlIGJvdGggZGV0ZWN0ZWQgdGhyb3Vn
aAp0aGUgR1BJTyBpbnRlcnJ1cHQsIGFuZCB0aGUgY2FyZCBjb21lcyB1cCBhdCBVSFMtSSBTRFIx
MDQgKDE5OCBNSHopCndpdGggY2xlYW4gcmVhZHMsIGFsc28gd2hlbiByZWluc2VydGVkIGFmdGVy
IGFub3RoZXIgaWRsZSBwZXJpb2QuCgpJJ2xsIHNlbmQgdjIgd2l0aCB0aGlzIGNoYW5nZSBzaG9y
dGx5LgoKVGhhbmtzLApSaWNhcmRvCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
