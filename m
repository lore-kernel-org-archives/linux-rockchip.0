Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC081606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RkSqfY0g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=xu4sw+9m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=STUd3jIcUvZnLVRsriYfZDVU95FT1k4e4e+fQkNSRNI=; b=RkSqfY0gbQPealLLDHYoX29uvS
	s0YLZuNEX5LSrfI5Fk+UjSNay7YX+RsoDoOacs+alLnl5T+8Z73+KaDBa+tQQ3FuzBCZRBiTWGMXo
	G2iuLM2ghAeWOST8Cqi38CYMBX+tUuQznhfHgq7sJI6IjH8UeXRyM1sHnJmh4fTfndM4vTdB15zkV
	vnyHSNoG/MrHcrl5h5Qy8rKqDSiNiWYOaM9Fb/geQUaL0V1JzoA6VTVjS3oI3qWOg3o8dYUuNJiyJ
	U1kx1CXsh7etdiOdotWkH5kzUnsr5trxJO3PQzjSe0o5qhNyWdTwUFu/b2bmPxRcQd2E1lL+gx6Ge
	LDU6Hytw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXZ-0000000FAcF-18AQ;
	Thu, 24 Dec 2026 13:07:29 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXK-0000000FAOe-3YOF
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:15 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1188303f8f.1
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 05:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117633; x=1798722433; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EY+ngGNHpqRCHoztdLyXs/pWl+tcyD/I3x5/pVOtuP0=;
        b=xu4sw+9mneCEpUFINqciBTZjGX8M/wahfPSRwznIONbzKBRv4Zif2O5IQj/edufDNL
         KlJiGKp0xGTen4U4W3AlldP9ZG2xOVeW/HBJD6S1GqTycp2/Be0T3+0z/97znqs78Ujj
         Or0/H4/FTZjVre0vWnoesb6SqvoFR4MyJSbBApwmdGOz4DLbAJHq8gO+DDznxVusUacB
         qTvdNkWNAggsCwycGI/GlAvmh0xsLr/z+TJLS2gs3JMJZiEjVq50BgoPw+Fn5DokNYa8
         /Wh0MwBH3i0NnFuZJnQYkKcMoxPxpq9Fmqov00xQQiG3yyJxxkiKq+BHXjI4yA5kaoie
         Se7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117633; x=1798722433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EY+ngGNHpqRCHoztdLyXs/pWl+tcyD/I3x5/pVOtuP0=;
        b=PC3gv76JUVAlEKLjcbTbWj7JPHkipxJhsNAm9UEWDn8g7fEVYXNgGtpcKORjE2h09l
         VGT/Zl8dDt5KQ9MQrySVsXTVwloa1T5kOFbLPI1DFUeKoWeqwa9xFwX6lczYm6fK8hHB
         cwtnKd2Dl3yyp/smNZHQTP/jcoK/gKsGwxvNFU2OhuSTXNtk73xd13OpB6kSD9fRGUis
         q4+jBVcE48WrjQpVjFn5sBsfz6t4DF0I1sisYCFhYKI7mfPKkjPglQK2RYp/OwCuMnBS
         Q645MNPzw8s4kZ8ItNJikA2bQA4ei/4OFrT2K78a24RUFr13cFxWDGKh0PyzUOkS4XeU
         zNbg==
X-Forwarded-Encrypted: i=1; AL+hErHLDa9w3Zqe+TRBGTTtHwCYYsoDMnaOEtvVks/jqdPFs2l8PVvz6HGCsqAMGBYavzmmoXj+en5Am5lVEnx3XQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uE+jeoN46L1wtzP2RjycPRn3RaHg2LaPKxs0A3AlrR6DTmQtIMs
	U8wwKtPL4PZHgswsPlzc0WjPhjsiaGZ7rHKe+r8lCBo8KqN35L1c1RVqcQVsed5CTpk=
X-Gm-Gg: AZFdTZdaEl85vqC2feF5AKL5V7MBkcbLMcQ4cXFq6ByVsWAYiLl1dL3DQY5QzOSfJb+
	GCKG7F8X7P8jGSPLpuukDs2EzVWlJd0xs2tWKMSM7CezhUgG8ZVUrOJ79TeMCAAZ5pSAg9SqR0u
	pMPKuQe0I9BoUmqZa1+9jakrqMUYFouHcr+WtWXUEkj7cBTZSdOyPbTw3VUW7cBMhbMbvY/ONgz
	q6kTdoAeh228eaPhNyNVGF/H7MV1Zg2GmeKbHRnnj+ZJnDLrPguFWTN2MeMl/GuJvaDNxr7btzh
	WEAkbE6MMB3gR6ooXvXhSyEu1LEl16zHajVSM0kEBIRrixxMS8Imhskkp0vu/weQupc9YlCz1Eu
	n7bkZeakbatxNoEZqZ5+AQCyi1daggb6k/eIFzBrXKgbe8rKKrpPnsBwZmCILBrsRVXnL2+m7tC
	EPSnC0T3iKgwrEOCVzSW8TidESvtdN9SkNzJTCT2X1Vvb110szPwG1r9jQDGXP5Z01opsCfUrCI
	z2eX0hycnV2o6rLoBAn2dBLd+8tD/j/ShUq70iBqdtR4HzDyLeqCdnXn9uIQE9VXDagOpco6+po
	V7gNi5sITkAeo/mbc8dJpknJwFaK9GFuD4HG9dHZWOV1Q5Y7F/MeRZaQCXyHQNiIic4=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr15535888f8f.33.1798117633274;
        Thu, 24 Dec 2026 05:07:13 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:13 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:49 +0400
Subject: [PATCH 4/6] arm64: dts: rockchip: Add HDMI PHY supplies to RK3576
 EVB1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-rk3576-hdmi-supplies-v1-4-de2670cf7eb9@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=729; i=alchark@flipper.net;
 h=from:subject:message-id; bh=AyeFRfuoezOh5w7CKsmhdBF/X3mHUwHcYpJxEDHHLUk=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSry5/SXFaM3RvOPBywrXn1BmZZ5oOFtafxuDUlD7x
 +VXVk2J6ZjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCq60wZ/qmn6JXeTou0+fTa3jg+juuzcmHyebnGTd9TL6z45m99W4vhf6RhgpD
 InwXb85aerfD/lykRvHu/0r7zeW8es3K/uZnuywMA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050714_916418_6D0393D0 
X-CRM114-Status: UNSURE (   8.33  )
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

The HDMI/eDP TX PHY on RK3576 EVB1 is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts b/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
index a9b27cdb2dfa..6ffd03771b01 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
@@ -410,6 +410,8 @@ &hdmi_sound {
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
