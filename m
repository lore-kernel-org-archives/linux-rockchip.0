Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AC2606A334
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 03:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RZTcciVC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXiE1Amu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wQUN5FbxejikAtHbLaR3i+TRRm2jMbvAS76lDp8EGdU=; b=RZTcciVCZoMrZRCJ1QrD7abYGu
	MvlGxmHr8llSLQeBvhIH9A5CVuVwuqNbs+HA1R2ecQpDFGdqurGS5eX7NPXuVGmkFeNBIDqEerA7v
	5F2eIG5s7o8/xuo8cEcqqQ7saFYTfImKgZPiwf5DOsQyhTJIJrXhhjWJfUPUWSP22rwLnVU/y7hkL
	H3kFMIC3orO0Bgv8/qD4sWqhs5PG3d9yZWCB8jQk0rMAxUa+0NvBYx4s4CnQtLcWa1mk9lnuVwIty
	VXSuwxpbaHaqTqoWPNK9K33V6+XtHhNS1tDMvV5lAruYH1wG4r6+WMi4ggLPKSj8usDOp1oKz51b5
	xz4g7e8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpj-0000000GUcF-0NwY;
	Fri, 04 Dec 2026 03:19:39 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpD-0000000GUMK-2Md7
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:10 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce1280d1c5eso13907a12.2
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 19:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354346; x=1796959146; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOB3aNMg6zK5EGl8etrn5gy8OwqRUvQQTVeOILv9hbo=;
        b=uXiE1Amuv3ZUR0hUgKpO+TTcxK0vHe35YzlbGaThUUmVOiNvY+wvO/GxDDNiQhU8q3
         dmAzBL5+U5fY+QmcM+pJ1mJ9gbM4CcsR1PoNEogNvhhiCWqMUAjClZq8vw7xx4nE32cv
         cm2yFo0T9xhCoCsLrPRATsh4fw+d6fWhQYPNJ6Kp8NgZukhCZEfbQSZZSKuQUx/jFPuC
         nHiq+g56G2fpTsBu/mV0Eu4B0jd7PXp6bHX08ToBR1SXAAAQLODIjLIMc2wU87gpVApC
         paTbCpVpsyv4i1Jzt5KZMs1yXbrteSranv5AqwvBcnhLQ5p1SBQLBNfp4z+ProMZK94I
         EXjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354346; x=1796959146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MOB3aNMg6zK5EGl8etrn5gy8OwqRUvQQTVeOILv9hbo=;
        b=TwubO03yFGGHPdtVTgigvs2/M2IsP70WSZasQwnZ84PAi0u+viNHAoRFRMh+Z7LM3t
         P9AbYPQTNlEdxVsiU5BaCsu++X9BT+tMe44S3xFqDskqE1EA2ZcU9O8evGJhnNarkPOi
         Hm+NzKrDyhFgACnOxzhLRor86WIwOFadz1xej8ow8Hg2isIKMTcO3IKXfwiasoC9j1YX
         YpNBpmpnkBwAgXQxHYY4LMK9T3rhTCB6RKw28Y7gWYcIOhNwH4BSKkn9S0pANqqnr3a2
         fwLsSPsgMFJnlFSwRavrz0lYSZ1vQrZ1xXaSBw1EsWjZx8NFmRz2yxfa7S/oDYxJ9Dg9
         QZtA==
X-Forwarded-Encrypted: i=1; AL+hErEYziKtBRuC+zHv29Zs6XCJ2Ac00OuD2KImK+t/CyQ2RQOw1V/p430g1yKvB6gcJ3pvg7BnUkVbeX+iyeV0hw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8lnO3BG7OsMzhirFAsutVeagwSiktOCv6bK+ormAd6E6RGC8H/
	IWNjZoiZb9ReF3ud5e7f3wAQeVTj9xfR5X76FQLTTOioGNnBh+3D2Llq
X-Gm-Gg: AZFdTZcvshj+bHBgeS7WXLVdj+q9LtJjrvPRN5ilbnd0kRzR/ori7o7+2ghpAD7lpFT
	r5By2OSZYta09zyZQNIhN70yLvvAGbx4Q6SsuSCLtXu7H9G3XEaPi0AAUJQGq7xvoHRUxi0oiOa
	ofLHD6BlOqFa7PgrTKcbAId6Vifw4El7MagXcNpaRbX+KPfEQqgAqT80h9yovANTjBhlS3mrBBL
	UAMeHHT7WUk1Cv8axnpwD0So2cSLuEw8WoQS7PAlfnikM+JUL9dQAgLSHkuNwOAXRw9m7av1wWr
	WzrufPEwEUacbF7IV1bg+9MtMWEzt+To1pWVYPWdePz+8gtNaV4CYpEa3djNFJdkxy+epg9dEjq
	4iC1BZ8SlQso7VRGN+urwhbUFTXKEzH7dtTz3oxvixQZ+PeOBTbbzOhIJpMFRa/HhB+4KidELAH
	QS3oWrHQDBzPOjDJrDm5WwMUd4PAonqk9dcyvinRDgGRYjBszulFof+R01c3dQJ8hnmXYanCgu/
	RCgZq1uR3mSjEnSSXGAQjfRzSzJCWOXobARXadXmgXx8AgmrR++uI3eVEQw6rCQtaHvTCPukR2V
	Kig9Ij2QM6IYdQumPMA1MmBfConRubnYmKFMaqt/JY6H2csGprSdwF3ptQ2E9oxFDnaNqMKHviA
	DIP5f6ToTc5x+RZWNSlLG
X-Received: by 2002:a17:902:e5c2:b0:2ef:eadc:5c98 with SMTP id d9443c01a7336-2f1b9d16373mr10236065ad.0.1796354346016;
        Thu, 03 Dec 2026 19:19:06 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:05 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:51 +0800
Subject: [PATCH v9 01/10] dt-bindings: phy: Add PHY_DIRECTION_TX/RX
 definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-1-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=1350;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=aNt6jFbb1EluDVRLQW8cmmY5lEvfVnKHFjZpwctNRG4=;
 b=p03oA5/Yq0AH63pOd9TSos5m2zo7F0ff3XYIPN6Hn5s48cHN/Ulb55a+kJMNjvNPMV11RMRIh
 wBWIHMQqTLEBwXMAonqLudcP4Dz6PpJX9cplf7gwYNUoBdbqrBp9aw0
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191907_618268_00365E30 
X-CRM114-Status: GOOD (  10.40  )
X-Spam-Score: -1.9 (-)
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
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
