Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373FD606A688
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 13:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WD9RhIgs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=zIPKGjoL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=chFuBC18pQ94LQY/blywkgH5m+T6ae0gWailKC2IgD8=; b=WD9RhIgszswrWzoymG+nSgB1XD
	r0zCNBIDs72O0yVnfC7Xwn/gUtDos5f0oWSneeewih5QxaYupkbp18aPprADie1ybaLresP9VTRtR
	hE9u5o8jMABU29RxpEL4n1TkKLOOcs2EPsCzLwMzfQJ3O/2RqpTBdDL6JTr3yVoQe/4scvOU2gWWn
	WChHanFVA1Ub5Sm4El8x3ZQoDg0wLBMLtjJJIcXjGDlgyIl1cKyS25eQZuU0WbizdgfmjCX8yyTI/
	Kppk2+4iQhFmAxCiPvzMz1T+lyAGBuLanZUvGr9yjmrzJvOA7/TWHw6yTM/P2Pg8QNSD7vkPTaL3u
	aHrp2Nhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZToj-00000000VL6-2M4k;
	Fri, 04 Dec 2026 13:59:17 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZToO-00000000VJ0-1jBx
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 13:59:15 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso163909066b.3
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 05:58:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796392734; cv=none;
        d=google.com; s=arc-20260327;
        b=C9l2cGBbrCEGYzwaDnWqK5S2qkTEKocoj7bA809YPWZ0Fc7UlvWmqWyJfiO2WzQalU
         GdIjQWAdXOxzwsDnJjgUQzsKZevGAzq5fQSfEeW2XBw42MR8BZBAr0ykGSykaQDzUR4S
         tulpss7+5gzRM14YMIn0cBjwStowVfeZSnHSGveVuetGCEgDKLiiDknP+7UuaWMu5AK0
         nY0tiTlA8kx1sWA/eWxKSpaZ8tebfzIyxvG9DUGFJym/WU2xzvpYf52K35XTzWe/aUm5
         +Pqw/St73XqdLrwGVSi1lZkiRciI1zo0iJkIaTrD+hiG/1yHebBRerAs5AIJ1xXZpNzi
         hOnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=;
        fh=oDxYkcHctxY+xjUi0fPDjta/gHa3Df0aMG58LoHzGlA=;
        b=r1RXES2MVUI2Hmyh1t/4W+kieIFyG3JhJeLWjqoZAz3zoFhVKSNpbfDnYbHvrjEVdb
         tYAS5BInV1Je4HjpWy0i47C8zansat0282nMwNc+MrthtHeVlOq/yU8QwiDnziGXEpaO
         WC4Iu9rwMQN6CcwBlSDu/Pc7aRKJgDOLob47+8hY1cwjCxFwV7obAn4+JGmymKhGFrCw
         FL4F0NCi6fERC1Y2myPapH+L68l0Z7ODSyAjNyb/PuryXqhwrDk5WavN4lVLCQIP+Uol
         xOEi46arAFA3tCeW7C9vnyTdOsyYa/9LmTACwlyil9rLvYnsHW6CIs56xLKHTYkOGPfW
         HWPg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796392734; x=1796997534; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=;
        b=zIPKGjoLtHW7JdDbZNXhdrqTjkgzSq6jRVnjHY/5jn7+pNFxgOVhDQVPGwNOnAGmBH
         NNR7QLDHm+lIvwL/RJ/Mfhx1fbq6jM5SgW1WzwPd10rFJUQ8rKxpWoCGQtVXo83WA1js
         IR63ECBTT3KP9Vyxz1t5zTojAs8z+PT6UFKdUUMX0l8T8YXv6IL8DXa2HUYK2+70Z1lR
         XoPfMkVNsTAL+8PFA6fXzbetuIvEqcwqauKqTXsjVj182IKFv04ltA1UNXFROyfUhuiZ
         0fV1kn66Nu4F8lCnoss7YYEqhPtoKLmk0uXXiLWTB6QdQoNTGGNeD71VTVEP4ymeyDZV
         MpdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392734; x=1796997534;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=;
        b=H2b/Vc6ijD88bRcLNBgAg9CU6hnOTRfzYu84om81L9sO3wU1hxrvpswyg1bADHHZJs
         yBs2mspfT7XPHPFRKlgv1/5wHu2SG/ydOndP4+QLsXsvU1dYbhtabes+Quh5OXbFIttl
         zHl2+nuPDHjTybCiWBm535U43SitjVp5qGmL+avPitFs2qw8AQXvlfwF9BCqtJLogpou
         A84rAWuMz1i2BpPsaOLOVRgB3goKR3fohk4nRp7G57Jiv3KUL+2ln0WflAbxyxL+Mpe1
         xUVOe6/o5B1WnfWpc8kGwI5a9W9qPkLVD7vG8oWZdGzJAgnJblAaKi8fgcS6zGD9RWY4
         zYuA==
X-Forwarded-Encrypted: i=1; AL+hErFMrhHmSBm3BsXBFmEUw7kZ8c334AWeahNUFMIIhusSvV8hJbPowJSqg0X5e6ZJTy0Nd0twhB38rYvs8hssAg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9CudTV7TdUT9ircSX5KtOQXri9nvuamDr7zkzVUWoBzqsUMUu1
	A1dTEqYUryDHOjQSBtDmwblpzLZ1a27O1mLtW6C6hAihq2C9Jv0OQSN3QADpmodmtZbtiA5rga+
	PmgqSTAq7OBR9wnEYh/S5tg1IGZWH9/B6KKhIaHqscw==
X-Gm-Gg: AZFdTZeT5uBQjxC1BynBkNRXr/NCcbfmnedo+GYYfc/aoZkxAIi6imWdAGJpUMgPGBI
	ZHg5jg3UByWHPMi83pEhM0dPnRCIH/vrjRAr4r7pUDYKnzUnu+F8SwiJFfNpxpEubElTnKGIXF2
	ZFx10brK0TePo22O71rdq1uH5sQ6qNnnBT4+6jg5dXhrbhRe9s8NhtODrZ3m1U8ucWj5+EFE7UI
	iPx63HA3qV2jYTcoCfS7nh2NbF9nbXoazIKQMUB5llJsoc1hNz+BfQRBWBkSzESakaxEIT/iGTd
	PmCYYztw7nedzmrHKBqqcVkiuSj21GRFLxvMJwytVKcDHMS2s+Msz9pL6L5YKQzqoEOKFkYxv/w
	eEi6Yz/X67PgMvKry9oxIVAJkuOHfrpxpU28+cxoXfTpNO38eOn73Js3X7APeiZ7Z2Z04
X-Received: by 2002:a17:907:3f9a:b0:c52:5646:aea2 with SMTP id
 a640c23a62f3a-c5261a3b3d3mr129569966b.7.1796392734391; Fri, 04 Dec 2026
 05:58:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-rk3576-phys-v1-0-6382cd14e3dc@flipper.net>
 <Cu3H0uEZRa63R-pg_rJRCw@sntech.de> <CAKTNdwG470DfHBHOxsDs=dtoYT6_DHCEnYLuq9s1PmHn5mOKiw@mail.gmail.com>
 <AXdsrwhBTt6858K1mivVWA@sntech.de>
In-Reply-To: <AXdsrwhBTt6858K1mivVWA@sntech.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 17:58:43 +0400
X-Gm-Features: Aa3M54qX7g9W1O7WvTjClNIvWv8G7Lw6CaT-_pZpx28hfQIMlFmKAV-4pXIpTJU
Message-ID: <CAKTNdwE6qYhyXkpMUV9U04X28Cbb3j6PR1nx3a-vZYq6Vo+jog@mail.gmail.com>
Subject: Re: [PATCH 0/7] arm64: dts: rockchip: Updates to RGMII PHYs on Sige5
 and NanoPi M5
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, John Clark <inindev@gmail.com>, 
	Detlev Casanova <detlev.casanova@collabora.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_055907_872250_7D4F1F27 
X-CRM114-Status: GOOD (  21.36  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCA1OjQ44oCvUE0gSGVpa28gU3TDvGJuZXIgPGhlaWtvQHNu
dGVjaC5kZT4gd3JvdGU6Cj4KPiBIZXkgQWxleGV5LAo+Cj4gQW0gRG9ubmVyc3RhZywgMy4gRGV6
ZW1iZXIgMjAyNiwgMTU6NTQ6MTcgTWl0dGVsZXVyb3DDpGlzY2hlIE5vcm1hbHplaXQgc2Nocmll
YiBBbGV4ZXkgQ2hhcmtvdjoKPiA+IE9uIFRodSwgTm92IDI2LCAyMDI2IGF0IDI6MDjigK9BTSBI
ZWlrbyBTdMO8Ym5lciA8aGVpa29Ac250ZWNoLmRlPiB3cm90ZToKPiA+ID4gQW0gTWl0dHdvY2gs
IDI1LiBOb3ZlbWJlciAyMDI2LCAyMjo1ODowOSBNaXR0ZWxldXJvcMOkaXNjaGUgTm9ybWFsemVp
dCBzY2hyaWViIEFsZXhleSBDaGFya292Ogo+ID4gPiA+IE9uIFRodSwgTm92IDI2LCAyMDI2IGF0
IDEyOjIx4oCvQU0gSGVpa28gU3R1ZWJuZXIgPGhlaWtvQHNudGVjaC5kZT4gd3JvdGU6Cj4gPiA+
ID4gPgo+ID4gPiA+ID4KPiA+ID4gPiA+IE9uIEZyaSwgMjAgTm92IDIwMjYgMTQ6NDg6MDggKzA0
MDAsIEFsZXhleSBDaGFya292IHdyb3RlOgo+ID4gPiA+ID4gPiBCb3RoIEFybVNvTSBTaWdlNSBh
bmQgTmFub1BpIE01IGJvYXJkcyB1c2UgdGhlIHNhbWUgUmVhbHRlayBSR01JSSBQSFlzCj4gPiA+
ID4gPiA+IHdoaWNoIGN1cnJlbnRseSBzaGFyZSBhbiBpc3N1ZSBwcmV2ZW50aW5nIHRoZW0gZnJv
bSBlbnVtZXJhdGlvbiB1bmxlc3MgYW4KPiA+ID4gPiA+ID4gZWFybGllciBib290IHN0YWdlIGxl
ZnQgdGhlbSBvdXQgb2YgcmVzZXQ6IGF0IHBvd2VyLW9uLCB0aGVpciByZXNldCBsaW5lcwo+ID4g
PiA+ID4gPiBhcmUgYXNzZXJ0ZWQsIHNvIHRoZXkgY2Fubm90IGFuc3dlciBhbiBNRElPIHByb2Jl
LiBVbnRpbCB0aGV5IGFuc3dlciwgdGhlCj4gPiA+ID4gPiA+IE9TIGNhbm5vdCBsb29rIHVwIHRo
ZSBJRCB0byBtYXRjaCBhIGRyaXZlci4gQW5kIHVudGlsIHRoZSBPUyBoYXMgYSBkcml2ZXIsCj4g
PiA+ID4gPiA+IG5vdGhpbmcgcmVsZWFzZXMgdGhlaXIgcmVzZXQgbGluZS4KPiA+ID4gPiA+ID4K
PiA+ID4gPiA+ID4gWy4uLl0KPiA+ID4gPiA+Cj4gPiA+ID4gPiBBcHBsaWVkLCB0aGFua3MhCj4g
PiA+ID4gPgo+ID4gPiA+ID4gWzEvN10gYXJtNjQ6IGR0czogcm9ja2NoaXA6IERlc2NyaWJlIE5h
bm9QaSBNNSBFdGhlcm5ldCBQSFlzIGJ5IHRoZWlyIElECj4gPiA+ID4gPiAgICAgICBjb21taXQ6
IDY5M2UwYzRmMDAzODlhMDk3ZDcxMDU3N2VkNWMyNGM0YWMzZjc1YTcKPiA+ID4gPiA+IFsyLzdd
IGFybTY0OiBkdHM6IHJvY2tjaGlwOiBEZXNjcmliZSBTaWdlNSBFdGhlcm5ldCBQSFlzIGJ5IHRo
ZWlyIElECj4gPiA+ID4gPiAgICAgICBjb21taXQ6IDVkODM5YWQ5NTUzZjkwYzcyNzE1N2M0NTQ3
MWE5MTFmNjRjZDA2N2EKPiA+ID4gPiA+IFszLzddIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBEcm9w
IE5hbm9QaSBNNSBQSFkgcmVmZXJlbmNlIGNsb2Nrcwo+ID4gPiA+ID4gICAgICAgY29tbWl0OiA5
YzgzYjUzZTZjODU4YTlhOGYwMGNhODJlY2QxZjQ2ZDJkNzIzYjcwCj4gPiA+ID4gPiBbNC83XSBh
cm02NDogZHRzOiByb2NrY2hpcDogRW5hYmxlIEFMRFBTIG9uIE5hbm9QaSBNNSBFdGhlcm5ldCBQ
SFlzCj4gPiA+ID4gPiAgICAgICBjb21taXQ6IDYyMGFkNWIwOWJlYzVhYmQ4M2QzNWJmMjNjMWFm
MWZiNjhlZWQ4MGIKPiA+ID4gPiA+IFs1LzddIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBFbmFibGUg
QUxEUFMgb24gU2lnZTUgRXRoZXJuZXQgUEhZcwo+ID4gPiA+ID4gICAgICAgY29tbWl0OiBlNDhm
MWQzMDRmN2I2OWI0N2M2Zjk4YjcwMWFhNmY4Yzg0ZmZiYjlhCj4gPiA+ID4gPiBbNi83XSBhcm02
NDogZHRzOiByb2NrY2hpcDogU2hvcnRlbiBOYW5vUGkgTTUgRXRoZXJuZXQgUEhZIHJlc2V0IHRv
IGRhdGFzaGVldCB0aW1pbmcKPiA+ID4gPiA+ICAgICAgIGNvbW1pdDogNWVmYWI5ZTdjMjg0NDhm
NjAzNWU3MjE2MjU1ZjdiNzZiMjhmZjk3Ygo+ID4gPiA+ID4gWzcvN10gYXJtNjQ6IGR0czogcm9j
a2NoaXA6IFNob3J0ZW4gU2lnZTUgRXRoZXJuZXQgUEhZIHJlc2V0IHRvIGRhdGFzaGVldCB0aW1p
bmcKPiA+ID4gPiA+ICAgICAgIGNvbW1pdDogYTJhMzkwZTdmYTllNzNmZjA3ZDJhOWZjMDAyMTE0
ZTI5OTQ4MzIwMgo+ID4gPiA+Cj4gPiA+ID4gV291bGQgeW91IG1pbmQgZHJvcHBpbmcgdGhlIGxh
c3QgdHdvIHBhdGNoZXMgaGVyZT8gU2FzaGlrbyBwb2ludGVkIG91dAo+ID4gPiA+IHRoYXQgYSBs
YXRlciByZXZpc2lvbiBvZiB0aGUgZGF0YXNoZWV0IHByZXNjcmliZXMgbG9uZ2VyIHJlc2V0IHRp
bWluZ3MKPiA+ID4gPiB2cy4gdGhvc2UgaW4gdGhlIHJldmlzaW9uIEkgaGFkLCBhbmQgd2l0aCB0
aG9zZSBpbiBtaW5kIGl0J3Mgbm90IHdvcnRoCj4gPiA+ID4gdGhlIGNodXJuLgo+ID4gPiA+Cj4g
PiA+ID4gVGhlIHJlc3Qgc2hvdWxkIGJlIGZpbmUuCj4gPiA+Cj4gPiA+IEkndmUgbm93IGRyb3Bw
ZWQKPiA+ID4gYTJhMzkwZTdmYTllIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBTaG9ydGVuIFNpZ2U1
IEV0aGVybmV0IFBIWSByZXNldCB0byBkYXRhc2hlZXQgdGltaW5nCj4gPiA+IDVlZmFiOWU3YzI4
NCBhcm02NDogZHRzOiByb2NrY2hpcDogU2hvcnRlbiBOYW5vUGkgTTUgRXRoZXJuZXQgUEhZIHJl
c2V0IHRvIGRhdGFzaGVldCB0aW1pbmcKPiA+ID4KPiA+ID4gZm9yY2UtcHVzaGVkIHRoZSBicmFu
Y2ggYW5kIHJlLWNyZWF0ZWQgbXkgZm9yLW5leHQgYnJhbmNoLCBzbyB0aGV5Cj4gPiA+IHNob3Vs
ZCBiZSBnb25lIG5vdyA6LSkKPiA+Cj4gPiBTb3JyeSBmb3IgdGhlIGJhY2sgYW5kIGZvcnRoIGhl
cmUuIEkndmUganVzdCBydW4gaW50byBhIFNpZ2U1IGJvYXJkCj4gPiB3aGljaCBjYXJyaWVzIE1v
dG9yY29tbSBQSFlzIGluc3RlYWQgb2YgUmVhbHRlaywgc28gcGF0Y2ggMiBicmVha3MgaXRzCj4g
PiBFdGhlcm5ldCBjb25uZWN0aW9uLiBJdCdzIHJldmlzaW9uIDEuMyBhbmQgdGhlIHNjaGVtYXRp
YyBzdGlsbCBuYW1lcwo+ID4gUlRMODIxMUYtQ0cgKGxpa2UgdGhlIG9uZSBJIGhhdmUgb24gbXkg
Im1haW4iIFNpZ2U1KSwgYnV0IGFwcGFyZW50bHkKPiA+IEFybVNvTSBzd2FwcyB0aGVtIHJhbmRv
bWx5Lgo+ID4KPiA+IENvdWxkIHlvdSBwbGVhc2UgZHJvcCAiWzIvN10gYXJtNjQ6IGR0czogcm9j
a2NoaXA6IERlc2NyaWJlIFNpZ2U1Cj4gPiBFdGhlcm5ldCBQSFlzIGJ5IHRoZWlyIElEIiBhbmQg
Ils1LzddIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBFbmFibGUKPiA+IEFMRFBTIG9uIFNpZ2U1IEV0
aGVybmV0IFBIWXMiLCB0b28/Cj4KPiBkcm9wcGVkIG5vdy4gSG9wZWZ1bGx5IHRoYXQnbGwgYmUg
dGhlIGxhc3QgY2hhbmdlcyA6LSkKCkZpbmdlcnMgY3Jvc3NlZCwgdG91Y2hpbmcgd29vZCBhbmQg
ZG9pbmcgYWxsIHNvcnRzIG9mIHBhZ2FuIHJpdHVhbHMgdG8KbWFrZSBpdCBzbyEgVGhhbmtzIGEg
bG90IEhlaWtvIQoKQmVzdCByZWdhcmRzLApBbGV4ZXkKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51
eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
