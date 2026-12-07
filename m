Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC38606B295
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 12:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J8fQZaTo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5UaPPTj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ot3q6xADU1dIOnh9AjrcYYDtToQLJ2/zEbCrC9oAuig=; b=J8fQZaTos4OLJ3jg+mLySm11hm
	6WBF63n6wRAOE73NgKV4EqnQT752TQKOoJuTKoEAzP8SPJ4E9DA4ZuzAXEqe2Vo3HVUci09PQ+dcr
	Zfh/IqTR1ugPw8HC5ET0helHSE5Bxm6Gq/8iDZRFOjV8sqvxC5xEjX4xsTDXYTXlGj+2ATUIMkxZk
	gjFyqiFLkJsVoX4LFJjGIH/NYL5iM+6SJPLrjVwih8nfjItTwh5fqYXPi3yBjx5O/bdelek8o3Oli
	gtxYrHAw0GH7yebKyGBll+ZNYMnp5j9aNVKH6vJdfQ+pCdKE9KJcYlPm+oIWkr2QJcp1ZTYXg6cgA
	gEz7v58w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9I-00000005g2W-2lXK;
	Mon, 07 Dec 2026 12:48:56 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9G-00000005g0P-0IwK
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 12:48:55 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b6b22be970so1269396b3a.1
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 04:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647733; x=1797252533; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=G5UaPPTji+SBHfFOaKXJAP5DkUahMTsGW+ppCLAgQ/cV/QA9AaNdDUxWOQbb7i/8GX
         OaSQVwTrpVCbS2UuXA+TC/4mj6AMvQ3hfvwtpdV5A5CBguNnUwKvzlbElyc8UCzwrKnS
         oSN87h+XdGIxoZi/aWY357ZOkhfDnSbVXWib5FM86Ces5Bju67mM6H2+5K99VO0PTh2j
         HTjurO51kqRzaSBDTcQOQwo1HpibaWsd59U+ZYBbdvmCXGVp2SV5B4rr8XB9UawumEcI
         lhSBTT9cv/akbPBYS2eIYggtBjN6MrXVIKaGFlkWhGFnrx1oWFz6SgY+/NxKlH9p3WKx
         vrqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647733; x=1797252533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=2m8lOpTLXgfH1Ofmhlb5unrX7MzLN54XrUOFf44RXV4Vgc9gmG6R39d+hKkPny1H5J
         K9SdE4liICQ7sBEhOVb7b2Ybw07ZztQkB4jate3nYMw9FRq+An3y3SrPsTY/QvlJ4hZd
         /vfUnctKxIK6iUYwnlJW2K3b47kLm56CplMSYE6FCsmuL3kkBSbY5cyGt7Yrb77AXU2H
         66MFZDgv8eoIGgArBz9K+RI2AxFIocru+gP1LOqLAe2sCSRLWWMtNu/kz0irpeRkFMX1
         V8DSQ5fl9QF4We0VtbTPo2y0FtOCnd/VlItj5mvd/H/beXjbTIcDn7qlrJ7bxWuwRoLa
         RspQ==
X-Forwarded-Encrypted: i=1; AL+hErHeUR8F72hGegaJ0Xy3jphzSUDi846QeDwLdub4Rk89/erGmhNaoyyEIaL2ejj5Ewy4y2G6Y0jpUtgZ+WTRHw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFR+gbjAugh8+rpwqeJH7Mkgu8P1ytpI5ZqItbLGQqJgVGsRtiJ
	nH9kpruU6o7DrF5IDOt2eaN52DlD4L6G7bj/6DXvvEGyXSLp76i0Vr19
X-Gm-Gg: AZFdTZfWVVRR9iwJ5a8LoyHRiEeL7lQdQxV5yfKRtejK+iMDr0jbsH1vRWkZehV4vLd
	xJn9G5WPNqpS2aIYQqpc3h4+itvVaUQwGlV+X+8puqw+6Y1Yia2bExh1vcT7gfX8K1C8aBkzXGQ
	NlJnx+m+yHuR7Zwb+f0QYdpuLysl/qo/fo+4wv3mAhr22d+JV4pcn3lXiKB8n8KwIuzeNT+odCx
	yH7sUXLQE/56D3aouH+w/n3lsOMzBTdG/Fc4gPYRFBnPhfMw+GNYdsBX11HQGJxqSWm63g9SjiF
	SrXS/13s0LhozKk0nuy3+k7Ki82S/JZYrCbU7D2xbawrfn5u5r5yb6oLzn/shXsy4z+kJ1Mtz34
	DVabJQE/ZlU7ucKjkg+gJZjpT2Z+jYJa3O3TcXPc5lNnm3EZizKooQdFZlLZZEXfGQoIKN9iNOI
	WnoEVtKl9xzRg7O6+kSVXUKjtJUUitW5cakzg857YbtGSftNX2quQSbTWGU3yEcAkAtZx8jgVtA
	MIS3C5HgADhQqF1RY9eGYnPinNW3m+06EE70KESliBQPcuxNcT7rMvx2xYwQaUmK+/rJLdQNR8n
	bJb5ZmX6oCUa9Q6bhdDSh19aeDwWSUXpW48i4AM=
X-Received: by 2002:a17:90b:1d09:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3b5e06c5da5mr10175228a91.67.1796647733033;
        Mon, 07 Dec 2026 04:48:53 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:52 -0800 (PST)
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
Subject: [PATCH v3 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Mon,  7 Dec 2026 20:48:37 +0800
Message-ID: <20261207124838.434594-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207124838.434594-1-jerrysteve1101@gmail.com>
References: <20261207124838.434594-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_044854_116258_19E3FDC5 
X-CRM114-Status: UNSURE (   8.02  )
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
