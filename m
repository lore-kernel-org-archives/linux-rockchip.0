Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA1F606A339
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+Eemmzo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TENm5jVs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=48VPmHLKMR84kDC/o0nNZwukrivRU4JLnD8IEAkYLWQ=; b=o+Eemmzow31U8E+E8Bfn+szR1P
	WhoKTBJ0apw77DVFeMOlNyxI7OA8GPSbHQ3Z64zwHR08Mcg0dRvUK0TvPFEaCZcFyTxzfCHQHOynl
	XOkG7YCybHRA/Y+1nuyy7jH9khlv82n3RwjWyO+SWL5cyhnLKietfsGkwWH5pNdIJDNfxI7A0e+c+
	aFxd5Yjjetu3/JoSQ2WvFZG2Do4siwPWzD+uCj6o2b9bHqtZVBL1VgLXiifS5noOEbl7wWErbYt1H
	/qUJNca8aYu6vc45woIkA34OEoWKdCrLjsgHLozPyNtKO27nM2QIpeOTC/rUS/6OihlC6gY/9qRSZ
	2dHqkScw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5d-0000000Elpa-1Rz7;
	Thu, 24 Dec 2026 09:26:25 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5N-0000000ElUJ-39VE
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:11 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3bbe3eafe2aso159039a91.1
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 01:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104369; x=1798709169; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=;
        b=TENm5jVsTH00PuwCo+wu8bGt1T7MZaLYNNdKGRUWtdz0k4R/D4ViiimIhM3fNgzpR1
         UZHpmZtf4o3U3sGu7oRH0uCC+/4gLdUHh8m+qdkcsRPV+jIqjsvG6sbux5goL+HsxqQw
         HjCWjA+uRSU6iZo2qh+lSOoUw8MsAhpFNdKNS9+86d9lBXRCHCpwhf7V/c1S0Ov//+Jy
         p9r/dR79ZgDiKG0BoleecIguCnSu7rgPVLgbaNkFh/c3csd7v1w31wAIdb4XipiCkv/i
         29cn1briCuDoI+7k02LplzKPU+ql4mHdLQc6HFHW3uCwIX10vZgVA0k6W/0e4DADWt+U
         tL/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104369; x=1798709169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=;
        b=MvlBmYcPYv6q8yBY85Zx8Jh8wpc8aTyO53xtLq0pD09qzMCiS9HTqTIYA5a3zzC9aK
         T7CrrP8DM1wvV/0201PLfltro8Iliyh2OjN3vUd49YqYVIX2ONjiyl1AnUPzut3WteSV
         xOCfPH4UazfzUdXJZlFJqpOBbpJfpajA3kWnaZKln3l6QocPr1ONVk0wQenfKhKRiD1i
         0+UXPLMN6wxcL5NZDzccKBLt6s2GZ7yA0DpT/ux+OkSN79CqcL8hgvbeoRfQMrbm8VI+
         pe85yZyvg8rhRoqt92tdK98LZSys+K/qBMQdnFsaLCniHQoo9gaGdGeMNIa/RLF8eENv
         lo3w==
X-Forwarded-Encrypted: i=1; AL+hErG1SfmCMf/9SFveRxwSwI/RlkLmF1tdc/UUXjE+h08qZrVfz7BvBfmmxFuCVITbEAxsTpIjlsC7hDlg1vISZw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFq8HRHZsDoGqXJvUwNQqetR/zbiMNRzOU7igo/yfmppq9zEIOZ
	63KB9rD4os84cpEl65AZqKHJf5fTSpCkPwc5QwtXdGGplWntKV4Ni4yN
X-Gm-Gg: AZFdTZcgIqRo3HZvZm4VR19lZAVopBnkbt9MnQRQeI9PNClI7mZsL/vwz2u0LNGOl4b
	WaRufQ8cCnKxzhSXtc5VPBGEFEDt1zVT3AEh+hlaN5bVQjXKFgPkJho/4azHkB7eDaruny854Tk
	hmSPldOEZRfE/xtpKTptTd9hXAuRbAnptN4o43QYwO/0ddSffAWvLZ7kgE5wApKiGS9k3G+d54a
	hEidhmurXnbe28fiyrTM7TKiDoVWbcbdVRU4NuLNun7UZEksVxo+Aljk5tSQGK0NnGc8XpLEkhs
	L7X3xRIBoGJXYaaw4NrKOVyKX6UZI6C3Y+wWa86p6GXlSnvQoT9YTo02AktVCo1Fai7sebT+hQ/
	DFigGa8830lu9rT8kU1QaBaG20T90mNhcziDbEr1hiDCSpPh3lnGQikHg+vIvt6UDSFPReaWP31
	LrDoj5AbTUJFySxDIAJ+2s2IefIjzjNyMSY39c+5WU0vtHCwdY2Bk5jPrXC9OFidUOb1crdNpAR
	shzhIK3f8f9A1uwl4K6Fdd3CnHwENJw2rwHzs4T9HhDE4/QbLqngOgpMNctVAd8M5aCNpmkoLan
	6wpQu4lHgioSML41j5CLkSkxLH3LshIsI9ub5blRd3eEuG9P0IsMxd1RJJVJBg9qRGpjcH6qaKl
	zpu7h/vzodSLgQNZoURamAeNc56YBPHAuM9R6TGt75I4=
X-Received: by 2002:a17:90b:2681:b0:3ac:73c7:9c07 with SMTP id 98e67ed59e1d1-3bbbae4e2a8mr10697212a91.0.1798104369067;
        Thu, 24 Dec 2026 01:26:09 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:08 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:11 +0800
Subject: [PATCH v10 06/10] phy: rockchip-samsung-dcphy: Explicitly request
 exclusive reset controls
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-6-cbec238464e8@gmail.com>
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
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=2183;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=nylw2o100QWEl3dFGkLeL5/w5SM/KPB2vLv+Pk1W6Mg=;
 b=fx0ivt/2ISVToXmcntAvbylEAOgTPRyQcdpohxRY3HTjlJVlIsC2+2t7Ms6dLmGfeUWzYv/4I
 S57QauS/AGdDw3PYDXaPABgsMso0kA6IYtAvif6FOTD8z5xhqtXv+62
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012609_846145_B5B91067 
X-CRM114-Status: UNSURE (   8.98  )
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

Since the reset controls obtained in the DC-PHY driver are exclusively
used by the DC-PHY, use exclusive reset control request API calls.

No functional change intended.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index d6acc3e2d448..4685a9dead6d 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1596,22 +1596,22 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	if (IS_ERR(samsung->pclk))
 		return dev_err_probe(dev, PTR_ERR(samsung->pclk), "Failed to get pclk\n");
 
-	samsung->m_phy_rst = devm_reset_control_get(dev, "m_phy");
+	samsung->m_phy_rst = devm_reset_control_get_exclusive(dev, "m_phy");
 	if (IS_ERR(samsung->m_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->m_phy_rst),
 				     "Failed to get system m_phy_rst control\n");
 
-	samsung->s_phy_rst = devm_reset_control_get(dev, "s_phy");
+	samsung->s_phy_rst = devm_reset_control_get_exclusive(dev, "s_phy");
 	if (IS_ERR(samsung->s_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->s_phy_rst),
 				     "Failed to get system s_phy_rst control\n");
 
-	samsung->apb_rst = devm_reset_control_get(dev, "apb");
+	samsung->apb_rst = devm_reset_control_get_exclusive(dev, "apb");
 	if (IS_ERR(samsung->apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->apb_rst),
 				     "Failed to get system apb_rst control\n");
 
-	samsung->grf_apb_rst = devm_reset_control_get(dev, "grf");
+	samsung->grf_apb_rst = devm_reset_control_get_exclusive(dev, "grf");
 	if (IS_ERR(samsung->grf_apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");

-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
