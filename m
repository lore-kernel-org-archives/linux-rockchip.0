Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C71606A682
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 14:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ASw8CNmg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyeUeIFW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ot3q6xADU1dIOnh9AjrcYYDtToQLJ2/zEbCrC9oAuig=; b=ASw8CNmgKyKMSsS4pTCVpIv/2w
	fWPycD+IQWu/ZD5K7G9cWUgDUZ7fho62ZgoRWxSKOMCNhS9NHEXVr1bSj1sxAth4cGxHtNFlgvnZI
	dUgu/hrvEzYQwoHO29UDkgcrTHPaU0rX5Xk6wDnRxLbLCbVz7cfS6LfTPUPH5aFsShjSE5yO8U60p
	sYwWHgnI1RPpRb/yqADnhBs0JkRo5RkCZsDWcBdxdsp8zYL3te6VirEjOUTWIubZwNCtOFG/znLQ+
	x4QDbbbbmjWaWO6ZKM9c9fpp9hFxqRvTSDeU16336CgF5kFkGziCv9oA50GgsEQE1Y7EuElmMo66z
	n5m4w/oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIX6-0000000CEx5-2QPh;
	Wed, 09 Dec 2026 14:20:36 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIX3-0000000CEu2-2jw8
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 14:20:34 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8b2382bf051so555672b3a.3
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 06:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826033; x=1797430833; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=WyeUeIFWpT43G1WoOX5suLYYPjluJGA2h1zdqXQJ7QoaxdICx8+5Uregy9KC7RVtzF
         rk7sJAtrJjqriHnmryg7rnto4mYrJwhGLettIEOgwWC9JMYfZgnfLiWuazkVfcGh0bgP
         Vs64Pn54XA6cvQm4Jywk2PtIXIJDHT99l0XQnzk10rNYeoKGurXPrgbKbhTw62pmxfjp
         oc0tUvqrnvbzJdGHAck+AXMz1QaCPoP73ZS+VkM3DoYtPnWAta6wFu0/aN1ivMhZw0XI
         9YsWBzS1E5GgmH1H8eoW+oEiUtzRmy94sXomvHdkOZOCB0t1dhuD7gGuAjFMthCfnyZJ
         jHDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826033; x=1797430833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=qw8eCO0TYSU0/bmK60rmZKdmy4HPtsdz93GgYG0QUEdKEYNzwOGz1/5YunlpH/m06B
         GqJGxG2V866B6b7LveYQTttNVFlScbrZbNUqAgz2PmkJDac+VOQwde40Z+8obUnWaCjw
         Mw4p1PfAUqcJhojeyhoUrotHsVW90kYZ58+gkLC1dQPYr9xEkxGyGLcntCYeyfwmESFa
         ohkuczMzfTBpZZoFjqsWgCrZv+kX8RNmCCOx7o77hA05gqwpYdbFHOd6ANiPXnIpkXQe
         OzYv5it4ULFiR897MW9emqXueMy0orfetU0fqEDnGYY6NFUFgl2WpJZKBRBjMPqw6gVN
         O88A==
X-Forwarded-Encrypted: i=1; AL+hErFktQCqhyFfIuCG44KRoJasf9rjAPwtKBzHk4JhgaUh+ZtBlLzrM2rgaKmaWiXM201PsQBByE38NI9AgDII3A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHVYyDE5dCK0mELW7QlF+5rBkR3yu85eQe46GSaseGF0UEUs6NC
	WC/SNAJIut36NvYxCh+V1tlprpWQgECeL2Nih/KNmAjBud0rt+Tm8x/3
X-Gm-Gg: AZFdTZfk0Wi4derA7jbkTH2RINpb0P4JMq8flw7ISv2Is4VmvYLobGC8OiruS6loFSY
	FSKNC83/NAwi9sC6bqA3uCD7gM6nD8MbzwYkiyoG0GNBzhEm5uPch5LnDnadcmUoJdrnL4AWnoR
	PHyXQ1X1/AtHVSUopWhgJqxHPeiF7BKFK4CQkHYxxOXc+73sjrSH1HjghRcdUJK0mIQiMJ7bzTH
	40y3qWQHYLlza3KJ8HKZv+op8atrlEBuQ4iJ76/EPJ9eF8wuPvaef7nnmaGGxpdQUGA78+hJWSE
	OJt0Vc8RB4qSoGlD1h+mhI+qTfl3WuBsLkJYvuFJrVUXGkd+6Rb2ttmkEcDxP2pFBkr2nt6eXrR
	1A/ZfCVnwdPmCXbgUuu67t1R1ATIac1C0Ft28PyDBlkJ62CsKUqfChUNh6Lew5UMeJei3GZ1e80
	B4PoVl+tDh5Wdc+cQWie9pMwec9N9FOmfIDkjyVZGCC690qtKR1OeWpuNX+kU3Djn4TDN4F/xSa
	X0l60l6XDiYFiaFT9rZk2pibfTFtrpA2CaEetTcUI+MlM/3ovZun7sZzrKXfmAkJfirrK/Kl+F/
	JMnHd+oxic9ZBLaXufYDSLEg9PczLPT+afM5uHdjGy7TeB/nL/D2mEih+PgvpFoZ+4SoGz4BnKz
	Lhv7P9RYiQ8bhkg==
X-Received: by 2002:a17:90b:270c:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b86f73e73cmr3142131a91.51.1796826032465;
        Wed, 09 Dec 2026 06:20:32 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:31 -0800 (PST)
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
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Wed,  9 Dec 2026 22:20:14 +0800
Message-ID: <20261209142015.722249-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142015.722249-1-jerrysteve1101@gmail.com>
References: <20261209142015.722249-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062033_693036_C11813FB 
X-CRM114-Status: UNSURE (   7.70  )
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
