Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB42606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 13:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KHQV+uDX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5zS4pId
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wXtfWgZXj1gxoGYybnK7OVHKaTV+29eGU2JloJMpJWk=; b=KHQV+uDXa6Oarnvbf84SfMwTu2
	IkjmaSO+j96v7fCopfr0J5OemFnVpPdq0lkrPfx7cgYlxmcjSVoOBeAdBbdmKpqxpiP0WuXQrkQlG
	XlmQg1taXbd0xc0nHMTnbiLsRD8AjPyVH2rem1Db0H6S/tsCYOykGbFj902NyTkVcl85icHustvqm
	Eap5iXHzu1VMF9079HbQf7enORaRizoMStPd7onaW394otlHjH3m/IxChFP5xASxvp1mETw+4yUUB
	JEp63fhJkjRtIp26w9ylWzu3c80niD5paWiFJx2YL9AoJHsYcQSmn9T2cuXCkMbxE4XAtH40YJULH
	TXK1VQWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsE-0000000FAYy-29wZ;
	Thu, 10 Dec 2026 13:07:50 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsB-0000000FAWd-3UcD
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 13:07:49 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a9be758734so1727676f8f.1
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 05:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908065; x=1797512865; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=;
        b=x5zS4pId7PxFlRNWidbVHmaQunuugoE/RKfUo8c8NRbfSmLdC+UKlV+eqaZ66w5/Ky
         E22SmbywnPGw1dD0opqFv7eiY0HEaIUSJS68jtnvEnYc8RLlRfjHXUPyql9oP9pNmF+m
         rscG8+wZfauyHta5Exxf0zMkEyB4co+gnP25lsMJk6FiqXea1jRysACX+lMkcjgnwckD
         pdU+RB8QGcUUKey9mTfwynnbHa9b3eM2Mf1LJtmVf16c2bgXMLPPudlkuAFR/s+f2T7b
         VpYaHvWYBZhC8+Lj08/T6+rEmf8KyHGY6gp0Obe9daaPeYgD1oDQlP5dnSG8p+AwR0xR
         O2WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908065; x=1797512865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=;
        b=Lv/85dtiz16zT4t+sXoikYE8AibsumMAOMZ1B/mB0LlIizNu1VyOvUVO2K7vmIdEvh
         rIMZs28N3IkLNoJUgq1lXhPp0ao+LzHk1pIuDeOgtSsUy833oJP7hvxbZDSD283EnnKg
         99PYqGrcQ2zSxazSo/WnCw9I720Ez3oEC0n6SNeguIEottOuduMaeYYkSsmFeJmMDsTR
         +X6RwQjoI7kJ237EmO/FNn6kL2ntylEosMbXelFXgyWvcdyIdiOpKMWFsQph9PrrBp4z
         ztk5ByVz4hyTPaapfuQ2Wd8PftZvWCrL1DSUK1S17Po3zT6n4b7Mb2SLlzzqJj6m1C4z
         jaBw==
X-Forwarded-Encrypted: i=1; AL+hErE6vHYLrdIec42sq02zUEAYiMH/Q72/dkPH0bKHq1r2x1v4sVuFOtVCdNWx8r2W2RIov6pvnrUqMp+1aTXgFQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGIVHwdU2r42+fV7/hHx6Qt4bCTwFklAP8DHdHzZXbXgPbg5SFp
	rF1I1AT5nWwz3tpf89Ty8+M5YBwqwR4ryrO5Y0LGC9sDcY7EhvV3Jp4N
X-Gm-Gg: AZFdTZedsGgeXK02B0DCiM9gTqy6W/5M5MGlFuy+0yg3yp0fhtR2UZaRS0cKRd5RWuz
	IGFjlYkPRS+LRT1RR1zd/WBtzkET3c1z0907Ji5gxBr7y198sApxbqZ7Hxdc4B453YJ6Dk1VQF0
	NNItqIbqRL8gVY/ygllnmrdShnwdOYoZFfKe6M4BKrcQjJIaNjwPc68CU00Ji32zHaIVF/9oRTg
	BlOJ4EnESaXrbWgcuy44Te9jyzcWoQ937TW4izVd4WbpHfjKZbEpJB25RlWyv5q7rElNw90FNfq
	86d9XDuV5qC25f+DfuqCKR2hcB1USXtq4ReIz2NaOki7VswzPNc5CWpUbo+70cy+RDuoQrdd2QX
	lAJJwflHzkioHc6F96E+CI+uqXLVWU+JXkyyETv481RVZCO9FSbkSVAwP/oJXbT7Szg36jxzUE/
	RtZmGxu86xzRVlDk8Xf+ZR01Jz5Z3nxX4flZ3KOkKygEDAgxZ8YgqZOvg+0vSg/zAw18IXdkeGd
	Vd/8N/MQSNf2vIXFprFk6zhGuZhtlpKWCmTirFU5DJlWt0wczOYbPetaGlWEBDapO5vlqoCMf9l
	JP2sjFfsk55IibSmAT+T8w8rh2wU2QPmUStiBeC4eRnliijM18M=
X-Received: by 2002:a05:6000:26d0:b0:4a7:557:f96 with SMTP id ffacd0b85a97d-4e045d60485mr10848408f8f.21.1796908064599;
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13035840f8f.43.2026.12.10.05.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] ARM: dts: rockchip: Add support for RV1106 and RV1103
Date: Thu, 10 Dec 2026 14:07:41 +0100
Message-ID: <20261210130742.2028484-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165948.1280063-3-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-3-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050747_877872_E42C398E 
X-CRM114-Status: GOOD (  10.72  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 16:59, Weihong Guan wrote:
> From: Simon Glass <sjg@chromium.org>
>
> Add support for the Rockchip RV1106 and RV1103

Tested on v7.4-rc6, on a Luckfox Pico Mini B and on the same board
used as a Pico Mini A, both booted by U-Boot from the RFC I sent
today [1].

The Mini B boots from the SPI NAND with the root on UBIFS, the Mini A
from the microSD card with the root on ext4. On both the root is read
and write and a file survives a reboot, reboot restarts the board, and
the arch timer runs from the virtual counter:

  arch_timer: cp15 timer running at 24.00MHz (virt).

Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

[1] https://patchwork.ozlabs.org/project/uboot/cover/cover.1796900951.git.angelo.compagnucci@gmail.com/

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
