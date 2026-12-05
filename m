Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572BB606A322
	for <linux-rockchip@archiver.kernel.org>; Sat,  5 Dec 2026 12:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4UW9Mpjq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etrxbyzx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jwWKXkCIm4OfAEWUHv7vpzsx5qN4MbxIrOy9iNezJIo=; b=4UW9Mpjqt8fDAzLHGUTM4dEOlI
	UqrmsixrMAWJnTBNjp80N2wl9wumVrFpgyirdZD0yoqAbnMEUcBaRL76qt3G7yrMBtHZO5LgGHk70
	BprNqwen7KIrudC3DFkc+MhKw55tkC54J/vdkuT55Uc0RTkZrUY9VQh1Ycos4RPhxK57yicBF5icX
	ng8m/QMfd/YIMIQfldlGXmYKNt9QpuV48tQrpYe4KLeW4tEvoEnlq1fpr6pisc+3aauerkoIEkY1V
	kK9mtiZAVFgsN4g+/yL+eyNJmLJIuFmJTIWmSouKVMH3VoSmyswbmIVGbsJ/4qkNokgsYCaLEqurc
	2FF3Fh2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZog0-00000002OVX-2Wlf;
	Sat, 05 Dec 2026 12:15:40 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZofl-00000002OLW-1w2F
	for linux-rockchip@lists.infradead.org;
	Sat, 05 Dec 2026 12:15:28 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cddac941ed1so812137a12.2
        for <linux-rockchip@lists.infradead.org>; Sat, 05 Dec 2026 04:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472923; x=1797077723; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=etrxbyzxvEKsd0Quu6IIypDBduR/JMx5T2cUfo3pwlAF6fnDxZofeJai+3CDaRtpVQ
         WrgoXe516pCJfMF5Op0T+88VFj2iWgzm1z0TxTXkoC22KwOckndalDYeGt/f2CbRKyyf
         EDQJq7WTnCKAgFzlB1CH1ayySfxyoDQgylWrL+/M4DJnaz2gDlIeW5F9zHoJWmMyrgU4
         JUF+U0HWgmyHbxRLW2UlnvAw2BQdkL4SydAnhRzMOYbUYgSC/VQ8raHfJJmevJPI44+u
         0dXZ0+QZsb0mE4hDCP3lNQC4dM+DCR075Mm2gWmSj1mxN1+TVE72vlOID0H1Zgh5R5x/
         BQqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472923; x=1797077723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=TKuJ4Wm6bfRx492oYCv7MA5YvM34HqJDY/8/IQFR/kdbZw2OY72snRxz89CaerzlMF
         w1szCCsHA2z/uuKG7tNbwICDrHrdXh/U8RE091YD0nok0qhvvvSmu21KK26onhwOGgkF
         Edv/HMeG5c2aWE/XO1C2Qojxw0+2QKDgo9qbSbh+ivqOMTaG0D67lkslwpwyjJJR2CaQ
         aHtYzaGgqd6RLBT/mEtcjzk24/EZmfDLZWLHGwUKzGV2XFtbDC4dzo7vA6wcOyNmNMF8
         9mZGo3fE4OsWmYoVCmnWp95Q+dC7Rg3HxvoTPRPbbX83sIfYdQ7gIiiV+di9zposf8/u
         kMvw==
X-Forwarded-Encrypted: i=1; AL+hErEv8NuZTEFPSEw4oTsxROIKX1kx4TpZkByz9yFz/mCXZKRKzm4YrRy7UcOsYKHfAUouD2Hm+611yaigrhggaA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9K/CgCAu16o+UD3rASjuegX2/HadLJjCMv1DDMoWwZXx85B1BF
	C/e6zLE5twTaw+UkfnICtoHmM50jcKdBrrp3408EPv3RTJ91XAWK8Wyi
X-Gm-Gg: AZFdTZe/uL+Ws08og5tozTjVEeMAnNWcf6ZXN/7kxdIoKWdU0XshsgWBPOdsKJssGMk
	srDhZiSduA8SvyvQEJwKtADa/tLQkxiPwrjcT8hVRu6dTBKWh8s/opUj93M0hErFGvdtH4NZkW7
	JTIzJWSuXith3xjt7GGYewgnwATHyKtHx3KbkKQW5fbxpXoRUNM4dd5vSAN9GYdV/xJ0YrSTcQ3
	WPKri9W03Fe6fVFD/JMzyDv0r2tIx6sGrJetCtv6CUtN+R7Wyu72jKICOaOrAl894FVTRiYDRwm
	7RA7yrYP4sNwMuGMNyB84PZPxl5xwfpnYUd94lwdschFbAOUzB9YA0Wz/GRwVk0L1EYrHusG8My
	z1GMepRYrrZ1S4DJCBBZU/sNlhIMKbagem3H5KElPk0/plG+pvqJYEZzfOsyLpdeKlsK+vYNmAh
	k3ym18M+bJpJsIqyC9jImqHnuSNXGcCkDrLvfoH2lC9ov6D0TpepvLG5juEtUEEGppD9ygQ9Nh2
	4xT2PXAw5LjJduj5akPBIoRha0sOYfWE0hAyZWOvX4jk9MkeulDiYTJ9LaUiyUaMWlYSIa8ewcx
	C9JU7KBjxupXe3E4iuNTOLGLlJ2o/Qw8DueBJmU=
X-Received: by 2002:a05:6a20:cfad:b0:3f9:3f64:9b99 with SMTP id adf61e73a8af0-4156242fc81mr4886155637.58.1796472922758;
        Sat, 05 Dec 2026 04:15:22 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:22 -0800 (PST)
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
Subject: [PATCH 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sat,  5 Dec 2026 20:15:06 +0800
Message-ID: <20261205121507.52434-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205121507.52434-1-jerrysteve1101@gmail.com>
References: <20261205121507.52434-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_041526_000155_C5705809 
X-CRM114-Status: UNSURE (   7.68  )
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
