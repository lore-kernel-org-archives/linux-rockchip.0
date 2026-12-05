Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F166606A322
	for <linux-rockchip@archiver.kernel.org>; Sat,  5 Dec 2026 12:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rz3Qmr/7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+bfzEID
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5eDCngjM1IUvIl6L5uiNJISzcoZTDM1mYlztmxSxwJA=; b=rz3Qmr/7flvbPPOV0mzv10JSS3
	VNuj/ln6bcBn8ikKCZRVVT/nn5z0/W+ZXdm7Ve2sqsRl575SM9Fw7pQe2AfEZL3GDcS7znfHxSgZN
	fUN3DG8gAFDf8a70Fa/1w7Dd+uk4M8EL9UdcP6yakRsFjV8hjzC62XsSHVQQiPmxvhWRFqWFjLgZD
	vn6DaLvkJgWVDNjOhaRbuHpuG31Mr3YoDJ2YnyEas1OG2Wblr82pzGn/yl28yB3JtPlc379nKux8v
	Ck6rRjzkdocxwya5lDp2YUrR+i9VF7c/n9e36CXeA58LYpOls8isILaryZRffJj4Z4KnMzrgd5OTQ
	Km/QRLvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZofn-00000002ONK-00EX;
	Sat, 05 Dec 2026 12:15:27 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoff-00000002OKL-2xJs
	for linux-rockchip@lists.infradead.org;
	Sat, 05 Dec 2026 12:15:20 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce1339cfa3dso140544a12.3
        for <linux-rockchip@lists.infradead.org>; Sat, 05 Dec 2026 04:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472919; x=1797077719; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=F+bfzEIDhz8MbqdrIuTcekuuF2+QVUAhQC+Jlwd82c+jivn9xqA8+42HGl5h7n//uj
         8se86IZ2zvAWuIl12+C1E+a+SpiWel09P32mB3lXVbnLRDRjTde9KT182UVAn+cKUwVE
         zPNHG69MYB5BZLtIV+qgoGbPWyuGShvC34LYw0Vk9DETFZlAVMnUbRZYN01YC8xn/dVd
         87twfz96VyMrQRtYUEdLLeM3/eavqJFHPapW53JRgzGkLswHet72PmlAH4Yqomlkc29e
         tBmX+xNTGgS+P0uTcHZYnUV4vDzzMOyEuR0DAzkY9WTn5861h4RaEKZJ/+DDESdrUXLX
         thFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472919; x=1797077719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=zfb5ex8frzgUGkzjN8aRtGmbJqzPqJvmWPX+l8HGcQN8xytiMDRtrnJFCc61K3Ss+B
         5os9qgZkWh5UUJ6ez8wN7yONISOJ4odgVyqW6uRgs6mYtkL1Pe3eFq+L6bXz8j78TJFJ
         WdnsSBhqS0h8jI2olGTvintC2mHWxV9umH05Cb+btvgWbpUVXtpvahvPOGHMl4jzSWE/
         Ci0peW1FZV1TClIdZ4rukIsSwtYcjXXAeggbjWJs0BEcEYL32Mo6SJ7SIpNBZoZIZMTG
         xr/ILFABa1NKJuNy2bHfzm/LJbyi/8S27ziDV0ztkHh4QpFS3laNklutQhqix4/5W+u8
         jmfw==
X-Forwarded-Encrypted: i=1; AL+hErEMRvZ1dMOO2JndRmJBzRbcJbDjB73ckOBm1r/m6HJTXn5G3/rd1IAI0tUVdD5LQJ3WiNiy/EhxO9uzp14Qcg==@lists.infradead.org
X-Gm-Message-State: APuU4Z85qACy9q2eurOKYz0+YCpfGPmXOs6zEIH5e3e8/N+5jgeSE6yl
	KoQCMhL2EkP0tl+oPLrd5JEnmgCqt3e4H3kdids+RdAD9h6MVhF70p1z
X-Gm-Gg: AZFdTZddpk0P9u6zo7ymggVkVgKBG6hdkk50k260lG9qQ5q0V3osKqmZK7py+LDnoA6
	ElpusHrO+R8B5KdDElDsR0tGDgLply/1cl9g2fLqbWrHuShvYbXSMrcU0msUfI3MnnefgFNdcqG
	DAUssXfGMUiuCCSJKw8ETtcOzpsBeAtrz1pAmFIu2QaPGcA2UTAC0ChLqOXdLRZMteRMDUtYfmn
	hjHrdGizP7kdXhzX1mwF1oviSQ0msHp56uu/5dUd8pbNuXKiKTsAcvuSyXS5C/sP2tjE7OMKRpT
	uj1eIAua5uGJD6P9T16PTCbIluVp5L4FHn7NIDVfPD+Hd9BsCNIyyNIqKhRfs950QJLXak7eKfh
	+EigEKFfaA8zSojONtRl7li1Unvld4bkgpczilmaTsnUyOa8PprberJ386OnAQysWc0rfNveHPJ
	KEu2yZsh4LbQabbSJT368LOotdie0Va7WnfGiNJetENUIq/ER4XJYDqExE8zXLroMpffzjWxs/f
	zFTou5FmrACownej4SbYR9m/ALEqwiIwERh8wAd1OgHfUnSGUYGtgdPxjOfEYNal93N6wOggaSx
	XXgSupw5Hfg+MCuGAK76PjipFEJJzfsSws3CWKM=
X-Received: by 2002:a05:6a20:a12b:b0:3fb:b38:38ad with SMTP id adf61e73a8af0-41561938e95mr4684013637.30.1796472919102;
        Sat, 05 Dec 2026 04:15:19 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:18 -0800 (PST)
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
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sat,  5 Dec 2026 20:15:05 +0800
Message-ID: <20261205121507.52434-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205121507.52434-1-jerrysteve1101@gmail.com>
References: <20261205121507.52434-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_041519_818917_7736DA9F 
X-CRM114-Status: UNSURE (   7.27  )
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
