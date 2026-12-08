Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C96606A680
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 17:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2nQZNBdh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I81oL325
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RwQYOtPYl2Nz7oVAqR5JaYwkN4eGcZG2Ur2moKlg+T4=; b=2nQZNBdhlT6DUdCeVn0KRwOBmm
	DZpFCBpOe4xA6jJldD+LDI8sc3mwhFReM4xmKiHbHf1T1eKQSi1YzJcqXPoIbuculGLZR5H7r1ABx
	qZwJIHkVL53ivIbb0b4bHg9sDb4C3KhNppfceigU44OjsAsIc3q81O6lPn67e1A6KJQY5msbq4Itr
	mQD1k7JgeI82papIFOUXwQTSllg4ej71qkj/pcRREoQBh6Uz2SoU0uuf0AJnXw2wudKJPbJsD2ZwH
	FJYZ+RMC9MM4Auy2ByN78n4TnKcfqT62+/3qW3FFrp+V3tXhr24i6ciuT37ozniZqnH8dxupifvBP
	sL8ba5Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXw-00000009kKm-1WKO;
	Tue, 08 Dec 2026 17:00:08 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXk-00000009k6g-3mKk
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 16:59:59 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-387486ad5abso8661057eec.0
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 08:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749196; x=1797353996; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=I81oL325VfoecDzUUS1/61FPWmYnt5K4Lc+M2vGOXpiFdh6m5JlGRJXRg6Eo0lnzHL
         E3ipi2mplh1wqKFI5o5YT+b7nhBPxkeRlfxp5hFbR5127VQD/Nnkn0opbUBLSYUb3PG1
         UHgOZBDIZ+H4rRbcSiGQq0JzT06ezckHsBfyop1qLua7BEImdVau23wYG2Xm1PUF086a
         A2PnBvqJqEmL5dnYEuzTcZ5fPH+YpRqRROIOAg1BbawjdJJ9Kn2ynzp37KCr5GM1tjOP
         c6Bq3dRkrV+HxVc2EGRWN9dQ3pDAZx09Ries46QVeW4RvidG449LICCUqP2z/VCGXJey
         OMJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749196; x=1797353996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=wqQzHqJS8nuX1qYNDOlrhgSjtAKuUFqOUJ21Iocm4uAMGcIYlj8WJozU1reNLsre1O
         fqaR3+5gccoFJMiKEDbjEXVz9W7TgyoGjVL9HWVXk1qXQHwTk+t01eOEHnrk79wXgLFZ
         DKKMqOOc7XSluQhFOJ3W28WU9YLLkp2aYauwkiawUqkIcLq8yX2R2l/QLG44oks42sUD
         ANb12Czw52GOj7hjjL3jo9H6ZinBpX1CiuNuX5TuwuVxACVoGJXjn758ajiqgfpEcJOd
         nhlG2q4X4LyK4A0s1H/SHnJK14JE389TfiRnn5C/FMCYPgxZJ3mhDZ48cPARQroBH5ns
         xNmw==
X-Forwarded-Encrypted: i=1; AL+hErE2W1WziFrbaeVG+m8jeEc9u6pQYpeQG5lnq9kZUpSN0AR81jsvPrU2fIFBafnOhGQx9+qag2amoIXInld+nA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEuRXU2Uv7kse2lJcxjwgjIGuw8Nrb0yoWRK6DPh/xj8Zo2AOOC
	C1JKdngE9V4YARLQaXRkIaBm894WSItAdKNsssvhf5zdq4wBXfwTSMdT
X-Gm-Gg: AZFdTZc1FBMqJ1//QMV/ezOVNhCqNnFXXptf4QlOZUMPOoBWAbMmLQcoiYavarS7MqN
	b7X9kl5SNg3XfwsH9grA9Sr865zKaZinmzJO7+i/Sgl0L4HLemKkS+3eFVcdgIpD8NvJi/+hpDN
	imVaWcZrZk6lTRUwNw3Rr8qHRZ/X5LhgrzEV617g0de1yodQas6z5Te3KFOJDK9iADQLisXVawN
	0pdDmk97hS0ho1c/wuLySNh76sUC2pMj71ZP9TI0RffFYFtBhwOw5b+drdOTuwTP3tBiJtOEWBM
	FImu0gARPxqTB6sIteQvWJAv3HK6X4e3QweefMKtXscmtfE0YeVitBGBtaSNeBFTlmUVkWJoo1E
	T9FlQXqtZnjzeKjRjjRinW6CJKzm2cGn2BM01+e0cwCFQ0m0lflyrcf4Jtsimx3oj+uhmuZknoV
	CxXzEk22jTzWLXr15ewk66TPtQOYP1o+J2TajsZYO/0Ur+TYG2ac1fKAU1NOZhloTEpk1n+b7Yv
	3+OgiL4QOiV9xyBpq4z35RlxF1sCHHSUd19INe/wdA2qriDJVnCQUz+m0IHUddu3UwmX4S+KC4d
	i1NUZGixqVs5t4NYpuxrin1UFfIr9I4Ix+3AcsW+P+JZ5e9li0Eo89Bt6ggTuKwNlyxvJyEXhsc
	=
X-Received: by 2002:a05:7300:e9d9:10b0:386:b54a:7f6e with SMTP id 5a478bee46e88-389bc5627dcmr83096eec.6.1796749195872;
        Tue, 08 Dec 2026 08:59:55 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:55 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 3/4] dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
Date: Tue,  8 Dec 2026 16:59:47 +0000
Message-ID: <20261208165948.1280063-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085956_937416_39FBE589 
X-CRM114-Status: UNSURE (   9.36  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Glass <sjg@chromium.org>

Add the compatible for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2 and a 128MB SPI NAND.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Place the entry with the other Luckfox boards, in alphabetical order

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b16..2f7217051 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,6 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
+      - description: Luckfox Pico Mini B
+        items:
+          - const: luckfox,pico-mini-b
+          - const: rockchip,rv1103
+
       - description: Lunzn FastRhino R66S / R68S
         items:
           - enum:
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
