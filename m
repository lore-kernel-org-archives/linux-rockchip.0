Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292D3606A337
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 03:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Fdi+4sC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fswh/aBg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jwWKXkCIm4OfAEWUHv7vpzsx5qN4MbxIrOy9iNezJIo=; b=1Fdi+4sCJOMjvoIVmJGJubbMdR
	US/y0lynFtLmpjtxdEmwwN8vqDdFuoanoKI1/r0BLxhleI2Eu4JjP62+xJoCEtzg6Zm7Cp1yTXT19
	TyB05T+YrA22Y+j4znY1OzV+V6mctJgJWHJlBOws1QRvEFdNlvNY10UzRRtUje8B8GFaZ0mUpUxOD
	e/Ezi9HSvg+S3V66hcOtYMOc/RdK3dJ5mr/q2pMR5LHOD6d/a6oMkdp3dgf7iFWbVmt8Z7UiQ0K23
	4wUCrJUv1g9l9lbDOmoJFFKvWwXfUPdjLGMX5rlucZGEaadJUrz20p2oHfpAsw1atWJsUJKogcJOQ
	gpYGFIxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CP-00000003CJh-3Hzg;
	Sun, 06 Dec 2026 03:46:05 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CM-00000003CGh-37Da
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 03:46:03 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1a2761c69fbso5210024c88.0
        for <linux-rockchip@lists.infradead.org>; Sat, 05 Dec 2026 19:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528762; x=1797133562; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=fswh/aBg2EVW0u6037Jp4Nio4e21j+r3+M4OCZJSMbThZFRyy2motZtK+FVdS0PssA
         vHBBZTPPI2Ct4TcpXMua57siX6flqaeUPLtGtdf1X+OiFYPFUSmK76HXqVBJ6FO37rXR
         KNURyiXCArit9+4YtbhBbKyRehtyDEDT4kddgUCwN0hzBiC4V1XWntJWwQy8UbuhvLhe
         rmhMaDgrnxw9GirXXDO34ltkzXw8+2AcyYcEuXm6rJ53NMitz7aIGPjukdWdgnTZUDkZ
         6NMWKPEhIkTmD8iJBN/UeubfZgxGzKAQvQQescoi0+/HCZRkLlqOrwjkwQQIffKWQA52
         EGqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528762; x=1797133562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=h8XjZBpn4Xzcn6nqREfIoMsiGE/ZxATr3lM3LlCZGTrGksKLP+J1rzfeNiv6z/A/ts
         lWco7vmqSaGwyQiuFi2ZTu6QprEVCRMDsvm0xQrMovzi7vXgHMy6I99Fq9324o+LvsrV
         1PKgWDX5dlKYFM8Gx5ZAOwVyVQX769HsyPY8jqCGHlGaRo9d3K1padLY8b2sZ90GaCii
         fZcLBSF99cTPzZIp1K3bMXx9uNqcE5NkXaZt3Au0NaHYmFqz3iaothiYanD1s1TBwt36
         7yjI6rNzq+2D+5tGdX/bQXF1tr1nGpNChbMxwnPXghU+0TQHLLII6RpMMxn/iKRJE0Z3
         Wvwg==
X-Forwarded-Encrypted: i=1; AL+hErH+Xle/2bDM3psWWsMnGXRWax8gLUQ4xJ2yAQiNdxvU1lu5Qc3/WdwRX145+KWIa0aH7Pa4UZvPu/DKlpMkOA==@lists.infradead.org
X-Gm-Message-State: APuU4Z85utQhm8nVb4KrFoitmHzBt4rxD77scvImfR0HOIi3Xhq4svoz
	9mKZXzhStVulNPzle3lOc/BkcdnUiigN/EZVED7f7EvedQFif9wkh7eZ
X-Gm-Gg: AZFdTZezFaJQnC1/eZkSWSDK9FXJcpKH7WV16VWcpiw+8mdTt6Xn8MHOE2NtVtbwN2U
	h8S8CSaXLAT44VRhIQCJ07qeGmF52moufF6M0nM1j4n1TzBWT1JWdrkivqKgOmoVbhOlsHhkMwU
	NuUwF9TgeJ1APNJX992PSgk2JLgI1mosxGtOIk4P2H9NDFvV3vGaB63flKrtL7+4QqGruP3gpu5
	JvcPifml0CI0hS/StcydwGzp7qYZzwkpOyxn/7/OTn+KnHHFGZRkS7tO08jw0YRqLSul8kpkOAY
	tMGClVDZvvu5+VaVTvTLlnUWl8d0WA/2fB043vh3lYoTc+aZBWnQEuHrEBtATxiFbutwyIEnACZ
	qmvzCpZk31wcz3eq+5zd26ZO+j/oR96oKHeQWaI1VoxuDtj5z2bsa+HKknFSAQXGii7vVmbo9vf
	RaiEbTvhd0qaC7oRI7/9cW3cHSYOWq6fIMvgr14NpQobmMfFyiJISy0+eZ1TheT9nVcxJfqcvIL
	D0CzV66uAJ11OKNX72SHFMQJxcLlIZ1d569s4sPbCrP9ejwqatU73MgA10u84124uoAKrZeCq9F
	8hRLnwRcwriI0Jbd+MLXhcCDMBHul1zNMG/ei8U=
X-Received: by 2002:a05:7022:f50f:b0:1b5:bdf2:e1b1 with SMTP id a92af1059eb24-1b5d70e8badmr6141574c88.22.1796528761585;
        Sat, 05 Dec 2026 19:46:01 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:46:01 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sun,  6 Dec 2026 11:45:44 +0800
Message-ID: <20261206034545.183825-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206034545.183825-1-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_194602_777454_5ACB0796 
X-CRM114-Status: UNSURE (   7.20  )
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
