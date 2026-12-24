Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37C1606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 03:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mN2FbeWC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyT09D/P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0jNfsCO6TpkDaR1otPoU62ElRaesM2eXG4feCdszqmQ=; b=mN2FbeWC15tf9vnr1Yw1wJVFxk
	bXopt+x/229nhOzr/qnRLRw6qcNtWrLc71/k06Z7nXVxb701TA9AzMSlsDgCxUVYZO6d2VvwLjp4N
	BFHalzj5Opw1seNRfotkbmMf8ZZBAMQ86Lk/3hZR/inSe0vVYtSVk6lFd0v5z2F5Ul1PuHL5dJjcW
	eatorWR9tyVTC/2n4j0E1y/LcMDDPGMSfxuh/AKsQtdN7U8r9cLAkOthA+otMn8gg5zxSKAXG3MHM
	CBSzBqH32YYJUAhbVsKzfzYubXkZ+jGEG0HVBcrKKBVLvLjZYJqq1dfeCveykj8OcqnzNSIdGRzSU
	OPggXr3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZlw-0000000EOMf-3LjM;
	Thu, 24 Dec 2026 03:45:44 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZlt-0000000EOLt-1sGJ
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 03:45:43 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6aa77d4d968so480773a12.0
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 19:45:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083938; cv=none;
        d=google.com; s=arc-20260327;
        b=EUYwvDAT6a2gcSDx8QocyjudqBIEqya7b9UtfGfRljNkJDeAtZGO1WAVE4HbBA6NHI
         qAQTyRYlVqRL5R0QWNZwt7rmgNailML4TgMBko8eHtQEPsM2fw0UhNr9WRdzxfZJw2IV
         pxbMI3UM2q4JihWq/TE06uyFVdJkbwR8pP6H4UDeYRp+nwhazIAJRA9L6URO4P+JlOOO
         gWOTOPs+AcKUWMEXoWevGHb99NTiZ1rdw0J2HF+hqN3qd+i6LeymbUqhBI8NehTJcRck
         Yg3ct+hh9nx1LnEtWl4n3PbAJ8hf8l/W3H+fBxeK6d+0pnvNWavz1iG/JbwtSIklFT70
         xtdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        fh=fYWkBcwBrJ480Ug5ng3BEiuEDYSss+i8ZCiSi1c/iyE=;
        b=Ds3T0lKqoLBgFdar4S9Y1ZgEAzdd6xL0xU55lKS3KR7fkCgG4LRvktr4qj+dSLae8P
         Rngh6/0WvtE2V1mbZQSntKpkzNW1jyburowqzN9g1kcZo0XnqMnG+2nDCG4o2ywLnk/P
         WaG4cQuTVXhyV2rkGaKhK8WtAflb+T4yRlfpmA9rgOSB93OWEM4HOP6tinYQVo6DZeSw
         PZlgg+mygwkl5Lk4cK0yal6SzYY031sepfrvJ2mYLb4CKtefiLyBthaObwKGqcffBVmw
         lSKDUa4UgBEELEq4y1wknqySFuYDz9Vpff9Af+iVTrmB/lWkou7re3P5kPhi8fn6Dwbb
         xu7Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798083938; x=1798688738; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        b=zyT09D/PM/xOQkSHHONaaP1bvGnuvc65PJxLEGCysPpg7dPoi5SOUC+RPm8SVd3tC/
         vC8C3g4+cNgIb+C0mNm3Voev1iNFypndzWsDSgwvwi/nEGGfORuSVe2/CCTZ2M+urTCi
         AQO3WTLqCG0d4I85SDcRF0FokxZAG4HxAfAd8LJasfR6XnUmd5EecO6cr62/LZ6llt0L
         SFWMN2gpLqFGjWyubXrjqpBybnoFXTXttetrX0GQ09CRS77Kd763N+ckgZdN/Juebjr5
         s+J0ZGQr+OaQS4ue4bGu39JY/D+as+FgQRDDUUOJGsfyo+kA5N35Ewpd/UpqUBC8fxHq
         aGqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083938; x=1798688738;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        b=Cv5TTYSxIjfNvhyON0RjmcEwY5uKGUAXk/d8gemeQYuYFo4UsOkOGQGhbkAdBZk7S1
         rPBPcWlCcY8u7meqfOqaSlfTcqp1fJVwrqZjUEaITSCFGtx8HnZxu4TUkAnjbvRkqdRI
         4CTtarDqp4LjSztbMTS/GikAjRDZEvGhUnrmS7+a7fYHugRtKAc0cFKEZDyN+dDDVxmS
         M78lY7hl7k4Zoetf4kXoj7rHH13I2GvLA363D+/u4eCCovZGLF4FTPt0B2A1Uk8U+8aI
         N+5ZB0OP2bSpUyIKB5D0GTfvRjVs1TvUMhXsbDYD7mWYI7th6e2pMSH997UYZtFvlDpN
         mDGQ==
X-Forwarded-Encrypted: i=1; AL+hErGg02ZW0BjLuDZI6vJ39XYOz8rCXg7VuFquuPPE5SFq8d5UoOjntK/b2rqFlizer2H61qgR6DLnbns4XW1nOQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFfc7WqcgVCDYXTLh8/2mT25c7xlV7DVq5ZMXW/weSZg5SckODf
	GOQX8W8n/XwuCdnAyHZ11Mlg5TUk0B/mC7gbN6WK+MtdmAyrzG1X7tO/9ICo3uvGcXUkOUSskKO
	pTOmiV1ZczK2bUXlkWpItBc5f/Ae1zEY=
X-Gm-Gg: AZFdTZfbKYKHbnTVSPmCA4fTUPKMf2rgcCtFQKzI4JrKRimu/9jjc2ENSGTF0iYyDG4
	/PwYs6CfHw9yXeXfVBTmq3j5F8pEQ+Ing5H0D+yoi90Am3lI1EAU2gMT09HAYNT7hwVHC4+29s9
	g8ck/9DOYNhL9XXQY05dq/k3C0AnH7VQZDds9rWfH/5tX4TOJzZWegTdNuvaBsh8xwcwZToM/3D
	3upNxh0DIprtP1rU3zz/38Vi+A09Z0tRRYxxd5mny12rw7tgmM9yUqwwMxJ9v05rFtU0zk9r+AJ
	RfvwP/RBErdLWEQoktdAFZTFqjfbHRcq6ATmLXGDOtsaUSZr6Gj19eMBE0t0an8XoprXX0toH+4
	KH5YEoGMOyLg+PgTuH7aj49CmsiA4jDXLcmCG3+Jy3X1REh4giZqFWdH3FK4vnkuMG7MorPf91w
	lhdtKgCPNX4WZFr35U5w==
X-Received: by 2002:a05:6402:c4c1:20b0:6b7:c8fb:53cc with SMTP id
 4fb4d7f45d1cf-6d2fcc6013bmr4811301a12.1.1798083937951; Wed, 23 Dec 2026
 19:45:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com> <ayv7V6zJ4fMbToWq@debian>
In-Reply-To: <ayv7V6zJ4fMbToWq@debian>
From: =?UTF-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 11:45:25 +0800
X-Gm-Features: Aa3M54rurr894B-XTDe9dPlPauAj21FPcUa5FlveJyt_JWgwAXdMZgw5oZNwJr4
Message-ID: <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Quentin Schulz <quentin.schulz@cherry.de>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_194541_537435_886621C6 
X-CRM114-Status: UNSURE (   9.36  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mani,

On Wed, Dec 23, 2026 at 10:18:52PM +0530, Manivannan Sadhasivam wrote:
> > + bool legacy_mismatch;
>
> How about 'type_mismatch' or something more descriptive?

The design comes from the v5 discussion [1]: phy-type defaults to D-PHY
so that the existing DTS do not need any change.

This is also what leads to the mismatch case: a new DTS that uses the
PHY_TYPE_CPHY cell without setting phy-type.

I would prefer to keep "legacy" in the name, so that anyone reading
only the driver can tell the mismatch comes from mixing the old and
new forms, and switch to the new form by setting phy-type and the
direction.

How about legacy_type_mismatch? It keeps both meanings: the mismatch
comes from the old cell, and it is a type mismatch.

[1] https://lore.kernel.org/r/94d47cab-10c6-4ec3-84a0-3bddc9d67f5f@collabora.com

Thanks,
Jason

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
