Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10CE606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PfbLQ5NC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=UJ8A0UtB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M+GCBiosn7Qo0O/nDIgPYOwMa5pczE04UZ2aw5cU7PI=; b=PfbLQ5NC5wEoHWbHX4Z47dKUpf
	l1svEs0vM8Lr4pVI4UTXTrmVDZulOwufVamxub4tgLvqBFR707S+C8upr2DeHgcKnim20QxuNggp/
	5mzGqJ59t4enzH2lPoR+4PlR4r3th0rY8OYG1OlIWwfataJQkegfJs4NCYiiSF8n1zGaJkTg5VQ50
	q8K8HRdcSZR6O/6PFPLQEsYBgUP5un6C52hxb2qjOwtAlBzcaM5a28oNOxIqLCja/IySk8F8HwfvB
	UT9rvFjTQfVgFAvwXJtFurGWZ+FJOI/TuwuNM8oT8x/FpWS1YP9jR1KNsQ5hfbj7lFYr8EWKrfDnc
	zHTS+3IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXh-0000000FAlt-18aV;
	Thu, 24 Dec 2026 13:07:37 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXP-0000000FATI-0Zi7
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:21 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1593137f8f.0
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 05:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117637; x=1798722437; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOrNUSTakEp1KF6V5LxLDZgcBiYkn+M/757M5VubhLs=;
        b=UJ8A0UtB5vpEEUk2+vL+PofrZEdR0n+/VB05VyG+2SBOlOmdDJVrcRgV1rYhGrpjLm
         nX7WCh76xzbj8mIo+OOQc6AMOChmGBPWvI63GiFgB9Vp1uO4lRqv6SavPpC1wnmQf9sy
         hcnGMyhpNEpI8tLc9IYiGvdB5plrSAotCDMNmDoFReHmxL90Bwn4g9zsFWzbR3xeo2Jc
         eVejlNX1cWk6W5Usmq0r9PqzfMKwCMxcZtuqyFF+BB5hLJuI5E2IW7hPeXIe0rV0k6L+
         PHGrSrgVBpm9SCAfVLdFsZsP2VCFuCfzVUytUctnrKsL6n1ctevxF6Sst7AJ0URSo2Dd
         ALxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117637; x=1798722437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOrNUSTakEp1KF6V5LxLDZgcBiYkn+M/757M5VubhLs=;
        b=EXP3T/aOlRkWktK6zRTe/8hoMSx4+vgEzD33cdlfCigtWBEuKaHqyUUq3YZKU/sS6p
         z64/uBFFYuTpBgEpzy5Z1L+4dulv/4ji7dF5ZO8vrs3Q/SXOmX7vsXLoDjd5ofBzg6zM
         nKa4ERk1N8Gfhi1+anQz8CWVJIHsAWy4PVzLjJGss5rharjiC1N5PR4RauqfduAY9rWc
         nyJz5qZeG9GSY60srxKqsCFm7A81A31JQIQu/2Iw20UJw+N3KQDexw/I6KvW9A57F2OZ
         DuDAKl4kvYX9cUqtmNQpBJ48+hgrytTxIgwvZtA8VzmcqbXKwOu56O7b0humQit991Jk
         ddaQ==
X-Forwarded-Encrypted: i=1; AL+hErEFyCUtWyTLtLLpFVJIKCfBw9Bs7OomUiRnJN42DNnzGxzV9FhbDynasSn4BUk2YDpvLZADM6Ghf30UA9JiKg==@lists.infradead.org
X-Gm-Message-State: AB4q+uF399zwJzOpRi5BZa34BkqhRbnDpjWXxihHrjGyWhDtvHxbOmUz
	+jFxGYVtmIcykoNgu4X82sKHc264vdwk0TyQIE+cVOq20PirPxAkHpOfE0nVE2E0l9w=
X-Gm-Gg: AZFdTZcLHLebAvJLgiwnJynqFhzE/EjQ1+H1ya4QOi0AQIKlGy+ok5/cXkwWjV2+c/H
	k//4y8Jbis5DqhBzih0C2BYRQGBQmTJ2bhTtQGb00Np0xDT/m0UZVsnV9oAorz3CJfn8+rxWF3I
	iOoqzbR2+JuiF2v53Byv1K33eT4+EABDGqhTnT11VHioYwe3bXcWu5oR6jPqs7jYpiWLILxcDOE
	tNHOTwA8wGxnu6fcMNQ10U+tWrI4wtQLsCWLoSRmK+aP88+GdO0Ty/PR8H/fCliZyyKElujAlCz
	meUyweckFq7WRZVNzBdgD1hESx6Xxu882FkPOuzAGDuknvz+4NUt4oPNOy/xj/UOnK/my921Zgi
	dYinczYA9qXrnM8OKzsTlEpyTfpDmq5Cz5GRj1zu3k3IQHNvuympdZSsHcbZhVfMibyvaGBCJLa
	d9UuPr9KKB6c207b07XDk26zuwBcJyKQ8ZfRkRXE3ZbCzLp30lN7yjDLdygak37jrbKDNTrmSNE
	Jd/0IYH1e0iIRnjxaAsuEedHUmWqDlhGPCckc4+E1RNRXkfsaGTzea+2VFUYu5aW7JsYGJ0c71x
	fVnkRtzq0Bxr86Hhdamj2VitrY7k00L4VjVD+BhP8xDH1rFGvdX9niyFqQ/tXQVxQ+3HS3dQCEL
	U5kQxhjZwmxnq
X-Received: by 2002:a05:6000:4283:b0:4e9:2d8a:31ff with SMTP id ffacd0b85a97d-4effbcc8640mr14498160f8f.25.1798117637290;
        Thu, 24 Dec 2026 05:07:17 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:17 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:50 +0400
Subject: [PATCH 5/6] arm64: dts: rockchip: Add HDMI PHY supplies to RK3576
 EVB2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-rk3576-hdmi-supplies-v1-5-de2670cf7eb9@flipper.net>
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
 h=from:subject:message-id; bh=d21QaPM3uPRoqI4HQvIXbsgxVEz2xpUmDZzxU3Z3nsY=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSryZ9KDSK0krL/Zwy5/4x/dn+Tw802IvVWKx1Smf9
 ZbkmjLDjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY6pZ3hv/9a/s7ft3sPb3A3+aXd96/8XfhR9Tm9SseufC0XW2yQO4OR4W2PUWy
 t3dfpF5kc2I2VOxnatul7be8KsHrawJ+luPEKAwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050719_222067_E518081B 
X-CRM114-Status: UNSURE (   8.23  )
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

The HDMI/eDP TX PHY on RK3576 EVB2 is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts b/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
index dfc756d5ec5e..ecd55c5d93c1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
@@ -398,6 +398,8 @@ &hdmi_sound {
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
