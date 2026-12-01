Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B347F606A327
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 04:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TChMbrRa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=UFKiMSbh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wqW+5f312+eCwk1U0ja2vgVhfXuIh4rGM9ql2FuNb8U=; b=TChMbrRayPq2ZYowMI9NBX5nbZ
	W6rEOPcuZ+iDq7AiwkBbEZcV2lCvWWw2YFOGTejkiipI7urlS9QPrvfYANipbd74+z+kvl4noaYrh
	5EqL1jQjJh6iFTUuBxczWwQmXWH32+zb7DmDOL7VC/nwwfIslfmmc4GaqU8Y3DgxYf2cJeMR1FUGO
	ohL+Hhs3M6PWzc81c3dHo3LSbOeREutfT8gX9ok9iklqCCtwbgM88DnTDI/OXbjNGW7/HgKF4ayja
	6H5nL+M1AZjFi3ZM2fjviz9B9CL0lf45EQsAYcJlE+T1/j1OkuKst2dQKre+TpwosgsIW/KBVPxQC
	hkDZkrHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFIu-00000006VMR-2fZi;
	Tue, 01 Dec 2026 04:17:20 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFIq-00000006VLO-3iyq
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 04:17:19 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c506a231b88so1491751566b.3
        for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 20:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796098634; cv=none;
        d=google.com; s=arc-20260327;
        b=OMxA4rufsGwpayCHi3MTyg7DRga+O83O3vgtRxVSU/fX2IgzheC5ByHjVUO0Z+P7zb
         oZyRU55YNDJtVUKQtbQ3nwqLrnFiqTm5eyIxCQJ4ULmbXXNPHO9jULIcBwL0pblEVgHH
         LAfOAF1P9lsSt1uuNtoMVarMysJPt+h/jWauMfnweQDtrKs422JgZaWfNAYhgcP+ZDR5
         +ew+x7x8oZ6LgjivTXWqCtrLdlHUHOneHqsWk6TarZ/n7YKgFs0HRL3nJIOqZhGP8TrC
         j+SQ5cRDEuQdxNKqvE7tM0DJG8nBGOzi/A764rc2RlzG0OQm2bxtOy1Yv7hI1KAoX1+K
         3oFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        fh=VmE4cf3ZPhup4FwHthMz4m0CJJUCq/1wH/UA2GzI7vU=;
        b=GwdO+y3UdaaEK96WTB6uAELq5t9GE846IJzhbeu/xZCmUwLgCtY0/FGjT4XOaJB9p3
         K7Ctm3PvZpJFTqq+b24wzcAuBPRBjajBK2sEw9xKB7U3Gn4ZYwKLaXz84czVG8WZr5V2
         i+UnKfl6OYzNaG/GisXVdNBbC5pN90vRM250empOYZ0D8SWGcCMv+BDH1mKVUxIlEPVk
         gx8Ly+4gyAzB7eZdPvLYQICwq0LmiEc8IM9BXbl/kV6XHBOd3RSQPdBZWI9s+0dYOynB
         cTSP0QvX8AnJPZK5ut777WbjhjGMSVHQUXmM4CcagM01vWehXEbCFiun6OHEcghNSRO1
         LEmg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796098634; x=1796703434; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        b=UFKiMSbhx2j/OgOiztpxcQZFz8yKO8P51JBEs8JWmjj9uMq8QR8/IuTeobz//AVcXI
         g+Gm0Lv2b6qSvByHjkmABHpyDyCfl7VnRBOPiseUEoQCc38SbHKihVXfcV0p8fx6uYke
         S/DSv6yZ61vHA4aRuJJCDMhUBq9wGDe+WkvrJWCe1DMdUXzGfDQM5cy4REihTIFsAbDQ
         ZCgNhcarVZNfSbg69R38fjZgRfI0IXVq5D/16dy49T0ia0YB1HqVeoMWTuDsF3jtXhz6
         qOTB5KqhY9Pby7dbAhZSq6X3BAdbbnDvad5PKQxsOQBlO5cKAIZOB6+SS+6QPFZIATu8
         K0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098634; x=1796703434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        b=mFSoPjUJO5uuCz+++ZBX5qbBSQxqWVM2TvXFRZnrTbOVmap6svZRBvn+U8RIPD+Gmp
         7iV+RX5/gW2fVPt17H8aEjnRXM5zpiyuasP3j3uCuounwAz5MhJMjt2QmpYD2T/eDaN/
         6TuqJW2myUvSEmiXhDv0iEXbrKxrJaj13th5si4CWV9AF03BpT2rCSBkErhlxWi9/KJc
         cBImZisA0xCRGqqCm2IY11Wl09+fpw4zc+ZxlglvjRbwhA/EIzGmCESHctea/IWYcMJy
         TKzhfuRbnD72YaqqY8tESca97MZA8pgmkwqdp2VnF/qsRQmB2RGLZRe6zYQFm30UKkKa
         j6vQ==
X-Forwarded-Encrypted: i=1; AL+hErGMcysMb55aKyNif6mysdmrX7StfEcnF4oXSjQjHiqfnaYrZTUe8waq63AIxoNir2RIyezp44BiPE6CpeXgPQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/2QgQqUD09Vo/d+0h0Jo/Hbyg/lZWO7avZKhEu8YinNuXXd6P+
	MeyNoXLfeqeUpRQBY604yGaStmZ8EGm/3syhZeDavQyZMiRciNXlvrFQ/iymy2Yu/Eo8QfCmpWK
	sTmDaKGNrbG4PvP0WIZ0tCyyj0PcUCOcM+oAMaHOjXg==
X-Gm-Gg: AZFdTZetARDJeL+lowAi1QXxLz/GbCv8T4MBclJOtK0aERrMj4jbfNwzNEaz4kI4Upp
	0oAyvaKKYz/5NmJiVFxG82Dq6AvyTaJdsdOGbH+DuB4z4NEK2SJ+SOUPp8v5bMmS5QYy1KIeOlJ
	wVEdnvJx3Tpe788vQ/nLEhqwGICFhL4CTeU3063wqF/s5NcwHvApje48hGVbL6FK1vmUsaxaliF
	jOhzzgZlhN7w6zPPr6PcI5X+2EZr0fDx9WFhDGHAXj6NRjxzZeZutnBUJ9MpO5qdWS9VA3gW1q3
	V2C/3yno1kFDZj0chnnQrBCPmdRZEhchijw9MnndmBfLCHWhxihf2mZHvMwI/At/A7ARzgIBnGg
	jtxXvXbTcnhOvXwZXhVOlrndOLjmXv1MSqP+mj7j5TqthzHBZXMEmtMPtsuu9/yoW341P9A==
X-Received: by 2002:a17:907:da02:b0:c2d:c247:5400 with SMTP id
 a640c23a62f3a-c513a8493eemr2755967366b.27.1796098634356; Mon, 30 Nov 2026
 20:17:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net> <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
In-Reply-To: <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 08:17:03 +0400
X-Gm-Features: Aa3M54plSF1eA09Q0cL7WIfy0wAeuPuZ4CGP8AUtgQ--JfFStizyCdZty5LD-5E
Message-ID: <CAKTNdwFHOTjzBaFJkKpcwTsxVQUc=FG3u4o9urO6noWFCJzfcQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
To: Andrew Lunn <andrew@lunn.ch>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Ryan Leung <untilscour@protonmail.com>, Ricardo Pardini <ricardo@pardini.net>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_201716_946991_BDC0135B 
X-CRM114-Status: GOOD (  13.73  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCA1OjMw4oCvQU0gQW5kcmV3IEx1bm4gPGFuZHJld0BsdW5u
LmNoPiB3cm90ZToKPgo+ID4gQEAgLTE0Miw3ICsyMzksMTEgQEAgaW50IG9mX2dldF9tYWNfYWRk
cmVzcyhzdHJ1Y3QgZGV2aWNlX25vZGUgKm5wLCB1OCAqYWRkcikKPiA+ICAgICAgIGlmICghcmV0
KQo+ID4gICAgICAgICAgICAgICByZXR1cm4gMDsKPiA+Cj4gPiAtICAgICByZXR1cm4gb2ZfZ2V0
X21hY19hZGRyZXNzX252bWVtKG5wLCBhZGRyKTsKPiA+ICsgICAgIHJldCA9IG9mX2dldF9tYWNf
YWRkcmVzc19udm1lbShucCwgYWRkcik7Cj4gPiArICAgICBpZiAoIXJldCB8fCByZXQgPT0gLUVQ
Uk9CRV9ERUZFUikKPiA+ICsgICAgICAgICAgICAgcmV0dXJuIHJldDsKPgo+IFlvdSBuZWVkIHRv
IGJlIGNhcmVmdWwgaGVyZS4gVGhlcmUgbWlnaHQgYmUgZGV2aWNlcyB3aGljaCBjdXJyZW50bHkK
PiB3b3JrIGJlY2F1c2UgdGhleSByZXR1cm4gRVBST0JFX0RFRkVSIGhlcmUgYW5kIHRyeSBhZ2Fp
biBsYXRlci4KCkJ1dCB0aGF0J3MgZXhhY3RseSB3aHkgSSdtIGNhdGNoaW5nIEVQUk9CRV9ERUZF
UiBhbmQgcmV0dXJuaW5nIGl0CmltbWVkaWF0ZWx5LCBzbyB0aGF0IHRoZSBkcml2ZXIgY29yZSBj
YW4gcmV0cnkgb25jZSB0aGUgTlZNRU0gY2VsbAphcHBlYXJzLCBpbnN0ZWFkIG9mIGZhbGxpbmcg
dGhyb3VnaCB0byB0aGUgbmV4dCBjYXNlLiBBbSBJIG1pc3NpbmcKYW55dGhpbmc/Cgo+IEFsc28s
IG5vbmUgb2YgdGhlIG90aGVyIHNvdXJjZXMgb2YgdGhlIE1BQyBhZGRyZXNzIGluIHRoaXMgZnVu
Y3Rpb24KPiBzcGVjaWFsIGNhc2UgaXQuCgpJIGRvbid0IHRoaW5rIGFueSBvZiB0aGUgb3RoZXJz
IGNhbiBkZWZlciwgYmVjYXVzZSB0aGV5IGRvbid0IHJlbHkgb24KYW4gZXh0ZXJuYWwgcHJvdmlk
ZXIuIFdoaWxlIE5WTUVNIHJlbGllcyBvbiB0aGUgbnZtZW0gZHJpdmVyLCB3aGljaAptaWdodCBi
ZSBhIG1vZHVsZS4KCkJlc3QgcmVnYXJkcywKQWxleGV5CgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGlu
dXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
