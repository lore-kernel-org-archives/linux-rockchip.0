Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068DA606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 09:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PzWoRjIH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/Ec1TSu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kBTxqsPKyXHU+31e2L2KACdYf6QlHF91CFomkMsUfrM=; b=PzWoRjIHE35US4H35PAIqCWiVu
	EvQUPyv9wmuxbKW+PnRTowrhEfnCK3I7wZuVI6q0zVRQ6Gdt+Ko0h/TKlcc2pusnTnQ0+690zMOtW
	ayGUiIAlGIUgXjb8hbzo9QtNRhn/pv+TjEZQ4Qst1kwjKxZN2zLNxuQ2Sb650kdolQaYMNTvr6TCs
	AiS0eIgwqZswGzRmt51LjQ1iZdGEx0bqSCTef3VHDbJ9ymoUs/n10t5nsKTwCLphF7NALrVcNH9w0
	7A8rsDNAonmrzN61p1ZZLll6KoyERDlRIBD8orhGy4C0A08Wnn76U8fdsa6fxUYkcN2ZSlSvJGOeW
	m3a0Oa2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNW-00000005MyX-1Ngo;
	Wed, 30 Dec 2026 09:53:54 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNT-00000005Mx5-2ebr
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 09:53:53 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f71743cfafso41360835ad.1
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 01:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624431; x=1799229231; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=I/Ec1TSuVF7XhH3abBHkd35g1Dhm59xXnIGus6xHZQmmsZ+Ituz7ZZCHdBKHGcv0xR
         d5afg4l7QQmIBuUN+J3pyRgEN6YAiMfcuzjBdr53D/KxRUJIyDmy6btwZ2d94jesS8LM
         EHMjbrdF6IRJ0vQsa3Wh8x45ps2BFX+6Egq39GiVlPdq5myh8tDvmiUhqN4eP3v2FfPc
         d96qUoGywy+jchl8xaRPKSp2EPvyCvAnjepajGqSmDYJPiphNpCe1KwJsD8qETQHpQBp
         s9MFjxuGLV3gSALPX0Y4HXHeBALYOiVDR9WSQvTczXcgDXaxFDp/4WEuBNIg8D5CLzEa
         6grQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624431; x=1799229231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=NbszI01C5NU9SHvQeBTBU+ZFotlXIZLf7BfGpsJl2bnf/Pr3qM/HFTOjiED3UVWaPU
         kyzujJp2WH9fbYYJLK7ECPMihj3Z0iw3a7A4FBCpzxekxUQXE8tj8Do85XuyeTDznxRu
         sAmk+FiCfL20hDiGU8p3AvNds5nIU6mKcFH1sTYThND/aYnyvJ9A0vPeEzeL2Tg/NgdL
         sFHXObQiG5K8/FDfuPA3OneEWtdu2jtLEKxp4h7bst6Bvsd94IRHn/KPaCrPHLVZrD67
         I8UvP6087+ndPsuB7dcoXA/L9skiJj27q/yi0CCMWmoo4QbJ2GUnZfqE5JPyj0z9gDoQ
         /DwA==
X-Forwarded-Encrypted: i=1; AL+hErEfT+/mJEg4HKNDmDb7tScwh1OBR0I+qvBqQgiITjlSnXhjrOvtPgP/KatPVyEIlqKa5I3tMBmZ2mmIik+Ylw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEeLdj8LvxHjMW1vg6BLvuAxVrxidxwXUnroESR/m/BZxPiXFMS
	uqlWSXE2E++TvuGCA4rG1QQd5z5WE40k6Ui9pL0byiL03X2ehmtdEXCh
X-Gm-Gg: AZFdTZeWeAgOzN0Ewu7nNgAiBnQFwIqzn+e6xg7Znc93IE81FTlQ5mzlZ/XcZas4dcZ
	XcAEEdmygNUC7aDQlj/dfaky/AyvIlGL2hWv+HrXsIC3vpyG3pfUJmhI2fVzS5ooupjWAR9pXcZ
	52PSpoP2iseb+pk5OuxK+H4ewVRzwHsx740x6/8DFzgYJYv2hBQ1WeZ5g7n2OQB91DUI5QyVdIh
	DcjYks/qufeuLUNva9onU74tpUgFFBdAeHwHfh39kUa2sjiIk3s/Ll6dDVB01CxQhTX9wW9lyfr
	0kMyVXZmPEUq3bY8bpiRQPRgDh6oc1mZkLFFvFI68Q/lkujgi2MgbUs48IA4lyflMQpJmI1a4Wk
	16yLIdPsJfqsnwpZVji5ubiW++rroWjkNv0cMiYc9I77FrXCIrKY1/SkNEMdtWrkdToYmZ0zxQw
	Fn9/xNxKOBREECZ8PhERpHDPUromRHeK2ehCarY1nY25R0ZSsNLa10mcwOfnG5y924EGI5zk3S4
	ZSrS0IfxL+ZVgMXiSyNtXe6OsTj3x7hzwpwB9T0R+AMfkWFTFfGftmnAAMe1wFsK4yGbWZ9vwAe
	L8UV4DIKyFZOyJhOetBZ++c+q+QTJVV4Z58wQ3dwhaWzPL8eIx5RiUrRSVeRCgdLMtK5COiJvdD
	YDF5BDM6MWdcsIB74CYkw0pJ+Oj2VrM53UzMR3JANr7GvThpkin2G1uHANMvvT1TqaQ==
X-Received: by 2002:a17:903:98f:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f7722fee26mr222961465ad.50.1798624430702;
        Wed, 30 Dec 2026 01:53:50 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:50 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Subject: [PATCH 1/2] arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
Date: Wed, 30 Dec 2026 16:53:11 +0700
Message-ID: <20261230095312.164558-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095312.164558-1-phucduc.bui@gmail.com>
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_015351_712665_D5A1C1D9 
X-CRM114-Status: GOOD (  12.78  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

The ES8388 MCLK on the Sige5 board is connected directly to the
SAI1_MCLK_M0 output, rather than to an external crystal or oscillator.
Its frequency can therefore be adjusted by the SAI1 controller
depending on the audio sample rate.

Currently, the device tree specifies system-clock-frequency as
12.288 MHz, which causes simple-card-utils to treat the clock as
fixed. Combined with mclk-fs = <256>, this adds a PCM constraint
that only allows a sample rate of 48 kHz.

Remove the system-clock-frequency property to avoid treating MCLK
as fixed and allow the clock frequency to be configured according
to the requested sample rate.

Fixes: f4a9c9fbf02c ("arm64: dts: rockchip: Add analog audio on RK3576 Sige5")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
index c5b2f22402f5..4308e6e712b6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -82,7 +82,6 @@ simple-audio-card,cpu {
 
 		simple-audio-card,codec {
 			sound-dai = <&es8388>;
-			system-clock-frequency = <12288000>;
 		};
 	};
 
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
