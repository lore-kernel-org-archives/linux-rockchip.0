Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D887F606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 00:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zLR1FrtH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=huNEQ8nd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B5xDceSSb5voF8K7jxH53GymYGdabqkunokjpLZjcT4=; b=zLR1FrtHWxfs0uhB0WOvMHSnNc
	KRocebSa+LE/rLsS1H7W0/OeTViBBY8ZHn4kK5zcEt0mUWDUSac8UWESaqOy9W3TVvAAMNEFoYihk
	lH2CXG7+eM0cs2vzWITMfJ/PPq4q08vKh+EYEMVdnZSPfJGG7CkRwQBVaFf0m4u0ml/V3jHS6hkPI
	DJfDzJrbYb9H2Pnufugoh3QMPO+z/yF1JohQMCKygh+QpxuKs3i8g5xO4XwyDw8y5Si5CfKiP+jl6
	pi6lLfjYBsQDtH0WPOdiVHRD9fcmMMrsClM+23Jppc5h05NxNhIw5RGlRR1Vx8DDTYU6Bdj1UCUvP
	9MmKo3fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGIm-00000009Ish-1rli;
	Tue, 15 Dec 2026 00:21:56 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGIi-00000009IrY-1unY;
	Tue, 15 Dec 2026 00:21:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797294110;
	bh=PhiSDHX2lS2N6UggWNTx/blX0d/Zvoyj5bNBfmokI0I=;
	h=From:Date:Subject:To:Cc:From;
	b=huNEQ8ndD22zMHVeG60tACkgLnDgllCkieyKw+qBkl/Akyg4e0AaGtZVTyv+5yadU
	 Cbm8dvm7MtjnkeWjQZQFxS/tgLmMhBRpKLKE5L8gIBsPE1n3JskcHhIa44ZFDLJYmd
	 dAt3sYUpBYJwZoHWUTpWK5qxYkquwGK33/MHp+eVwQCt59VMCL3zLptjEQX1MfeZMQ
	 eqCkJaXFePzdURot8yyf0POOvQ0XPSTcCag9kDWVJTYdm00Vl0P8SMJicBdOO2qZq+
	 /4yOUdgmVfQdS4749FpOJn6RrPJDSM3XkbXhbHeoWwMKlwoG3TP2Mg+rD5eTK7V1Db
	 vSpMki274qRyA==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2CBE017E0183;
	Tue, 15 Dec 2026 01:21:50 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id DB32948002C; Tue, 15 Dec 2026 01:21:49 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Tue, 15 Dec 2026 01:21:43 +0100
Subject: [PATCH] usb: dwc3: rockchip: fix gadget mode connection post PHY
 reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-dwc3-rockchip-fix-gadget-after-reset-v1-1-404e18513ba2@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWN0QqDMAxFf0XyvIDtnMJ+ZeyhprFmA5Wk2wTx3
 +22t3vgcs4GxipscK02UH6LyTwVcKcKaAxTYpRYGHztW+fdBeOHzqgzPWmUBQdZMYWYOGMYMis
 qW9ld00YXuKGur6GoFuXy/GVu9z/bq38w5a8b9v0AN7XGfYgAAAA=
X-Change-ID: 20261215-dwc3-rockchip-fix-gadget-after-reset-746d1ae4c7b0
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: Alexey Charkov <alchark@flipper.net>, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 kernel@collabora.com, Sebastian Reichel <sebastian.reichel@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2826;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=PhiSDHX2lS2N6UggWNTx/blX0d/Zvoyj5bNBfmokI0I=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsgiB2/E1Cpy566+PZ4fnSbHHo1RL0pruK45
 uFvIzkNSjrHIIkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrIIgdAAoJENju1/PI
 O/qaODwQAKPzdn85RZXII0nnjDpYcpq+Ic4+4HmSHqdaYSwepnORwZBUXXl5ZwXZL4liNNYk0sB
 ukybvN3PVrZQGwTvwlim8kBPmX+7NCDLBLveQvfX7JB6RT7VV6On3bPR8ADhQAVEer6qmPB4C5y
 Qo0S0bksTqMs7SkLqNNEMcCmWKKA33yBmcHCDekOPuFlDSOxkYOxu7QEvQRTWMn5iCrk+2SMQ0O
 zmYnSxpQ39/jN302T7Hj/CFAaAsD/cnSDwO1TT6IEpBbNwWYr19cE9jZS473n6nKIrj4ecmYuDu
 N8kIqoIU/V/5nQG3cc0indhW/ZFBduX2GvmlgLOeBZxqpK1fb7Ro2JNh73zWoPaN8pzIn0YgluJ
 N+T5LBgwzrDfM21OmrWxPoABmLp4jzF1avzr/6yHy+026RrL724yzFU/fY8/8bvMIO0O3ATErnv
 3NuxpwVECsDWvXkrko05auKvO8v5pS7QKK4LVS9S8Sv9dHvXkX80e4L97qCsaU2TTu2MVNRQLYu
 nns8uqB4CrCwPyhgXN1prOck0nmemiMb8oFRP1dczO6BNBHG3qQaMzyEECWUcw06w3It4GHQ0i3
 PUDNC475JmhP+zlBz1z13jxciXy8cyBCjE6WimLKw/MfuzsWOc69GoQjEB2ufbeviwVMDcY4TsL
 HkPa7gyj+JnX66AaZ3WkvgA==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_162152_835853_843E5002 
X-CRM114-Status: GOOD (  14.34  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gadget mode does not come back automatically when replugging the USB-C
cable in swapped orientation due to the involved PHY reset.

After some debugging it turns out, that this can be worked around by
forcing the software controlled PHY VBUS signal in the following order:
high -> low -> high after the reset (initial falling edge is important).

After closer inspection the problem is that the port ends up in
SS.Disabled during the reset and does not recover from that. The falling
VBUS edge generates a disconnect event and dwc3's disconnect handler
then moves it back to Rx.Detect.

Instead of doing the VBUS trickery, which would require some wait
times, just directly reset the state back to Rx.Detect after the
reset when necessary.

Fixes: 23223c5c41b0 ("usb: dwc3: rockchip: add USBDP PHY reset quirk")
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
In v19 of the Rockchip glue driver I've dropped the gadget mode fix to
speed up processing of the main problem fix. The gadget mode fix
contained in [v18] was completely different from this fix, as I figured
out the actual root cause in the mean time (see patch description).

[v18] https://lore.kernel.org/all/20261021-b4-rockchip-dwc3-rockchip-glue-v18-7-60000d03fca2@collabora.com/

Considering the patch is different I start at PATCHv1 again.

I will work on the other comments on v19 post-work separately.
---
 drivers/usb/dwc3/dwc3-rockchip.c | 7 +++++++
 drivers/usb/dwc3/gadget.c        | 1 +
 2 files changed, 8 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-rockchip.c
index 25bf2794c1fc..2c860ca67881 100644
--- a/drivers/usb/dwc3/dwc3-rockchip.c
+++ b/drivers/usb/dwc3/dwc3-rockchip.c
@@ -66,6 +66,13 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_rockchip *dwc_rk, int port)
 			reg = dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
 			reg &= ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
 			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
+
+			if (dwc->current_dr_role != DWC3_GCTL_PRTCAP_DEVICE)
+				break;
+			if (!dwc->pullups_connected)
+				break;
+
+			dwc3_gadget_set_link_state(dwc, DWC3_LINK_STATE_RX_DET);
 		}
 	}
 
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 702cbc8475a8..6fe27b654098 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -139,6 +139,7 @@ int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state state)
 
 	return -ETIMEDOUT;
 }
+EXPORT_SYMBOL_GPL(dwc3_gadget_set_link_state);
 
 static void dwc3_ep0_reset_state(struct dwc3 *dwc)
 {

---
base-commit: 6e5c10c060869eb99a041e35c669ad121e72ce54
change-id: 20261215-dwc3-rockchip-fix-gadget-after-reset-746d1ae4c7b0

Best regards,
--  
Sebastian Reichel <sebastian.reichel@collabora.com>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
