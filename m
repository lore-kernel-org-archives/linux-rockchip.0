Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE16606A332
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 13:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l7vT2Nzk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCNX8xDI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jbYf9ij5kz5nimBeH3Tv76i0qlMSHS0jZtowfCflDKc=; b=l7vT2NzkkBORQ+/1IdE5UHF5ik
	ogWTsyCbkxbX+I5We9su55ssaXgMS1dQlvVOlhxnlXB0tuUdTmzdV3vWtEYteGO/Ow3m7ho9z/ZcT
	VuRe40hjZG+01YoRTd1fU5/DMk6VfHBaG6NHiJwMe+T5GLz6c9xdPLxYwPsAD9XkTmFKcPu4mALvV
	Z70zwV85VIIqRsYcyw2e3qTt8YAJlf3kxQIEC8+AaCu/u4JGmCejqEQ7nHs118tvTEcbqM16z7s6L
	JRP3novW5Ls2JH+hDJ6l61LI2IkpzEAplQm85D+BctVfYA149blMszgHdr+hwFcR9uEx1Nj483wk3
	mWK6C6gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWj-0000000DwuP-2mOh;
	Wed, 16 Dec 2026 13:58:41 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWW-0000000DwpX-0V80
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 13:58:29 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38a2dca7d39so3232270eec.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 05:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429507; x=1798034307; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
        b=iCNX8xDINXRs8iZOgOAXsckL8Z6LxfIIaxtYC3NEXJKOAC29E509eCMPAuXfT1VDN1
         OLCji4glWcCy1De75fIGcHtlKPKbMpDiX3DRpZj7dppMbAh1dMh8tKbZLRyOdVJ1AAif
         fmGLf/63jYTAYdCcdCIEUEEGAz/rfs+gXK/g537plNclKznFSkRncMFH+8ht+ZmUc8DV
         P2quVm/Jwc+ir7iwZdsk9Gzs9D8qn/9yNweUuC2zf7id8wgi8996/otoUmlb1QtXgno0
         bmPRbulgbmDlQtM2pbcNM6+RTLzTYdphFtJkvRSD49rIAKdz93p5pSH2GS0JxekeaBE/
         Lw6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429507; x=1798034307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
        b=oyXEe1FiMH6/lZGfKZqXomDJ2O3EGvtpDLNK9pUp4980eFnRf4Hm34Ve9boDY0/vkB
         xutKy36eRCWHC9XgXECG9elaZJAIR/hHZnZBdEoQ8yjZZePxelE0YrCxXwv91Wo9Y70A
         9SXD/p17GfapYmXW4BdEvZd4RbvYUSWUJoD8gi9JAMzkIty+E9RsyIQ2Y2H/Kw7uAsD6
         NCRvZV5fdlYyD32awuHaHsYaKqu2VbbEoi4NEsRdcOpVMB3xWRRia7BPAGE0UtE/IPZg
         /5x3xL3j+JiUtJDICZZ8PFm3Do6u0m9EQqkYWG/I6N69yR8UTIE2GBz4GB4LGQ8kGwLp
         GwUA==
X-Forwarded-Encrypted: i=1; AL+hErEEKFJJM7mf0lpD3wBlpOhce9S9EuJOHPvhaej7lHh64hlTzcbWiQbO9Um2ZRFrFH6DQPcwYe/rzuAGrgjPsA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHTjrtZK3i+G8+DlOgnBKeuPqQ0mptbvtT+oekXXysYjWfpJve6
	jEKHFZXNaSVGbaOWxtllnVEOoAGM0kCUYkzxJJQfdtoZS1FeOrlZ1WLP
X-Gm-Gg: AZFdTZc4JKU/1fQHY3kHDjERfoQ59yl5Ib0MZfWqAljhc2n5fcbz3+47Cp3yD/RrPrH
	wDyzoNZakw+Bugu4lvf7qm7CYphg0O/oSgq0uYDU78mvabouNTH0gFo6vreJ2w1PRgEjRLMN8q1
	UY6gePJ/DpmJpNm9FXQHFCELUFB0Gjm/Sa0fMyQVtJwGYFp2nUur/rlH/zHa0UxoANVQuPajbP1
	40kFhuS6MjQYfmapY5mYuzThCSedzf1Rp0Re7Pg6h4qUasdWbuNmc2V39NVY/AxH2DSNyKBJzro
	q7zpxcaUBtYin2F9bPo7DNeLO0xj3nNvsIKIfRx37Gam6InJJccgfiAMMAFAQgi0NVj/QU5CmaD
	o7bMtpDTbeLAHaJooaLRj2Lbh0/DlKBa0ipQnSXlsRQIaigFe83nRKWqIqb7yhprFtcIALhdHg7
	31a0da0L0M3NdF+A0onNigL/nh1RWMcD4+DpnWUT7FQFiSUZOQDDaAofkFqyDoGTbaKNzyWFjU+
	RNfOSutM8cHSvEaC/ZhuNyGaGXAA63e4cUlYu3D2kkBqfSRhoJGLCcQ3Hx1++fHHlbn9PFZDcFl
	vFn8YdmxxEhQshfEVzxDXTVTQwILUC0dVKqWd+6d/vORRX5ujU41dbYLL+vyyCURgpDq6TL7P6G
	bWjUoYRJ26975dqdbwfZUv4K1SU/RLvS7PvmauNAoFw==
X-Received: by 2002:a05:7300:320f:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38a576580d3mr3082100eec.13.1797429506921;
        Wed, 16 Dec 2026 05:58:26 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 2/4] dt-bindings: arm: rockchip: Add YourLand CodeBook
Date: Wed, 16 Dec 2026 13:57:55 +0000
Message-ID: <20261216135757.2179563-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055828_211801_ED589AC6 
X-CRM114-Status: UNSURE (   8.53  )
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

The YourLand CodeBook is a laptop built around the Rockchip RK3588.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f..93d0a75fb7 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1483,6 +1483,11 @@ properties:
           - const: xunlong,orangepi-cm5
           - const: rockchip,rk3588s
 
+      - description: YourLand CodeBook
+        items:
+          - const: yourland,codebook
+          - const: rockchip,rk3588
+
       - description: Youyeetoo YY3588
         items:
           - const: youyeetoo,yy3588
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
