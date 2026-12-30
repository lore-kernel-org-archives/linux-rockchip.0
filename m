Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C6F606A687
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 19:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i+C6MdAe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dmxFJ5ER
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LvaPS/pjKny7ITXRxru1DwaE6M8tpq4fZsqbOuJgsjo=; b=i+C6MdAeBUx3PZxSt/XsIU9waF
	h8bTX6pqD7/uI/Q0gKnho5cE80MVeNBVxBnn9f4exnKhOsF4ItUr4tTRSoGXY97WwMNZkEzW6WWkh
	1xfdqmaNYoSdfcefAWKegBr4H2Bzk08qB3PKruhPROOmO6iYAVRS1TEpIT6aM3xYzky/y5OQlhPn6
	JREvq4dk9IkcNpSJVLyLyzENNOCdgJSLOHo8Buwy/dK1TKSFAVT7LIyqj0kPmS6iGMysJVzM+5jB+
	Wsss1PogOiIcj6xNp6iDEZ08xsfYXF70sO8IF0tJ5SKYGHccSyYJWoLweFkEFM7d9Phsu2Z3g1wEe
	gIp3lshA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizL9-00000006HxJ-2YmI;
	Wed, 30 Dec 2026 19:28:03 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizL6-00000006HvY-0Xk5
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 19:28:02 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4f15e363f36so3650957f8f.2
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 11:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798658878; x=1799263678; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=dmxFJ5EReMQsXEiucLOIyUgjT+LRmgdc0Kig+9pivE345Bwf7DAgxPQ/cvW//M2vMF
         VTumT9v4yyRCrHx6haMmZ2tDZxiKom9rZcIkU4qVs81evt/nRts/EaotNhnI+41/+zjG
         nZsqak0A7VMHivAm65uqhQ78h+Eu5Z9+r8xo+v8AhaA78DMtQLyUtCKLaDKanpDsi9oE
         d9plOe40D5orWKGLtedGxBwwi5Dq6YeNoi3E01DP76YAam+USFoOtT3DFwIAXfFz/obH
         Sza9rv56/YQ0gpyuLRskklOSyy0J7Cc3Vp7/xliZ0FYLxkPbq7+PgHc+Avp4djf/uNdz
         VrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658878; x=1799263678;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=Hoq6VXZrX/LNi9JAUSsTfgoyVaw3O97vWL+Rj8i/WN0kqtrBPUWQoNEUhrr8RNoAOA
         MLiCL1vQDROYxgI8PAPACZrE32qMB4YuYxGn3Evdg+HchhRXXNOJpfK8dfuN/ofhF+UL
         beelZI6GxVD4ctm9NEYHGFOqQMHEK/nQLscuHyVXxwPmlV91+JbImBVxlu9FQz3nXwVQ
         nUFlqfkqT0r1Jed9kGyktmeMlRO7EkuJftz2r5Af3I/ZIahqbNNoaLiYWfsfY6T84aMB
         hNHqGXaAjHMsB6EDb98RCHChN4iYs0Ak9P5N7wtqvVK7KGZfv7l61SDsLJA53igqq1wz
         5yKw==
X-Forwarded-Encrypted: i=1; AL+hErEjhpdXvy9KhUFKh9vi/9eqfr6QlW5kBcxLVQKj0FauglNmw35Rmw3jW3zyKrnt0e8xE4toWPdzWO6PQAOVJg==@lists.infradead.org
X-Gm-Message-State: AB4q+uE0mI5bcjuLQ4utKkj6/3floXVX+34bN8V5/qs0UKt4yCALiIMi
	zqQBTCzjIBee0EjTUj1QfQ9eaOGuNVg2xcFb7962RUVhcjplPwO5++pF6fqskLeLHdI=
X-Gm-Gg: AZFdTZfxqV8EnykAMXfX3rzuxVJLm65XPOYMCiRLZVBQ9V+2v3EeOu2yIDcsq+ENIw5
	knc9+ylhEKitjNe2UFjMViVXXD1Xa5SzR8acOp3jMyQRSmh739Hh6Sqvv/ZnHboGDe9D6nSG1CA
	iYQqcnAjL0Dvp/V0BWQRX4pt9UE067jHooZ521Lexd6oRAQxZ09SS6iKaEmzOjY/6oQYHTRkC1s
	jjF/0TcauG7vEE66Rf1NEvBGBSlytGIX4TX5F+XdlWWV40K7jtbBLVtFdrf9blpTAtD5JaNSHz1
	ZrKHAfTG8liAqQ16l6K5g+D0/jmcfHVXtXwZF6Nep9LxvIVB9iWZ5MuHSfEXTy0PzbpirzZhyaI
	ZAqOZvxnOjSQ39mv4Ci492od/Zq+u3IIwvG2pJN+qCGaU/K1Hcq9Pd5WndJzBeIRaa7t8++x00T
	7D0BTAc6/CV9JQ1L4C/hNZ/1YvxPCoGu37YMsCxjT3xgVSxIWimuWETJEoSSlgckWKg1EPVrH7G
	bAAYpd3yjdwx7ytyXh6zNJ2nSnM6HxL9zZSQouaKGuOOg6xqFHzOL701c0+cfy4gFOHrHKHY1LK
	SLcAUZjggXlLcIs2NIy1OxWKuk1bpG0z5VQ614blTBgtzsDlbusyO7bAALVcEyLk3eBSdOCWN8K
	S1NE+Zhh3kRzSMm5V
X-Received: by 2002:a5d:5f51:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4f00dbfd874mr42982687f8f.24.1798658878276;
        Wed, 30 Dec 2026 11:27:58 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm20912066f8f.0.2026.12.30.11.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:27:57 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <875wwi4v6t.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
 <875wwi4v6t.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:27:56 +0100
Message-ID: <1ja4lmsh4z.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_112800_214041_044DF435 
X-CRM114-Status: GOOD (  15.49  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1IDI0IERlYyAyMDI2IGF0IDE1OjIwLCBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFs
QGJvb3RsaW4uY29tPiB3cm90ZToKCj4gT24gMTgvMTIvMjAyNiBhdCAyMDowNTowOSArMDEsIEpl
cm9tZSBCcnVuZXQgPGpicnVuZXRAYmF5bGlicmUuY29tPiB3cm90ZToKPgo+PiBjbGtfY2hhbmdl
X3JhdGUoKSBoYXMgaXRzIG93biBjb3B5IG9mIHRoZSBwYXJlbnQgc3dpdGNoIHNlcXVlbmNlIG9m
Cj4+IF9fY2xrX3NldF9wYXJlbnQoKS4gVGhpcyBjb3B5IGhhcyBubyBlcnJvciBoYW5kbGluZy4g
SWYgdGhlIGhhcmR3YXJlCj4+IHJlZnVzZXMgdGhlIHN3aXRjaCwgdGhlIGZyYW1ld29yayBjb250
aW51ZXMgYXMgaWYgdGhlIGNsb2NrIGhhcyB0aGUgbmV3Cj4+IHBhcmVudC4KPj4KPj4gVXNlIF9f
Y2xrX3NldF9wYXJlbnQoKSBpbiBjbGtfY2hhbmdlX3JhdGUoKS4gV2hlbiB0aGUgY2xvY2sgaGFz
Cj4+IHNldF9yYXRlX2FuZF9wYXJlbnQoKSwgX19jbGtfc2V0X3BhcmVudCgpIGNhbiBub3cgcHJv
Z3JhbSB0aGUgcmF0ZQo+PiB0b2dldGhlciB3aXRoIHRoZSBwYXJlbnQuCj4+Cj4+IElmIHRoZSBo
YXJkd2FyZSByZWZ1c2VzIHRoZSBzd2l0Y2gsIHRoZSBjbG9jayB0cmVlIG5vdyBrZWVwcyB0aGUg
b2xkCj4+IHBhcmVudCwgYXMgdGhlIGhhcmR3YXJlIGRvZXMuIGNsa19jaGFuZ2VfcmF0ZSgpIHN0
aWxsIGRvZXMgbm90IHJlcG9ydAo+PiB0aGUgZXJyb3IuCj4+Cj4+IEZpeGVzOiAzZmEyMjUyYjdh
NzggKCJjbGs6IEFkZCBzZXRfcmF0ZV9hbmRfcGFyZW50KCkgb3AiKQo+PiBTaWduZWQtb2ZmLWJ5
OiBKZXJvbWUgQnJ1bmV0IDxqYnJ1bmV0QGJheWxpYnJlLmNvbT4KPgo+IFJldmlld2VkLWJ5OiBN
aXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFsQGJvb3RsaW4uY29tPgo+Cj4gSSBkb24ndCBrbm93
IGlmIHlvdSBpbnRlbmQgdG8gcHJldmVudCB0aGVzZSBmaXhlcyB0byBiZSBiYWNrcG9ydGVkIG9y
Cj4gbm90PyBJZiB0aGF0J3MgdGhlIGNhc2UgSSB3b3VsZCByZWNvbW1lbmQgdG8gZXhwbGljaXRs
eSB0ZWxsIGl0IHdpdGggYQo+ICBDYzogc3RhYmxlLW5vLWF1dG9zZWwgdGFnIChJIGRvbid0IHJl
bWVtYmVyIHRoZSBleGFjdCBsaW5lIGZvcgo+ICB0aGF0KS4gSWYgeW91IGhvd2V2ZXIgZG8gaW50
ZW5kIHRvIHNlZSB0aGVtIGJhY2twb3J0ZWQsIGFuIGV4cGxpY2l0IHRhZwo+ICBtaWdodCBiZSBy
ZWxldmFudC4KCkdvb2QgcG9pbnQuIEkgZG9uJ3QgaW50ZW5kIHRvIGhhdmUgdGhpcyBvbmUgYmFj
a3BvcnRlZCwgbm9yIG1vc3Qgb2YgdGhlCm90aGVycy4gVGhleSBhcmUgYmVoYXZpb3IgY2hhbmdl
cyBmb3IgdGhpbmdzIHRoYXQgZG9lcyBub3Qgc2VlbSB0byBoYXZlCmJvdGhlcmVkIHRvbyBtYW55
IHBlb3BsZSBzbyBmYXIuIAoKPgo+IENoZWVycywKPiBNaXF1w6hsCj4KPiBfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IGxpbnV4LWFtbG9naWMgbWFpbGlu
ZyBsaXN0Cj4gbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCgotLSAKSmVyb21l
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1y
b2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlw
Cg==
