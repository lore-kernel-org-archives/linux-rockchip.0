Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDAA606A687
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lu8C+qzR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0Fw2JP5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9xJ00s7h1M0kW8j2A1hs7JnZACXNJUIyGiVkfDjbhOg=; b=lu8C+qzRP1rLCdpaqalnp0Msve
	a9dWuM7yeVDk9J+3txlyIYe3JLDF3oR1Ysc4uHnopi1ppT3Yfe1miet89oowBK7+1s+WS62ewlFYo
	SwTKz6yOT+NXaH2Z8DlIozD9+00O/OzZEpQJBNCO3GBlC+zf0TXn+DI7aCaWEdO7mUqIDyeAH7d9l
	nD5tHyNxCyxV/EW4JbcWojHuTJK4/5tGoTtsxxiMXZajCzp7N3xMgny8QsAYUilzLq9vemq4WYs6i
	kZALilCr5a47r7toOqnjnjbkUt3BQsTHL4laD3yyVYL+6gmD6+6LIdiRrTdWwQBuicMeTr0QRY0sx
	HwHNN0Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4R-00000008LKA-1qze;
	Mon, 21 Dec 2026 15:13:03 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4O-00000008LIc-1b9O
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 15:13:01 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8e647b688a3so146507b3a.0
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 07:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865979; x=1798470779; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=o0Fw2JP5M6pJ86xFduEhiRJSc5RmT2DVjjrLGVLuwanBFBvC0bzCBrFNs16WeYNy48
         obFFlgLEjTK/BV0Q7uruUJjCB8MnAkgLAox+aFF/4uL1i0RgyX3cdM84aSnu2yGeYBMW
         TXLdgD5ZfxKXZglR+8Cd/UhG7cA/tqGkwGjVpNmstalINNND7nI78WbvNUu4UlpYebyD
         Brx7vwe/tTp9hX+OLwOxX5ViKDejK6pVEgwIZcBMwDLpdtpdUA2czcoj9GQKImGngyxQ
         0dO7S6bW/4sdnvpULTfoYjEK6nbW0gL5g0RP7qVs8jA++8Aa5ieTRCqh7uDUiFDg3wOR
         r/CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865979; x=1798470779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=2sUWHm0QsK/dKJpVG5WI5Yjz0bTzVMNOE2BDThDyDGJGA92rXntUD+k3+G+pmKcfsO
         MJ2qUGyv6KbNR7qeh4wgy+B0pwBztJmwU9U4AsqMCvOfWJfVS7IOTWILfw8puG4Wbu4U
         qsAW23+/6LAjP7f86vtWn3h1nkgYvBZ8sl0uK81I4H3ynbPNR0HEsGZtHZG2Risl5d98
         9J7iH8eXrQD6e247vna5COFtoIjl51Y9J4NJGK8l5k1dX+lHyh0V9baUg8+8NCIVk1GO
         BjNO4fMIyzlW+EG6ay09SImNTRW4PFyuuDzBQqZnt7AOAuEfhWmKJLYBODqq9usbWWfg
         4kZw==
X-Forwarded-Encrypted: i=1; AL+hErHNVFp/S6Be+F1CGx1vpNunF+7Ib7p+OF64jYjkWsJTYqa9ysem1S7fGmy3/k167r2Er4xjOtE5O3tbgdNy5A==@lists.infradead.org
X-Gm-Message-State: AB4q+uE75NaZRbMYpEtDdVxF0BWUdplL2ImLs7nO7/JObY5gaRwlF6gu
	mbMZ0z+QRZTAY2NnCDbXRBejw36v19L1USz/hhchLAXNldgFPa5rViaB
X-Gm-Gg: AZFdTZe8i+6gU0G0VvVKfR9181LhW9MChhQIWfAfwhIyfbKVC34EAiVwY6qnYaNY8j/
	xmNiCzwNXJr2xs46praTrBLn3UBMvVrVCVjRWjEMhAtRcd2hQMbUNedjjYqSsHAtbzcs4Zv377D
	vSv1+ObLfmYcV9vRs/ExBr9JgYZZhZr3QdeyYo+GzGaUEbABbEfoop1qh5YCJrsyjn+SDCtFKoJ
	WubljZdI5L9tV98L6IggV3QBlRj7c21np09IRFOMgULJpaUEkfNJccUEwD+hNmZJLvr/wia2fl6
	TQ0iGRowsh2FW39hssxD5K3YkKKmOkEgg0OMQpNNbgXNfZ1+mRRe1Zwp3avO0P9sv8i0qzuQKeS
	PPI5aXcYcIWSa5vGq6WGJA3ao6Cu1ettNUuwwmxhOduwlXiQeGP1WCCeoS0z7d3IYZFDw1UgqHs
	B/YrbKlhULmgrS8kXGvoQRfchynUHSh3tSg5rcfFtvFzFnHaYa0CBFBrCpHBpCL3+R+uDumIWFq
	kEdu7aeEJaofwIpDCHJ+Ep9fzUJcYj94MJjn8OgM+94vOl/GiXAx+zlsH/znT4W4K9mB2reux5H
	TgU+CFWsS+P5MWLu6ClfnvakTxmvhnz0e5+/6s+pSe239G5crSSfHwYN8aeW9b/SZZ2LI/x0pnH
	Dg1c7vYSSmweFRAupCEWoet0ogucNl4Ca4VDFTQ2frcng95FwMrsE/M+5FyvJxYsR9mHh+pItxg
	CgNBI=
X-Received: by 2002:a17:90a:1057:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbada0457emr122532a91.29.1797865979399;
        Mon, 21 Dec 2026 07:12:59 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:12:58 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v6 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Mon, 21 Dec 2026 23:12:45 +0800
Message-ID: <20261221151247.245950-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221151247.245950-1-jerrysteve1101@gmail.com>
References: <20261221151247.245950-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_071300_423968_12394462 
X-CRM114-Status: UNSURE (   7.29  )
X-CRM114-Notice: Please train this message.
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
