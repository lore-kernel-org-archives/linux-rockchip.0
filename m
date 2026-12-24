Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5C1606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L2fsJtAO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=zpAucAnu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/oxzIzvO9nQl/7+7KHtZVtW+SHRcXjA1svCUzjL/BaU=; b=L2fsJtAO1hHWpEXM3uL2m63Fxy
	asqn0KARU026HECiErOwCbOu1OEUCTOTxwn0zKGecJQZp/xOQYAC0AmFNK3OA6e3IiPQVlGKB6duT
	PDD2ioY0JQbNQTebYwuPn8wWs4YYuzjl/DfWLqG4bvveOBQjEp3G5t+HTrbV/dldZprSWtpAMO+4E
	kaeAqnL1j96zRDqOiDcUDeO+iDH/pOXQt+rOWmtkoR9ZSWjJBEbHh9vf2FB1XwIE0K+/967oXHxYj
	Ppu5D4icpqDlKVk3q71fIhvgylbU0ROyJxu1iPVoqjB6cxs5px9tqlbZYBfG/NqlQ8bFngeFEhBh0
	XOmeYLuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXZ-0000000FAc0-0kez;
	Thu, 24 Dec 2026 13:07:29 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXG-0000000FAJM-3iuE
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:13 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f14f9d6c29so375794f8f.2
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 05:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117629; x=1798722429; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIAJ2nQJKZrsNib3yQ/FpWnT75yuAfaHJ9KMOs93zxI=;
        b=zpAucAnusAxdUth4xVokPIroT8cK4u/fYzCB6ty21krBTAfJLbjpVYAcAGr9lhxIwE
         KptgExzNKohrwBoBLQgICl5tYaO5LNdpVohCaGViYpoP/fVdFCBk+58UQbmkdDjVTQUf
         dhlIeYpJEKViSkSdZwKshHSAzpMt9DAzacKI+HGY2eS0KR+FYsAvQI7MDlb24cVL7F1R
         D80JGyR4LZMaiTy9LX3E306HS4SRWEXwRHZ6RCtM7RRadJOeqt7G1sm57dGT4R1F9lXR
         bHDz7KV6y5jy3QiY/pgd4iTXtEO1L1inJUuqcxgZMrB2q4tme9a0+m8eaVZg+tsIR+DE
         1alg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117629; x=1798722429;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIAJ2nQJKZrsNib3yQ/FpWnT75yuAfaHJ9KMOs93zxI=;
        b=ZH4gWX7KA3EhZUhaJd7Qb0lU/PplUz8YIrUFNjD0bc9l2Q5wXc4mSmFo6+vXzaMlnR
         ELgamiKZVpaBMbSaSUunRadDOjsQQVggCGSuKnP15Tq18BicTrh0wgSFL+sCj9It6rZn
         h7z8cvTW3J0hvIsjGZPrVQezwKDNo3oKr7DCFLNGuR8lVFmusvg88mrrzDSmDt9mR/3n
         vWIKBu+gyQ6GY1CFqeyA9m+Yo0xBJ02+ZrL6t4QsE69dxWg9Fd4rkgVL67EpaCRODEVy
         hKlxWNT/5PbuNHMfVC85kVNyZcPPUfQdmeKWnlH8iMM0/aGIkIydySE6AgpGtH3T4W+W
         GXBA==
X-Forwarded-Encrypted: i=1; AL+hErHN1G0PC2UWQA28qBkNZ27ZLke5gcAKSXKKGAbyPAHUr1deuEmugka2YC5uFeFeTQc3EM4c4u9jJ14aswQAOQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHj0E4LmHvGvgKPSWrKIeXxhi69D33ksXOpA4+3VG55fgylpvKZ
	WRcWczflq3+nFv++x7f3mAQza0dlmTjJLUHOcgVLc8NUfImwp4iNNhs/mYqPuUEMbXU=
X-Gm-Gg: AZFdTZfszdzp4P0WlUBEMTU3s/dz39DeVdcWUp99hXQINe1OApdki89SGqf56U+oZiq
	rxaU08StKB6xPbtO1yxNH8SpqfXDQhK4tnTPibKSrshyaUo8uOvywkzT6V774p9/+Sb16f3syrG
	iRl84/pUiKR7UL3Q/GrEWUX6G7k2ECS7N4kbE2/E+mPubbXA32enxLdLVrgho/KFFo8+7MM+BIj
	922tsApLBTr6Wf/nFsukyuCXE35+5HikuupvkYwuRW2Y+w7X+kTSAoJiYKmjLC1RKVvnnJ+Bq+i
	h7Jz7mpnEb5XINVuPICr8gLdwMV6s1vyDHelRlDNNhJR9IPF0R+mquKRURS79advN2rQYCTuxkF
	fcDbr1eYgp4nFuJ2AVnhOQQY9Bsco+KqP1b2XTgQMocbrIFTMXUP9iXfDZ0PB5Nsf/ctoqLy+yq
	rZgI7YzVJwoiPXTbrsxwRjNw1feXFTXvRCmFrC7OuCzinPu2x7OhXOHJRGyJFK3MMaK1OWPX5qd
	glj4cU2ikgCoU6e8z15vKpajJJ0nsqwUPwB1nbOdmuZ9s2nDhFdctykbn40p6gFaUH66D58yZxt
	lXZOuznZd0XtQdd/RZ6gbm70eDdLid3mjMpdMKnQrheWdOEdzebh/lnsz9ZAGIN3BgMZ0JebQ7N
	LMXXdg5bthpog
X-Received: by 2002:a5d:59c5:0:b0:4e9:b74e:67e with SMTP id ffacd0b85a97d-4f00dbfc844mr14701637f8f.21.1798117629121;
        Thu, 24 Dec 2026 05:07:09 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:08 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:48 +0400
Subject: [PATCH 3/6] drm/rockchip: dw_hdmi_qp: Keep the PHY initialized
 while bound
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-rk3576-hdmi-supplies-v1-3-de2670cf7eb9@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2470; i=alchark@flipper.net;
 h=from:subject:message-id; bh=z3IVHw4xzXMLGRE31irvIuy7PSoeD9RZ/sfRCFoAjuo=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSry5tpLb/LPRFqUDWaJFGR9Y2YMW/z2ofbQ0T3ujX
 er9E2GJHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEz1KSOGf+bvTv/Q0Z23qSVH5XvHhyDtS9rz7YuWP/rV6r1i6/7ehtOMDFcXf4q
 715nPFXs5fW3FiZhKa5VfV35caTuXdpD/zhelUhYA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050711_042313_EAB5EE6A 
X-CRM114-Status: GOOD (  12.68  )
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

The controller depends on the supplies of its PHY for more than driving
the link: with the PHY's 0.75V rail off, EDID reads over the controller's
DDC fail, and its register accesses lock up the system, even while the
PHY itself is powered off. That is the case on hotplug, on CEC traffic
and right after a display gets disabled, as the PHY only gets powered
while a display is enabled.

Initialize the PHY for as long as the controller is bound, which keeps
the PHY supplies enabled without powering the PHY itself. Keeping the
0.75V rail on with HDMI idle costs about 4mW, as measured on an RK3576
board with a power monitor on this rail.

Release the PHY through devres rather than in unbind, so that its
supplies outlast the controller's interrupts, whose handlers access the
controller registers.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index 8ce991a5275c..033072b20438 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -605,6 +605,13 @@ static const struct of_device_id dw_hdmi_qp_rockchip_dt_ids[] = {
 };
 MODULE_DEVICE_TABLE(of, dw_hdmi_qp_rockchip_dt_ids);
 
+static void dw_hdmi_qp_rockchip_phy_exit(void *data)
+{
+	struct rockchip_hdmi_qp *hdmi = data;
+
+	phy_exit(hdmi->phy);
+}
+
 static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 				    void *data)
 {
@@ -740,6 +747,20 @@ static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to init encoder\n");
 
+	/*
+	 * The controller relies on supplies of the PHY for more than the
+	 * link itself: without them, its DDC and register accesses fail even
+	 * while the PHY is powered off. Keep the PHY initialized until the
+	 * interrupts requested by dw_hdmi_qp_bind() are freed.
+	 */
+	ret = phy_init(hdmi->phy);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to init phy\n");
+
+	ret = devm_add_action_or_reset(dev, dw_hdmi_qp_rockchip_phy_exit, hdmi);
+	if (ret)
+		return ret;
+
 	hdmi->hdmi = dw_hdmi_qp_bind(pdev, encoder, &plat_data);
 	if (IS_ERR(hdmi->hdmi))
 		return dev_err_probe(dev, PTR_ERR(hdmi->hdmi),

-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
