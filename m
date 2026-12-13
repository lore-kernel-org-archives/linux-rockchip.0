Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD715606A31D
	for <linux-rockchip@archiver.kernel.org>; Sun, 13 Dec 2026 14:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IAOOPI6K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=XpOpE7wb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:Subject:References:To:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q3POpnxbzr+H+aMUEJ7TH1nUCSYjOro/RorKCxDDxJ0=; b=IAOOPI6K98qDgb4cDXkkDmumAz
	sW2Bcjiv6ewxeFl+f9RVd7oRD9GDf7TPx3sSNUpJCZvhhM3dyXSz68JVYegamv4YpS831EEax7i/X
	FIDXZBId6gacwoIAdiZ/xEELf83DGQtNagpJhFSYDnc0Xz8qq36s2Wuqg1kM1XZILytHt8GDlbCsn
	BSZgr+ZXXfodzy/psIQT1HQ+Zgx9XoNpi+oBc+qyg6qnTObDp/aOLqskJ5jXMx/+krALZ7/bhCRRe
	kPdv8MlHORpDWaSfKDrA+rgeY4Zxc0IjwpEfJK7vqBp17Ye9dlX1Ou0Hu4oAdbdfsTXLQoPm8WOub
	s4g7CvZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckAp-000000053YO-0zvG;
	Sun, 13 Dec 2026 14:03:35 +0000
Received: from mout.web.de ([212.227.17.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckAm-000000053Wk-2V8M
	for linux-rockchip@lists.infradead.org;
	Sun, 13 Dec 2026 14:03:34 +0000
DKIM2-Signature: i=1; m=1; t=1797170611;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:Foq/INCwR8iXFQ8BfRhZxDFM0RuO
   pMLYU7oSFqmLT7ZJ3pXAKZkw8Z695cUPHxfJCgHYMKhNLmCYx3GyY19kpp609E+dcYUl8csejk+
   XRGldnzyZWH/ZPUbs0xCnUUG32W6cJmV9zTeTb4yWG+YRZC5fvvMGWalmrihYWCA/GA8YhFPtIP
   Uh72K6oF5y/ot9Nhi4NpYsJUJU4uoONZ3hhFnHthrtVK1JId0Ws+lDxAW9ScA+ma41d1HwHTBiY
   HSvxt3VbqQF33pFnXTZxLLPlP/ubWRyrJsdgamyFYnrpT+Rtb320yWMBhracClkZVu+e5BuFze2
   qtWi5MStPZIajA==;
Message-Instance: m=1;
 h=sha256:
   XZrrgYYjqR7GPtLWJ+cWDO5two6z+Eu016do/e6KOwc=:
   od350Dge7wFebuWeylpj5G+f+dPdg0m9AyZ8JfCC3mA=,
  sha512:
   gjdIJNsuL/CtdaQvcatQln/GseqhFMS+pGXQ7zapkIdIAmHdf9L+5jwtjVLg7W9pg6lUEEEWFJILv3OD5QHkug==:
   sN+16TQZzjI6r6CjcOqmVhWOv78qAqd0/t7677FGT9Sr1T8sMpDOXmfc5nYqXHIST+qcCYNeJGeU8SoZ4djUtg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797170596; x=1797775396; i=markus.elfring@web.de;
	bh=CX2NkP6YNgAkH8/A0N8fTCU6Ixe/U2FoNftC49mauuo=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=XpOpE7wbHVe9AtVgxbZGKPWvzTnaAq/MQwzpCVTpz8bXNFbdhbTDFSP+wyJaOzrv
	 Pi4wPvVHppamerSsEaIRRjTnimAmkwZ4FOT3RqTecz/DJgjmNiFsD+xtGOAlivxeN
	 6sHSwUCCO31DdTJAsbV49K4WyHKBCtmQjDiSrZnY0untFvqMIP/gQPCK8UCWtVHzU
	 voLyCiU1Au48hlHVyFMeP3y6uvp3dMkhN72do0/7dUe39QuqHbKzAUyEMw6kfZtLK
	 HdCfDMJE4/ZNmfKL8QDMf1435/X8FdojdrocRGcbzl/1s2QU9rtIOndi4ojHVu37x
	 PPVIA9FDAWe6tF9nyQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M5j1c-1xVcdN3NJy-007AJL; Sun, 13
 Dec 2026 15:03:16 +0100
Message-ID: <dd9fd831-ba89-4284-ace6-0cfa2b350573@web.de>
Date: Sun, 13 Dec 2026 15:03:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Sebastian Reichel <sebastian.reichel@collabora.com>,
 dri-devel@lists.freedesktop.org, kernel@collabora.com,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Andrzej Hajda <andrzej.hajda@intel.com>,
 Andy Yan <andyshrk@163.com>, Conor Dooley <conor+dt@kernel.org>,
 David Airlie <airlied@gmail.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, Robert Foss <rfoss@kernel.org>,
 Rob Herring <robh@kernel.org>, Sandy Huang <hjc@rock-chips.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>
References: <20261212-synopsys-dw-dp-improvements-v13-14-0570a9844237@collabora.com>
Subject: Re: [PATCH v13 14/23] drm/bridge: synopsys: dw-dp: Add Runtime PM
 support
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-14-0570a9844237@collabora.com>
X-Provags-ID: V03:K1:yzOWpH5Smvdzz2L7kVW5DBHyVWtoTxF5Z8ac4TeUu+uLNGJjiHR
 aHVZ0s7Khw9Us7gWW63JWDWuj6rTzPycAjTcxKdeYMt6YY842jExv1QnuKmblCrRyFBZF7D
 uXzlukghO29TgY8csEs2FBZWYzsGeurqKmJB4xEzMaDVv+PcgHh6dxT2cVzoT3AmG6kAK7r
 TqEew/p8Na0Af2aAdiQlw==
UI-OutboundReport: notjunk:1;M01:P0:aRW4SOhl6Q0=;tEJlhrY4tVKEZfxSu0KZpTzrGNf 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 jqw=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_060332_938461_5A9C8A9B 
X-CRM114-Status: UNSURE (   4.52  )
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
Cc: Alexey Charkov <alchark@flipper.net>, Damon Ding <damon.ding@rock-chips.com>, LKML <linux-kernel@vger.kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

4oCmCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2JyaWRnZS9zeW5vcHN5cy9kdy1kcC5jCuKApgo+
IEBAIC0yMDIwLDYgKzIwNjksMTEgQEAgc3RhdGljIHZvaWQgZHdfZHBfaHBkX3dvcmsoc3RydWN0
IHdvcmtfc3RydWN0ICp3b3JrKQo+ICAJYm9vbCBsb25nX2hwZDsKPiAgCWludCByZXQ7Cj4gIAo+
ICsJUE1fUlVOVElNRV9BQ1FVSVJFX0FVVE9TVVNQRU5EKGRwLT5kZXYsIHBtKTsKPiArCXJldCA9
IFBNX1JVTlRJTUVfQUNRVUlSRV9FUlIoJnBtKTsKPiArCWlmIChyZXQpCj4gKwkJcmV0dXJuOwo+
ICsKPiAgCW11dGV4X2xvY2soJmRwLT5pcnFfbG9jayk7Cj4gIAlsb25nX2hwZCA9IGRwLT5ob3Rw
bHVnLmxvbmdfaHBkOwo+ICAJbXV0ZXhfdW5sb2NrKCZkcC0+aXJxX2xvY2spOwrigKYKClVuZGVy
IHdoaWNoIGNpcmN1bXN0YW5jZXMgd291bGQgeW91IGJlY29tZSBpbnRlcmVzdGVkIHRvIGFwcGx5
IGEgbWFjcm8gY2FsbApsaWtlIOKAnHNjb3BlZF9ndWFyZChtdXRleCwgJmRwLT5pcnFfbG9jayni
gJ0/Cmh0dHBzOi8vZWxpeGlyLmJvb3RsaW4uY29tL2xpbnV4L3Y3LjQtcmM0L3NvdXJjZS9pbmNs
dWRlL2xpbnV4L2NsZWFudXAuaCNMMzI1LUwzMjgKClJlZ2FyZHMsCk1hcmt1cwoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFp
bGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
