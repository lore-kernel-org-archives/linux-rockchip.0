Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40874606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 02:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=odHX1H9R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dW4hbTm8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1Cjdkix9fZix90dJeRdMm0FNjKAsubXCVfwtwpjK6G8=; b=odHX1H9RtbJr+DtAzHn3RbRZt7
	axbqgrzvSBQHV382mKXEBjcr6FDUZaqBczQwgFzxNcZLNzFZzT2hMKNJLKU4XexLWEkYqdxvRcAVI
	AUTI5vGm/VlBzDE6dps77Fj7u122nLfFipdDAKDiEhuQLhI2B8cd+fdKxSsCiMys5jPuFe5u3bMbt
	6KQmO046YL/q5HGOCEVokKWMpy+jieTlnJKlRXVpnoMYyfkhFBBBcDoW5Z5BQD8HRWcgE9fJfItyw
	/6hsLZsoJuWEP9BIewjC2/iYo9+ZAGzg4ThLaHJwekevn4SZLl4oXcSg2vbTMhSBLWe9XWu9hxXTU
	/EndozOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHrM-0000000GwfO-3Qmv;
	Sat, 26 Dec 2026 02:50:16 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHrK-0000000Gwem-3yVH
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 02:50:16 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-38d2a81304dso905725eec.0
        for <linux-rockchip@lists.infradead.org>; Fri, 25 Dec 2026 18:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253414; x=1798858214; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2EDDmQMr2yqgagGTJsSILnRoDa7OCRDDRchhG+In2U=;
        b=dW4hbTm8uyNTiFsdR8vzpAZGrAP51440pyYGvqbYlwD2FrGjOm5XM7GmDyLhUlgC8i
         RA4c6Ht+nqWPidbzGzv+DYwf8QBN6OXJA0+gzNF/MsVakyAh478PHcEoW/5I461lJ9iU
         iR6KvG4/GJZj6PDDsmrGmOi8dtvSwvqOWQgIO4MiyCPez53g1Z3p9bJXACthg++OmnBc
         XIjIZZU3Q7RHkjXSWurhH8yWCUOsL4bVQUAF2HIiIPaWeFVBj+VseHb4vVSekKVEm5Az
         o8WnTs+t5vRjYvtmcO2SlgHXaTXcO4OBHogWyNv5diAgkQljKA+sqsPeYtAWvseExfYE
         eFhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253414; x=1798858214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2EDDmQMr2yqgagGTJsSILnRoDa7OCRDDRchhG+In2U=;
        b=jEm7MEVNSBti0lU3m9tFBGcIU/iia2FohJUPGaF1qWfHaUqAXhnChsKlkiNV1rOG/T
         IcQM1mSXzgbR0q9P9ba2Nym2ZONRENEH5lnZyHWTx26IMRDI4C7EIZuu/ZyGTO5i3XF8
         3EmoDDps4fpZZ+VNHZmFZY8PNP7sZlRmN3UdfcADBQk7WpKxalg654xR3WCzskkmkTE4
         J1yQMwQDm9lsFEgIikwRkwYs2GUhRKO7kpVzWZHqC9m6utVdpEReT1cPs8bEiHSdA8Ch
         K1IdKwILIvYvjF1hzRisxheiDjqFGzFvtaHsh0RPD7mjBV2z9tHwB4q+tlQwT04tuXvm
         VpOw==
X-Forwarded-Encrypted: i=1; AL+hErFhWWsZUNJARFtIXpZNJFghmIMaEdmCGn5k0yeMEVUG0FShtiKj5z/LgMElr1vxGkz5KfSUH5eAwGdXCoWWjw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFTsorrV7GYcCFShUIIPt8AF2d24Epbq4bRHORV+tGPOOrV2KV8
	EE359RRP0ZH/N++/tKEWaRolb4IDx9QUFphQ5VK0QbCMzeIFrD5v+VsW
X-Gm-Gg: AZFdTZcxTuIhiQ5FZFL7HvuC711yNJ97fX8pxydz9V2hAq2tZyzIsexBw5WN7b21vfb
	5Y66fwC2b2bCmosg6zOwMOa+xNZ9QwlWvuvpZVRccrz7qgp9BF3IaxKd6dAT5eyIgBNfFlXQE/C
	38tUsybJELaaLgtl4OlHoXKDv4YHGXLV8S3kS7j8g8CteSKIsfQ2PvURlZypo64g5y3p/0oSyAw
	9jB83vBmLwLCOJJQ8P91QfWXJqcE9kqpqpZ6XFizhUhLM/rovwnERNLcbn0RvvXkBMi2Wv1OcoG
	p7/2XtSCxzWiXfdRocUgmqldBZ7c0hFg+PJuPAIo8eY4fluFZk6pIHBQRJ1JgKlqd8o1LLLa6gV
	BNxS0Dpfw9o0XvG++QUWnbRKnvaiJmYWuT4xinwZ9GJPdVrV626chvMm+Xz4usjLgbgTEOxP7cr
	ooYaOk7eoSHSA2INfwUbWZKVh6uA4PDK2N81R2J0GwowTFflkMq4ithI3HbOkny+LiojVISeCF0
	cRmZkiVt4wCuAN4N4u8sfQtvqdmmJ6PgVIU1tbhHY1kVl0Mb+8Y4tCF6oD0ijA2/6GZUsTl94Zm
	jsJI9FnE59JFnKNlPs6D5NwQWNLRAXEa7DpN9Lfj/Vw4h0Z/1rC0sjBJnHT0yCEOC/BpWVVkgfb
	n
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr18714616eec.10.1798253413601;
        Fri, 25 Dec 2026 18:50:13 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm61127128c88.9.2026.12.25.18.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:50:13 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Coia Prant <coiaprant@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: rk3568-photonicat: provide PHY ID for SGMII PHY
Date: Sat, 26 Dec 2026 10:50:05 +0800
Message-ID: <20261226025005.3903917-1-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_185015_019002_D04A1D2F 
X-CRM114-Status: GOOD (  13.50  )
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

The SGMII PHY on the Photonicat board (YT8521 at MDIO address 3) is not
reset by the bootloader on this platform.  When the kernel's MDIO bus
code tries to auto-detect the PHY by reading its ID registers during
registration, the PHY is still in reset and returns 0xffffffff, which
causes the PHY driver probe to fail with -ENODEV:

  rk_gmac-dwmac fe2a0000.ethernet lan: stmmac_open: Cannot attach to PHY (error: -19)

The reset GPIO is already described in the PHY node, but it is only
asserted after the MDIO bus has been scanned -- by which point the PHY
driver has already failed to bind.  This is the classic chicken-and-egg
problem for Ethernet PHYs on Rockchip boards where the bootloader does
not perform the reset.

Bypass the broken auto-detection by providing the PHY ID in the
compatible string.  The first group of digits is PHY ID register 1
(0x0000, the OUI MSBs) and the second group is PHY ID register 2
(0x011a, the OUI LSBs and model/revision), matching the YT8521.

The generic "ethernet-phy-ieee802.3-c22" compatible is kept as a
fallback.

Fixes: e977e7f46472 ("arm64: dts: rockchip: enable SGMII LAN port on rk3568-photonicat")
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
index 0de422d67342..22f1554d52cd 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
@@ -361,7 +361,7 @@ &i2s0_8ch {
 
 &mdio0 {
 	sgmii_phy: ethernet-phy@3 {
-		compatible = "ethernet-phy-ieee802.3-c22";
+		compatible = "ethernet-phy-id0000.011a", "ethernet-phy-ieee802.3-c22";
 		reg = <0x3>;
 		reset-assert-us = <20000>;
 		reset-deassert-us = <100000>;
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
