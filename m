Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5AB606A33B
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 17:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y36CSKO6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LPhJKj/u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=93kU+CMZT6EU0twcisxLioOkhxnC5wSbJG+bDqW/syI=; b=y36CSKO6Ze4DWb5zfxdIKrRh6f
	VK6VtJvRCgWo1ncdJW8qwqEf4y6a5B/PKYpq9a5Az+2FFn4sYMvNi5upDLJ+n7psUnCXHU2IakYqV
	aT0RujqWXwKYfZIxSwWa0i3Ac5rnyee2DrTCWQdjJuVuIttlXATKqn2zVBBvD0wbh20MlEnvZreq8
	LVXi2aAPSz1ypGWY1RSZqni5sxT0AeECYvjiNkmGRGEYR2n+t5jecT7N70CVYG9Dd4ntjE2lBKPUP
	1HAUnqv+CSrNn9dpdEp8LS+rZXqjbAZyWIj5rf8FeRKXrbFC/DDTheHic+tBvanV9OzNme6aAMPuU
	tri1sgGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLbd-0000000Cs8q-2kgq;
	Wed, 09 Dec 2026 17:37:29 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLba-0000000Cs84-0wVS
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 17:37:28 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cdece95eca4so538599a12.1
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 09:37:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796837845; cv=none;
        d=google.com; s=arc-20260327;
        b=sCwJgyMKzOV7sVCQTuujavs0YobY30oBUHmj5v83zz5CI0gl1mvdcQ+F/CeRwqUH1d
         bkyv17uUNpjjP5c2St//syalI2/Quyk8SAXAKD7Xsd7oicoe/S/sNcJoCe1gWTNB+Z9s
         AppJNGzqGZAL0hfGQnqRGK9/PRi9d2NeKnK4UG3gxSV1mvBP7zNoVv3wb1RbvdILgaNX
         CKPLHdoPfs5eW4vLXPWaXofGiLmXOmYpH3FMJbl7qclNX7Mf2mJHvRRf6iScd3RIvQZd
         +Wgr+Y+cUaodYVasX0T35dlKBzQwzRPycY8AwQiGnYaHMuvCV2DrsfY1QlToMBMR2zt+
         z7hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=;
        fh=isMOZI1qPGsacpabZmffoKeEkBZ8kNgNbVgdeu0jPgw=;
        b=JPurm5cE2kYqWEdkA1ydXFVdTIcRDVvXXbOepczIo2SHcbsQJcYv9Xr1s1e1rxLccQ
         rR3ChfZ3ZdxqK2VBMXZnGtnCdS5/98m802doka/6ZoF8/lQweNAJng2I2SBD4uzNuZJX
         Kle5J+irznDEvd2dkzZpoG/z++mrAV83M8aOXnY07C9cmSQVKd7h36A+mYzjf8RssLtZ
         4dxGyWyprKsE90OkzAxtPAI12Bh86z3RQNTIDGHKBuzEz/NkyjQgbZW6XUBG6tEffh5N
         fPLmahP090FcQ1yM+V00dzGjkDJJjkp+HpYwBFa2XadA7U6l2kB5Bz6dq2k7L8SKnA3E
         F9Lw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837845; x=1797442645; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=;
        b=LPhJKj/up6TkYz3TtHCGvzollUJeJMQPDICDFS4nOwJ8U0XlDbnXMBzpOGjaMIE3uE
         hXNkPlxYOE+A6sJQh4bKPDg1sjBrHvwbI1uNTItuO+jAFrfh+56jr1fKZHlCUOGpHn3s
         gAe6dFX0z1F+ovpwv0izl6NettdxdP0h4WYTVAL7dYhk4TpimlgZ10/vyvMJ+pCt8zb6
         kZC8KEMH5WAxJLswiZwnCseica4JTGids04aYYlT6P0/nuU0H3RS8m9IiVrdEV6xVKDf
         ncM/yJCKhcCXZT9eAU+hKXiCxTWQzQUn9qlqIEurjl0GmGcGJ9KHNF4JnGwy/y2NVi8S
         H6QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837845; x=1797442645;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=;
        b=cHbrp5uhzs0hckiVNvokU8hQn35QEh7R+SkJwSx38j1aE+xfyf6bLQ5Obs3GxYPpdC
         TDa617rTTwb8JCKIQVQb3HL790cZ54oV3SfbeI/jECSVXZ/IuEXYZKLbSem3T9PjlJu1
         fSCmnDXByHoARjmvA2WQjKY2b6aMZ9Gzzf7NKPTPrL7YHf09qc/x6MWjyfwX8LTjckGF
         zam3LInM4Mji6dys48/vjCbapHvlD9LKsOfGBXg4VIr1h6mTHo3WIrztarepMN3jTL+0
         t+ZasAaqN+0QKf8cJE1gmVRRZ4ZItw0x7UYQkyO4szFAHToSXhsGKmTjY+Re0VZYh5aL
         qbFg==
X-Forwarded-Encrypted: i=1; AL+hErFfmi1n6LmNQWtGDnMxwgTzGSJ27SuICDe1ScF4egt+oJ0oI2yp47LTZyRu7hCHoDgYuPgDd6tgmILn4GRfzQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/sYwQCg5lmDTM+iZG5XjcYc91mypRpDcKzIb5rprZGbCDQAQs/
	OOW5a/aJr8/yPwD0o9/3eIz/QUWrSmtaRjP79NyxlsZbTPSoZwllX1+LUZ/kgxm8vYLePXSx+Dm
	cHSSFXMzzgJE/Xt6YO8459CAB7/D3Rm4=
X-Gm-Gg: AZFdTZe9wd/Tk9jU1G9fw687zzsMM+qFWq71yfe4/pnrXgbwBZ0reExN5IvreHT5A0/
	jdPnmWDEmemcbX6EkTrfheZTFqZgKYs4Pzewa9tTYbUtHPLQO30cTTxh/u3frqLlLMd71q/rJqi
	9z+4Ie9Eie6UuJeBlft1Y37V7ZMmBs1CccJ2mvTG3iksCYBRIc4gMEZu1otA2Q+b5wa7qssOA9B
	A7q108NY9ZVadeDwNnscOsD11VQJ9ZBwGJoLLfH04GTD2je+ZhABWmSdAKpWWXNMOvHPIr9lCtG
	CXd/Spjeg+h3Izjjn2ZLA2hVLr87g5QJXUzLFpOo8WTuOgaJtd/jdgPsHHuQZt4/Grl51digBCc
	zgK4wA/xZb889Wvy5c41q/c/hu09r1jC1a227QEqVDjapXEUHXE9C5sjpOb0pagKZ95Mul2LFfA
	UbkZ0NulEJHPqWYy88dTqyG90k7Znpw801dHcc9/kCHTs11zylMmqlwwu+bn13YXHgvEqTrrU3y
	qtQs1hTEbr0qhdpwLJCWZ4isqoVUFd9CpGuwIM=
X-Received: by 2002:a05:6a21:a4c9:b0:3eb:37a7:12a2 with SMTP id
 adf61e73a8af0-41c5aefec32mr3754308637.33.1796837845394; Wed, 09 Dec 2026
 09:37:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
 <pog4hyl6QQitKUftOCKfUw@sntech.de> <CABjd4YzgB20ZVu_XcYd=sYgx37nYCUb_68ucZFmd0AvnfL69Bg@mail.gmail.com>
In-Reply-To: <CABjd4YzgB20ZVu_XcYd=sYgx37nYCUb_68ucZFmd0AvnfL69Bg@mail.gmail.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 9 Dec 2026 18:37:12 +0100
X-Gm-Features: Aa3M54o8dM1owTjEMi1HdhiJSIU5A7PnyBMN6-dDZsZPAeqMTHOC0txFjoJSDHo
Message-ID: <CAPSPb=tzHx2=n-EcrwE_+-B6kYFLe1g05wzVF5G67hgc77oGsA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
To: Alexey Charkov <alchark@gmail.com>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Viktor Oreshkin <imselfish@stek29.rocks>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_093726_266361_634F70BF 
X-CRM114-Status: GOOD (  26.04  )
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

SGkgQWxleGV5LAoKT24gV2VkLCA5IERlYyAyMDI2IGF0IDE1OjUwLCBBbGV4ZXkgQ2hhcmtvdiA8
YWxjaGFya0BnbWFpbC5jb20+IHdyb3RlOgo+Cj4gT24gV2VkLCBEZWMgOSwgMjAyNiBhdCA2OjM2
4oCvUE0gSGVpa28gU3TDvGJuZXIgPGhlaWtvQHNudGVjaC5kZT4gd3JvdGU6Cj4gPgo+ID4gQW0g
TW9udGFnLCA3LiBEZXplbWJlciAyMDI2LCAyMjo1NzoxNSBNaXR0ZWxldXJvcMOkaXNjaGUgTm9y
bWFsemVpdCBzY2hyaWViIEpvYWNoaW0gRWFzdHdvb2QgdmlhIEI0IFJlbGF5Ogo+ID4gPiBGcm9t
OiBKb2FjaGltIEVhc3R3b29kIDxqb2FjaGltLmVhc3R3b29kQGdtYWlsLmNvbT4KPiA+ID4KPiA+
ID4gRml4IEhETUkgRURJRCByZWFkaW5nIGJ5IGVuYWJsaW5nIHB1bGwtdXBzIG9uIEREQyBTQ0wg
YW5kIFNEQSBwaW5zLiBXaXRoCj4gPiA+IHB1bGwtdXBzIGVuYWJsZWQgcmVhZGluZyBFRElEIHdv
cmtzIGZpbmUgb24gdHdvIHRlc3RlZCBUVnMuIEV4YWN0bHkgd2h5Cj4gPiA+IHRoaXMgaXMgbmVj
ZXNzYXJ5IGZvciB0aGlzIGJvYXJkIGlzIG5vdCBrbm93bi4gQnV0IHRoZXJlIG11c3QgYmUgc29t
ZQo+ID4gPiBraW5kYSBkZXNpZ24gZmxhdy4KPiA+ID4KPiA+ID4gRml4ZXM6IGI1Mzg2NDgxMWIz
NSAoImFybTY0OiBkdHM6IHJvY2tjaGlwOiBBZGQgSDk2IE1heCBWNTggVFYgQm94IGJhc2VkIG9u
IFJLMzU4OCBTb0MiKQo+ID4gPiBTdWdnZXN0ZWQtYnk6IFZpa3RvciBPcmVzaGtpbiA8aW1zZWxm
aXNoQHN0ZWsyOS5yb2Nrcz4KPiA+ID4gU2lnbmVkLW9mZi1ieTogSm9hY2hpbSBFYXN0d29vZCA8
am9hY2hpbS5lYXN0d29vZEBnbWFpbC5jb20+Cj4gPiA+IC0tLQo+ID4gPiAgYXJjaC9hcm02NC9i
b290L2R0cy9yb2NrY2hpcC9yazM1ODgtaDk2LW1heC12NTguZHRzIHwgOCArKysrKysrKwo+ID4g
PiAgMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKQo+ID4gPgo+ID4gPiBkaWZmIC0tZ2l0
IGEvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtaDk2LW1heC12NTguZHRzIGIv
YXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtaDk2LW1heC12NTguZHRzCj4gPiA+
IGluZGV4IGU4NjlmN2VjZjkzY2UuLjg4MzNkMDQ0ODBkYTUgMTAwNjQ0Cj4gPiA+IC0tLSBhL2Fy
Y2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LWg5Ni1tYXgtdjU4LmR0cwo+ID4gPiAr
KysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1oOTYtbWF4LXY1OC5kdHMK
PiA+ID4gQEAgLTM0OCw2ICszNDgsMTQgQEAgaGRtaSB7Cj4gPiA+ICAgICAgICAgICAgICAgaGRt
aTBfdHhfb25faDogaGRtaTAtdHgtb24taCB7Cj4gPiA+ICAgICAgICAgICAgICAgICAgICAgICBy
b2NrY2hpcCxwaW5zID0gPDQgUktfUEIxIFJLX0ZVTkNfR1BJTyAmcGNmZ19wdWxsX25vbmU+Owo+
ID4gPiAgICAgICAgICAgICAgIH07Cj4gPiA+ICsKPiA+ID4gKyAgICAgICAgICAgICBoZG1pbTBf
dHgwX3NjbDogaGRtaW0wLXR4MC1zY2wgewo+ID4gPiArICAgICAgICAgICAgICAgICAgICAgcm9j
a2NoaXAscGlucyA9IDw0IFJLX1BCNyA1ICZwY2ZnX3B1bGxfdXBfZHJ2X2xldmVsXzU+Owo+ID4g
PiArICAgICAgICAgICAgIH07Cj4gPiA+ICsKPiA+ID4gKyAgICAgICAgICAgICBoZG1pbTBfdHgw
X3NkYTogaGRtaW0wLXR4MC1zZGEgewo+ID4gPiArICAgICAgICAgICAgICAgICAgICAgcm9ja2No
aXAscGlucyA9IDw0IFJLX1BDMCA1ICZwY2ZnX3B1bGxfdXBfZHJ2X2xldmVsXzE+Owo+ID4gPiAr
ICAgICAgICAgICAgIH07Cj4gPgo+ID4gaG1tLCBub3Qgc3VyZSBpZiB0aGF0IHdvbid0IGNhdXNl
IHByb2JsZW1zIGRvd24gdGhlIHJvYWQuIFdpdGggdGhpcyBjaGFuZ2UsCj4gPiB0aGUgYm9hcmQg
aGFzIHR3byBkZWZpbml0aW9ucyBoZXJlIGFuZCBpbiByazM1ODgtYmFzZS1waW5jdHJsLmR0c2kg
Lgo+ID4KPiA+IEFuZCBpZiBmb3Igd2hhdGV2ZXIgcmVhc29uIHRoZSBub2RlLW5hbWUgaW4gdGhl
IHBpbmN0cmwuZHRzaSBjaGFuZ2VzLCBhbGwKPiA+IGhlbGwgYnJlYWtzIGxvb2tzIDstKSAuCj4g
Pgo+ID4gU28gSSdkIHRoaW5rIHRoZSBwaW5jdHJsIG92ZXJyaWRlIHNob3VsZCBkbyBpdCB2aWEK
PiA+Cj4gPiAmaGRtaW0wX3R4MF9zY2wgewo+ID4gICAgICAgICByb2NrY2hpcCxwaW5zID0gPDQg
UktfUEI3IDUgJnBjZmdfcHVsbF91cF9kcnZfbGV2ZWxfNT47Cj4gPiB9Owo+ID4KPiA+ICZoZG1p
bTBfdHgwX3NkYSB7Cj4gPiAgICAgICAgIHJvY2tjaGlwLHBpbnMgPSA8NCBSS19QQzAgNSAmcGNm
Z19wdWxsX3VwX2Rydl9sZXZlbF8xPjsKPiA+IH07Cj4gPgo+ID4gdG8gcHJldmVudCBhbnkgc3Vj
aCBjb25mbGljdHMuCj4KPiBJJ20gYWxzbyB3b25kZXJpbmcgaWYgdGhlIGRyaXZlIHN0cmVuZ3Ro
IG92ZXJyaWRlcyBhcmUgd2FycmFudGVkLiBUb28KPiBzdHJvbmcgZHJpdmUgb24gYW4gSTJDIGJ1
cyBvbmNlIGNhdXNlZCBleHRyYSByaW5naW5nIGFuZCBzcHVyaW91cwo+IGVkZ2VzIGZvciBtZSBv
biBhIGRpZmZlcmVudCBSSyBib2FyZCwgd2hpY2ggaXMgcHJldHR5IGhhcmQgdG8gY2F0Y2gKPiB3
aXRob3V0IGEgc2NvcGUsIHNwZWNzIGFuZCBsb3RzIG9mIHBhdGllbmNlLgoKVGhlIGRyaXZlIHN0
cmVuZ3RoIGlzIG5vdCBjaGFuZ2VkLiBBbGwgUkszNTg4IGJvYXJkcyB1c2UgZHJpdmUgbGV2ZWwK
NSBhbmQgMyBvbiBzY2wgYW5kIHNkYSBvbiBoZG1pMCB0eC4gU2VlIGNvbW1pdCBhZjlmZWIwYjg1
ZjkyLgoKVGhlIG9ubHkgY2hhbmdlIGlzIGFkZGluZyBiaWFzIHB1bGwtdXAgYW5kIHJlbW92aW5n
IFNjaG1pdHQgdHJpZ2dlcgpvbiBpbnB1dCAod2hpY2ggSSB3aWxsIGFkZHJlc3MgaW4gdGhlIG5l
eHQgcGF0Y2gpLiBJIGRvdWJ0IGFkZGluZyBwdWxsLXVwcwp3aWxsIGNhdXNlIG90aGVyIHByb2Js
ZW1zIHRoYW4gYSBtaW5pbWFsIGhpZ2hlciBwb3dlciBjb25zdW1wdGlvbi4KCkV4YWN0bHkgd2hh
dCBpcyB3cm9uZyB3aXRoIHRoaXMgYm9hcmQgaXMgdW5rbm93biwgYnV0IEkgZ3Vlc3MgdGhleQpz
Y3Jld2VkIHVwIHRoZSBkZXNpZ24gb2YgdGhlIGxldmVsIGNvbnZlcnRlciBiZXR3ZWVuIHRoZSBT
b0MgYW5kCnRoZSBIRE1JIGNvbm5lY3Rvci4gVXNpbmcgYSBzY29wZSB0byBsb29rIGF0IHRoZSBi
dXMgd291bGQgYmUKaW50ZXJlc3RpbmcsIGJ1dCBub3Qgc3VyZSBpZiBJIGhhdmUgdGhlIHRpbWUg
dG8gZG8gc28uCgpiZXN0IHJlZ2FyZHMsCkpvYWNoaW0gRWFzdHdvb2QKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcg
bGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
