Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF1D606A329
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 01:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hWhYbHML;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nvyk2oMV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cwPkaAXy43CTzkMKD3aP1jSHS2dkgMP7phigE3oxiJ8=; b=hWhYbHMLGaLrKT85f3A6DilKKv
	jZJTY7/5D6GYWyi7QSn6yLjt31frbNJEyp+cc3TA9sezXk97bPCfRi3OrkMRI+6icNlZboFiBfMqg
	U2ii2syHxtTLRsZa6MAOhrElWRZPBF5Kld7OzoAxsq1YO5nVLRYnM2BMTJGS74z+JghwuP3WigoJ1
	7LjSdoAxxa2WGdwgGNk7p8PcwBYy9oiaXd8kuli8hNfcTOsp8ZYGycQZKUb91eXgmeXKqfb/n+l8E
	2rjdWxFBixahfrrOx0GtZ7jYwLu1ooPomWDaBtSuDD5AqY1P4oB1+ovAsMpF9Ovr7l6zyfa/TVYiu
	eGBTHrcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGwP-0000000GuMs-2c9N;
	Sat, 26 Dec 2026 01:51:25 +0000
Received: from mail-dy2-x08.google.com ([2607:f8b0:4864:36::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGwM-0000000GuM5-0UVp
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 01:51:24 +0000
Received: by mail-dy2-x08.google.com with SMTP id 5a478bee46e88-3678f64d078so4915474eec.1
        for <linux-rockchip@lists.infradead.org>; Fri, 25 Dec 2026 17:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798249881; x=1798854681; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afCZRV26crGGO4we7ASNI4Z/5cCnQw7ESvyp7B4oxTA=;
        b=Nvyk2oMVb0jm5Z+7J0kHrMt1esYkeP/iW2iv2It2jUbwr0tWW7mmrdiBrYD3DRWkFA
         /6R4JI+bbovN6baUiduxNxMU0yU5YSnJ8OjZPqPLMTm3qG4wWLSfBUB5xXgXpRMEfvaR
         gSgkhszcFulWERp0ecuyVrZWh2DpD/Q5Xsz6vMWbaQSkp4Qg5eQgm9iLkmFKMqORyBQb
         v9OEOIAZ5ND3Sup2WawpiScSZr52RW8I+rnFt3/5draz7V6l4gdPI72PpuGY353gMGkj
         uLZEzFHhmBN8gwaEs+NDx6QSxTMXOKxc22MHm7f7BNUEGK3tPbSlnx7fer+BXw/kpvBD
         jG0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798249881; x=1798854681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afCZRV26crGGO4we7ASNI4Z/5cCnQw7ESvyp7B4oxTA=;
        b=Kkfh1cO2qhZsid6iYkZ74mKKXHQfwQ8x/lXgD9GtGvhQz06R858t89dSOJeCX/sNRX
         wm+XZNsS4bE8gDo919XV7EjEXb6y2Nkj2l95/mybOrPYA4OqXqrDFt1C4M8K4O4iEEdD
         Pk5vXWeEkfHe43AYsj5dT9u0a+YAaGGJaHbd6Zycot5n0eIPSF4rSwgnocxBHPXrRSH8
         uUXUpZIVZfi3aSvhqkcsDA94Xyl3mAvZkexZ/rmDQ7MprLzy5fUubkNGWkfMdOyamqAK
         waB9f/wkL8f2axVBTMcKH9A0tVg6VQch1zNwGTWZKNAVUrHn6Wnq63+iEaKenX72OynU
         OIkw==
X-Forwarded-Encrypted: i=1; AL+hErEk/uTu7nyLSrbHPs7qU5/rB6fM8HH8wz3V+74TKyf0gTY4/mm/ClsyJ9xDcLFSHnn+cklL7gWZFTEXrDe4Fg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGN8HBQfCsdkLW+4PBwSVY1dzJYN7IkUBjXKOqsLnh6j4yr4h8A
	L/Bd2i721ZCCDfqu08/8AFbv3z83tCS8SlKDw3pNXPG7lfwQ+OyHRivJ
X-Gm-Gg: AZFdTZfPZbqu1Gj+sBNiboOCJ3jkG7P4dfno8B75vRleEbeDVAaDm6dKYnZRMWMfwlW
	zHzmnvnvLIPN7lwyhbLZevIGvDp/gxQGYH0kGLiUKxZI2QckalQucs2FetPN5ZIvtvg699iPfNL
	1z8mr+B6bRSM/8XKfpu9UI+L8q3N5YPBvXv9o05V0a8M6md0wIJU3/O/tzIxuTynyjroADsf4MZ
	XnKEzGBXrbSo/yi8XMPTsYagU/ya3spjbqogLjIVQJS38CidvIUpUC1e1thc0UBceFQW+z1+vAH
	4Ogrb/r/VbOE3MAZDxn9kMjoblhcVw3yoC04URnOIXRYBl/Rjka3FBJ991XuBo+RvbLd/Qab9zV
	Qlbsd4tCQIkBcR/0qwMiJ100d5UwKGx7HplSHD4yPtaAwiKpAHDvFbpn8fZ8/SAdLX2o7Y1q/b9
	FCD6YKJh9248s9wqZTlNEXD/AwHZA1OabSFYv0N+tQE03HUUp1sKvx1ih5+tHFw17DuUFIhekW8
	HntX0dbzK4YcnCxJT5iBL96tOzktuQGk26OMdkxDhsGAUmHPvee6y6+GIvRBRYf3k+V6ySQdBB2
	G/HvFoSuaozbgnwFg4PJ5BWNLRHC9NmDKw5e1xzJt3LlmyvOzi5Pmr42tfawsAfjXgb1CnyVF0a
	w
X-Received: by 2002:a05:7300:dc11:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38b181e75efmr16987176eec.2.1798249880698;
        Fri, 25 Dec 2026 17:51:20 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm24112674eec.12.2026.12.25.17.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:51:20 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	heiko@sntech.de,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	florian.bezdeka@siemens.com,
	Coia Prant <coiaprant@gmail.com>
Subject: [PATCH net 1/3] Revert "net: pcs: xpcs: add ANRESTART support for SGMII link recovery"
Date: Sat, 26 Dec 2026 09:51:08 +0800
Message-ID: <20261226015110.3693417-1-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_175122_214089_A28CCBEB 
X-CRM114-Status: GOOD (  19.10  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit e42329945d1613c2b41da9642b855f4612d8ea46.

The ANRESTART workaround was added to paper over the symptom of the
XPCS CSR clock (PCLK_XPCS) being runtime-PM gated: with the clock off,
the SGMII in-band AN result was not latched and the link would not
come up, so forcing an ANRESTART on every link-down happened to make
it work on RK3568.  The real root cause has since been fixed by keeping
PCLK_XPCS enabled unconditionally, and the workaround is no longer
needed for the platform it was written for.

It has now been reported to break link detection on Intel mGbE
(dwmac-intel) with an SGMII PHY behind the XPCS.  On such a system:

  intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link mode

with the cable plugged in at boot, the interface never comes up.  The
PHY reports link, but the XPCS does not, so phylink keeps the link
down.  Unplugging and replugging the cable brings the link up.  v7.3
works fine, and reverting e42329945d16 on top of v7.4 fixes it.

Two parts of the commit cause this:

 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
    sets BMCR_ANRESTART when phylink_start() configures the PCS.  If
    the PHY's copper link was already up (e.g. from firmware), the
    result of the last SGMII AN previously stayed in that register and
    the XPCS reported link up.  Clearing it, and the PHY not sending a
    new SGMII config word unless its copper link changes, leaves the
    XPCS reporting link down until the cable is replugged.

 2. xpcs_get_state_c37_sgmii() restarts AN on every poll that sees link
    down with ANCMPLT latched.  phylink_resolve() calls pcs_get_state()
    twice in a row when link is down, and a link-up result can land
    between the read and the clear, so it can be cleared before it is
    ever seen.

Revert the commit now that the RK3568 clock issue is fixed at the root.
The ANRESTART behaviour is actively harmful to other XPCS users and
should not be applied unconditionally.

Fixes: e42329945d16 ("net: pcs: xpcs: add ANRESTART support for SGMII link recovery")
Reported-by: Florian Bezdeka <florian.bezdeka@siemens.com>
Link: https://lore.kernel.org/all/DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com/
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 drivers/net/pcs/pcs-xpcs.c | 35 ++++++-----------------------------
 1 file changed, 6 insertions(+), 29 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index dfdbde37538d..a1f7817b571a 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -765,9 +765,7 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
 	 *    DW xPCS used with DW EQoS MAC is always MAC side SGMII.
 	 * 4) VR_MII_DIG_CTRL1 Bit(9) [MAC_AUTO_SW] = 1b (Automatic
 	 *    speed/duplex mode change by HW after SGMII AN complete)
-	 * 5) VR_MII_AN_INTR_STS = 0x0 (Clear CL37 AN complete status)
-	 * 6) VR_MII_MMD_CTRL Bit(12) [AN_ENABLE] = 1b (Enable SGMII AN)
-	 *    VR_MII_MMD_CTRL Bit(9) [AN_RESTART] = 1b (Restart SGMII AN)
+	 * 5) VR_MII_MMD_CTRL Bit(12) [AN_ENABLE] = 1b (Enable SGMII AN)
 	 *
 	 * Note that VR_MII_MMD_CTRL is MII_BMCR.
 	 *
@@ -775,14 +773,7 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
 	 *	 SR_MII_AN_ADV. MAC side SGMII receives AN Tx Config from
 	 *	 PHY about the link state change after C28 AN is completed
 	 *	 between PHY and Link Partner. There is also no need to
-	 *	 trigger AN restart for MAC-side SGMII on most devices.
-	 *
-	 * Note: While the DesignWare databook states that AN restart is
-	 *	 not needed for MAC side SGMII, some implementations (e.g.
-	 *	 Rockchip RK3568) exhibit a timing quirk when integrated with
-	 *	 phylink and do not restart AN automatically when the link
-	 *	 comes back up. An explicit AN restart is required on those
-	 *	 parts to recover the link after a disconnect.
+	 *	 trigger AN restart for MAC-side SGMII.
 	 */
 	mdio_ctrl = xpcs_read(xpcs, MDIO_MMD_VEND2, MII_BMCR);
 	if (mdio_ctrl < 0)
@@ -829,14 +820,9 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
 	if (ret < 0)
 		return ret;
 
-	/* Clear CL37 AN complete status */
-	ret = xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
-	if (ret < 0)
-		return ret;
-
 	if (neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED)
 		ret = xpcs_write(xpcs, MDIO_MMD_VEND2, MII_BMCR,
-				 mdio_ctrl | BMCR_ANENABLE | BMCR_ANRESTART);
+				 mdio_ctrl | BMCR_ANENABLE);
 
 	return ret;
 }
@@ -1111,18 +1097,9 @@ static int xpcs_get_state_c37_sgmii(struct dw_xpcs *xpcs,
 		return 0;
 	}
 
-	if (state->an_complete) {
-		/* Clear AN complete status or interrupt */
-		ret = xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
-		if (ret < 0)
-			return ret;
-
-		/* Initiate the next round of AN */
-		ret = xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR, BMCR_ANRESTART,
-				  BMCR_ANRESTART);
-		if (ret < 0)
-			return ret;
-	}
+	/* Clear AN complete status or interrupt */
+	if (state->an_complete)
+		xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
 
 	return 0;
 }
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
