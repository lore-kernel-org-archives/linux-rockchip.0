Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE92C606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 17:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XgPG5LDw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rz2bhJPZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=szDYxjFDJ0ABPNS1Q4VFlzlNcEY0Bs1NGXN6A8qhYNM=; b=XgPG5LDwnpFj3/QPtEBbwYKqOW
	pQ4JA7tO7DP0+vOLz37CYzk4wV+upZAqflOpW7C/qnBDbkMu0X/HEzme1lrFMHlRCGFtwdFMWVrnm
	mb+44ag26Hhn1asjdZ9P1Ip7Z9QT2fxAszoBrqWK4GivepJxMGb5HoZ0hRztZk/4kBgKeeWfOwn6P
	lmBsREu4RraYGkMLbuEyzcSLLFoRSj9OAIwMc/rjWC5GVY1CgLo5CDfQHpd+4RW680mOkJ6Acv1GY
	5W7ur7eJjv9P5RoTO+mKGONx/wQV10Ofv6xrep+01+5jjqoV1kQJJdoiSmGL2m/fZ5vDYq9pSBGV5
	BY0o4Q+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXl-00000009k7J-2NNd;
	Tue, 08 Dec 2026 16:59:57 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXj-00000009k5K-0wEt
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 16:59:57 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-385c497bf94so5326624eec.1
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 08:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749194; x=1797353994; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=;
        b=rz2bhJPZIk+T62aelZy4K/hkq021QOPbrEQVrY7fgIXqr2QQjbZUpUIXRheHZCDLPO
         xr75qL7o3CxRQF70UGVJ/vSVIbzue03NYEXNleJhpNxUS9wgbqVcppJT7mDFpEdulq2v
         Lv30J4RPORctc8MY8qIiMUEoMZ5nqhek3Woili9hEGLIpw2DVGDK+Vp2buykMaDoCxrQ
         eW2CH5UxDf5duoLE6W2/NS+Cq9g3pomQFNFkwHuU3fUw5WRf+pvtZgjVs6AAf6NQrv9t
         0unNM2IZK3GhJE56Ueo1s680/FCKa5VzcDNQxVcFiQiZZz9lk1uTAHHKnkAS/bkOtfNe
         D5ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749194; x=1797353994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=;
        b=soGlhYv0/r3zORZlvOdxQNMEzITLAPdOetcRAbNUBFapG6dOpRhGroqn3FEge+gRET
         Q63zz9K6fP4J6oqRPnhuORGuvkovC5ATsxfWXCSgPHZWoywv7Q0f/zyvWfjDXT/uU8ju
         KzP/MoUPuVY5yRDqv4oi5RtNq2SSa/owhY6rrMbQxGGabZ/WViTbHuTbO2o4KU0k/tji
         91ltNy9QEq1LktgGGwx0cU1Nt/nPCv8wHz50tGfHVJNOnaBNTZhdMORuxQQgTA/rk3GM
         bNcjBmIFZNEBv0YPjrWzjUciIQo5B2wARZvXAkqXzxYg8Jp4y2YEJssW4U6V6WrRcJC2
         VKag==
X-Forwarded-Encrypted: i=1; AL+hErF06sF7ZVnYskIcg+n2qhvePvsmOavhq4WdZN0XuuIy3oIZ8iSof6ZaCiXSRDUImbElApgZUg7FE0mrnW81VA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFljHENPKcdDHJshtVFIrYSNOlXszDkeb4387aOgQ3GrzmFcSeF
	z1eKL2T0puX1waxu5qE+1tyLVNTiCbyIsNICCORiVChRdieTx1JbL/u2
X-Gm-Gg: AZFdTZcdkj/nnludHqr8a7qb3wAhcjpyrdK4iKMs4BuK9rrcasClNqYdCQ71IyY6FzK
	tw5oMsV9QPpZ+sGBk18YqCaEKxQcBvbcFc8AWEhihq0epcUJVjaQp2PBxlTvw/PsGqe171p8E/S
	QOc2oJerQo6WzS4qbo7ihXPDbSbLBFjU9yvAytafQnrsW+Po6mh11ABpC7VzRjNRXmsUw4NX/P8
	EjawXKpmZ6WUdRPGS1XKO/VFxV6B93k3zqnS9z2SxHJPXDQ2i26UHyHWwYPbJ4y75wc0xZMxZla
	H6R4y95Q09XzwCHm9VYvFgxqDIhSogb4S9oN7xZBC8RWx/fyO5gZYdF0snL8bOyLsH9fwprBiRA
	YjXLM4dc/8lgrCaSRr5L8lg0ebTiUHioJGH1uQYBTSuZr1xA8fOKR86GxtP9ZcLwp2F7JopjVDM
	rgd+SGi/g8VOw7XY+O/7X3VXL/oYWeUpDuzRp4oyGY1VFQZpIdUMiXZm08GiovWMlqUYNyioLQ1
	pQLC9zAs4ov4Xm0MIqMluVbzEXpiDUB+R7/hbR0GgxzvNbH2x6nFJparv25bwu9ypvHgRucucNo
	g3RzvnpNkeyPESu8VtLbxFtssRY3eXRTeaZw14UMT3vHI/CCHFP87zEnYj053+oc8DHWH1SprNE
	=
X-Received: by 2002:a05:693c:8641:20b0:387:1be3:2c1b with SMTP id 5a478bee46e88-389bc520f3amr96420eec.15.1796749193579;
        Tue, 08 Dec 2026 08:59:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:53 -0800 (PST)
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
Subject: [PATCH v4 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Tue,  8 Dec 2026 16:59:45 +0000
Message-ID: <20261208165948.1280063-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085955_274257_D772EC80 
X-CRM114-Status: UNSURE (   9.44  )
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

Add the compatibles for the general register files of the Rockchip
RV1106: the main GRF, and the per-bank GPIO IOC blocks used by the pin
controller.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Tested-by: Vladislav Leonov <vlad@zlab.su>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Use a separate compatible for each GPIO IOC block, since their
  register layouts differ

Changes in v2:
- Drop the grf-cru clock-controller child and use the syscon-only
  group for the main GRF, since the CRU now provides the MMC phase
  clocks
- Use a single gpio-ioc compatible for the per-bank IOC blocks in
  place of the ioc and pmuioc regions

 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c..e9009c219 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -65,6 +65,12 @@ properties:
               - rockchip,rk3588-vo1-grf
               - rockchip,rk3588-vop-grf
               - rockchip,rv1103b-ioc
+              - rockchip,rv1106-gpio0-ioc
+              - rockchip,rv1106-gpio1-ioc
+              - rockchip,rv1106-gpio2-ioc
+              - rockchip,rv1106-gpio3-ioc
+              - rockchip,rv1106-gpio4-ioc
+              - rockchip,rv1106-grf
               - rockchip,rv1108-usbgrf
           - const: syscon
       - items:
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
