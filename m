Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32F7606A324
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 08:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PJIYQRcF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hI9uF5ng
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dn2jj6b+nwdt49QbapqaAXEK7tln3Mhs9Yv4K3B7gm0=; b=PJIYQRcFSQnOMXsayBUXEmLBUV
	0axoY549iXEOYDy0LuPAk3Z/Ko8Z/WvugkMyyxtbgemgChCIsAyanLg83EBqzRQ275VxRLAk59SnB
	Hn5OpaE/Tiu3xyczPLe2hH1urfqwtkHqy/t0Jl+Z6/KxCA9zqqH6o7fYI75RSFWd2oE2mJ7Y8XHnm
	jrlGoDAPiuiF2MNtvlfLGFh2WiM88eHQQydzzgDXbn521Mjnu5GqghXnvQfHjivvr/2YQx24/E9kA
	mH/Tr+j8NYPFtzSaT4B3t+J2XPuWOczC01giNymKoF+wc1HOcqFCR2awyVXhczYHdCCZYDNuhqeCE
	PcroT7vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdmc-0000000EeR4-3DkY;
	Thu, 24 Dec 2026 08:02:42 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdmX-0000000EePi-3Xcr
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 08:02:40 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6d0207e1610so493811a12.1
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 00:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798099356; cv=none;
        d=google.com; s=arc-20260327;
        b=CMZt31wnR0Bc9Mj4GbsnbMPijUxSy96QiHjUjZvlBzWRSbJog0sP/vIbtZyZMhHm2a
         4GPwCSoZtTY+AiOwh2mSN26kmwMTKTVE3xZz4oKgJoNyVOJ8OQg7C48VdazYUVHAClGL
         yEHHILceFzZ9d6og49cS7pvlCII+RJx+sZ5+vyUMbOSXH+Sr82cIj6M7mFLj1BznofcL
         7T3WGM6t+55Nrj91srhN4hTltDm546uu3f8Tnpc2CJ91/ysp3VnO7812kMvi/woB00aD
         q6GeXsy8zjkzwCM1cDCu8RwGv1tK5pPwJEkHeW6HIPWtzY/zj85k4xge44Pcie2En1GT
         hFKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        fh=hxO8r/psdbTC7hcUyu8pwoJlXLn+C2iyd61Ou9r8TNI=;
        b=kLwd1otteXiHsVFWWuFoceIq7weMkTKdNk3u3d5XJvWoSnMlZ5yHJhjdhl7+sJuDqu
         5GVoR3olyRo8XUa2nuh0IODT//fAFcvVSK3Pj6sFjNjnKJRnqgQFedLgscoO4Filc/9B
         LMDRtGkatqmvbVXRlut0NMZ6eIzOzulUrzJYARcspKLUWkRwFIUrXWrJlj7GQLXOY5Np
         vCEv4VscvLQn5Z06dRpx/O1XBvE7xK16DoMx67WZq5ScIGCahssN4SkWo1wyAvicAgs8
         FfW0+KZwa3MKgd7voagPgPPGZzxZBwBWWCwaNHs0n7DAdVSqJU/JJPkoYyoAaKIKuysu
         37NQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099356; x=1798704156; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        b=hI9uF5ng4MNLrUKIGZ1Vg+KzAokDwnP/sF20m+3BjA91yENx8MGFBnmtRrIAcycMDe
         glTVqeCQdrx+VkscjFaU3/txxvheFXPX94hBbWudF/9uKrDV0eNjr3V/a10HQdPKaxDS
         /sbVdtOS1rzfZabu+BTOWQM4lRHraIMIooQRM5RlF6gNUhahH6FuCL3WcV5EgfDlpPHj
         7Q4kktPzHx/JExouM2bpvzzHystL85VyLs8qsyscPdmYmIbMQefWJWefhqu+cv47awEK
         6ZCQp8QRCpfiy815ACM7VXpWpJhBj+cLXs3BWcEfPXc5rycLPC/l4nihv4BSX0lrQvcA
         XrmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099356; x=1798704156;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        b=bdmCEzCyvi6jUJee4plgUtTdRdhPIpNEZjF+9FG3XpvE/IDcL+4Om/ZPFloi2B+NGL
         T9pC2yPhwto00vKPdGM7w2di5Y6xeJ/FIWl/neEDOCyfpt/izzNTaeOMB4KrNqKRqhpt
         OEk7Q5VIMfGCZ3a4NNKmDsbSfgeNDByuQPuT7sIZI4nMS8/zMfGD4Qy9NUq9C4V8FgG0
         fv5kzXhOUYCMVAhN93pQWmyAG0jnXSl/FDN4jY/FEiAEHFt1SR2k00tRtpSuP+Etr0Ws
         YpeR0ACl8ljUMoLcJ81PAwxQA17P2c7CCXKuxz0Ods+lOk2ctSDdl+kuNy9sHUnGkwbC
         J6sw==
X-Forwarded-Encrypted: i=1; AL+hErGicpAlO2e06i7KmMKbLgAMxfIgtrrJ2OnqVfJB4DMP4dfeGuECELQrbzlCfKeodtr1aVJVVRjxDnUkjmVISQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHtHVb5scuDIU87eK1AzXSvq916TjOguTVm0A+7HmENFeeEFtsd
	B5kB36/rwGYDKaZOZsJRQWbUCR3DRVYhggZ/ekGpHgUMoKQZiK1n1B9xTq3wiOOOypmWCMExm6E
	mekHzBslcLtIwP+a+03lcPvfWo5JqydU=
X-Gm-Gg: AZFdTZe12HCDeTiHX3EJHHqqqZV+1JXK9D6cfq75ecLmrP2L3y7H7pLn9LdjxKXlNYw
	arp/t/UF2gAsU6WmrkCzUAsIPwGURgum1Q8UccxbyHCa0fwqqvV5B04kvMuZq9t9V9JpvMgWVr2
	W+tgxluUGo0HWuek69nGNV+ba+85S+QNvgnULHt+qT4MD+3lfA1LltApKaT0p7JIAE+nXwmW12N
	QAfHNqeVkyhvOu5CKEinV45HfWqVUaCwnzBHFHRMPMGfuzcG3JT7VaPEVZ0tOgx//fY+4SIui9g
	JAIwmoBxWijTetBAPDcz4W24yf4wKhIQLBXNu58ADz0b4wRMSQeQG3R6AbaqnF/gOGQ3mSNo8//
	ixq7JPHC3LSh+GlKdnUQyjGRIoVJh/ujUvvxrGBoYdyBMuTnRGuctVDgGXkWjDZhoM76xnooZLP
	73ZJvNJwoJs6Ptim9p
X-Received: by 2002:a05:6402:c4c1:20b0:6b7:c8fb:53cc with SMTP id
 4fb4d7f45d1cf-6d2fcc6013bmr5091221a12.1.1798099355142; Thu, 24 Dec 2026
 00:02:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com> <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com> <ayzJz1ROTuDeNhDG@debian>
In-Reply-To: <ayzJz1ROTuDeNhDG@debian>
From: =?UTF-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 16:02:23 +0800
X-Gm-Features: Aa3M54qf-7lb1QlVXuVi7hrnysQ4vXGM0NMh9vdmAvZ3plYk-4YBXp0x4ag33Do
Message-ID: <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261224_000237_929957_292F743C 
X-CRM114-Status: UNSURE (   6.75  )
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

On Thu, Dec 24, 2026 at 01:00:44PM +0530, Manivannan Sadhasivam wrote:
> 'legacy' doesn't give context about 'legacy DT'. So use 'legacy_dt_phy_type'
> maybe?

But the flag is only set when the legacy cell does not match phy-type.
The existing DTs with the legacy cell PHY_TYPE_DPHY do not set it, so
"mismatch" seems worth keeping?

Thanks,
Jason

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
