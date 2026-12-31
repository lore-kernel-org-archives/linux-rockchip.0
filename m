Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66140606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 03:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s7HHOjSo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bgm1QVss
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IvEmALYSckkam+C6GsW9NTOs8iydkCasoTDnQo6uBRY=; b=s7HHOjSoxHdyC/HCTWLPgO2FpW
	hRGAdPX0KYI76ARhfgWP4XjMvRpaVlgC1aWHvfgVbR5WYqK5LggNeN9tRa/gy2TMfBl/oXCFcN1HA
	9pXi2JefyQtAhEXdTPjIbTJ3k+H3OVTCAJuw9rsZ+MHBmC0MDP1rkdinEqnI4F11197e3VHK6/MEA
	DjwCCZ8J0dKmJ7VhC8Z1nYPRh6HSSbsS/7CLjKmw0STSAQXznqXw38I+1cSYdzpVzVHgRyo+5RpLQ
	6yJIIIm/7uTL+b8XSnXmwrsiyaKTjIwbrNqgBmFZe0ieZ1sOvoVM7LqOX6kq86+gx9Min/CESokEw
	rdAw1+pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gG-00000006oYZ-26NS;
	Thu, 31 Dec 2026 03:18:20 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gD-00000006oXi-0ohi
	for linux-rockchip@lists.infradead.org;
	Thu, 31 Dec 2026 03:18:19 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso1992956b3a.1
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 19:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687096; x=1799291896; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=;
        b=Bgm1QVssGt/QlPBXPU4X4THVQV+er7LptIemMI/AKotgeeHcZalQ7rdnreos9rKuwC
         LRRQ4xpINfyOvv8aAGpBw/kB8d6XLkX5GbSRdWvVUnEa8oGxf4lJ41L1EYSBms4Tl76W
         BQrV4ZF2yVgcNae2UhTj7wEV9ibrpxlIfmLCAUGw7jiC1+PGUpnQ4pM9vQMCUAwu1vit
         BTro8Cco696uT0XlqHnE23Dod3RT20NytbkiOOhWqkMxZkTl0Jpn0XpsGZxaEMVt2Jyd
         VHxBvhgNB/2n7f5k5wePfqoJnNcEfZN1AX+Nzq6NB6HAq5LXAFf78koJP2lI89PbERS9
         dH3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687096; x=1799291896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=;
        b=AM4OHjP0A61HKidfCda6O7QbOe8JL0Rt3/5GUKL1d8+Ej6Ra/H7GjZJYpC6rgrphme
         u7peqANWSN6Ikyspv/nR2PIFjMwuxKIvgT0bp9/P9edOgb6CSEeiUOtOtb7cEQ63CHX0
         eKzBl4eNO7o5R3vATSiH36O2M5QdN6EGHQbcWRT5uSwalpF9JvTdCv99BZ+HqxPnxDFe
         ASvN/09dDWYMmdfSiDFTKainKhX9W4Tbe27IFa9kfrN5PlSokP4MXQQruMnv+Ku9R6/S
         Tox4oaJ5Av1AyOlvA3xqfn7FegnqRN42HXn7lR94Urxicu72wIxQL7hOpxZLOe6QhXle
         D7XQ==
X-Forwarded-Encrypted: i=1; AL+hErG/Cb5RjWPCDghv/8SqIVhNxstxquS7VLO8yWL1ndgIvrWYVIf+WgCEwyT9nJm59HNxjS0AukY5UX7WglLD6g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEnT0wwScszdLRpFRnfcyRXqal4jJM1ERYZN01pW2aRkt39d5W+
	FDvJSN5rnKSroKOq25c7Hb1KBC8w34XNg2h2IIDEYYIePZKt6zh+dTHT
X-Gm-Gg: AZFdTZfgRHVcorKHliLWye0dhANIBmtFFib6fm0Woy/imWl4RZ2wplDazw2edBRbz+p
	yMhI1Tm0sCdNdOUqIVtf66Bt/MfDdiIZGg1hNljuDCZV5QyvC/x0ayz7XEAx0jo5cyngrNqb2tt
	S3EOiEfR1Hyz6NSmsWFtT/VLrDPlobLZh55E8RRPRlPpKsu6fcnuhvgN55BjNslMODpKfOXy2w4
	iTO9bG+F35W56xHxwn8mMUNq1n71w3RUqYL5uL63rYHKR5vN9lP+0NPWTujXA81NZH64wJAbXib
	TYuvBIPatG68O4Yup18zEjfoJk+d1dt0h/jISibUN+67vfO/VRnrQoAHANm/0XrvHL9UR1I09fM
	aX8TyM2XzR5C+3az4IXnJFBwKiPK6ivoZ9EPZmuZ+B0OJoxg7fbmeJ9rJFR6KTtfNK88uWEzxwr
	1FCxfbja3v1CJ4VvJK9o3pV5r3BdB1vXT5O/Kd/9giSCJxc7vdYtNHLl4ayh9NKE3JfM9m6GzkN
	WzpMbeBLgU76SzjMR+dbQ7u29sEnXm96LBhQX+AEry8NNu+kG7eNB/WRwl/HKc23PQPaHEaFs2Z
	Twx2PfiWVxrsNbsJJo7P0MXfr9MDZhxvlea0n9BvsuOJUdFCeP58Qro8PvFNTD9P9r97t6VuDsX
	nRLmyqgubSdgHuOjc4y7LMrxVu1b3lwO2vld2GW54vc6mfOKhTLk22+U5cpHTRaXg+g==
X-Received: by 2002:a17:90b:4ad2:b0:3bd:c18:3c57 with SMTP id 98e67ed59e1d1-3bd0c183da1mr1116803a91.10.1798687096183;
        Wed, 30 Dec 2026 19:18:16 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:15 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Subject: [PATCH v2 0/2] ASoC: rockchip: Fix audio sample rate support  
Date: Thu, 31 Dec 2026 10:17:03 +0700
Message-ID: <20261231031705.261930-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_191817_263961_DAD4AA3E 
X-CRM114-Status: GOOD (  12.70  )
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
Cc: Heiko Stuebner <heiko@sntech.de>, Shawn Lin <shawn.lin@rock-chips.com>, Liam Girdwood <lgirdwood@gmail.com>, Romain Perier <romain.perier@collabora.com>, Rob Herring <robh@kernel.org>, Binbin Zhou <zhoubinbin@loongson.cn>, John Keeping <john@keeping.me.uk>, Bob Hui <bg9oxa@163.com>, bui duc phuc <phucduc.bui@gmail.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, linux-rockchip@lists.infradead.org, Hsieh Hung-En <hungen3108@gmail.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org, Kees Cook <kees+treewide@kernel.org>, Jaroslav Kysela <perex@perex.cz>, linux-arm-kernel@lists.infradead.org, Takashi Iwai <tiwai@suse.com>, Chancel Liu <chancel.liu@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

The ES8388 audio codec on the ArmSoM Sige5 board currently supports
only 48 kHz for direct playback and capture through the ALSA hardware
PCM device.

This happens because the device tree specifies a fixed MCLK frequency,
which, combined with mclk-fs, adds a PCM constraint limiting the sample
rate to 48 kHz. In addition, the ES8328 codec driver rejects SYSCLK
frequencies outside its predefined MCLK ratio tables even in consumer
mode.

This series fixes both issues by removing the fixed MCLK frequency from
the Sige5 device tree and allowing arbitrary SYSCLK frequencies in
ES8328 consumer mode.

There are currently 19 Rockchip DTS/DTSI files referencing the ES8328/
ES8388 codec compatibles. The same issue may also affect other boards,
such as rk3588s-roc-pc and rk3588s-orangepi-5-pro.

However, I do not have access to the hardware for these boards, so I
cannot confirm which ones are actually affected. The issue has been
verified on the ArmSoM Sige5 board.

Tested on the ArmSoM Sige5 board with aplay and arecord using the ALSA
hardware PCM device (S16_LE, S24_LE, and S32_LE, 8 kHz - 192 kHz). Most
rates matched the requested values. As expected, 24 kHz, 64 kHz, and
176.4 kHz were negotiated to 22.05 kHz, 48 kHz, and 192 kHz,
respectively, due to the intersection of the SAI and codec
SNDRV_PCM_RATE_* masks.

Link v1 : 
https://lore.kernel.org/all/20261230095312.164558-1-phucduc.bui@gmail.com/
Changes since v1:
 - Reordered the patches based on Sashiko's review.
 - Updated the Fixes tag in the ES8328 codec patch.

Best regards, 
Phuc

bui duc phuc (2):
  ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
  arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5

 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 sound/soc/codecs/es8328.c                            | 6 +++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
