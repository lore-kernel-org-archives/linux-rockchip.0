Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CD6606A6B2
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 23:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Af7MaU4N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=LAAivWHH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FXVEc/TnB8ltcW21Q2QWwZdupF6ESXSKauFmFOrmVdw=; b=Af7MaU4N+D8pQFY35eO4s32Xrg
	f8I0kwqx9efTELsczkFEH6/nbw3QQB0ezvRm1X8mY0xGn+97QIDXDhJXPqTQbQgN9Yh3N+iw/Mr6t
	Cb6FLc1M4A+gO/+wN/2ADvl1RvlCjU25SBy7lcuiasyE7e2MD8IytOJCbZxQg5S4M2erQ7lpR1QKW
	j2wt9F0zpJS1Tq/LZLpWPiSRL9zj8q/UWYfzwt2Td+LvrjWKp6nGxjJBYQZxRrTyQ/0uNjQb08yVp
	RLTJJodVcTpcwiqhFjUT362Tp95ykJNHiCjTRTaaS5jo8FJeVbJdgSgQwGZs1c5c5FL+7OLktc3FD
	wVEl+KKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPzx-00000000gbO-35SN;
	Thu, 31 Dec 2026 23:55:57 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPzt-00000000gXG-1lsI;
	Thu, 31 Dec 2026 23:55:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Reply-To:Content-Type:In-Reply-To:References;
	bh=tkT/F+JvnD3dGFi6HMadz7TeeR/NYXgLc8RbPQdRtAM=; b=LAAivWHHLwS0fPzwzJTcccoYag
	zOZNZReXgZ/Zskd5kG1TIZiCpXrIORZ8vwkD0NleVvJ1Bf9mm16m9NK5+XogxYsXNltuhf8ZTEWtt
	GUQ33gKhwcufwAHXy1ZliN8dePwwIHD/JlWeNRJU9Jd4IVlotg+rgUwq+PvlQM/GuvhLsiIZSTPZZ
	plD8XABkxxFniBmQhjwj++gKX8zPX9TM2oiYa5YAaw1WCLD+k5elSNL4Bes7cYPQStScE3WbwBQFj
	vT/lsapIWQ8nMwPeWGzQiOVSHQyXqWVCFGPk3tXI4iuB1OJiiYH6KMXbbwPRDrGmTbW6O3YqUj0Hk
	jth6F1FQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: ulfh@kernel.org
Cc: heiko@sntech.de,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] pmdomain: rockchip:  drop build-dependency on HAVE_ARM_SMCCC_DISCOVERY
Date: Fri,  1 Jan 2027 00:55:24 +0100
Message-ID: <20261231235525.927531-1-heiko@sntech.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155553_568913_C14B47CF 
X-CRM114-Status: GOOD (  10.66  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Old 32bit Rockchip SoCs also have power-domains and while generic kernel
configs will enable PSCI support for other 32bit SoCs, there might be
special configurations that do not, which in turn will prevent the
power-domains from being build.

Yet power-domains are helpful for less power-consumption.

Since the recent commit 6cc03818814a ("firmware: smccc: Provide stubs
for HAVE_ARM_SMCCC_DISCOVERY=n"), we now have those stubs for when
the option is disabled, so now can drop that dependency altogether.

Signed-off-by: Heiko Stuebner <heiko@sntech.de>
---
 drivers/pmdomain/rockchip/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/pmdomain/rockchip/Kconfig b/drivers/pmdomain/rockchip/Kconfig
index 17f2e6fe86b6..b04365e70f06 100644
--- a/drivers/pmdomain/rockchip/Kconfig
+++ b/drivers/pmdomain/rockchip/Kconfig
@@ -5,7 +5,6 @@ config ROCKCHIP_PM_DOMAINS
 	bool "Rockchip generic power domain"
 	default ARCH_ROCKCHIP
 	depends on PM
-	depends on HAVE_ARM_SMCCC_DISCOVERY
 	depends on REGULATOR
 	select PM_GENERIC_DOMAINS
 	help
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
