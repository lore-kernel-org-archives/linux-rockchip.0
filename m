Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7B3606A31C
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 06:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uye0yG+Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sAUvj8BtJNv4U3vzKdO16VitfBDcB8gvBKdrlC4yUwY=; b=Uye0yG+YCs4HwC0o8ANFQmdWqx
	y+5FQmKzjKqJf/dhfDKBmgShoEDBmtzpPcBahPOLtGTHMZJz7QWacKIudysLFt4yAf+uP1pUz0orO
	YrhY2GQWSS0BEDq7wpe3p/LsrWy3oXDTf2XnrWIbIpJ6zEDE+g0o1XvZl2RhydnE2dzuyXUmRxdNb
	hlYIvIFmKOsyNEjkgQV/AL6h7C6aFMUXmnE636zPjwhEYAwqXaXRn3L/bI4gZXKvlu/XDa3RNIaNw
	qyDKWg/dZLD6zey+SHE0eusHhuvafG8wsEioDwhGm4YuSHb1hoJrknxksVWfG7oN3x7QZVEOcp0Vv
	AsfwE9Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuT9-00000003Lrd-10wE;
	Mon, 30 Nov 2026 06:02:31 +0000
Received: from c.mail.sonic.net ([64.142.111.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuSw-00000003LkW-2lXT;
	Mon, 30 Nov 2026 06:02:19 +0000
Received: from fred.murgatroid.com ([70.134.61.105])
	(authenticated bits=0)
	by c.mail.sonic.net (8.16.1/8.16.1) with ESMTPSA id 6AU61xGN019515
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Sun, 29 Nov 2026 22:01:59 -0800
Received: from murgatroid.com (tare.dyn.murgatroid.com [10.0.1.21])
	by fred.murgatroid.com (Postfix) with SMTP id 3E8802A60349;
	Sun, 29 Nov 2026 22:01:59 -0800 (PST)
Received: (nullmailer pid 4049061 invoked by uid 1000);
	Mon, 30 Nov 2026 06:01:59 -0000
From: Christopher Hoover <ch@murgatroid.com>
To: Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org,
        Christopher Hoover <ch@murgatroid.com>
Subject: [PATCH 4/4] arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s
Date: Sun, 29 Nov 2026 22:01:47 -0800
Message-ID: <20261130060147.4048953-5-ch@murgatroid.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Sonic-CAuth: UmFuZG9tSVbeNEKMt/it0XhDF4Z1EXNRCcbjUoSoHp11tLHkl4hiRcJcB0yRlKl8I44v16T+lFpRLIrd1QTK55Ga2uQF9ZXbUtECKCC3poc=
X-Sonic-ID: C;7rYJjoPs8RG/7KV9W/3N/Q== M;8KAdjoPs8RG/7KV9W/3N/Q==
X-Sonic-Spam-Details: not scanned (too big) by cerberusd
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_220218_726593_0C154EF7 
X-CRM114-Status: UNSURE (   9.75  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.6 (--)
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

Enable the TSADC, so the ROCK Pi S reports its CPU and logic
temperatures and the CPU zone can throttle.

Signed-off-by: Christopher Hoover <ch@murgatroid.com>
---
 arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts b/arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts
index c1e3098b9..4b5b79a0e 100644
--- a/arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts
@@ -336,6 +336,10 @@ &sdmmc {
 	status = "okay";
 };
 
+&tsadc {
+	status = "okay";
+};
+
 &u2phy {
 	status = "okay";
 
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
