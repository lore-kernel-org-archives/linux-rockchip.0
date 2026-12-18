Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CFE606A332
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 05:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uyk1dbes;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Kd/D2Gzx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Message-ID:Date:
	Mime-Version:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l5nD6SYJhBqHB0uSD1IhUBshjsrkobzUYnbI2jvGSEg=; b=uyk1dbes+J46Mx1gmxcIiNjIbj
	k9yi/T/Sn2v70gJ5SnvqwOGhZfLILWhFLxrRZrUNBvBgplbQ1pVF16tMlX6Qkfn22L8XMBHh0mqFt
	y3LEO/iasZhWGbvNF6de8i9kDg8b+/fChGU9+PFbyvqqTUyxe/XoVO32Du25iey1QRE++gmAGv8PK
	wk7hQwrKd64QN4XdPUMCumURpx0m5KtdMdJwmIdPONEhUUEx8HGlBTxNrG9RcZ93JjRgKpI9w8mUs
	2+ChmBGAxunQRg55CVCWv5lmtavv//XDQXVXzKNhpCZoOYvzHOad6ARyw53KDyFoq6IB2+wIWl5Qm
	YsshI30Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQxH-00000001GYo-0Q7p;
	Fri, 18 Dec 2026 05:56:35 +0000
Received: from out162-62-57-137.mail.qq.com ([162.62.57.137])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQxD-00000001GXr-2pGi;
	Fri, 18 Dec 2026 05:56:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797573385; bh=9cxGlgkU/KIFKiRsF4No5f43bUHoN1VqCAvSe7R64R4=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=Kd/D2GzxrFQEt1on54tx9ki9aG/F3iOJ5FeSvx6SvG/nrfZq2/L6HT6RVl28iydnr
	 3K2Prad7IiJDPhAUqUhG84hVaeeudKVQWZMskQL2SQ/Cc43rEskN45JVYbaxsSQ8bn
	 cIJBYw7IIQZT2uA7b3G6rKN8w02SObP1Ym0ZjX5g=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-XMAILINFO: N8i9SvusUD3bORQ/9LYpqLT9pTfJQOLZ6m62CIOXvI3G+Pj+Qch1jNulEglnW7
	 6uaSbhoDW1KbknJR42lZFGaW0y/XdCdx5u3B0J/72GqBlZ+uX5iCfr3b9//FTbvBkmSvNpnEaHAJz
	 ThIWU9fNKYGsjq8iZTTtu5VgmfJIVJkiZh3JjjHIBCsHV+oH6jBYFsLmY4HfRro9qSdc1yGpFYcIP
	 AYyIEmhpSDfktsPoTB61S20cGp9gX8UKThOmJ4ZHATU+Dr0lJN3gXEDEYwO2w+GWeG389nAq2YdU+
	 0y9jbkoWIBsfr4BMcvaKhLTRM9heTdp04sKX+PawV5b4K7Q1uB7bSCpa1VW8Xsc8gJBNXej9ERaUV
	 mRwXJm8Guv2bLJ8PmMqDjCZg/TJKKplU07Mx4qmEloF3y+Ckas71PH/JKbsl6lpNZzGby1ZPbAx5U
	 mytbPXp8EqQGkjsf+FeG2fNuJsHmoiJM+bs9FtOqNnRMdXb8Bro+Zxf3OR1/fpXVC8/mQW3OUi2V0
	 oaMavPIS5lhQBPD87I3UROP55QU8afvm2YMKtvwb4rm84r4at8u4XuIbHtc0gLuingZy1hjIVZQzh
	 XSpJHV8X46DhyID0ptwBYwVOlSFni0GS3oi+evQ03boL6pvNvl27GHepMhKFNO7Pyysx4Dq8DX6yS
	 87/tUBVOnM5Z+YacZLGbzX96Y87LHeKMxH/TBE4nOlFF/8xOdoz0GrrfR1pD7aWruXfU/ezubIArn
	 a1xauUZ3dquomjKzciQvuz9yMKbNkhr+0PaKbw4g6mIE7MeF30Fct4bZmKhNkAjnpRDqU7w2/jUYi
	 oajsBFzRG8aEzQVSeGT0H4vtu4oHC/ajsy6fYz+iJXR39fIQlWtVpE3CFC7Q9zySwapz0jdpUy3Nk
	 qfhM/bMtaD3kHW99r5TuLg7O98w0/+YrmtnFfG5yp/W0dFTPJnxKMAIoHnr2z7l3vrLlNwF7gl4ta
	 8HtyDRcoe86g6vOJxkukziUevJ34mcJFphsB5Wuy/v6oghiqKS/yyiQEVEvGlX3jlL+iZqEb9RHvP
	 jnzLqErcRbQMYWe7QysTJ/YSteFUO2P8aJJD13dmmPmeEWhhKRBdxXgBTQ9jiPwONntzzHGMX3v/J
	 RR1H6oKw9Ls0bw==
From: "=?utf-8?B?Q3VuaGFvIEx1?=" <1579567540@qq.com>
To: "=?utf-8?B?bmV0ZGV2LWJvdCtzYXNoaWtv?=" <netdev-bot+sashiko@kernel.org>
Cc: "=?utf-8?B?bWts?=" <mkl@pengutronix.de>, "=?utf-8?B?a2VybmVs?=" <kernel@pengutronix.de>, "=?utf-8?B?bWFpbGhvbA==?=" <mailhol@kernel.org>, "=?utf-8?B?aGVpa28=?=" <heiko@sntech.de>, "=?utf-8?B?c29ja2V0Y2Fu?=" <socketcan@hartkopp.net>, "=?utf-8?B?ZGF2ZW0=?=" <davem@davemloft.net>, "=?utf-8?B?ZWR1bWF6ZXQ=?=" <edumazet@kernel.org>, "=?utf-8?B?a3ViYQ==?=" <kuba@kernel.org>, "=?utf-8?B?cGFiZW5p?=" <pabeni@redhat.com>, "=?utf-8?B?aG9ybXM=?=" <horms@kernel.org>, "=?utf-8?B?Y29yYmV0?=" <corbet@lwn.net>, "=?utf-8?B?c2toYW4=?=" <skhan@linuxfoundation.org>, "=?utf-8?B?cmR1bmxhcA==?=" <rdunlap@infradead.org>, "=?utf-8?B?d2c=?=" <wg@grandegger.com>, "=?utf-8?B?bGludXgtY2Fu?=" <linux-can@vger.kernel.org>, "=?utf-8?B?bGludXgtYXJtLWtlcm5lbA==?=" <linux-arm-kernel@lists.infradead.org>, 
	"=?utf-8?B?bGludXgtcm9ja2NoaXA=?=" <linux-rockchip@lists.infradead.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?bGludXgtZG9j?=" <linux-doc@vger.kernel.org>
Subject: Re: [PATCH RESEND net v10 08/10] can: rockchip_canfd: retry the outstanding TX buffer
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Fri, 18 Dec 2026 13:56:23 +0800
X-Priority: 3
Message-ID: <tencent_042D3423327C098423DC014E881B7E004D08@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261216-rockchip-canfd-restart-close-v10-8-5343c16241a2@qq.com>
	<179753141219.3144.5327008314506793874@kernel.org>
In-Reply-To: <179753141219.3144.5327008314506793874@kernel.org>
X-QQ-mid: xmsezb41-0t1797573383tneig37e1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_215632_246100_2323BBA2 
X-CRM114-Status: GOOD (  13.75  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_EXCESS_BASE64,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> [Severity: Medium]
> Can a manual restart race with rkcanfd_chip_stop() and can_bus_off() here?

Yes. The original driver also published CAN_STATE_BUS_OFF before
resetting the controller and dropping carrier. A concurrent manual
restart could issue a second reset while the first was in progress.

> On rk3568 and rk3588, priv->reset asserts both the core and APB resets
> (SRST_CANx and SRST_P_CANx) for 2 microseconds. Because rkcanfd_set_mode()
> accesses RKCANFD_REG_INT_MASK before synchronize_irq(), MMIO can hit the
> controller in APB reset, risking bus stalls or SError/SLVERR aborts.

The new INT_MASK write and readback can overlap APB reset. For
an idea of the timing, the RK3588 traces from v9 show 14-16 us
on non-RT and 21-24 us on PREEMPT_RT over ten manual recovery
runs each. I measured from entry to rkcanfd_timestamp_stop(),
just after BUS_OFF was published, to the tracepoint after the
mask readback. This includes tracing overhead. The window for
MMIO during APB reset is shorter.

The driver queues CAN_ERR_BUSOFF after reset, so a manual restart
in response to that frame cannot hit this window. Automatic restart
is also scheduled after reset. It would take an independent manual
request with restart_ms set to zero to race the handler. I expect
that to be very unlikely in normal use.

> Calling rkcanfd_chip_stop() and can_bus_off() before publishing
> CAN_STATE_BUS_OFF via can_change_state() would avoid both the reset race
> and the carrier-OK warning.

rkcanfd_chip_stop() itself sets the state before reset. Moving it
earlier would still expose BUS_OFF and would cause can_change_state()
to skip the statistics update and the CAN_ERR_BUSOFF flag.

Given the timing required and the pre-existing race, I don't plan
to change the bus-off sequence in this series.

Best regards,
Cunhao Lu
_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
