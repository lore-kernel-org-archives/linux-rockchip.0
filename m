Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBCE606A68D
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 10:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=peeEh3BR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1yxF4la
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pmd1JZEz+NEXY4sdS1I46C4v3sPK9ONDV91mPwr1I8g=; b=peeEh3BR2XdKithNlVfHlxSqjY
	TsaSGU1ZY4mtNU5iSeHm7hLx8k6dxxltFhuLMvRjL5YgIfuTc4+BXpK6RIqkVawHjs19ej9u01w7H
	tORYIueZJDLcl3Z1q7FZLwX7AMKOaCq0LulVyibFs5rJ6ZHmCkirjGCu4NxUIZAyFDlE+GWfAZ87y
	j3cMyoCCDho/qHd3giw4EkySg3QuCZlFzCM2jUt/PnaBK/XTarF+O4DWBfmvNJeH6jMPktUlo+Mn+
	bAv+zvIUUOwzgpXXZme5+eLWDMdnTXOsTDMOsqaxqW04DqFjn2ONmudUcVmN72z3URlV+De/Hxf9B
	9KU578jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirE7-00000005TkE-393z;
	Wed, 30 Dec 2026 10:48:15 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirE4-00000005Tia-3DkN
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 10:48:13 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38af265f23cso15593099eec.1
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 02:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627692; x=1799232492; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=Q1yxF4laqIhas34RylATkC/d7ECF0nhzLcRj41qwR+ZS67aerZxhvWoiS9EUqzzqEX
         E6lACj/La3vcOlbmcCm1h+fS4EqeY5kC7C7cAoInU36BhtDODujK+/nTUHMxTvY+bI+w
         gcTHO6RfF2g+7OEC+fVEoZbrFDPlHvCmmLa/DwSmP7FfLJmyIIJmhosOBEy3+4QyOVyF
         8Ks7AEAcprSKh1LTZiaid4JNw455O4hoGkkdK6Mz1hLZrg49D4nAxhvA9Djfb4ChOL3/
         4LV9eIskYHtH8YoZI5AwwErS/8zQOC159c6jr5IuBbHaouAdoRuA+ASp+REI4yEv52pP
         HdXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627692; x=1799232492;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=p+FGMF90uQBNZ1+mUpZ9/uvfPQ3QEGkRVvRjiPfLUaEIVEZ8kWzbZkwy5BTytUAxpj
         7Q4zen4+4NPS5daPQhlq/5WUtJV9ub84uLVfMCylPG+XfLP4IStDuf+ZzAkKsRrLeHed
         MbhuIuqg426koW+kmGNAyFfPCr6R0RADYQhvYe7I6RgTCf/ySYUvCIInQpYpz2SBMye3
         SMn4XHchtaHmK41hR4TnkUSwxeoRjQJX5+BrrfAJ9LyqwXG+l5jAwAR7ZWYktJg0gKOf
         v3DRSpOWzfaG2U3DwK4xq3L8nd+iMNiJjT5KEfLaUv/vytBee9YPl+tis6pEf6Ld7JWh
         gPXQ==
X-Forwarded-Encrypted: i=1; AL+hErGR1zfDiuBXKkTjXoSx6OKv8IAP0h2Be4yEVxq/4FfemlRjWeDakULSFNGM7JClosvUX1GyhunO1/g+df5fMg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGzZEFXNfitFLLK54m9PJ1NvJKJjZOgvmQbny3Xxgu+X1MmNTgL
	b/0XMRtGoUc4UBp7Xb7hMecffiyqCZdTW0rhJlHUywyoVt9QW0cN6CHl
X-Gm-Gg: AZFdTZfp3EVb2/3Y9569oKos31Vyo1ZhzP3hh1csJTJPYfaV2muhTqho7hALxeHrOQY
	qsaRReeH819+BQzGNxgg4eKJSVDGs6r90ZCICaK/demA80StyYjbX7/6XX8V3h71rWw7pGnF7gU
	U65KnA9QFANhTGtCfVEwrVMMFh9g1p8g92WNasQK0cH2iTsNSE74Rks3annvV38ofXFZy+ExY9F
	M6pnPN58p1GkajQJvmGgurvYo2P3vnRCnH+MhG60lEX5Wz3ZiC1FF5o+xSU3I22mtivAQO1rHUJ
	oyjQyvmWojzvnYuIpn0CuJt/Jp9/nSXQ+UTVPiHz0MPLsAbmXRB3gi+z1wbXtyvwtLvQ7Kr2YpN
	PXz11Abbq336mEwoF8N1iUzI3wzzoS8ZW+8ML41CfSE/A5uCk3YFkUt5GudEiELjOHKUBScmj0f
	kVay3WdFDTtA6yzSAK+3PEJul2bKRnTkxt0o+oTiKJbFz4BocWMFBcWU6BKrlKGM4sRZduDPcjo
	YSiK2HPJcBqYi6lzvxmwvSB1798WqA6yov8qXll6F2BtjfnbztXdQJ4iStIh5fph4HwTe/qKUDE
	sbaFFt3bBYS+aUHIRNWqYS0PqnjQYvGluJAoO3VpNG7oMeRNFJqMhO7QZfwxi/7mUhMCeQUbUEr
	BHp7BkVrVmlR1Ilgn
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c9b7f9c489mr25453010c88.15.1798627691699;
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm97859539c88.7.2026.12.30.02.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jakob Unterwurzacher <jakobunt@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] Input: rk805-pwrkey - enable the wakeup interrupt during system suspend
Date: Wed, 30 Dec 2026 16:18:03 +0530
Message-ID: <20261230104757.11546e813e24-utsavbalar1231@gmail.com>
In-Reply-To: <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-1-cb12621c1fb4@cherry.de> <avUGEQhSKlko0Fm9@google.com> <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024812_810344_E94F181F 
X-CRM114-Status: UNSURE (   8.00  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jakob,

On Fri, Nov 20, 2026 at 02:42:57PM +0100, Jakob Unterwurzacher wrote:
> With this, rk805-pwrkey can use dev_pm_set_wake_irq with no issues
> (tested on RK3588-Tiger).

Same here with the RK806 on I2C (PamirAI Lapis One, RK3576, v7.4 plus
board patches). I use what Dmitry suggested:

	err = devm_pm_set_wake_irq(&pdev->dev, fall_irq);

Without it the power key does not wake the board from s2idle, with it
two of two presses did. I have not tried deep sleep.

My tree also has IRQF_NO_SUSPEND on the i2c-rk3x interrupt, and I did not
test without that.

If v2 of the key patch still uses devm_pm_set_wake_irq(), feel free to add

Tested-by: Utsav Balar <utsavbalar1231@gmail.com> # RK3576, RK806 on I2C

Please keep me on Cc.

Thanks,
Utsav

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
