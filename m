Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3AF606A683
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 19:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OvDi1KoM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XM3/DkJM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=71w8VliqeOkhwSlJ6CEA9gY9qZg6NrqQAMakgNxRygg=; b=OvDi1KoMFwsbGanDkmTUMLUy7u
	5yXwHcDpyJbYv5HgJkpP+AHcGlcJkam2Q9BBGN5r4cSSOcjUmXcq4UbxIKqwk0CqCGME4HHg18k3M
	f140MvqDsMIQz6vhen1JTzWFB4I70ytp0V6pkB2LWHtqosklGFqkvbPGyB3lzkeQKCevTKo7kzZUW
	yYRY2GGYvX8pEymXvhPA2o6ByqgwaNwjQoByRfYHOEcEFu60QQN2iGqVTsw5qPITPB+JzLCLnorMo
	cG/uZzyooVvb76pGJvb7740g06ZEyJuCj3oNtGp4N3vnvpz7DuZ98G5gEIzIY8GDaduGeEbcFcM4E
	y2vMAI6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizNk-00000006IWN-2p6Q;
	Wed, 30 Dec 2026 19:30:44 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizNi-00000006IUF-06uG
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 19:30:43 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso24649205e9.3
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 11:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659040; x=1799263840; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=XM3/DkJMgXH9tIqqSxt2p4VPofafMohCsbZal5Z35KHtkB+MEoX4WGReEyvabHnCaC
         PjEIruYRzZ9YzPrcQh9GeAYRNb1wJqdnhCWnlo8OKqqWEnJZ4BJh0tT36BB3flrafK6j
         VmUU+BplTjmfIgLYVinG4NIJB0kG6FwedCZyNAcFEDRy9RSzN1j0RBlsb48FL/ew2XPX
         Ffk1V/8UqjORTSdZmqhsBM+gzo0YwEDXvxrZIaRuLR3VvPHi2VvVzdAqhOiPbCabLSc4
         k74/cSS+CvUO27ofgEghHwpJhA4uGlqZIRP4X6VoFa7Wmh6dSAXUlpa+mexFJZvax4mX
         Z9oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659040; x=1799263840;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=hpj1uszRflTQ8EqOF2GZ09Qq5UWtDtN2oUHy/l1jewKBfU6tZts+8lBoxC/I+1Qp/k
         ihgYlTcTMqtBBmHcagjms9+axxTcRSRRfW6IgJSmVje+4pHbgtY4/w1f2R2PpPNdde1t
         nXnvUf5oF8mrulwsF4USxbmw05TjKPUY/XIq+exNpT6wDRtWC6xz0Cqc4uu9LX6vUbLy
         QTduWa1e4HRUiI0wq3FdG/IqyLGPNUHzMxBdIMBkAEpw5uk1UxsGELag3jSpJA6nR/nP
         cjg9B41Cm3OsNoIiufZNKuVccDnmsPXLKheDe1MfBHuTzBPQrO6kY4iPNiMQxPvsOkZ9
         FGug==
X-Forwarded-Encrypted: i=1; AL+hErH90k+S9zN3IUmfzptNGekTgO6fpW1NrwYyJoKc6H2dYuo/RM6EudXkSrOH8QmY4WqDxj0Ur9hD7FeX2N3bBw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGg7XCRR+jMO3IwSJtnw1vnSbYXnJBxPu8xTSH2XUmR51tG2EQR
	ZYuRBJ670eeBda2Wgbesr5SWIw3xIjKP3epZ7Kk8x8RJf/MD2U+hOCu8vk7lS1VGVxQ=
X-Gm-Gg: AZFdTZc+4O4EvgNS2VjnFBf0m4OaQ6+w/dyab7AYcTDEybciNxuQCwsEB41zoyIOvGR
	sKWYx6HTyVuV3kRceXpsFaf5S6sUO1mf2wHQ9/Ut4RccD7k/yUZ+k1PjQLJ/nfyYsfd/nXnkGIr
	othx1Uo5Yj7eMSVHbBPjzVTWrtLTNe4wTm8MZ3wFUKMnQ/0ElDscCLDVAA1S8TgZawUhP5+0545
	uhD7IIm5/P6JVFL9du22SSPpim+niXuej2XdxgP8oSItACzx8yDolz7jDawsf7hXVoM0j6obVdO
	CRgDkpfSRcRXDpG9I2ZLdZIiToj03ewcLTtEYTvOmElinl+1yJ9I2pPCZHE4j9gvW+l6W5+QbUo
	Zt89Si5jQ1sfntkZrUVNnAaMgVNSN+1RyS62iPv/dRaHjsHxHYnSZ4IIKTKi/Qkzx8T49PkNJkQ
	3V0C6rflQ5tfUtaMqB/SlFRPzySPSME/vzLw0DYzEyHq+7XKY03z1FYbR7RAC1R+86N6HjYrQzH
	O5v3xVteXczofh+XZ2k3iPnj1jEKIWqW6IeXviNNQIe8NIYUw1rzMFJNRjC4KDlP4uRUW0a/AuO
	av3DTD9C5XcDxeK7FgsPd+Tk9RyeyA9LORuTWQrtJhraDklUnKOw0sR9PSK5NVzRzgR9Eg==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr471661055e9.31.1798659040155;
        Wed, 30 Dec 2026 11:30:40 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm892950185e9.9.2026.12.30.11.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:30:39 -0800 (PST)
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
Subject: Re: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
In-Reply-To: <87bj6a4vbc.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
 <87bj6a4vbc.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:30:39 +0100
Message-ID: <1j7bgqsh0g.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_113042_084630_BE695FE0 
X-CRM114-Status: GOOD (  11.70  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 24 Dec 2026 at 15:17, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> Hello,
>
>> --- a/Documentation/driver-api/clk.rst
>> +++ b/Documentation/driver-api/clk.rst
>
> ...
>
>> +A clock without ``.recalc_rate`` runs at the rate of its parent, and a
>> +rate request made to it is passed unchanged to the parent if the clock
>> +has ``CLK_SET_RATE_PARENT``.
>
> Isn't this colliding with the existing definition (clk-provider.h) which
> recommends to initialize the clock rate to 0 if there is no
> .recalc_rate? Maybe this kdoc shall be updated as well.

Indeed, I think kdoc is wrong here. I'll fix it. Thanks.

>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
