Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19B3606A33F
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l+zErg10;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6pnv2Ct
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N9YuCjYv8QLQPhzlZCTLbgKzwK3uHrWzObm8g3HiJnI=; b=l+zErg10XJZXFl805tfHwgfByY
	cSPivSy7j2k25v88daYDImqygNfA5340k1m7o/zAjzKnuFjCDcaWyj1aYbSQzWDwmxWKkM2WxyJkw
	rTJirPUmIuNPuLxbnJ/w4i2gn1t9wpwRW4sWvj1mbOWys6dhCHpuDhXU4TWY0zmwW5rt6DFpQ14Pu
	KsmTWt17GKZMNtegFaPoE0A8daIeCqSujJaoly2C+BlY4s48K5gGaeW39XZIfn58MtQl5BZn+3hZt
	XXYPntL1QF9DBzTps6v5rStzt7GzrrOQBGJ5pPJJrJyOOc7CoFR/U8mTgj5634+R02/8QUsaa7Mcj
	GNAMoQWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4W-00000008LOL-33eC;
	Mon, 21 Dec 2026 15:13:08 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4S-00000008LKf-2fie
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 15:13:05 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce41378f809so2195397a12.1
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 07:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865984; x=1798470784; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=D6pnv2Ctli4ysQ5GagWdDsuzWXPnV2w9N3VX0oZsKzrdOZb03kr6I3qcVVXw2ncGRa
         JtScKOMIOZKt92VRnTTvc6bx4rl8MhdkmCY6DdH/WvzaI183EZ+WDl28+2IDKX0CXvTK
         PUYn8xjohxxvcdWopnrwxHoukDEz3eG1DLM4V079uNY+/iEyD44SuVoWuMcqWmQhfZYq
         rzgNfKT2JJKn8W5tNS1z0yTxldxnu5TnXdx7VqRYP99HPdYZoAr6fBzmNWZbywMot933
         pHH6jPn+hi6OKL6+KRCYFvtE24IyYGxGfk+HVL714r7AXT6IjWXemZcutfWcHsKU12L3
         ZhnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865984; x=1798470784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=Oir6fbfATatBVEp2q/BKRXSlVRyHV7SW0iAFJvfI1wmof3xPEynEl9//5o9TKx2G69
         MIkpPOdCsNQ8tKWRAD2jQ+Mf65J5cvji1LCtYbZeJK2s/S9fXtG56PWy7rDadXDsmLdW
         HYOi11n6pKr/NsF3XSJVcxwu2+UfnuAN0JJJ59wlWT2LHpQatOzrjbTFIpHjsXfEnGNZ
         sTCnwzdczGguwwCX74I4/31WvtG6My6EyiqEFtFkUI1U+M6PurzmChw7KJgxglDL4vy/
         Iq70my1ywlC1ghKrU5NzEmPkhadcK3In686bbCQYJw1CY3sg/YkwUCzbxVG6q+viZ+fh
         OXvA==
X-Forwarded-Encrypted: i=1; AL+hErFLhR8YrzPevgKwT2tycTMN6kotwD/TA+u+u9pMwzzjH0cm/m12o4llEFAL2gB0l+3fwY+lgpVI79Yvw9W3VQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG5/JLASmHJq/lnovyNwkpRl51MB6KsCQ+ndsqWSYSXGGfUJYr5
	wr7hF374AyAb7GQeeh3PDINfduAoMurNXI08e+s0SKToCcIE7SjYr9Jt
X-Gm-Gg: AZFdTZfsCokBcZ42HPEB6QHAuPhG/qUmYASCP1z6ld9XnYGX0pI+zrRQF4KuBKSsrFd
	KRGGueEO8f/iR3/6GapuBV6OXdXAoEOmerLB6KJLUNBEpj+KJ5boHiMYo1NwltLSBxS+sWmHYmX
	ynZVF0LO6jNBQbl2dhK8vJUdxzXDcj87RvD4lKWnuADT+lTlXbPpOaefPJf5pLitEeG9Y5isKGd
	Hij/gddjLzrm5tcGcsdi+nOw3oVVBQhWnvZu/mIHPE+/u8vJ0naVuU3eYeHa58MEa8MdZimkEce
	tna/muW+KAvvmcxsPOzBKZoe0z+8AugwqRmJx9HLhWZ07ncjlTNeQ7jVC/QhJ7Mc0lp1R9Z+H9X
	AWF/ep5ZA/E8GI2/xUlziKnrkEdp6PAUP7roZnCujKKm8Ov87n1btoPTewOKE/6bX00GJGHfnKl
	mNQrW6Emq0GAZ1yRR6yDr+cAQMn7QLmeMnXdHkKNUv6mSaWazVFIA5mdgJTAxbpudbr/6toCZOB
	/ZnL9qr3BLSRy0AOxemsKfgHT3LjxWOBjLG9zemRtz4bj3VrYIK3gQOKBRHhrhlNr4/o+sbmCp4
	9/Ryj76577Yx6OVa52wISiXcBEdSsjFPz8zIwR9GqxYrrMzRbTKSYJTRnxrxQUPYIT5jFNRrWNX
	uXCCQ0cBb9Y600ORjfFvkGJ4Z4xrmjAfURCXW1lgMuxW1/17qkKQUUY2FA26HXodm08Tqr0pETV
	yEOYQ=
X-Received: by 2002:a17:90b:4cca:b0:3bb:71fd:ccf7 with SMTP id 98e67ed59e1d1-3bb71fdd1a3mr3463579a91.12.1797865983648;
        Mon, 21 Dec 2026 07:13:03 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:13:03 -0800 (PST)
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
Subject: [PATCH v6 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Mon, 21 Dec 2026 23:12:46 +0800
Message-ID: <20261221151247.245950-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221151247.245950-1-jerrysteve1101@gmail.com>
References: <20261221151247.245950-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_071304_723525_A9377102 
X-CRM114-Status: UNSURE (   7.40  )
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
index a9f196c26f34..5bffb090cfb5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -904,6 +904,11 @@ properties:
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
