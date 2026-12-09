Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0687606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 11:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iCDKCgjl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=uW8X3jzl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YTD7k/hiodhrYO0PqSDXS/ArR3bS47RxcTUOQyG59bY=; b=iCDKCgjlD2RJKsdHK6Tvd/utpB
	CUZVjgkQ8XkNpyIvdYl6Zq07OLQ87Y/cluk95zUbFVu3x0zpZuuSehpIVg17ry2ZqUzMdCGR02VwP
	n/tf2EYFaa5phNKYY1b3r9LsDw0JxTkSViXzJLRSMF8Et8lScaoSQw9EvlPG4TnSfLdN+nQPSaFU6
	A/yJGZ7FoEJZCIQUJcHD5Auj4Lm0woNroypzXaSzhFa3oiLv+kJoZ1df25Zv1QN8H83A0DO8U33ag
	eCFpCs1xRbDMfXHCcu9OGMviLxcbQLdtHxyYKtTvwbJ0D14+vA25mUd83BKFBJhImSAQUX9ClOEqh
	1WZUL67Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFWE-0000000BjRS-1bCv;
	Wed, 09 Dec 2026 11:07:30 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFWA-0000000BjQb-3wUm
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 11:07:29 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so6438865e9.2
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 03:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796814443; x=1797419243; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2ssq7vPxq1GrVasSv4AYQjmhWMePtv7iyXqQGDfjHMs=;
        b=uW8X3jzlME/qz/z4/FHSAULh/V4fsyNdSR+U7J0n85+3uNUzCRmfjBCCUaj/rN44nJ
         x8zdKf/vQ4NhuZcYuw+5q5ZAtGEyj6YtP1JSBnBIoRwMPrmFw8gUg4jcqu4q+GBKdb5X
         q1UX42y4I3EE+ax7AgxKYobzi8On6gnwOd7GBOlq3+AcjsqvBuGQio+V6w+lHaURdaCA
         2iABspPkaZdVQhByXiz2QrC/03O254W/c+Ucj6GtHofyFdLD4WOwtsR1OWyG4QVJACKk
         2eqlzgVvgY4aSG3uMXAbAGaEmkff/fuoj2CVL/vfFnS5UBCOv/pgvkz8sXWQtmqMpQ6J
         5FKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814443; x=1797419243;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2ssq7vPxq1GrVasSv4AYQjmhWMePtv7iyXqQGDfjHMs=;
        b=rWbvvmCHFszhB6c0llMG2767Xwx6GAeuX9NCrJamY8wjW1PVDD9LiKiK/UwkLZHWEh
         AzkfYE6xZF35NZnsc/EpJYj5oi2YlgoO98U0EG7ZeUGEbNOUdlz46I0Izu82aruS6byd
         svLnGGmdqnaOoHANHpLiUN8x7yHVIHkQSIRyUguImiLpM+KqnKBXZMsiamOL5R29VAzm
         SpiA8q+dtieV/TlvSLHPrRY1D+SQYZkX82B0VRFTPGs+jcArOqLrOtRFSDfPoSA0Vs6m
         t87yvrjwaSC7N8wlOqfelc2+h+geY9aNXrnHMOojYv8wdE0ZWQyzWiEYxHRLQDNHZYOy
         ykrA==
X-Forwarded-Encrypted: i=1; AL+hErHUgPMqNT8o4jXMXgKQkU/Wh2E6/Ne1y/Z2Vo3+6NkfUrSbPCh0Btd+u+FsGL1GNTn4gtg8X2YRLUROePX6Ng==@lists.infradead.org
X-Gm-Message-State: APuU4Z+v3YCiFuEL1hbQdaPH71JZ9IFJEYob6GExd1IJNyh0TcWCA/wR
	NH6qRCFNFW8zrIth1CuNVxF1H9IVCBRJ/z2meyvz3uffDRv9NNnVhUOfAlhkt8WozDc=
X-Gm-Gg: AZFdTZcLMYQ3Bxu745D8qNYePD8liAK4mNzN3kMfabdWSiwNA3c67ld8o3svdQoOcfZ
	+jVysrPBroquXFBxbG9nMzpSyP/rCgIuICDydUhR3UllMPbn23nslMO2SPVGmN+mztK/iCLQA4Q
	5u9Jm1Z4lVa9qNR8qIgUQ0L3vc8BCH3MrmvXwKvdr/YQqqKnJOM6RY4pplLNyPEvUsU3JxDbyOo
	eOhPjw59XPkm7UgnObTOVxGvQo0Yg/y/dbzBwqBgOeHh4/LyE7cKdLS3h13i1cK6CfYoFxgDjoL
	TRPE0IAxFcTVMnxjbkqK+Q2wD4SkzvUaGpfsvHI5r1btM4EDjaPjVFckAd77X0wKNZhC4ubG1CR
	4PJNpjPa5k6PEAFNf1mbNAVtyjbI5+v8qh3lgGDT1RzPh6cMreseIHc+HmWfJw25PMrVLN1gfKs
	TJ31hHdNRWhaeNln22cicfNvE335uxPDW7oLx1tO2A0DkoLO13wT2RVf2UaRs9FcYJrXGSk0DhW
	V7PRHEb6ZaD/vted/rlfLxG35AyeeFk0rd/ol+q2kc7Jsws1HokmIZlg6r7FijZZvecAsovfYza
	RM/ybD+jlqFPlRLpKNdKYQgukdmd46NX5FFZXdvOTDCBs6vaYYHwotkDcdkmRhNQgT9ed/5I92G
	LvrfZLlBV
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr47121135e9.22.1796814443077;
        Wed, 09 Dec 2026 03:07:23 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm41355325e9.0.2026.12.09.03.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:07:22 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 09 Dec 2026 15:07:10 +0400
Subject: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAwAf2Xk2UBap6C/Ij50aeai2EnTucHYv
 1v18Q7uVjDJKgbnZoUsbzUdUwW3a4CHkG6CGiuDJ390nk6YHxjnZ2C0YSpxnBPuOw7UEnF/cFC
 7V5Zel9/zAkkKXP/Spu4uXL432LYPaKVTtHoAAAA=
X-Change-ID: 20261209-rk-dwmac-shutdown-3bca0400cf51
To: Heiko Stuebner <heiko@sntech.de>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Roger Chen <roger.chen@rock-chips.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2788; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ZgxTrm8zyNro6BKk9TjF4rhMrEAQjeMHTn0s4HAgISQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLmqVyvD7z895dr02rFO6oO1/cLPVRuzPfOlbsQUTl0
 aiv+/dt6JjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCqFxgy/HeZatnEYTtnYv/67utVLvr+WV7XN9Uv5qzX+qruuHjX+zUMf7jDq2b
 6FLUvm8k43XWZtD+7WeGBaIXw2NyqjR84T5zbxQEA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_030727_048386_5B5BD154 
X-CRM114-Status: GOOD (  15.36  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Close a running interface on shutdown, so that the GMAC stops its
receive DMA before kexec hands its memory to the next kernel. Do it in
the glue driver, as it lacks a .shutdown callback and nothing else on
the platform bus stops the controller: received frames otherwise keep
landing in buffers the old kernel had posted, until the next kernel
probes the GMAC and resets it.

Don't rely on userspace taking the interface down first, as kexec-tools
does by default but not with --no-ifdown, nor an initramfs loader that
issues the kexec syscalls itself: on an RK3576 board with the link up
and LAN traffic flowing, the next kernel then fails to unpack its
initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
frames sent after the handover found in its memory.

Cc: stable@vger.kernel.org
Fixes: 7ad269ea1a2b ("GMAC: add driver for Rockchip RK3288 SoCs integrated GMAC")
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index 01fec12aa16a..8cdcad7887e3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -14,9 +14,11 @@
 #include <linux/phy.h>
 #include <linux/of_net.h>
 #include <linux/module.h>
+#include <linux/netdevice.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
+#include <linux/rtnetlink.h>
 #include <linux/delay.h>
 #include <linux/mfd/syscon.h>
 #include <linux/regmap.h>
@@ -1789,6 +1791,18 @@ static int rk_gmac_probe(struct platform_device *pdev)
 	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
 }
 
+static void rk_gmac_shutdown(struct platform_device *pdev)
+{
+	struct net_device *ndev = platform_get_drvdata(pdev);
+
+	/* Stop the DMA before kexec hands its buffers to the next kernel */
+	rtnl_lock();
+	netif_device_detach(ndev);
+	if (netif_running(ndev))
+		dev_close(ndev);
+	rtnl_unlock();
+}
+
 static const struct of_device_id rk_gmac_dwmac_match[] = {
 	{ .compatible = "rockchip,px30-gmac",	.data = &px30_ops   },
 	{ .compatible = "rockchip,rk3128-gmac", .data = &rk3128_ops },
@@ -1813,6 +1827,7 @@ MODULE_DEVICE_TABLE(of, rk_gmac_dwmac_match);
 
 static struct platform_driver rk_gmac_dwmac_driver = {
 	.probe  = rk_gmac_probe,
+	.shutdown = rk_gmac_shutdown,
 	.driver = {
 		.name           = "rk_gmac-dwmac",
 		.pm		= &stmmac_simple_pm_ops,

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-rk-dwmac-shutdown-3bca0400cf51

Best regards,
--  
Alexey Charkov <alchark@flipper.net>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
