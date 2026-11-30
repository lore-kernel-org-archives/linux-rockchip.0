Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF940606A31C
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 06:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HGwUhZOZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C0A5S/XZKkXvjao1f/lZuaNDC4L65SeQNi7Iu6BgdLM=; b=HGwUhZOZiZ+O/aJgYFuqxyNiBj
	wwhApWJneB9CxtxTrVzb/ZPNpKDyyG8WBZwhmFZ5vHFgaurelq6yD94mwYWA4pwwCCMyv5V4lHXbx
	yTy4YhWMtBJz998dohL9DSWSy/t1qmjfAfAwvZ1zuwmygyNi6CoGW+Dhh/zw12iqTA2WxQB083toc
	Y1bbRAcKBIxzJXAc/k+Zyw99Z2kXRbTP25j6Sj+6Uau7nGovjUZHtyKO7JYYfgnuyItvccar+ZO4t
	gbLmnAQPE2akNGOgXtGyawZL3CQVT2XRQMAjJB4GxMKLf5XuEQFupKCBIkZmZ+6D00LEouZwnQ5PT
	fiQkk0rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuTJ-00000003Lwl-1hb7;
	Mon, 30 Nov 2026 06:02:41 +0000
Received: from c.mail.sonic.net ([64.142.111.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuSx-00000003Ll9-1w6B;
	Mon, 30 Nov 2026 06:02:20 +0000
Received: from fred.murgatroid.com ([70.134.61.105])
	(authenticated bits=0)
	by c.mail.sonic.net (8.16.1/8.16.1) with ESMTPSA id 6AU61tkf019390
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Sun, 29 Nov 2026 22:01:56 -0800
Received: from murgatroid.com (tare.dyn.murgatroid.com [10.0.1.21])
	by fred.murgatroid.com (Postfix) with SMTP id B3FA72A6037E;
	Sun, 29 Nov 2026 22:01:55 -0800 (PST)
Received: (nullmailer pid 4049039 invoked by uid 1000);
	Mon, 30 Nov 2026 06:01:55 -0000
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
Subject: [PATCH 1/4] dt-bindings: rockchip-thermal: Add RK3308 compatible
Date: Sun, 29 Nov 2026 22:01:44 -0800
Message-ID: <20261130060147.4048953-2-ch@murgatroid.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Sonic-CAuth: UmFuZG9tSVavo/5UNn+fS4VjXxEbaLRE/x8ESKSLTcnROnY2Q4qkuhBgR9Mh+/ZGnAVZEDECz/PLZSYNpIuqlPjVjXdGTKIFT2e6F3zO9M0=
X-Sonic-ID: C;OoL5i4Ps8RGo86V9W/3N/Q== M;PLQVjIPs8RGo86V9W/3N/Q==
X-Sonic-Spam-Details: not scanned (too big) by cerberusd
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_220219_506413_D8AD53E7 
X-CRM114-Status: UNSURE (   9.15  )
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

The RK3308 has a TSADC with two channels, compatible with the RK3328
TSADC apart from the channel count.  It needs no GRF.

Add the rockchip,rk3308-tsadc compatible.

Signed-off-by: Christopher Hoover <ch@murgatroid.com>
---
 Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
index 9fa5c4c49..f623f1fd8 100644
--- a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
@@ -17,6 +17,7 @@ properties:
       - rockchip,px30-tsadc
       - rockchip,rk3228-tsadc
       - rockchip,rk3288-tsadc
+      - rockchip,rk3308-tsadc
       - rockchip,rk3328-tsadc
       - rockchip,rk3368-tsadc
       - rockchip,rk3399-tsadc
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
