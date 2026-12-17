Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33456606A321
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 04:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qh83PChM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcAVZcrf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R9KpHutX54BvbiW17kbjqBqWycz/XAKsYOqNFLIQEcE=; b=Qh83PChMtTOks2EL4t1h+STc5M
	VrdH73t13eSN8kO5aiTbVq9fGdINuof3oqy1sytjc5MPSZH7RjyjQGG3lBdQ7AZY1qppmI6KtEQe+
	EiA3gDQP+J1FYcFZIsKMHYBe91JT3tGMRfMaovJ2+avAvqS1g62JLROaV1Mp234tM4vNKGUP+Jopa
	QI0XZAqgurK2ne+HD602sDGklI+6IMPVEt5veANgiVcidjE5Z6n8OjQ6ppSFHt7ggBULLo/cN4KlS
	Ay23lNJHfNHp0IqqjZsjMX/GKR1PKu7Z1tKeWohflvOFn2oF9sv8tO+eQUMMGNFc9bfQzZRS4xM6y
	Fk8LrbPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2tU-0000000FfFo-3Ofm;
	Thu, 17 Dec 2026 04:15:04 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2tP-0000000FfB9-2yEK
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 04:15:01 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-389abda70cbso403926eec.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 20:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480899; x=1798085699; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
        b=OcAVZcrfBwpSgfV2BUIhMp5gBPlDAxFGtyhl2EekS5Sma1ziS5zlH9cASjBRxwTDf7
         LLkyt+nA8l327RxD/y9dnbMTwKrnoYZ7lIvXpSJo+UhWYwtN37Dr9bUJWsy7tztE4XVk
         6uLXOMUI99PMRTNEltW2dvyNJaRMLzbVnaa/oTLhJbdiq8UCYACzXXsKmPZpfbzh9Kfi
         sWwFNuJAK9GJjhzDJ7I3Ha/ukoUfQoB84a8V9lVRKXYdRBoemxUFkJ9TM2lc/u1AUCGP
         72pmt1H4r3SsUS3MWMy4qUk6QK6283cd4UQpKEFNdVL6GC6HMz0rb/VKP2Qx03qvMBmt
         tpPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480899; x=1798085699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
        b=TecsobVpHXFrrrLYBs5xHPgvsWq8UH/EmtokKOwWm+40a+T+aSFEOP6z9lsajq03wJ
         Xgp7fKdWuXyHg3j+PCc48ZEyJ3XQEAcvkZfF4VTEoJ/1iKxPpeGYZ6fOGET6kWbyvp5/
         VrpH7ME9vJfyzbCRCQwbvLjt40N+IPxpCsyy4YEtks8C8hIFezAnLkiSKlfmbUb4p1ve
         rtMLtmSbUf7lrLtqP/HWe6k+g4SInsA/eXBfLFN94IOgp4uE32RGWj9FAGvpDsheT7gm
         JUBqHAgPrb7QmgtmbPaKHS+mslEZIopBo/+cQi7NsqZY8Xh/4ia1t55M+db+7xLWbc1h
         X30A==
X-Forwarded-Encrypted: i=1; AL+hErFGFMpquhkDGKeYK0SQGgvULTONrZJAW0bPVA5AjhMH4ogp2unJytG+LN/EntTTGobFZx1U08oif0RATtQLoA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEYZB3dRQv4cD5cyDAfNZX4UI9tWhddBFPg6EBwWzU/VcQBQC/j
	OLjcomYMOoR99P3C9P/NS1/DRsRwA7Hh7iVTbtjreW3GT1q9h8qgWVPR
X-Gm-Gg: AZFdTZcL+MZy0cmzbWTOGM8AqS75H0jC0h7RTbJaHTzJDYQ/neII3Tsbs5JRRKYWfu8
	8ZsflnE+gkfGyFbnlh8YJ1hTDQGLOK/HaVBYaTeHpQ8GZnxp5ifLqzCkV+6yvUnWTdpRGnw6HWu
	Jayx7Q1ymAPlXoXVZPgp8aq04iOzb6vGRPRhnOANezxYfhy2XKc/0Y9PDeZUdSlnhMzswsKWfm+
	XpitnCljdWv1qq6bFoz14XFhgWxljhSR6b+W1HJruYLkW6QvPRiSswWMDzIqKyRm2isEr6YARMF
	lEINXYtKGhiVG+5FFugeHb0W+0IgyZxvIeU+2AmhJNMUPELfXl6zOWOrz4UJbWDC+cf8L1E4tLZ
	gVd5axUoPuDgm5mdf0BG86cmMFBy4bRo39A7tRLge0RWrPH3zJmhyzDmc6oe5NlE/TYhmcetM4u
	BAt8ao9oFhtp4UPRJ+5IAg5Z624C4D5deSkKYzZRe5br4bB2/qbIS5ooAdTIM2yYWrs8dVPgP9t
	J5yNTihplnCR4DhbjgrQTXsUmzWBKISa9ZozBB6bHEcsRCvhzBNvXkGnEqJy9qvFJQNpxdiGbEg
	mTReUPXsZs02gzD11ByN+fMLNHddp5v3bcXz9CNXQ2Tzn3DpvY+8XtXjut0LYBErBFLNtBbYSxB
	BBA74HU9HEbZMzw==
X-Received: by 2002:a05:7300:2306:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a725a51bamr545473eec.6.1797480898848;
        Wed, 16 Dec 2026 20:14:58 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:58 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
Date: Thu, 17 Dec 2026 12:14:26 +0800
Message-ID: <20261217041427.926-4-yaozhonguwl@gmail.com>
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_201459_802399_AAFA5489 
X-CRM114-Status: GOOD (  12.91  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

poweroff on this board drops the rails and immediately brings them back
up, so it reboots instead of staying off and U-Boot reports a power-on
reset.

Firefly's BSP drives GPIO1_D0 high while the system runs and low during
shutdown, before writing the RK808's shutdown bit. Mainline does not
describe GPIO1_D0 at all, so nothing drives it and the shutdown does not
stick. Describe it in the PMIC node, with the settle time the vendor
uses.

The BSP releases GPIO1_B5 in the same sequence, and in testing the board
came back up when that pin was still high as the shutdown bit was
written. Mainline describes GPIO1_B5 as the backlight enable GPIO.
pwm-backlight drives its enable GPIO low whenever it turns the backlight
off, including from its shutdown callback in device_shutdown(), which
runs before the PMIC's power-off prepare handler. When pwm-backlight is
not bound, nothing claims the pin; on this board it is then an input
reading low, which also lets the shutdown stick, although that is not
guaranteed on every board. The pin is therefore left to the backlight.

Claude Code and OpenAI Codex assisted with this patch.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64..4de9adad 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -343,6 +343,8 @@ rk808: pmic@1b {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pmic_int_l>;
 		system-power-controller;
+		power-hold-gpios = <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>;
+		power-hold-delay-ms = <200>;
 		wakeup-source;
 
 		vcc1-supply = <&vcc_sys>;

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
