Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7BA606A322
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nlJQN2vw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=SEuSpzVb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0Rgna7tIr8qT94TFC4WINos7z4xQZy4gj8kehyiVgPc=; b=nlJQN2vwhrq1gwCzghTogu9DKo
	+9RnX5c//UHZrRBZatt3f7GIbcXYllocqvi8o7KR/uKc/lVeqfZhmEUTqx/zgAoE9hr8VnbW3akxJ
	8UJUJsJ8XAtXSQkVJ5OxEzEoxC8DjSOqB3GShmrKGaewGFt6PncWbw9/q7tCYvmcx0D5UbJSCFSQD
	GgQgDSmQAAw6PtXC7XwtmL3CUZHnYjTf+3lpjEqrHiyTM5u1l8CPvJKSrUrWtcHn9hAdMCmQlugd+
	c2HD9F/Md6oQdfinWPBSIOPvAA8qTux2BY+WVuS7lgpQnbQp7jUGcuy2wzHOUfwndSO3bIjrVp15k
	GoRl1Smg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXI-0000000Anz4-3G6d;
	Wed, 02 Dec 2026 09:22:00 +0000
Received: from fr5000-r.dnsiaas.com ([92.42.104.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXF-0000000AntQ-1QtX;
	Wed, 02 Dec 2026 09:21:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=superkali.me; s=default; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=UMB8/K97wPn40BrzBEjzIuriVbvqCo85QPUfcS5BYbE=; b=SEuSpzVb8Vtd0Tw2ZyiYhpgWpb
	SZxzIzSIJtlMMfexu59XndAYruOKrYwi8IpvVsZH+X//n/oxD1Yys6qi4kWa9A/7BWpW+A5xoJHDF
	SBuPSKFY755n0D3Jc7Q13tOrFolXLbybvxsseIJ3VYoQXATwt9NcOO+SIXHoS0/dlphvxoJe6Z/wh
	Nvkpca4UE8p8zlXTqVUJHc5zrz6hzOCflj5XN1Mr7bP0+lyF/HIsd2fjBIORMHy1yMU+DWrHkGvVh
	ZKmhB/75CPL88k8alSm7WMNjziHPu15kLA3YtB6VTw7AdGHDv4EOGpLHuduNqCy6DoL7eNckVqU1D
	qqfjTbpg==;
Received: from [81.57.40.39] (port=57552 helo=vscode.iliadbox.lan)
	by fr5000-r.dnsiaas.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <hello@superkali.me>)
	id 1xYgWU-00000001LgX-32lL;
	Wed, 02 Dec 2026 10:21:10 +0100
From: Daniele Briguglio <hello@superkali.me>
Date: Wed, 02 Dec 2026 10:21:09 +0100
Subject: [PATCH 1/3] arm64: dts: rockchip: fix LED colors on yy3588
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-yy3588-dts-fixes-v1-1-3a6316af5df3@superkali.me>
References: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
In-Reply-To: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniele Briguglio <hello@superkali.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203268; l=1436;
 i=hello@superkali.me; h=from:subject:message-id;
 bh=AKAhjA/Cob1RwLnkon3NwtypuHL+80SGbVPEwp0+TaI=;
 b=o3rWIVYIov8wnQnWNy4Z21aG2X9QPukhrzbyuWPNjPWDDcigz9S9DeSjv7w77Qkz5x4CYqoHH
 io6EqarnAi6AR13NSgBuTU/tD6spC3nypajsROtcb8cvqdLvV9nerzx
X-Developer-Key: i=hello@superkali.me; a=ed25519;
 pk=5tynRWQdL93CDcapJ73FkcCRY2PeBOJOIAoIhRig53U=
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - fr5000-r.dnsiaas.com
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - superkali.me
X-Get-Message-Sender-Via: fr5000-r.dnsiaas.com: authenticated_id: hello@superkali.me
X-Authenticated-Sender: fr5000-r.dnsiaas.com: hello@superkali.me
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_012157_564705_BB680C14 
X-CRM114-Status: UNSURE (   7.66  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The two user LEDs are a red/green pair. The schematic is misleading
here: it names the status LED net LED_BLUE, but the fitted part has no
blue LED, and that label is where the blue color came from. The
heartbeat LED had no color at all.

On the board, the heartbeat LED on GPIO1_D7 is red and the status LED
on GPIO1_D6 is green, so describe them that way. This changes their
sysfs names from blue:status and :heartbeat to green:status and
red:heartbeat.

Fixes: 66f407e2c3b9 ("arm64: dts: rockchip: Add Youyeetoo YY3588")
Signed-off-by: Daniele Briguglio <hello@superkali.me>
---
 arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
index 3f20fa08e1bd..dd1f78a4a3e7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
@@ -97,12 +97,13 @@ leds {
 		pinctrl-0 = <&led_pins>;
 
 		led-0 {
-			color = <LED_COLOR_ID_BLUE>;
+			color = <LED_COLOR_ID_GREEN>;
 			function = LED_FUNCTION_STATUS;
 			gpios = <&gpio1 RK_PD6 GPIO_ACTIVE_HIGH>;
 		};
 
 		led-1 {
+			color = <LED_COLOR_ID_RED>;
 			function = LED_FUNCTION_HEARTBEAT;
 			gpios = <&gpio1 RK_PD7 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "heartbeat";

-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
