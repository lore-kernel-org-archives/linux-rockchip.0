Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC6A606A323
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 09:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hhPaWmDH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYtp9yGq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UoD3CzHcgAhs7dBfsSQAJzz75FaPDRVieYl1QZJvmi4=; b=hhPaWmDHDWm+Y/HC/xyh0AfJMx
	OXReTHCKsyBu0vFNtt+yEcz1Txrs4CDzJt4zy5VIZnCrxteAwAgJt6cxe0+sSNFBWEZ4QYR6qb6h4
	l6qQhUnMh11OCGLMUu26WtSDaMipHBtqh86Urhk74JRxoU2LiTDUwMUxH4oEtQf4wzj9l1VN+qyce
	a9jJzpxMibpLdQkK25APRQCxTIpHyLtymt5+mZRxh3b+4DUqupQ7jVYHFOe6r0Mq/bXmHB0dkjOxO
	RDcByx5bMVXrrjTvI9RvPrY1tkYUb0ENF8xUjsXgwSg+eomDkW2/BLEzoV8jphQTRQ9tZwrR9qW59
	KiIk1hBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbPi-00000001mOs-3oCt;
	Sun, 29 Nov 2026 09:41:42 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbPg-00000001mOV-1fWW
	for linux-rockchip@lists.infradead.org;
	Sun, 29 Nov 2026 09:41:41 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5394842f8f.1
        for <linux-rockchip@lists.infradead.org>; Sun, 29 Nov 2026 01:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795945298; x=1796550098; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cG6LJVatfNOd4PX7RWnwjHUX5ETG8sr0Jccz864y30g=;
        b=DYtp9yGqUtHC89IuO6K9FR3fmflc0HgjA1S9fwMiE3CJPRQBlvvslB1WJStQVeqHIt
         cC7kuaopApqJNol946MCauYJHPvHkOKGFxbQC0WA1wk4PQZJHlXts8OJqmnSm+WJE1Tn
         xAlisy/7c0vCvgz8XwFQQgKWiznwLYpPiH71ly7jGxIYNutefgd+ZeAtKG2inB9FxHYE
         B7cuoTg3iAtnukhG0IiulCehW6mOEiYiIDtD3STYnftq9FMhzkwppaS7EBWN9R7xNmm7
         mBIZ18izb8sy5fZKlZ0K2Wgg9sh73R2sonPLfABVj01ChnZbQRHkUZvfRqc4TixiN4wH
         s9xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945298; x=1796550098;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cG6LJVatfNOd4PX7RWnwjHUX5ETG8sr0Jccz864y30g=;
        b=mKAhx+MohCRo+8eC1fG4Vmy7ly8bmeFRoZA45CCJLZaPn7ySPl6XDfL0Kd9qbaldbD
         brD7NbbQ3ZFoUo6WFfWamPVS1Sw7dHtB63oKfiUPohMXH+4sVP3syAFdUEik2Sv6ePGy
         iqXjGZm5QVRXcFWJ+5uErPINuWM+8pUhBa7TdwBefPisWi79lxlNGT1sKBpDl7GGcYKM
         usJzYMxO97e7p2sTQPrRIVXp+morBfMLglljNmhHDOI4wxWnFhbT0wEvG3IDj7YWUmYW
         5jMyz1PI+5BBz3qyIh4D5W/Wa8kxbPZ9ZoXDh88s8+MxJ5TFba4sLr79+e3AocV6Fy7T
         yx6A==
X-Forwarded-Encrypted: i=1; AL+hErG2uCyVYD4XQNr4mFfl42oojreFkthb8rO/x0WxCWmvUC0d0oGgmjzfUzAuIEadqQKvn08g8EU07WQcVsu2Jw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9Z1sXrQ87Q0V8wXdOPy2Wea6AmpkvC8A8+XpiE5X1CRzIRFPwV
	+5zqcAcBq70VZqd/PaMv1tXiQfkqisDXHyYDLiYO9TPgo4dZ39GVR5U=
X-Gm-Gg: AZFdTZfXtQE4tbREBdEWxBvMKrjYUm90yaNFfAlqPbP41fittwQ7aewxsTJEuOrpGGA
	jWGzjdgDC9/6gm6NlEyptKGlvPzhdC9g4OK5TgkpcXpZtyU35HMlugPwXMm8TaOTgca1oc9tmPZ
	vv0M4Ap2n1DEs/wJRe+PnixA/Q0opEEytsn8NSG2u0H6GE4GaWAFLDFHDqbtCSoaLGMseYVblNC
	VqZoYCA6hl/as0nuYJmk67oPn5SxyZMh/okIUICLb4qOMSuVE7119lppwHlT2qMLPzzv1wWjKDJ
	5gDMgjCngoUmrhlr7QbP0wdV72zLxtC/x2zmGHnWtD0ILAtbQXp2x5T0q9f8QSDjUIjpORnyp2w
	vODhj6NQoujlnXcUJzzvQKfUmtMLuGP5zFaufsA0JhyZ33nFaFh4J2ZVF6T72r4WTJSKI4y4lCL
	y8ykwUeCo67n3N72qG9MtrmJEZuREoBd7XtrxNVJKBU5ZK3I56at+pjwbJksrNaxjsa+yuTtIGq
	22ryeH8zn/+LkDp5toRr/pHR9x8nugcy5Jcnfj8/TvC/H6Slh8oO4AiGvpVMUd2zKfsPkFbb/u4
	/WgktR8NG7miujJBbFIPPA/wZjwlf+zRm2kaSszGdhDjpXJkXjMDhJvwShW0lSoa68XHalkwYff
	LX2VH
X-Received: by 2002:a05:6000:481c:b0:4a5:ebcc:2260 with SMTP id ffacd0b85a97d-4abb2dda518mr57786137f8f.29.1795945298519;
        Sun, 29 Nov 2026 01:41:38 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b1ed8b6a05sm35658944f8f.43.2026.11.29.01.41.36
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:41:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/4] mmc: dw_mmc: add central watchdog and convert CTO
 onto it
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <5b7318ff-b41e-45f6-8127-d42eab0dcb67@linux.dev>
Date: Sun, 29 Nov 2026 10:41:25 +0100
Cc: Shawn Lin <shawn.lin@rock-chips.com>,
 Ulf Hansson <ulfh@kernel.org>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-mmc@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Message-Id: <80B31457-E1F0-4FED-B0A6-AF331889D274@gmail.com>
References: <1787817486-137277-1-git-send-email-shawn.lin@rock-chips.com>
 <1787817486-137277-2-git-send-email-shawn.lin@rock-chips.com>
 <awRdY6Xw5scc5V7-@venus> <5b7318ff-b41e-45f6-8127-d42eab0dcb67@linux.dev>
To: Shawn Lin <shawn.lin@linux.dev>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_014140_462065_CED234AD 
X-CRM114-Status: GOOD (  11.56  )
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shawn,

Same warning here on a ROCK 5B+ (RK3588, fe2c0000.mmc, SDR104 at
198 MHz), once or twice per boot, with plain v7.4-rc4 too.

The rest is from a tree with Collabora's rockchip-devel and local
patches on top; dw_mmc.c there is the mainline file.

I had a trace on one of these, in case the detail is useful. In the
one boot I traced, the CRC error comes 10 ms after the command, the
watchdog is re-armed and fires 15 ms later with MINTSTS empty, and
data-over shows up a few microseconds after the driver stops the DMA.
So it looks held back until the teardown, not lost.

As a local experiment I sent CMD19 through PIO instead of IDMAC, tuning
only. In two boots data-over arrived for all 284 tuning commands,
including the four that failed, and the watchdog never fired. PIO
changes the order of events too, so I would not read a cause into it.

I can test a patch if you send one.

LLM agents (OpenAI Codex and Hermes) wrote the trace code and ran the
boots on my board, and Claude helped write this mail. I checked the
numbers against the logs.

Francesco

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
