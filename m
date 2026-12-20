Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501EA606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 23:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2/uQ+Uf/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/fXWyy5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4BuV+RJvspBwxBDtzWQZBxal0e1Mom4f+cSshLdTlK4=; b=2/uQ+Uf/a0WxGog5vjtCnOeLN7
	OshlNh5ufMfeZnBfUHf3SUr8eKn4J6KG58JbZPICBWh30n+XzzZqus44OHpO8LlK1HmatdBfh3kHk
	+8UJuoTWk3Ml4AY/UbDrblEvHrKpm+CqIbuR6oj8AOlpYooxqEEizDrmYq1RIUL4js8dKr/5Uw5TV
	LV2B0DGaKUyNfgzWtBnGtcY+isuwFephfJcg2u7yY/ehOUaK23FykUBhaJQg5XrZeOpcB5tqGhexf
	2DpiiH/QwRIb6nhcfXzxqo/Nj62234zuPh9JN5dBOp+33oJeemxh8QSA7VO4rWVc9eFdzjdQVTYp6
	MUaDMh6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ6m-00000006t5U-1E6G;
	Sun, 20 Dec 2026 23:14:28 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5d-00000006sPo-2yrH
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:20 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so26719545e9.1
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 15:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808396; x=1798413196; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=s/fXWyy5gOvO4nMnDCTVxmeYhFhxbwsG+TFiQFuc04XbPQ2PXtzt5Qsoag0PrhhYsh
         AKN3gloch+VLdKDUsTX8Zfac7Pp4ILwO6HSaFJXQiv4xv4vF24XDRuclePw0OWMXBxkH
         /5vH+CeMXE0YaVcvCNtNMmNVxM4aQj7rMtZaNgm/BRFmiEfX3Md9Smyeur4K6LIxKun7
         R3QcTfitmxaOpBcRBOfNaA4vl+lBLCvkgu0cz1Gf/0vRaosm/I7E561u8q5dbx7go+kD
         WyHTvhYo+8Ib9052lTMIWDLFT+e6ToBZNd4YXxKIq4br9FGHNuZp00oQc92OkHsO8Jvw
         A9sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808396; x=1798413196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=MeK/jX9O75fPMzgVhSp0R+lSg6SLOAkiiOGDR8+Jno5rmlZJrfof2oAKbDPXGiMTRc
         IXtdszj4hgvXC7F/qkCaWyg/5OPb2NrAJAXmffnYywBsUoC4EbL+GuZE/BH75bH2sOZD
         Esna+3nW1ju8gqm0mOl8Al79fLRUd4QXS1a/WNUBGXZTM2r5/2U3hShJvPtFbIKmZaMR
         r1lf4ybbDF6GalaVPam73PUZZ7tvsQQFj+nlYxpxkX+l13Qovi8aOCp7I+W9FW87f2f5
         /w/x5IiyhFjS2KT7jG2CeEfSeAcE8xUI7Ll7LksQPY4ZuZtAFm+8wSNLTF1cB+YOFefI
         rbPg==
X-Forwarded-Encrypted: i=1; AL+hErFI2PIlPpc7xUA/ytxRNlylzj1HumIWYc9Rg8Vlr53X9IL3Rf2ME+94ZnOLFv4EXpQOKgBIVQ6vh77YRp1RMw==@lists.infradead.org
X-Gm-Message-State: AB4q+uF12sTW7ywUWJ/foVNoGcaPOyMepyDOIMmcAgQIVwAcoPg/F8ka
	+PPVtEaKeAajis5ixKXAMHkkRdT6xwxQQyLtHQ7+TLhT7AGTwHSMfYRq
X-Gm-Gg: AZFdTZdZOYIiPeTi5rZ6GxhKEBUpG9z4LM/sC8ofMy9s+rzGd2bDFfgTNOQA9rgm6Fv
	ZntMlbGU3ICmT4PKiFHOiMfnwIAgVKIWGnMJDvqGUIWbKBkgDbx+Y0CbHeLIBgyF6h69RSonZdG
	6lkD1h3MaoTXuB+sHBA3U13bQyXAKeuttCPKmuSJmQh3CO4/ms2XKf19xKrCfC3WirTFcr+n1U5
	EQk8qSiE5wGpG6Ojd0MGXjsUGdYcGLOBS3q9gY0ziVGtXTiTm1nwz8tYv+XCZ78TEpP/bn5TCbX
	Ru4b85yTomrrlIIwCCaVhIHPibdWCEJw8kotx5V0zhpyB3wE5oNyL2FmIag1H/aJ4IH6OuihdIV
	bONyT+bBv2QTVj62aJwtzVDRbQfoxTnbuH+/XZRdXKM4kA6gnqC2IUgr6l66/jaKT/N3BbALgvA
	P77pfXleseAMRYxAH9tU2KDD7YpPrWC2uYyCJ4vjSp3Z7ZrQCAo4gxbV4vMgHTahtpGoN4jsPz9
	LgjpoWr3kItUKhJQMZFB+7gHj2cKtDpD6T5jLgmNQRsD5idOur20shabHnhFw7aT6rE7zv4qhTd
	ENx7kp82sqNRcRb03bqj6/0+qoYRngAnqUJaAKnXHe0FoxI0WkFGDrTGgAgNF+s+Hbe3wjBO5Qp
	px512eaFc54ZvYR/j4+yP2pAQ
X-Received: by 2002:a05:600c:198f:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bdb253c88fmr97275555e9.14.1797808395658;
        Sun, 20 Dec 2026 15:13:15 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:15 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 07/13] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 00:13:02 +0100
Message-Id: <20261220231308.40951-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151317_812836_86D2F86C 
X-CRM114-Status: GOOD (  13.01  )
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
