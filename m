Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1248606A329
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YfjP1Vju;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAFFFRl9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XVCZq/ZtIkfO2n4aFlUkTJ202yTtftRnnqpC4yuEDws=; b=YfjP1Vju8hM+63x7mtvZBCrG+5
	CIMTZ27HmV2tSJ9Vi7JUgCorpQnoKmek29pmn+4eUSLwuJn+Kbri1e8ESCbmtysu0hVfjAJt91kvb
	FaI4LN+4/JhQ4yaGA6k1W/r3tPVaAWhgSNIDLlgYa5lU6chg4JffM1U8qYiiJYPPCvxID4BO+gMeR
	/CXIVkZ7GoUuRhKGYCmgJWq9o5GnsHd0VQGZhpSyzFXODXUn3zSMrMjW+3cyrmEvOY6INKb2IDnBs
	oDzB/AWlbygZlyDukrBzhlar91kQbAsKVoqU89q4Qg7ghrM9ct+6pitYvbDKxdbtwJpEqqaamhTUL
	dZ13a9nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsy-0000000FB0C-3YMM;
	Thu, 10 Dec 2026 13:08:36 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsq-0000000FArr-2Goq
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 13:08:33 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso15889325e9.2
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 05:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908106; x=1797512906; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=;
        b=sAFFFRl98kZkH2cPxwZDvknVwFHsEeZPNHPe7SkAMV6TUyXCTU/BUgVGZ3aid6y+J+
         mUrGRxfGGXOksaMkKM6jOR7sMXpbkOdSbu+qBm7m2zLRW52CvTbIszxTBhfXhUZrd6e8
         9kURQpGOUndlka6whcln0qIC4J41rHwU71Wjc8RrYU3md9Eo2woaSIHOC2HJZ7UlC5Yk
         B+XLtZYcPHa3DUaPp81W8KC25Kw9LIeCuBZKh6qET9siu7ExpUSDKGdyHpXeDIx6jMJh
         dlVoEprABzHWLPPBaY/TakqcpIRkblCNZTKHBfquaujkTQEIQ52d3ao0Ly0ufJWoWKni
         bbYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908106; x=1797512906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=;
        b=oF/1SlswKVCzROI11yjSb1fpGyhW0LI+As6IaeVdeqtT5PcG711+JUIxutzo6OPzGP
         YiTX1S/KJrnNn0R6Cll3WMiorYusBLUXsK3X4M0q5aLITlOBpmPSoJbqmpWuRghJBufX
         SM0TYuPnY+aCasKePukq+ZKEX5+olZQH/uAwENRj0BSvpE59WvQAdPEtvALKnjvdTNBq
         WMpdF4JBpGUsidKBuvatpXvJgL0/vBFyWmodaU81Tl42qOSE+n5Tz31WDgKtbXR2zkWS
         VN9Xq0/t/da6M4cYW4GZKBazG3BE70ZlNP0sdx5Q5/mI+/si5DkKTK2A9q3Zr1i+sphM
         P/OQ==
X-Forwarded-Encrypted: i=1; AL+hErGC6wNOmy+3+dn+uZmc7nW19oWf1S5gEX7MBhLpeZJHYMPbPNEEqO6RDSa+2YtU9QWNac4EgFspBNHydRYv2g==@lists.infradead.org
X-Gm-Message-State: APuU4Z/8N9dE0P2zsipnakJIWJOGLBIdglaFzgH4NkCu77cE3yIWhjH2
	mcupjdWh13Hhf9Egrkd7X5Th4XKYCnTvagbg/WwQO3LAB85G/ihqMvV1
X-Gm-Gg: AZFdTZcB5ZTCm/e37U4FDDacrQRAOx9BEjQSlrtaMSUfCcxCC3YVeF8vb+x9bshaaLB
	ilhoXmo+aTYyXO7b8dbvyiuccq/q5lZvoZGPDWfPsJxbiWFAcAPlcEiCydxBTWA1//s+84Umyev
	SvkRyCGgoh0ivJyWrEB4yVeLpOCZRNpFIM1mzFdLbyIruPWQc7n7MgCVDLCSjzSW1BRJxPQjSIq
	3FVITVGFjKIjyfUri9LQ+LNu6RO8NLrL+ewvLQjBbPIKl/Rq67BX1QdDEMjucNvenzq1ehsj00p
	6n3YRAyZ85bPvJ6+3XQACqvBDC4cyaMvZEbFOMHNt/8F+Gm78JBgnqOaBeNZnFYxtjPFUgesunq
	5TVZkVe9QgnFwsHEGf+OH1uTJOX7P+I9pZKB6ZntjrupIPi/GUEp/dXEoTvjIO0Q8cdpUsaDUDs
	T4hc/cFAw5ScLps8WZd54CAkBF4his+DQWXTMecqkRWJIwbGdOVEVO7KkEbJJQBsZMhFCs5CsLD
	u2Be38qHvX70WKe1rKSbDAjT7VCSjslVJnUAElEVicfTcXpK4HgHtXnym+8/FIbfMTlxmzj6lyW
	D7gTrpoNsHbN2EYd5DMz/H+OFHUjMZ5XMWr4G3RQ1+MBmV4f9F4=
X-Received: by 2002:a05:600c:6d56:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bc0ecc7b1emr76082355e9.4.1796908105760;
        Thu, 10 Dec 2026 05:08:25 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/2] dt-bindings: arm: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:20 +0100
Message-ID: <20261210130821.2029783-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
References: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050828_623532_8B8E45C6 
X-CRM114-Status: UNSURE (   8.77  )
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

Add the compatible for the Luckfox Pico Mini A, the Pico Mini B
without the SPI NAND.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 2f72170516bc4..ab3781dab363b 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,9 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
-      - description: Luckfox Pico Mini B
+      - description: Luckfox Pico Mini A/B
         items:
-          - const: luckfox,pico-mini-b
+          - enum:
+              - luckfox,pico-mini-a
+              - luckfox,pico-mini-b
           - const: rockchip,rv1103
 
       - description: Lunzn FastRhino R66S / R68S
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
