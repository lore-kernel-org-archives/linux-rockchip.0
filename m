Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EAC606A31F
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 16:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=symEKKK3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gaarai-com.20260707.gappssmtp.com header.i=@gaarai-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NgjvAthM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wtZdxlBtcyIpkU/r4wjGttp8pwQIt2YAgj7PM70fdm0=; b=symEKKK3LGZHM4Cf+9x/FEHMNc
	TIF2Y4T5/lpheQhwXneEecLzj9pa/XqUhbpaAGPbq7BX8Fdrj/4tsC2SnnVfVWziQus9sGOFb/FbX
	hmQdbYNnBmoy4/q7MtFM0spFbcvYeX//qsK90IFjiyYgJdiGDSvfYas3ApDLChDiXMQDr1o3wItDk
	xQ3RmyFir1Czj2Pnnvnp9haTxQh7DutInGQskkVwkswA5RY5EPkKr829OLtvKYGOw+jQ7fRny6CPd
	ktuVAfHtY08aqlG+i9MaVVtS4wBjcii968H0Nb2AbD41Cj7lP/C2efNRuGJ+t6nXqfRmlKlUW0yCV
	EGz6BTkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaB4-00000004HZb-2YXJ;
	Tue, 29 Dec 2026 16:35:58 +0000
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaAx-00000004HWo-3sjL
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 16:35:57 +0000
Received: by mail-qk1-x72d.google.com with SMTP id af79cd13be357-953962ef897so609485385a.2
        for <linux-rockchip@lists.infradead.org>; Tue, 29 Dec 2026 08:35:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798562150; cv=none;
        d=google.com; s=arc-20260327;
        b=QLYia8UoGl87zWEB/hApiZsObf6ZzH7PjLlKgFyXnXrDNN0Iq+4F7UJWOqRHdJQyNA
         UiGqVcpPwc681RmWsZfRl3GFnAzpPQvVrduDCSxWXq05+szK9Acnb0KNDbeMEiXRT6Q2
         XIPGli0Kbg1WVSCd+HIG/fsyszScIdFp98p/A3csYs489uxgY+OCP4ZIQKmop189NapT
         YJZdVHgWAauySrx98T5mBjVcwo2a/bVXW0f2d81dGeMZgQx4wR+Ow1BTyEDWnASeiKB4
         dlmNgJ/l9IrYuUCuKr+X2NciSuJDslzpXmoNLX9Cox74HKlgu92sWbmpKM+r3vNU1aQv
         hWOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
        fh=5NSB9QEgZmAtzKOiDaXcfbdh7h5htLhJ/UqwWvX3i+o=;
        b=R1YHy5e9xXdtkAs5IB2TmUkfw8ZqglAV8tyvx+fRzhS1KL6vVavlMc2HRc2bTLhyUy
         aTRgl7bjZGZhSGoqX/vHDSh1HD0+S8S1tmM39DFxEEXO1Z0k7zat51MXQ+UIA05o0Aqi
         L7u9jn+h+oKXNefTcZnRwpRAVhkZBrO/TgR+f6MEX8LmElmnDKaPeL1ziUPPedRFJ7gt
         d5S7OsCX45ban3PIOk7BqY+UpzBKWh4WDVh9X3efnNncQ3m6WvxdQSx90ROqxdC5eqKv
         0SMJ1fOc/1OeGo6349xripQKQ8/n1f8FW2Vsmtt511nmc9HmkLwhVfHJ5+LyktfvPHXi
         RR5Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gaarai-com.20260707.gappssmtp.com; s=20260707; t=1798562150; x=1799166950; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
        b=NgjvAthMOTZ4mZDy957ZSA6RDSsbsGdJOyTKQpRi6Yg+gqh61Wp9wBpYbQt1J+sQDf
         PyoaTHOqXZxkspjowrg9cH1E/Pi3A+07tRrxdiAdS4fUNwa0WJ4Nr65UlRotRb2Q7j9+
         Zm+kpEmbyKfvHZIaIVnft327yNIZ3aOB8Chx1Et9g4xE2O6Gg+A9Qwwc34xVbB0q9o2V
         cDl5KiQvpmYtv/G+HU0Ryr3xzmMlMktzqOggFvIeZA9W9GLg7TJ84J7UzAHd0xkIFTa3
         ESkNEg6L6jVzjLCqUGFAStdn/HKX9mUVAf5j99WdF3SXBahxJFRjQ8zE26Y1dsbgCzSH
         5UBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562150; x=1799166950;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
        b=IH7QeQv7FKrGrjf4xaLsPDvVvGx/su/nEIDxUVNn2tCMNAAiEjTPwtGNbrB3+emNBm
         MjBagviCftLxkZYMSSksWIUbprK5vqvSxQWdaIyPLGTBJhBWGOFt1r7Jy0qiEKpliYtA
         UYWXzmhk5Z7jrOKOyrl9RvXwQocsp5ih107F991sSH0PVY3hoBRC8LsLk/mBR0uBU6Vh
         JKb1h96Hq5YtD+YtJ/NQGjeo+1ZZyWk6EOii2p5UFhKmTK46VAO+XpH+5pskn+sG3df5
         kEWAlx1TWT6fSX06usw3vy+liBe1DWaHiNRrdleDYFm0pVNUAB41L29RQLQK7xomzZco
         lBBg==
X-Forwarded-Encrypted: i=1; AL+hErHsvTXMkAC5UtjW6Rk90AgSG30qQw6+YcfEa9MXT1qiHkItfAbxrMQAJN609S+P1zx/R1P4fL11FMHweg295g==@lists.infradead.org
X-Gm-Message-State: AB4q+uGUKS6ymRjDe0AV0xyLqsa1nnQsdxMimEnLrafa6A+vXTZVqlJ4
	3j4Z7quazzVYBBHEq4ZuPj8DUcWkUi2r1P7HyIAf4ZhkvVxQvPjrWOP/SVgGqAyXOaD8r17UdDx
	83EmcsFamBxgZhC985uilQafaUootQq74xTHhe+qV
X-Gm-Gg: AZFdTZcpBjmVt/GQ/lbE3aQmBlqrlf76XRkEyDZAyE5j8XZ9l8hFe+UlpQ7WpWIYdhH
	B/3n+4vS6lp1Bkd0nYHWw6a6Ua+EHm0w+sPpU2+QetfNLu5JZaI+FM5EzXulE7KeVCg6avAgjx5
	aYyX6btJy1Fqd88kFf4EJriQh6FIXGKyeON2oGlFMnFJqnh26ErAEK2XGakKIwL+G0YMqHsByV+
	maE/gRBYrYNDJvnsVMixIFLNaJQHtCQsfugsEficitrE3dXISOVevMk8MwUmfWWioXaLJFn73OB
	rV4maIh7F6rP7KtTBthj6UgUydZJY1JfpzZvd2/D57lu+iWL/krc5b876yMXmRGSOLDoGSjlJyr
	LnmHoZ4J2/Aar6PXcGVSCsb693vaCci7JGnjMYgBl0iY9jmsWhgUJRzYF4N1gnE/hh/F3MHMtBg
	FmazOcYxcouDV+V50=
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id
 af79cd13be357-9562a6c6051mr4258820785a.26.1798562150481; Tue, 29 Dec 2026
 08:35:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-2-cf923fe4b369@gaarai.com> <179846223331.103090.6686467249933278709.b4-reply@b4>
In-Reply-To: <179846223331.103090.6686467249933278709.b4-reply@b4>
From: Chris Jean <gaarai@gaarai.com>
Date: Tue, 29 Dec 2026 10:35:38 -0600
X-Gm-Features: Aa3M54ozT8eCS9tlHspi7wtgYwSb2Qi74vrOwIGucezDFO93nusScGUaZw37qG4
Message-ID: <CALNFm-AD64sjExD-GPwJAdmsQhHULo41SmvgysEWaO3c=rwHOw@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: display: panel: rocktech,jh057n00900:
 Add Aislpc R36Max panel
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
	Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_083552_002009_A47C6ED2 
X-CRM114-Status: UNSURE (   8.14  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMjgsIDIwMjYgYXQgNjo1MOKAr0FNIEtyenlzenRvZiBLb3psb3dza2kgPGty
emtAa2VybmVsLm9yZz4gd3JvdGU6Cj4gWW91IHNob3VsZCBub3QgdHJ1c3QgeW91ciBMTE0gaW4g
c3VjaCBjYXNlLgoKVW5kZXJzdG9vZCwgdGhhdCBsaW5lIGdvZXMgYmVsb3cgdGhlIC0tLSBpbiB2
MiBhcyB3ZWxsLiBJZiB5b3UgYWxzbwpzZWUgYSBwcm9ibGVtIHdpdGggdGhlIGJpbmRpbmcgY2hh
bmdlIGl0c2VsZiwgcGxlYXNlIGxldCBtZSBrbm93IGFuZApJIHdpbGwgZml4IGl0IGluIHYyLgoK
Q2hyaXMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxp
bnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9j
a2NoaXAK
