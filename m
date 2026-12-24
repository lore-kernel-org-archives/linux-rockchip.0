Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB49606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=owuFSh2t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=JNMm6HmW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aNURfFTj5YBzDPWoncL8oeeayegtydFEI038nnY8ANM=; b=owuFSh2telVX6AqOZMIPo5/rYf
	6Hu67evLaE3cuOeWJsC1GcFrPbwGMLQfZaEDRgnRreB/F247JzTXn3kg2+zx3mTMFbrulnCuWW545
	Md2ulyNbhS63cv2SUNIG63av3jePPrVUYuuxQ1g1N6KHjGnEI1TrmhcIKCORtQ08ekYg1sisHWsdY
	UISB21UIvMbxMspwrCOUwPudbtVbJdj959JL18JKsvu6Dupy22IVM1Bm3ZFCdA0NyaPVTST278off
	sCuDZLJLhGcCd1ooBf+yBKUrDwbzUUFRb+UgQ87OXUyjQuAVwFq48iC07ITsRg6rJgn3+rPz7x8YR
	LE9BBs+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXk-0000000FAr8-3sva;
	Thu, 24 Dec 2026 13:07:40 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXT-0000000FAWv-0d5F
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:24 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso24283905e9.3
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 05:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117641; x=1798722441; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
        b=JNMm6HmWJeg6IIvdBRjZnpGmMzqXg2bPCGcLYje/bdglEVn0HejPSIUAHKIJlw/BtQ
         Ric88YQ7KTROQ7hks8gJRy+FuJ5er6KWvtAyWsb7ZLlgdPDfqs60uFxx5U2Epf0S8dpO
         9loXz5sP/kKo4gjQcotSJ4/sf96+lV9ZJdkPHgxnBA7Z6clHb1vKg9m+tRMFDbdURrTM
         1sij8uGYkNFPYNa4WNMXAkEh1XV+PgkUaBF0pnTTFBMr8lVz4ZJiHBObllT/d5ZFVsyX
         eQI7/lQE7Bpcho+obeO2aGIm2vOoR+mtafVwKqKv+JUimdlr5dyXuxMq1FBBN3qO7uLb
         Y9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117641; x=1798722441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
        b=A55mMXDKDwG9Zf0MEoEmgK/q7ULkU5OcqQsgtpDE3qrb6hbzlX+u9aREvpSIu/mQvy
         sjZKt0LVkftj0Y8a/6UpE7IY46fY3J+B8AA+24iArFarxCHTurUQDtQ6O8xeGP4y7y96
         sPyRUKa0Hxv9IIXr1RCdlSd9HzxkEZvrrZ34yjeWOkJIE9b27qrtbuhPWjW7yHngujFj
         YkiL/2fCVGOhvEhQIXpWw8E2Ca+xIE8oGP5rFpMiRQiDTjjtYj6myM1rC4FP3j0nWMqV
         cDJJtIx82QUxy/LLhcWdYsMZb0cn5AUcxPwoKATkIjXopCmb0VXLxeOT1TrriCBelXgC
         xVcg==
X-Forwarded-Encrypted: i=1; AL+hErEW2AaG7irf4qupBj41yW0NYTOtikp8YnfatSCpgJSE3eB5O2ZxQHqbj2HC7SvbbIDn0SanKtV8aCAYun39NQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFJ6QJ8elgfRtyaUwGFRN/iAtEwr0e4qgukkcBriQRssstNdljZ
	PcnhHXu7sCQZHBe6pR70LtTvsvpvvHUM0RMoN/ryFn7EzoKN4mkfhCHbeqL6RHNsWdk=
X-Gm-Gg: AZFdTZeVuCPOgkH3wmZmNDAWn10veFNxTPlF5E/06t6XgAQuGpafMgpaDI2DYF7IGmm
	MQP+hKLeJ0wtTDSZ93maEnR84Wv4QA3AQBeFyT4PdnQ/s02O4bhQHsURF12qCOzBmCgcXkfljze
	0ajWkOzBTxWckHsSHPmv4f+bIUfwhXxX3SiXxmWQt8RHPG/8Tl6aNULQf5cIhvDxZgzzlHaEK+/
	iidMKC6EP77umy/opTNqCO7POoHlpwrUCUXN5SFoUAJ+0wHjtA0HeCQyL1SyNdHMxatyfKzPKIC
	Osi7GzCh9mOX4Gd2iHpRI3kcKyZL63+0p1kJ4NQWLvgBr5w2nEy5w/3UchD3fkUOATgxl+n/Ni5
	SU5N99hIYfafKIh4WdlJLgrULQnRhiE2wU5bkcRjl6eZ0fZ/5eUMSzFstKJZzbfOk+Tjs1kSd/8
	StZaniTOdXI3a6A0aY9QqWsQB2pRE6hZyaY96RmqHfRLCSq7an/OFY6GXZEUKzxfsO9+rCwpXeM
	Hhk1GvSD1RM738uNIMmDQhZ/ioNSMGO93W85HthA0GD6HvAmpqHR/8R6Z++WyMeZP9pux8km2ko
	6WYcSqYhgGxRE4Tmqx2Wo9ECtV+EJW45Du0a8ca1DZpvbA1fykJD1/UpVNFHTore3uWr
X-Received: by 2002:a05:6000:248a:b0:4f1:3f79:2dd0 with SMTP id ffacd0b85a97d-4f13f792edamr9923957f8f.18.1798117641284;
        Thu, 24 Dec 2026 05:07:21 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:21 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:51 +0400
Subject: [PATCH 6/6] arm64: dts: rockchip: Add HDMI PHY supplies to Khadas
 Edge 2L
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-rk3576-hdmi-supplies-v1-6-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=762; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ZiVt8PM/ELqo/w4R1MMCRa8t8E9icAvDhGRzvRZx38M=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrwpTYhsmLD1weX++EC2XQ1nl9Zd6RWQ9audI/5EV
 eDmQ7+1HRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEx1cxsjw6ylq/cXlS85XPkt9acIyyXlzq9VzNnGubPi94UeSXRh/M7IMHnupQX
 Tngo/PHe3QiCtKV7xwtdQkymah/9/Xnm8S/zcKyYA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050723_214949_57484B3D 
X-CRM114-Status: UNSURE (   8.31  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HDMI/eDP TX PHY on Khadas Edge 2L is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts b/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
index 3121a0ba7c7c..41829ccedc7d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
@@ -139,6 +139,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
