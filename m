Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFC8606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 15:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fwwKNtzF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=JKXEUm31
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ula/6QQNJ3BcIfbZqfYQ328EInU871b9W3C1MFE/Pkc=; b=fwwKNtzFxbrfqUsR9rpOEVhwcU
	slXGr/+mcU7HTD3G5mY7c8okCsJmzEnXdm1GPNjp2QGyHHq+Gw0HK6Tb2PUtSkfQj2SCAeAFT0whB
	fogh1up9+PiCNCQJ15ebmrFQt6e+cY5Q4M+Db+sxf8lRHex0JvFjjTBiC7gj1dvkdYzNUVrX9G60u
	Sqdigu8e6QKW8Z4FZNc6MvIQ9EakhCdcJtU6v/rk9YyLfjy8qvIlrOzY+Sm6oUgoMKIi99XC/g7Vw
	4a31oBq0RpSE3eRhbsxLXmY15yxxgZeWAsjS5Y/gwjDj+aoE0vboUXSqfuwf/SK9XZpgU9L8DnZKK
	NJmm/5tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaarB-00000006GIp-3kll;
	Mon, 07 Dec 2026 15:42:25 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaar8-00000006GHn-1rmb
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 15:42:24 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c5552e47aaaso168036166b.0
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 07:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796658140; x=1797262940; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=;
        b=JKXEUm31tC0UcqFDfnfYOwmuKDr3vDzUW7+fq1of/OsXJuXfq8ORnNP+FmFeGO74iZ
         EPS/StfpQQOtqsddc1lbcPlhPrO+HHbJVFM08rbUupZsZVXO6uUlYyLhIb1XpaBd6im1
         6Jb2MuFKIaXQbeMoff3ZjqvPwB8GNNn2RQwmghJl05qGTX9D7f96It/ka4jqJs5C/MP6
         IpcgDuiq//eoexKP+g1TPnBs86arruBuJbEkiVcsjT2T0x0ufBlCErYXz7Z2Yzi5x/1l
         y0YwLYcQb3Lxh9fM7bDIYYYjogxbIpyMAliwiAMZuF5DtjthWX8XMcNb/gq0kJo4Rr8a
         dnpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658140; x=1797262940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=;
        b=1duPx4fXBC62yyB/CFqXDj5nMjtLMTd/WzlYGfNB9HDgaEHAUuzceB37KMySC644A7
         MtXJBaGZnoq2lZCMz8tDtfjN3MCTiBxPiUYNMg4KuXGrHhiiqByGSbItobk5W+bVpWCf
         pOAf+T61NPEQs61mMZ4cUFpjMoHc15/sPM21NlcOgxf/pQH8j028azFYBD6WztJx6Pnu
         Z8tGB095puLtHdhWosJGd0jHN3o3ycfkMO7svV5sTVHuHoFAx1yXKG5+gPX9ttoczcVV
         RgdKfH4IEzYe2UDknicL4QpAC5xdo4352OV3+r2g+EHDUgMQ6jOyjUn7y0pKtww0ok5M
         lxtg==
X-Forwarded-Encrypted: i=1; AL+hErHL7v4zM+i+Ih1HEEbd923XLcw2lO0MKpWKTsc8pSLDUeF9S8SHJIs55MJcjBBFuikRPaayTwZJGu6yRzc2ww==@lists.infradead.org
X-Gm-Message-State: APuU4Z8hK6N16lcXwSS5f+xGSqRSX5HmCGzaZouNZTLpf/rBoIj//qwF
	jDXSCMCvaPz9c2wIT0kZkyUGo2NaZSaQGof4shW9tLSJojY/pOE3lx7tJxc0jqEqkQ==
X-Gm-Gg: AZFdTZcLzmV4r00AY0KbqOOsXuyjn1L001q1HW5JtSNHframGOrv6k4Xk5xNzfrTBBz
	d51dzr20jMFcJPDd/qIIvl1qSEI413USElo+k/OEro3GfBLAxkroTeLTQ9zyLw9zSOYDIJmgIYF
	F+7AuWXHvFeDy7Wr+r/3J7HnJUqHVrPxW+VMTKCZsUk0J6zsLnyphk9PIXSVoAhjZjTR7XuBD1m
	nAprLibmQjJXBaFqa4UHg/1Xksqs0wJQYCOVIAJW09B2P+rAV8W59CdzXydf+oZdKeqjpQK0poW
	IbJZ65OrA2gDrFoj/xE6zie24TH68GvgMQRUGVuEWEkdmBM95aSA1UiZFkQJh6E7Yv/NcrkUWLz
	fR332ra2nEKUDvggnekJFe310E8Hc243OnpS3/xGBX8wWM+5OtLw5YUEITthn1TOKeW3kmf5Dvj
	wlWA7Jxx2nY8J+CAwPWp+MaA9dfFzj3s/ZeKoYdj65/hlayTYsbBB8gkLpfLIQO1+ALpatnQk7E
	LH+UsafNOU1H3E+qziianIFwiYTaKtYgj4/f3G73btCmgi4DgtrPgRLc7FZKfi09qKNjRwnEe2+
	4ExoLIx5HM6hFlBxRUGd5PYFt5p8++CzvfSN/aS46JUpL6Aj214qTRhMS5UuY+7m/mW5DUkgKdL
	ZQCTERLOf3fZGdg9xyz3rA2vG5/dNMD4qSEf9E+eiFXeXporVwow7taVF31lkv8qkB66o1eUvTN
	1y
X-Received: by 2002:a17:907:3ea1:b0:c41:21ef:26ef with SMTP id a640c23a62f3a-c5262204ddemr647915166b.20.1796658140552;
        Mon, 07 Dec 2026 07:42:20 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:414c:d22b:ed46:6cc1? (2a02-a466-4d7a-0-414c-d22b-ed46-6cc1.fixed6.kpn.net. [2a02:a466:4d7a:0:414c:d22b:ed46:6cc1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64e0fcsm428765566b.82.2026.12.07.07.42.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:42:20 -0800 (PST)
Message-ID: <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
Date: Mon, 7 Dec 2026 16:42:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
 <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_074222_533847_EA812C99 
X-CRM114-Status: GOOD (  16.12  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU2hhd24sIHRoYW5rcyBmb3IgdGhlIHJldmlldy4KCk9uIDA3LzEyLzIwMjYgMTA6NDEsIFNo
YXduIExpbiB3cm90ZToKPiDlnKggMjAyNi8xMi8wNyDmmJ/mnJ/kuIAgMTozOCwgUmljYXJkbyBQ
YXJkaW5pIHZpYSBCNCBSZWxheSDlhpnpgZM6Cj4+IEZyb206IFJpY2FyZG8gUGFyZGluaSA8cmlj
YXJkb0BwYXJkaW5pLm5ldD4KPiAuLi4KPj4gKwo+PiArJnNkaGNpIHsKPj4gK8KgwqDCoCBidXMt
d2lkdGggPSA8OD47Cj4+ICvCoMKgwqAgbm8tc2Q7Cj4+ICvCoMKgwqAgbm8tc2RpbzsKPj4gK8Kg
wqDCoCBub24tcmVtb3ZhYmxlOwo+PiArwqDCoMKgIG1tYy1oczIwMC0xXzh2Owo+IAo+IFRoaXMg
aXMgcmVkdW5kYW50LCBhcyB0aGUgc2RoY2kgZHJpdmVyIGFscmVhZHkgcmVhZHMgdGhlIHN1cHBv
cnRlZCBidXMKPiBzcGVlZHMgZnJvbSB0aGUgY2FwYWJpbGl0eSByZWdpc3RlciwgZXhjZXB0IGZv
ciBIUzQwMC4KCkluZGVlZDsgdGhpcyB3YXMgbWVhbnQgYXMgYSAiSFM0MDAgZG9lc24ndCB3b3Jr
IiBtYXJrZXIgZnJvbSBhIHdoaWxlIGFnby4gCkkgZm9yZ290IGFib3V0IGl0IHVudGlsIHlvdXIg
cmV2aWV3LgpUaGUgdmVuZG9yIGtlcm5lbCAoNi4xLXJrcjcuMikgd29ya3Mgd2l0aCBIUzQwMC4K
ClNvIEkgaW52ZXN0aWdhdGVkIGEgYml0OyBpbiB0aGUgdmVuZG9yIGtlcm5lbCwgWWlmZW5nIFpo
YW8gKGluIGVkMDhkMDFlYzZhOTQpIApjaGFuZ2VkIHRoZSBSSzM1ODggSFM0MDAgVFggRExMIHRh
cCBmcm9tIDB4QSB0byAweDkuIApUaGF0IHdhcyBvbmx5IGEgZmV3IG1vbnRocyBiZWZvcmUgdGhl
IG1haW5saW5lIHBvcnQsIHdoaWNoIGhhcyAweEEgdG8gdGhpcyBkYXkuCgpJJ3ZlIGp1c3QgdGVz
dGVkLCBhbmQgb24gQmxhZGUgMywgSFM0MDAgd29ya3MgZmluZSB3aXRoIDB4OSBpbiBtYWlubGlu
ZS4KVW5mb3J0dW5hdGVseSwgdGhlIGRyaXZlciBpZ25vcmVzIHJvY2tjaGlwLHR4Y2xrLXRhcG51
bSBEVCBwcm9wZXJ0eSBmb3IgSFM0MDAuCgpEbyB5b3UgdGhpbmsgSSBzaG91bGQgc3VibWl0IGEg
c2VwYXJhdGUgbW1jIHNlcmllcyBmb3IgdGhvc2UgKDB4OSBieSBkZWZhdWx0LAphbGxvdyBmb3Ig
RFQgb3ZlcnJpZGUpPyBJIHN1c3BlY3QgaXQgbWlnaHQgaGVscCB3aXRoIG90aGVyIGJvYXJkcyB0
b28sIGVnLApBcm1iaWFuIGhhcyBkb3duZ3JhZGUtdG8tSFMyMDAgcGF0Y2hlcyBmb3IgUm9jayA1
QiBhbmQgSVRYLCBhbmQgSSB0aGluawpTZWJhc3RpYW4vQ29sbGFib3JhIGhhcyB0aGUgc2FtZSAo
YWRkZWQgaGltIHRvIENjOiBoZXJlKS4KCkVpdGhlciB3YXksIEknbGwgZHJvcCB0aGUgbW1jLWhz
MjAwLTFfOHYgZnJvbSB2Mi4KCj4gCj4+ICvCoMKgwqAgc3RhdHVzID0gIm9rYXkiOwo+PiArfTsK
Pj4gKwo+PiArJnNkbW1jIHsKPj4gK8KgwqDCoCBicm9rZW4tY2Q7Cj4gCj4gbm8gZGV0ZWN0IHBp
bj8KPiAKTWUgYW5kIEtldmluIFpodWFuZyBzcGVudCBzb21lIHRpbWUgb24gaXQsIGFzIEkga25l
dyB5b3UnZCBhc2suIApJIHRyaWVkIHRvIGV4cGxhaW4gaXQgb24gdGhlIGNvdmVyIHBhZ2U6Cgog
IFRoZSBtaWNyb1NEIHNsb3QgdXNlcyBicm9rZW4tY2QgKHBvbGxpbmcpIGFuZCBubyBjZC1ncGlv
cy4gVGhlCiAgc29ja2V0J3MgY2FyZCBkZXRlY3QgaXMgYSBzZXBhcmF0ZSBtZWNoYW5pY2FsIHNw
cmluZyBjb250YWN0LCBhbmQgaXQncwogIHVucmVsaWFibGUuIFRoZSBTRE1NQ19ERVRfTCB3aXJp
bmcgaXRzZWxmIGlzIGZpbmUgKEdQSU8wX0E0LCBleHRlcm5hbAogIDEwMEsgcHVsbC11cCwgWzFd
IHBhZ2UgMjQpLgoKV291bGQgeW91IHJhdGhlciBJIGFkZGVkIGEgY29tbWVudCB0byB0aGUgRFQs
IG9yIHRvIHRoZSBEVCBjb21taXQgbWVzc2FnZT8gCgpXZSd2ZSBhbHNvIGNvbnNpZGVyZWQgaW5j
bHVkaW5nIHRoZSBjZC1ncGlvcyArIHBpbmN0cmwgX3RvZ2V0aGVyXyB3aXRoCmJyb2tlbi1jZCwg
YnV0IHRoYXQgc2VlbWVkIHN0cmFuZ2UgKGFuZCB0aGUgZHJpdmVyIHdvdWxkIGlnbm9yZSBjZC1n
cGlvcwppZiBicm9rZW4tY2QgaXMgc2V0KS4KClRoYW5rcyBhZ2FpbiBmb3IgdGhlIHJldmlldywK
UmljYXJkbwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cm9ja2NoaXAK
