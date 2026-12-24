Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286A2606A32A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 09:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zl9RKRc4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJnWSuIn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9SWJVkFCP8Rx75lnW3eUk5+p5bOZb9LX1DFtGoWb0Sw=; b=zl9RKRc4JbdwaBhSE+vOoA4K3w
	b7r5cBdaahbN345U04CzhPX2ZT1PMqSw1CuwG6g4FLI3zlSHtFUlzbuNdTekw2R/6e8yNhL7Ysm+t
	0pzGR7w+IojHPGZ9zkgkkDu/9WqN/dMh6nCV03RgVJV+I224FUA1jLnViBRfsQeC3/4DPODsZvGSI
	vsIN0StBDxBU4vA+CsDzrttNtgbMwflTvVzQsp6VKfHsf8zYEKhZX5X12PNuiH/H2yzVmZauHqYKL
	H91zeoWEwUw7UbuMzVPFEfdJ2+t+zIIy+h0HfVjSpUPxxjTnaNwt/wtI5WJroyn8zH19B1fHEvhod
	bc5sqfqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf59-0000000ElCa-2CVh;
	Thu, 24 Dec 2026 09:25:55 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf55-0000000El7g-2GyV
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 09:25:54 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3bc1dff4e12so14514a91.0
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 01:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104351; x=1798709151; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
        b=qJnWSuInjriF0tz3yp9VVNZNU3hRTSa5NhlTeVuwZFHPFs8LYDtkWuLD/v6RDraBZc
         l5fJmR4nU6FeQeQrhY97YmBzHsGUA1MldRKKpr7k1x4WeLA2viv11ZSZDckLzR+usq5f
         ac6JWcKoFTPfqD2JvQ+s+cT4xrP13KNB1FzGcwudI712luHPSv3g2hyRrdbs3E10mS6v
         Y7KeQg+Ad6wkqgJ3IJ+AUA2LEVRF/9TGK1QF0ybT6l8bkWCsPOU0IfS1NGjk8KsfiU8s
         Rss/JS4DR8EGkv/CSeJTKHqP8j7li643UGDlH4e602wg0OWkRy4zDnmFcCph36tMU4KB
         gCHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104351; x=1798709151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
        b=ZT3THT2riZayKe+O1QDdKpwW3ulTYSKuPVSst17bzfflExl6+bX56IUeSWCklKF5An
         AGo0qSkarB8GKxJJXYmnTsW/zrq9DExqs8+GzzuPDRQM+yY6vj5AqMM5J3zpw7pV7QBO
         THzGTQqfPMYiaq9THfxVQPovz/ZUbLrzcPTWt9Wboa9HrqWn48qmi2CdoiXixTMnZeJA
         a19oIIbzXFBv6FXvf9WBqZyXE0PQssahVIEpsoEoBZhSEw4QlrYbLL9iKZpg9M/P8kpa
         69IZb7Dw6W0x+bfjhYjZG6tgTQJV5/L9gWHNuh/tj2UowSneo8HNBvtrOzatqb9y5aXi
         cPqQ==
X-Forwarded-Encrypted: i=1; AL+hErGUAgsF7X9XVHhXWs4jL7rZ+8N5f3HCl6MbYXA3LkU1Hn0XOGnp0ufRgnHO9l3hRIWaIUDOmvZY6NhZGva+3A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGTvb0hS8pDqZy/hdBz2MUqcfSyF183xKWkitRlKahHjLKzMNC+
	oYKc6+kETpSwdqzgOft3A8XNmev3EgucnmOEcH+TIPZgR8lTdYPceXCp
X-Gm-Gg: AZFdTZf4InU/6qD4pUJHCW7SHdc6+RlzrdpkxGzR7XLGdwGIF21dBTe59IPtJIOm96O
	/pnrijvtqe4ZpeDBgO1AB1oEyuQdbo6reQOYPs1+72GNVBHnAhrLvGmL+mM4/RD8HZ77ndE0RZB
	xPBhDWnAgsRAFH613Q5OpyeqbA+4rQj0w0oUBSMLinI07wcJ5y3HkDekPxrCybH6P/khDjH9qmX
	FOp73wLAey1h5XL/UeLl6EPlNlVduTTVJBUmo7cPKBGs1raLNRH3d2PqH/iMdlI88JTvofuV0Lr
	MJkVNGjmdcTK3sMTzK220mG6sZj+GRicmcBzuocvCqlf/gu10BUtBghx/DX51+BAeL8LyUfNAZV
	atHUHmYLRaVDHQbms5ZGCdFOIAuQmY8yRV/uR0Xb3n1ADBcrKzmMuiPSUugMBFmncWG8Vt+tDJr
	hS5rdJsvjCgGB1tRz26B32+y5o4r08LPSvCV/yZUlJ5cmvGVnKRCw9STOFE+fxh0aEXdKXCrJ7j
	mRU8znjslyo+NFzR5Mdm16UEjnhgnltF77nLtogMtvBtze4YDj4AMQeXceAwQvjtLNLKOBjhgGK
	IETvf2RSZ7gOzW6z3X1x88HLOw8vusRteHaD0yMch6zcrJQ0C7nmfKpFgbo0zqSvlv1DHa4uwVp
	mRGavRm+NnnOxUbaeN/VCnL/gIIoPzLZXFT8qPQLf9x4YudnFEiDlcEMVB7Cuhdc=
X-Received: by 2002:a17:90b:5844:b0:3bc:33f:648a with SMTP id 98e67ed59e1d1-3bc033f6891mr3733392a91.1.1798104350180;
        Thu, 24 Dec 2026 01:25:50 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:49 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:06 +0800
Subject: [PATCH v10 01/10] dt-bindings: phy: Add PHY_DIRECTION_TX/RX
 definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-1-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=1350;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=V9Jl4j/8wH/cPL16mM4lDIZcf3D7roBRf/wZlCPTwMk=;
 b=0JIS1q9VYh0jtCxRpzeMREU4pY6s1pA1OdpUWSA95D9ogmVlgfMTXOKg4FgESMCrb9Fg9o4PA
 kgDyDx8SU3tDHpYb7RTaKbOkpZ+pllfQ+on0kaMcYCka3bISAaYozhY
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012551_589287_4DEDCA73 
X-CRM114-Status: UNSURE (   9.97  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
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

A MIPI D-PHY or C-PHY can be a transmitter or a receiver. Some PHY
blocks have one of each and can use them at the same time, so one PHY
node offers two PHYs. The existing cell, PHY_TYPE_DPHY or
PHY_TYPE_CPHY, selects the mode of the whole block, not one of the two
PHYs.

Add PHY_DIRECTION_TX and PHY_DIRECTION_RX for a cell that selects the
transmitter or the receiver. The first user is the Rockchip RK3588 MIPI
DC-PHY, where the transmitter serves a DSI host and the receiver a CSI-2
host.

Suggested-by: Michael Riesch <michael.riesch@collabora.com>
Link: https://lore.kernel.org/r/7425ac83-f6d8-4443-a26e-a47f9306aa24@collabora.com
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
---
 include/dt-bindings/phy/phy.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/phy/phy.h b/include/dt-bindings/phy/phy.h
index 979b5dfd8353..9ead74d9a172 100644
--- a/include/dt-bindings/phy/phy.h
+++ b/include/dt-bindings/phy/phy.h
@@ -29,4 +29,7 @@
 #define PHY_POL_INVERT		1
 #define PHY_POL_AUTO		2
 
+#define PHY_DIRECTION_TX	0
+#define PHY_DIRECTION_RX	1
+
 #endif /* _DT_BINDINGS_PHY */

-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
