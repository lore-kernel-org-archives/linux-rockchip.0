Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8594A606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 14:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qyx46dnA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRxxGau/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:CC:To:Message-ID:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=koRViWz0rzio0emdz7OoN/vyCCMv9GhhghW/tns++XQ=; b=qyx46dnA2FI3qHKQjMphFLmnvg
	PPOF2CFd9+PK+lH30KThrmdpz9S7wM8C39LswTDoyohkHzu68Q/688M+l4uZEmL8KEYCOYhd69tDV
	Rg8rwG07kjcjhyrgcAwPnHOijo/PsBOTwcyw4juAfNeVHjZo4ne0UzSg2iI/imrsZItVcr2fFVnv7
	Q5kuMGXhqvsS9cGWQY1sDCZDe+us7PT58bMgewShwyTHuSFypezStCfIWUbYzjX+orRZg4i96E6VD
	ccCjulpjtio8u3CuSrPvxLyvLuV/gFxmEMxVm4oY8xGZpp/9BDlAjYxC7bVCP8DTyDB3U04FTjwSN
	CppyA7XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTsw-0000000AtfP-1h0s;
	Tue, 15 Dec 2026 14:52:10 +0000
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTsp-0000000Ate3-0NfN
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 14:52:05 +0000
Received: by mail-lf1-x136.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so572946e87.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 06:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346321; x=1797951121; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=;
        b=kRxxGau/A6dBlIQ7VlXN7dWxfGIvMi0t+EVxt66Bz72eIx2DrDU5ATtqto7/CYqav2
         LDU9Ze5scqSco3BCBhgdWccSXAlycHME2JMSLk/Yaw+9ok5urDmVNGpf4I3mv19JR2qV
         awKHsAynqGtCXCDN4C1M2GTPvpD8I8zUUZwWsWLlP08EFWVBJGOxgqx7KlJOmpFSElLS
         irWDlOYy+evb1FxPoo4uUTYmARfY5lr2K3vvXMAaQCw+dg/N86UVpGN/8wB2yZtUSDnB
         q8WouInT2KY2Y+EeOk+4pZjwfqpaxb6zi8taAWyMfiJMw2LtjE9oyvYUt9SumRcBR2Bo
         9iAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346321; x=1797951121;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=;
        b=1sfnsyMwN/oI3dittYhvLK8FQOll2bXIV7J9wnFMjDxelaCGVNIt9wWhWceLEvhb6M
         g7U+KZTLYMBs1XQHoFwh6e17mDke2Pt8TLVrBZwQEuVTUiw02wsscSa7nMCnbkmocF18
         f/pvJxK4Tt0H4TvtXespe+3+omucXgzbAqlslOlVud+X/0PWVAjyRH+H09XBfSgYJddM
         IxI9G9QTAo+jpnEkNbf2bPkXa5Dq2veA/MnatDboS/3GI0fiQmrs3kwZGYmbo9lKuLYK
         raIUaTgh1p1MHuZVVNPFtQ2Hmv5TZx7Xcu2nMQLLgJ7wmqwoGN5dlc2L6z7BY1m1hX5c
         uyLQ==
X-Forwarded-Encrypted: i=1; AL+hErH80i6qMwPOSwZ8lHqYTChD5Rvv/VSut+cFroEgJCDz9pBJzHbim6gqGcjLiR+ifn83TMKei4KB+YwqA2nKzQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHV6ngR6u/iURPuboLuT11KyrgWb4L+ceG4+VGHAq8SqCm1TUTO
	LHbF2ePACimqIVEhruVNlrg/Eeg3kLIsliIPkUj7OpVqhbl1zZ9K75Nc
X-Gm-Gg: AZFdTZdEqPX2L0S9Bb7fjK16DPVrCyYsUs8KbCeL/yxtk1HCeRf553mpPxVGrMxIzrt
	ngELrbh68Zujd0IpAfnLK/AL3RsL27QIrs+cbcyXjmyURKLwQeJajSCKJN1kab498UPOIjKedWq
	REFqShQsGNgkGmaakpnpDOd6h2uwaRWUNZ7ADdf2WatbWhXxXDN/xKR4wOG6jd0m+DsSYQNK06f
	hLQv+DDVd8DvJgMu6Jq0xyA5f4X25GqepZmUg8u3ZpW6pHai29FbnXqiQo7LRtrY2pgDvsdg80Y
	2l9TtNJzw/EHhXdRFPhYPeNJk8sDD6VtnA3leRoJ6xS7leupzjRF2sBOHQSrKYjX79iryn8d0h9
	cGJUzqTKPfrk+HI8q4DjIUwNXNjeK6+UqH/yoM2AOuAyB+m0kY2/F+wsN/Q0AzdirM6ZfiSqNr5
	lZZPhCm+yGU6xXSTHoDT4Xr3DqNXzeerGqCllKdHFehKLbwgtQNzkb/STO6fMdQ0DKIBpJOeAkI
	r6/y8aUt+V2X+Zh2RCCdAFGYSagxBcfYMfyQAkDKA2rn79VFXK8lZRY+vs2uWA8SyYqxJbuWaqt
	yYOjQGxNtf6SHqBWEy7bzFfeRJlYig/eICxe+g==
X-Received: by 2002:a05:6512:308c:b0:5c3:98ac:32a9 with SMTP id 2adb3069b0e04-5c518175b7emr2941941e87.0.1797346320591;
        Tue, 15 Dec 2026 06:52:00 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db66sm4615801fa.7.2026.12.15.06.51.58
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:52:00 -0800 (PST)
Date: Tue, 15 Dec 2026 22:49:19 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <2810628439.20261215224919@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Ulf Hansson <ulfh@kernel.org>, 
 Finley Xiao <finley.xiao@rock-chips.com>
CC: Jonas Karlman <jonas@kwiboo.se>, linux-pm@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
In-Reply-To: <rLlFCASIQq-NxJPUcGQkCg@sntech.de>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com> <rLlFCASIQq-NxJPUcGQkCg@sntech.de>
X-Bat-Referred-Message: msgid:rLlFCASIQq-NxJPUcGQkCg@sntech.de?to=Ulf%20Hansson%20<ulfh@kernel.org>,%20Nikolay%20Vostrikov%20<anergo@gmail.com>,%20Finley%20Xiao%20<finley.xiao@rock-chips.com>&from=Heiko%20Stuebner%20<heiko@sntech.de>&folder=\\anergo@gmail.com\Inbox&subject=Re:%20[RFC%20PATCH]%20pmdomain:%20rockchip:%20Keep%20the%20RK3528%20VO%20bus%20active&date=20261215061826&size=0&uid=1601&baseindex=1582&action=reply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065203_810685_4936BDA4 
X-CRM114-Status: GOOD (  17.33  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko, Finley and Shawn,

> Instead of changing the driver, could you first check what happens
> when you drop the pm_qos from the node entry in rk3528.dtsi and if
> that brings back the domain into a working state, can you check if
> anything changes when you add back individual qos blocks one by one?

Thanks for the suggestions. Removing pm_qos from the VO node in
rk3528.dtsi didn't help. All three cold boots on the NanoPi NEO3
Plus (RK3528A) still hit a synchronous external abort on v7.4-rc7.

> Also we might just miss enabling clocks for the domain, when accessing
> the qos blocks, I guess. I.e. right now the idle-only blocks do not
> declare clocks that would get enabled on power-domain operations.

I also added 18 clocks to the VO node, including HCLK_SDMMC0,
HCLK_USBHOST and PCLK_USBPHY. The abort persisted with and without
pm_qos (three cold boots each).

I then instrumented the driver using the original DT. When the
USB2 PHY probe deferred, genpd queued VO power-off. I read CRU
CLKSEL_CON0 (0xff4a0300) before requesting VO idle and again 1 ms
after writing 0x00800080 to 0xff601110, before polling ACK.

The first read returned 0x4cc. The second faulted at the load
instruction, about 1.4 ms before the first Combo PHY reset call
(delayed by 2 ms for this test). With the same delays but no idle
request, both reads returned 0x4cc and the board booted. I saw the
same pattern with the PMU power status register (0xff601230) in
a separate pair of boots.

Rockchip's clock driver [1] notes that CRU access depends on VO.
Does CPU access to the PMU also go through VO on RK3528A? Is bit 7
the correct VO idle request bit, and if so, how should software
read the ACK at 0xff601120 once the request is asserted?

Thanks,
Nikolay

[1] https://github.com/rockchip-linux/kernel/blob/16f512f1e10375dc48aa6c26cedeb7079aba01de/drivers/clk/rockchip/clk-rk3528.c#L38-L43


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
