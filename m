Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E86606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 09:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hmAwIyr5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3nfAo8O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1VZgH8HVB76qs5vmP3s+ZKoHj1mChIugGTsae19tRrA=; b=hmAwIyr5s8X7H0VHcArWWysSSH
	WgeGyVirCUU3DDEcYTPSN9UFZkfZp86UHSHZ0GOsHCrjUqe/Idae8TFeKDkUG19AyIxa0LBBGlF23
	uRTJoFG+163Q1MmD5P2nuldLQBCSi90lqaw/9oi4W1OiXdyQkAOdX08jfOeMbpnFqVC7yHhpY7bM6
	ohDvQITgvwm+RpAW+RqyQx5YbCV80XXHIWktcd/9AB8qbR4Zx5Sh4riBHz7Ahj8Gn39NrnkeEy4RS
	iPAhPz3qpH+iEFP1D3osAa42eiBzSGJ+La2k1ppDMqB5DF3yXeQivrT4wv5q7s8RTbCWlblLqQXgx
	TXexFiPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNO-00000005Mvh-0kiz;
	Wed, 30 Dec 2026 09:53:46 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNL-00000005Mv3-2AUE
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 09:53:44 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8b271e573adso3237691b3a.2
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 01:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624422; x=1799229222; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=;
        b=M3nfAo8ONnnQ7WeEkKoogbtbyp3qFFNBwcagpkCtcu11563Jp4bda+hCJHNmueH8hd
         f6rSgC4zZf5C4x86NPhyQRyGnGTbPzlUl5Csb2siEOg5qGlsXV9hBY1mP/qgER5z7/rM
         aiJ83OJeyL0uCUyiFq6X9/NAezi0g8mm/97WHt6BF0NGaTfeb/y6G1ipN9DgZBMKtK7z
         CNDQtkA5bkZb4/s2s/W4a5I4vFJjys4ZhsU96KlDHYc/gR9/m+tQ3iIM/XJUOHZeXfUF
         uy4OE7whJqfyZGVOCbV84MKjjtTt4yMRk3kw80IbXjTx6p1XAVvocGllWr/G65hLPHHh
         x5cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624422; x=1799229222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=;
        b=i0tUF3ZEl10iGCIQuNwahcAI0ppcfo9tsd8mcRMsDA1LfPlVru8T42fGtxq+eZAVzm
         Jf9YIJJlHz9OsK1ZbSqcLJWZJfWnGx7lQxvT1UMW29wSEzSBRxWzALrxJM166ZIVsnMH
         IZSDoPjrPbVXfqQks0y6paPyEUcfgF6HVQIZHpy9+GbfB3ZBr/vII/VAuLprgS/fNgVW
         AH3FBWjo3Zj4nnCWK+ImsBAlWuUg25pyRonrBcNPEqSMAj4OoOKgGz5bJ3c+BGU/3HZ6
         ZLVDFqc2dLOeiJFk7vrQDAksWSm6o/qVZ9Tdx/t9miYP2HTofhIgmAwF4NgVuK5DEEJ7
         2FTA==
X-Forwarded-Encrypted: i=1; AL+hErH6uvG5LnCUHDYJOl4NfVHyLmsoRH9VILGoCsetrobFij+gbaLiSLsYBBh5V+TcVDHu6cUXiBEtqJ9Sffagrg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHKvtPlGcXivs3TGqLKoNSd692LKVcHeG4vPGW6n3iSsGO6/r7g
	kjikIrWmToWh+j+BaiSPAgN5tg4D9tJ2m+fDg815g25vs0n35AU5DUKt
X-Gm-Gg: AZFdTZcOSyEgDETA/rxu0cRLIyqT3aJkFHuYY1//mjaPJzvPzDwoEC6bo1Z/TEGUqYm
	dmMz6PqCZtGE7PH8gJQdkeaa7l4T2M6kUo/DQJzjcFS//hlhawT5UVca603kV8rgvIxan453MY1
	/a9tAVvoa4wOsJWRNWYHLm2dVrCsQXuqkzSezZOtS5GS+XV/d9Swr6IGHEMjnxpRPgIHU9HSVCD
	I86Ls7B7d3DiCGJT90oLv6WdLw6L7FqstygImadrL72IzxibapYRB3jzygaFy0N0eZv9d0UbSr0
	fir2OtRsYVmR4FamUKd02yDTtCQ5L3VjCYs0IXv+0djAlB2N8/sEc8l1P19eGItCjkVrmwXUAOP
	AGPjZEaVOMu+HdjXSp4tSjrQzpZeZRlX8llE3Iv3pxKiYFT7OS+QwAF7qLkFy1EpveiDHhKhxqo
	OjNLlR5zg3lQygdb8vk4YKm8HIRaykMq8mseC1F8+H3Ot2JUm+19Hebh/VkkENRfj/PU2ffKdRQ
	PvWB/HyEVODfMeALTWnxbhOb9vv0guSlrXRGXnOBuyQwl3piyZRDVuzkEl+ybqE9t4PiE/K6Om+
	xMoBBAx82KPHakk6XHWk4rfYBIfdQ//FCGvh1xJsCifIgYYWwgBm68tiZaKM/4Ph6AXii3MzlMW
	J26qLppq8g7FvpInct8FMb1v3eVV4NdpwXKGGdSznUATbKvk72CYfznQ02ZSUN1xeZg==
X-Received: by 2002:a05:6a00:2e19:b0:8f2:3ad8:43dc with SMTP id d2e1a72fcca58-8f274d70797mr21438629b3a.24.1798624422114;
        Wed, 30 Dec 2026 01:53:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Subject: [PATCH 0/2] Fix audio sample rate support on ArmSoM Sige5
Date: Wed, 30 Dec 2026 16:53:10 +0700
Message-ID: <20261230095312.164558-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_015343_557892_168C2BCA 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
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

Tested on the ArmSoM Sige5 board with aplay and arecord using the ALSA
hardware PCM device (S16_LE, S24_LE, and S32_LE, 8 kHz - 192 kHz). Most
rates matched the requested values. As expected, 24 kHz, 64 kHz, and
176.4 kHz were configured as 22.05 kHz, 48 kHz, and 192 kHz,
respectively, due to the intersection of the SAI and codec
SNDRV_PCM_RATE_* masks.

Best regards, 
Phuc

bui duc phuc (2):
  arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
  ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode

 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 sound/soc/codecs/es8328.c                            | 6 +++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
