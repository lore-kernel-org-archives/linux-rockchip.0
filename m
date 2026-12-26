Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282EF606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 08:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ATSk9hDB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey9EhQZo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kwwxPRsAp+rXfLtxSSQ9dTC1QY3w3y74De9+unsDlfo=; b=ATSk9hDBwQYD0E7HcSySFY7XmL
	VRixFq+mCSKK8+wIj27MsfxXkV3sTRsvXf0Ztyo8ZBSanGOzmXsnmGfmsCJ2odrSt1sEcJl8J4GNG
	cI44ZUBSP0xs1/tWVdJuoBA0GVOFAnAeIruyN7VfxUqJsnflR/AlN8aZd80iHYBY6C/r+vmUpU8j6
	IdhOO6dAIKD0cv5lt/uixGuldOtCrjlp/k3S7eq8bKRqavYU2OmeIATV8+hnEXTBUAjTAcUB5H9rh
	oQc7Y+4NObVXJKx3C1URGHcNcWFJ9zOyMqyB3AmCLYTDNOEU7TwVc8HmugBhLon6O2kl3E39V08jW
	9s5VWYgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMm1-0000000H8MR-0dkE;
	Sat, 26 Dec 2026 08:05:05 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMlh-0000000H8Ge-1Lps
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 08:04:47 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso30873685e9.1
        for <linux-rockchip@lists.infradead.org>; Sat, 26 Dec 2026 00:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272283; x=1798877083; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DZjIYmUG0H+AISlcCSHPLVP1OWlpEuZRj8gZF7VahcU=;
        b=Ey9EhQZovM5PXHA69cgvjHilB8OC2s1hKxIxtGydktOgUVuRIh5tQuUArKg7HttM/J
         Y/4Nt2u9JbINWx7z/p3tecISeYq40/OhDH1PNIEaS6wY/9/iAAeQ4z9CNH1d3dmMCVeJ
         LUqoAjJnl+12EXt37kSlMxhMQaJPUvFew2eatlyPstCUiUanAaxajhrpPycT7jnaihSP
         G4UgVk6MK/1dFAnOYoAKYxbda8fZ6+QSGyBcVNQC7rArEbZ8hFsjriBaLGMUGAc6UXM6
         OqPAT9CAoOImQvW08Npaj2mBJvMOJTirnJ+OBx8S0BLPRB/+BLyQqS6UjqY6WB+10KX7
         6Wog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272283; x=1798877083;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DZjIYmUG0H+AISlcCSHPLVP1OWlpEuZRj8gZF7VahcU=;
        b=cHKEMBCvPDu2J/t2glNEGnsWTVHvLOcI+7jvT8DEcnnLJLzvH0oIL3xQT4EyffbhEz
         gDPq8PP6gcxiG4w9A6i5pLqg3zdbkDb5Irxm5dO04H1TiDIl7RfYianG1X90U2Mc0oue
         RYmXCWWbxDS/q8ekGSsEWS9J2kQeutDDhOSc34LdU+yp6+BxtMx8i/00o81Vuo9SrwlW
         1WETgK3x7X5xqovhvKHDPJM/bW/CF+YoDd93/sdS4kTUDE1JoBQ6g+pyapcU734bn1cX
         z33AkFQN4mcCffckeipSUwNjw/KE5gx5iTmJpcs8IE3ahhwX1GWfM8oCKi6nXJ/st9ld
         eTkA==
X-Forwarded-Encrypted: i=1; AL+hErE6NPDvJDZNVZ8rvdTb90Wlg2dUxvhaJwMo0oaB6Wo9nHDJThTfHvF0HMhIZaQcljoD66CE19zGSo27mdHAiw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEQOz+VDIj1Qh0kBzprMVrxBuTos+gF8u9l2L6a7WeMQO4yGrx7
	4licG+xbQTFxF48BylBON6k6oQTu1k1S3SN9kF4IjZRGkb502YrH8XI=
X-Gm-Gg: AZFdTZcZpyz6791WHTGUPUXkf3B6MKsJ39T1KVTCXP3GY+1A2vMDfqy3lQEVp73qN9z
	sr3Z2hQWffOf2IM1t12ERouMSaAOWWcOBVjJ58IkruI9/Ao1lsCHYKriAQcmWBnaGhwndBRTr5D
	9o3Y9SV0Hx6nelN6nkJVFaA7+ikSZtLbC0uVDt9rCf2E/cROLWs2A85Yq9iPgPJaZKz596V/4IB
	4xHiV2qZv4qSusabla0kVNP4jjwGV4YtF1bouX0oK4Y5VH9/6hFZtkgbbvfkDNZqhUeDVxWF7wX
	ADanbKCam/L6+QtUizE+sjgDWl6W1aFs8lFy2zVaiGOtxO0iUah+rejV5qmv9gS6es14DZYsOQn
	U/gVPfi4PKRe9nfAm5FxQRnKYJl4gpN/yqWuNvDjXFs1Tw+V9ziWURJGPgEwr47PM3oIGvD46ej
	mvPdX9kwq5U8yt3WrsO2yA/oBpYnzOBDbUKvK51OKF+7wv10T/g+DAUDjTf7/UKxWC07BWI2NCl
	CBiP1qT5ORztpEIyGjSjAKJwTGbpwBay7OTGy+HIFzM48mR0yNvqlc0OQKR88+igX8K8eALNdMF
	T/56/sqI6iiNeigOS6cmPL+CvNZR4fLwKIZOnafOENyxHePaLHkMxuV1zpdakPyPgPJQioKJ9Hx
	Pp19/bQ/Zs6I8XEc2e6Mq2ewSExRogNkG+Opq17poqEC587xjFss=
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr220410485e9.20.1798272283327;
        Sat, 26 Dec 2026 00:04:43 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm610340635e9.3.2026.12.26.00.04.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:04:42 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH] phy: rockchip: samsung-hdptx: Validate against the requested HDMI mode
Date: Sat, 26 Dec 2026 09:04:33 +0100
Message-ID: <20261226080434.59946-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000445_408990_93FA315A 
X-CRM114-Status: GOOD (  15.44  )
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
Cc: Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, Manivannan Sadhasivam <mani@kernel.org>, linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org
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

rk_hdptx_phy_validate() ignores its submode argument. It checks the
options against hdptx->hdmi_cfg.mode, the mode that was last set, so
phy_validate() for an FRL configuration reads the TMDS member of the
union when the PHY is in TMDS mode, and the other way round.

Pass the mode to rk_hdptx_phy_verify_hdmi_config(). validate() now uses
submode and refuses values that are neither TMDS nor FRL, while
configure() still uses the current mode.

Fixes: de5dba833118 ("phy: rockchip: samsung-hdptx: Add HDMI 2.1 FRL support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260901201245.C9B701F000E9@smtp.kernel.org/
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
Nothing in the tree calls phy_validate() on this PHY yet, so I didn't
tag it for stable. I need it for a fix to the dw-hdmi-qp FRL series,
where atomic_check() should validate the PHY options instead of applying
them.

Compile tested on phy next. The same change runs on my ROCK 5B+ (RK3588)
in a 7.4 kernel with the FRL patches and that fix, which calls
phy_validate(), at 4K 60 Hz over TMDS and 4K 120 Hz over FRL.

I wrote the patch and this text with the help of an LLM (Claude), which
also ran the tests on my board.

 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 6879eecc5a9fd..18a17a1bc0699 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -1775,13 +1775,13 @@ static int rk_hdptx_phy_power_off(struct phy *phy)
 	return rk_hdptx_phy_consumer_put(hdptx, false);
 }
 
-static int rk_hdptx_phy_verify_hdmi_config(struct rk_hdptx_phy *hdptx,
+static int rk_hdptx_phy_verify_hdmi_config(enum phy_hdmi_mode mode,
 					   struct phy_configure_opts_hdmi *hdmi_in,
 					   struct rk_hdptx_hdmi_cfg *hdmi_out)
 {
 	int i;
 
-	if (hdptx->hdmi_cfg.mode == PHY_HDMI_MODE_FRL) {
+	if (mode == PHY_HDMI_MODE_FRL) {
 		unsigned long long frl_rate = 100000000ULL * hdmi_in->frl.lanes *
 					      hdmi_in->frl.rate_per_lane;
 
@@ -2134,7 +2134,8 @@ static int rk_hdptx_phy_configure(struct phy *phy, union phy_configure_opts *opt
 	int ret;
 
 	if (mode != PHY_MODE_DP) {
-		ret = rk_hdptx_phy_verify_hdmi_config(hdptx, &opts->hdmi, &hdptx->hdmi_cfg);
+		ret = rk_hdptx_phy_verify_hdmi_config(hdptx->hdmi_cfg.mode, &opts->hdmi,
+						      &hdptx->hdmi_cfg);
 		if (ret) {
 			dev_err(hdptx->dev, "invalid hdmi params for phy configure\n");
 		} else {
@@ -2194,8 +2195,12 @@ static int rk_hdptx_phy_validate(struct phy *phy, enum phy_mode mode,
 {
 	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
 
-	if (mode != PHY_MODE_DP)
-		return rk_hdptx_phy_verify_hdmi_config(hdptx, &opts->hdmi, NULL);
+	if (mode != PHY_MODE_DP) {
+		if (submode != PHY_HDMI_MODE_TMDS && submode != PHY_HDMI_MODE_FRL)
+			return -EINVAL;
+
+		return rk_hdptx_phy_verify_hdmi_config(submode, &opts->hdmi, NULL);
+	}
 
 	return rk_hdptx_phy_verify_dp_config(hdptx, &opts->dp);
 }

base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
