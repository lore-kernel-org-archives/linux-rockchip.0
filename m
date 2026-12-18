Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA22606A33C
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 15:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kbdt1YPl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yq+4V7OD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FAAhAgwixbaNQlZzS1KAxR2iy58Dk1LTNkqfR6ig4QM=; b=kbdt1YPllGvrBA2dr9h4r4NctS
	uAeEcyA9FNEtzNP4rLIfVTl8u6mAX2Gvf4vHz+NCHRFGXlziBT1/SxCCjNbyM1aKA+yLRlqOkWao0
	tP3fM3/Wz/0dq8+Tc6nKHMyAb468SVZ4w3K/gh+jait1G2eBBNRLKocTOAnPILHB9Fh5uRNHiQFf3
	CfbWp4hQXyuTZWmB41YlKYubm0sJfL6XGTlKkuHXVMJe03ZyGbPJu2Cw0UgT7AIRsQf4WnOt6yRQH
	8xbQ1a8A6G36MYMfPuJ8qggLYo8XXdGu3YbPd6ZLVlwJWD4247nAF3IQXNA5irqIZHosoUw4VG6x3
	5TpWj2tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZVJ-00000002r7B-2jdK;
	Fri, 18 Dec 2026 15:04:17 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZVH-00000002r6C-1Rd8
	for linux-rockchip@lists.infradead.org;
	Fri, 18 Dec 2026 15:04:16 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so556835f8f.1
        for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 07:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606253; x=1798211053; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=;
        b=yq+4V7ODTLRReevdC3E4W7RnTnNg4RsLuCddzUOlYLk3W2JVGNAbAg2GLz/Dut7kSW
         zbFetW3HBiy7fWKh8OtRPVrAeZ1NWkobvmjST0GRF2nyzvLg5XGfv7EBpSjgDqubfQLH
         Od3nWGOiyEdBubuxMSOVO/BlIRPtdYKvCQ/ZAb5mu8OXP8o4ddX+3M1khJZNxskhMY30
         X81opEABLEk8L2QEvEkY7HCyu8dCuA4FSzeXtgFJMeA3GhKN/tMyRSTxHZH6vUzG3kXF
         fVtWxHMrCmaNK2d/JhIAbGOqVccg7HOexv8+gcEcFhYO++aQk5+gGnF4w9FF0Eil96cR
         JMbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606253; x=1798211053;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=;
        b=C4rK4XotdfQr787TbLOHqfeD12iFMExoU8yrFHI/KMRc0uS3URRl19jMgfH/73aYva
         Nu3CucBkKvwc0ds6v9UxsbbEL5yUDunPN/E++a31YCoHkXmjodr/y8qqh019hT+vWLO+
         XcgpIRdbjkd8wOST2AIRiAGB3niJY/Com7rr5jjlP6OB4REHKdtScTZnsB1HdxwIRfZJ
         kmItfL9mMo4cuzw913B4sQ44YV4tkfvMtwWJiaTvQ6ckatZx1tLyr0LhnYgpN04NSslY
         qpGbGWFwCl5ry68UFYsAZLIiHL4PJoxxdVLN1YlQQUTVibpuWoi42HhboaPFjaLyIkNm
         bctg==
X-Forwarded-Encrypted: i=1; AL+hErF3wxcr4atZeZGkG79qS0LkJiNueujk26wfHKZkGzAoa6DjisIgwu/8cRAiMDPKx0nFBW4ViTc/qzdZCeorSA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHEC3o7+UANxs1depGaOEQc7HWp9tO5E+7pW8Rv3GW0vsbw2k5L
	TYW+A9iJrFPxUcNipANdhbiswnnPMdrAW1JzyYKOTLxjj0/8L9svut6N
X-Gm-Gg: AZFdTZfeWav40779y3ksSq/0y5pCUddObbX0ZnY0DBFnFLnqUaYhyEQ/m71SpJdA94o
	ZKPYZSTsAbU9hhGL1FwQXSFjFcS02UUDT9WOai+qFHxA3GzLW7NmghQHS+iYH9SHJQzThJLiq+C
	NOzWcTghDdFfdGg9dX8tpoatqpHx6AfmVVW18zIvNCvub87F2jnSSEWcYQ/sfuHUbm/534MMDjj
	VIDhvjg/xLpTLH2fC/ly4098k8CDxJtfeQG0sDfH775bv47Bzfs7gsJEmMFzsHG8J9wVu7JT8Bl
	4gWJMp3lI+2f1YQ+7zWKnDlSmjO/Fij9LC/ZoCKwS83PbDkXoBuOxzWDsss4MRNc89ZMqfaOGb9
	liOmaTKRL6j9t7xW/lSRtMUN8DfAh/DUVqoGmVV5oZZbSZNip8IIl5nOgSrEAalZkQFFpnKVDgL
	MLyW+Pma956aUPYL6I6DfyDJwPjylCn2zDomzSJOwgbH/4aOp27FaF7r9me0M2IJzYtKvD7vPLu
	IUXg5CLzwamprV0EiJ5eKaSQn7aGJPuRk2nIKb7YlCvT1Rw9JHesgUm5fRX2+PcFuRDaFekmeSS
	NdJhTsIdO2X8yrORa+olywTyPD7XbictfnqJNxePVy2AE6XoCO+7AwXAdrVcm6rnhMGlGcEoIVp
	fhp7PBVpbj4iUypprLgLw
X-Received: by 2002:a05:6000:18a6:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4ee5041daeemr379477f8f.2.1797606252805;
        Fri, 18 Dec 2026 07:04:12 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm18806074f8f.42.2026.12.18.07.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:04:12 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ondrej Jirman <megi@xff.cz>,
	Jimmy Hon <honyuenkwun@gmail.com>,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: Fix hym8563 interrupt pin on Orange Pi 5 Plus
Date: Fri, 18 Dec 2026 18:04:10 +0300
Message-ID: <20261218150410.104673-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_070415_397181_5BA475DC 
X-CRM114-Status: GOOD (  13.13  )
X-Spam-Score: -0.6 (/)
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,FROM_LOCAL_NOVOWEL,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Orange Pi 5 Plus (verified against official Xunlong schematics
V1.1 and V1.3.1, sheets 08.RTC/FAN and 11.RK3588_OSC/PLL/PMUIO), the
HYM8563 RTC interrupt signal RTC_INT_L is routed to GPIO0_C6_u (RK_PC6,
ball T29, 3.3V PMUIO2 domain) with an external 10K pull-up (R229) to
VCC_3V3_S3.

GPIO0_B0_z (RK_PB0, ball L30, 1.8V PMUIO1 domain) is actually connected
to WIFI_WAKE_HOST_H_1.8V on the M.2 E-Key slot, not to the RTC.  Using
RK_PB0 with &pcfg_pull_none was copied from the Orange Pi 5
(rk3588s-orangepi-5.dtsi).

When GPIO0_B0 rests low, binding the level-low HYM8563 interrupt to it
causes a continuous interrupt storm (~4,700 RTC IRQ/s and ~28,500 I2C
IRQ/s on fec80000.i2c), keeping the threaded IRQ handler in D state and
raising the idle load average by ~1.0.

Fix the hym8563 interrupt and pinctrl nodes to use RK_PC6 with
&pcfg_pull_up (matching usbc0_int on the same PMUIO2 domain and the
hardware schematic), which also frees GPIO0_B0 for Wi-Fi wake.

Tested on an Orange Pi 5 Plus running Linux 6.18.67: idle HYM8563
interrupts drop from ~4,700/s to 0, GPIO0_B0 becomes unclaimed, and
scheduling an RTC wakealarm fires exactly 1 interrupt on GPIO0_C6
before returning to idle.

Fixes: 236d225e1ee7 ("arm64: dts: rockchip: Add board device tree for rk3588-orangepi-5-plus")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts b/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
index 1459866..572b892 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
@@ -189,7 +189,7 @@
 
 &hym8563 {
 	interrupt-parent = <&gpio0>;
-	interrupts = <RK_PB0 IRQ_TYPE_LEVEL_LOW>;
+	interrupts = <RK_PC6 IRQ_TYPE_LEVEL_LOW>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&hym8563_int>;
 };
@@ -298,7 +298,7 @@
 
 	hym8563 {
 		hym8563_int: hym8563-int {
-			rockchip,pins = <0 RK_PB0 RK_FUNC_GPIO &pcfg_pull_none>;
+			rockchip,pins = <0 RK_PC6 RK_FUNC_GPIO &pcfg_pull_up>;
 		};
 	};
 

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
