Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2741F606A32F
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 15:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mp+pukKe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEgzlJhK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+0s/KmbUPltqrosW0LfS1PNDm2QIe55e2bRTVP00stw=; b=mp+pukKeei9cb1mjSOfENO57lA
	X/HBqEHUgNLLP/EoPCylgUTUAbZrO2FrHwzDWJjK3mn8O6g6VfM3hglrdOwJiiIrpeiDmSGCw9lzG
	xslttboKewoZBBxStnkMwjfbrwSlxpU01/sSWh0+dC9yBoxK7a1ozypRSCvnK01JsImwI47YZdsI+
	QJ/6q99VZAY3FQP0tAeZVqluqZcUE7k837k9KuVKQqm9r5Fdik9V3ehRyWRuLZMAhmw+UeWrcr9je
	aqbTAo+XDB3qblGigw2t3FGVSB2j1MqUqiZZ63SZ9fx7qKgJ9jIOLBm7gezS/FpXGI2dv/Sc+IFXw
	xSfSt2/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2F-00000006Th4-3jMs;
	Sun, 20 Dec 2026 15:41:19 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2C-00000006Tdp-0PVj
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 15:41:17 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-387486ad5abso6206942eec.0
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781275; x=1798386075; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=;
        b=qEgzlJhKe9u2lLXnkgm3GoYxIg6lEJDoHx0vDBTicf5n+3miZVC7VgIApssKwKZodJ
         4Fkc1fOfioASmTvantgjBJGxvRX2XChwhfPzgF1hwg8nTePwweBx7Ka+0pNBwv09XAhY
         btew0yBriXzGkkOQeo/ywecTp36EhvVh8QLvqb6ab4biCQCnIzvR7+arTlr+U686pQjc
         fHsL5/Jv3RtnE7WSapkq1btf+l+bI3X/ifvUhrKDStDMaQBRXMahBctp8yWEmdt0HOp2
         nIHNsw/kaKMWNdQzau15o71Abb5vLlPpRmszqoAaqIhO3cE6YweWOZRUYIIhAouJCYP4
         ApvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781275; x=1798386075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=;
        b=bTExxWr4KVD0H8jzqQh5a1275RfiVPFqfAVVEa8srIp/OywK31MNFccjQTK1nvQDUr
         mkY1Mu7Atl+mYsAvmT8j63ZUfNeKddkmSooi1PjqQKA+l8u1sqNoZZ2pHMxD5gDm6ebL
         r/vezGjb3KLboorFGOy7e4qPPNWg/yEobqkCa9EH9ztmb4k+KGuCigSVD/CloWS0s2wy
         pJHt29DR+cGCniEOMoQNPUk6VQAnyKVX5qfikvcJj1uzu9CehdUbV67EXKJKyXdW3JNl
         pMsazXujVm2ll7Bhygxh2P+NZtjcIK5RU6Q0pn4gxLnLnfyN8bIm8l6UtiMPvb59irdL
         b5Dw==
X-Forwarded-Encrypted: i=1; AL+hErFTZfqbWWv8ajNfQu8SsRfToFgotY70ZICMH53kotM8hQKHLlAw7cyU1JkL3YkjnbZlgrg7874EhjM9FGz54w==@lists.infradead.org
X-Gm-Message-State: AB4q+uGACqZEmRp3ZP+S6pIQMkSB/QfxUZaVWo4UlcGxZ2Vmx0J0dW/F
	oGcgnkifj8avx17Z0bJXKfWv7S95oJsfJr9y09DaBCYgliOnpfYeWs6ZGewbyPu3
X-Gm-Gg: AZFdTZdSKa1sgINJoODWy5npK+KjEwIjk92bU0St4Prcr8VZKc4tHQx+i4dh+Ae1Bt7
	v7NayimoSR1TAx5RpzWt9qQ7FNcgFeIfAM7eKtyjEDnLvMg7QVHFn0YB2ps3PUQM/XDEl4aBPP4
	v7bDfMtat9N/54EhLycPnL5skhiKyKpg2PrsnrNqctG1kd/zFztNBBwdqIoubSSwKwkv9NkngHh
	JjUftWh/U3Swceut/cHxZPL7gi51LaQT9gJYRIe6im3/+GtuvlpN4A5mCF+XmDCtRS/6J1JtBns
	7/eF3+j/47dF3laBiJ3gdbb5q6fYFkWDspOHI/17DA541QFNFQvjas+V7GGxOz7YlJjMeFLlcgm
	JISiqvLVsvnGoT3U32EOK9KARNl5xvJmcymdRcudvThiM6D1iaYlBuqQyeWmgTQW9iWFMEjREmP
	XwUjjFhfLH8E+lHJ/J71MumXTFzKr5tCvgD5Latt3aNFwkQwF+OA6/hBnSM2IsjYmPjdI3uDari
	Mc8ZA2cuI5yM40wYz1MuDTRacyhd4QpmgRZbrc5mw0flkY6CbXYdBcAWPAkPBUmzIpKiJcEFhfc
	FvoXvKP4sr1TpflU9XJG9EjAE3eTb49s7G8pHq3mbKecq0bL82AHzKLJ/Fl2ynbCAP1H9oBy9Tn
	onixdTPDEVFasWRr3zv8h
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr6423200eec.10.1797781275166;
        Sun, 20 Dec 2026 07:41:15 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:14 -0800 (PST)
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
Subject: [PATCH v5 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Sun, 20 Dec 2026 15:40:52 +0000
Message-ID: <20261220154055.2545623-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_074116_166130_C1C1DDB7 
X-CRM114-Status: UNSURE (   9.74  )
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
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v5:
- Drop Vladislav's Tested-by, which was not given for this patch
  (Krzysztof)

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
