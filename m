Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C88606A31D
	for <linux-rockchip@archiver.kernel.org>; Sun, 13 Dec 2026 19:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eGkEDBs/;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Xn3oGTvV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vjnukghm049Nrmu8V0qvXqAXXTqi4XFwmKyay2nrTmw=; b=eGkEDBs/+LK+HmMXXy1uXx5jd9
	d7YnkwO01iqQp1PyfjhBYSfr9lleyobA8iPAgHW49ODhIY2j8brbP2K6Ja+lVRjPGq0HsvDAwYKvc
	bkSFW+N/cTR061saqzahCHcvnHE1LTlN8mJWABqxyDM4DkvVloR6NoblCDoNSzRA1cHXvuHIV2Iaf
	EPl2Z+zuE1OXvIR0Ve9R8trYwd64cbzdZc5HiR6BKTdm2KsltuyB0P16bjXEEUCXkDOJb1ojjBMLD
	bSzvJh0ThLTajeXygBSlJljsJyddaBPOKciRU6jNodUPVHCf/wSdoV48G7sxqc2GXM9ExTsIdwf/y
	uFeMs4Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcoqd-00000005air-2pZh;
	Sun, 13 Dec 2026 19:03:03 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcoqa-00000005aiL-1RQr;
	Sun, 13 Dec 2026 19:03:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Reply-To:Content-Type:In-Reply-To:References;
	bh=78NzWPTW1lxyA4brbT4a4UKG2mmIwDtJ5lRJKqcOOgQ=; b=Xn3oGTvVjny5KurBZD5mBcfM0n
	w8uyBM3zkKTIRH7V8IaKH0erwuYBzzz+JDqcXxdRY6enm7Xr2748SzW6MyJuroCVi3V0+LxzASDaO
	mV7/d7AqLjHIGJtsN9+mvNd7fLh+2tMgeuO0Evkh9NEdLNwFooGHdu9KrE6w3ItZatd5gK2APFwN2
	l8+fQ5i67ina7yY6PTme4VsQR8srzmnCjqxuQdS7lKhb6MipbaHfvaIpYnM+cA/d6nnQtJ1rwclGv
	w3k9g6KVixiq508Y0Gml2v2IuHeidkK0qSgN8ES2HfGZmUe/EpW1cuUmrbJhXWGl5lfmcBDzKQs2o
	FYi0KAcQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: lee@kernel.org
Cc: heiko@sntech.de,
	linux-rockchip@lists.infradead.org,
	ejona86@gmail.com,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	sallysocial-int@yahoo.com,
	diederik@cknow-tech.com,
	sebastian.reichel@collabora.com,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH] mfd: rk8xx: Move the poweroff handler before efi_power_off
Date: Sun, 13 Dec 2026 20:02:40 +0100
Message-ID: <20261213190240.3476278-1-heiko@sntech.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_110300_408011_37E68C98 
X-CRM114-Status: GOOD (  13.81  )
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

The RK8xx PMICs are specific to Rockchip platform designs and Rockchip
platforms released so far do not provide firmware-based poweroff
functionality in trusted-firmware-a or any other firmware-parts.

On ARM64 platforms the EFI driver will always register its power-off
handler if firmware simply reports that efi_runtime_services are
available. Having basic EFI support i.e. from U-Boot helps of course
for things like booting generic images.

So with the current status, if EFI is enabled in U-Boot, efi_power_off
will run before the rk8xx-based power-off, preventing actual power-off
and instead the system will just spin in the final empty psci_power_off
call to TF-A.

In commit d40908f2621e ("efi: Fix efi_power_off() not being run before
acpi_power_off() when necessary") the EFI firmware-driver already solved
a similar problem with acpi-power-off and simply set the EFI poweroff
handler to SYS_OFF_PRIO_FIRMWARE + 1 .

So while not the most classy solution, use the same mechanism to move
in front of efi_power_off, by setting the rk8xx priority to
SYS_OFF_PRIO_FIRMWARE + 2 .

The rk8xx poweroff handler is conditional on the system-power-controller
property and if set we can be very certain that "we" are supposed to be
in control of the system power-off.

If future firmware variants want to do power-off-handling themself, we
should simply expect that the devicetree handed to the kernel does not
contain the system-power-controller property.

Fixes: 128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic phase")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Closes: https://lore.kernel.org/regressions/065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com/
Signed-off-by: Heiko Stuebner <heiko@sntech.de>
---
 drivers/mfd/rk8xx-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed671a..5c2af8ddf97b 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -875,7 +875,7 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (device_property_read_bool(dev, "system-power-controller") ||
 	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
 		ret = devm_register_sys_off_handler(dev,
-				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
+				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_FIRMWARE + 2,
 				    &rk808_power_off, rk808);
 		if (ret)
 			return dev_err_probe(dev, ret,
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
