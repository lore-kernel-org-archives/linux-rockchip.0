Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620CB606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nHTWsB4g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fFLzUSJw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoU56txH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vM2KKpA+xcf6KndO9ea3eJ0c27+gBE/R+1RF+QQ01YM=; b=nHTWsB4gc1wdeaPnQnpphRk8es
	Pd305pomEp010FuEc224Aj5mrII6ZUZQ5qblvIMtyoQm/ltnQpDfSvJkKLxsI7tVzDyDUlVSlx3jR
	0Jzcs2RFYHiJ329g6FOYz23mmRxfVGVh1AkZKQWGBXEEgENoX58wbO3buB181XYPvfxh71p7sX3RP
	eNECLKgHKy5S5Kb0sjDlvD/sFTx4Hae0P7q1NOLK8d0rx/lL61ZOScDZnvQ2uegqLhirZF2QxOHbH
	1Xm05Bz74xbN5+hWGcxGtMurF52mLRvm8GRBUyrwnnMWCC0+E7l6QLQg3DoiE+TO+loVlD0ts6H3r
	HBbUoKPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2g-00000007und-2WnQ;
	Mon, 21 Dec 2026 11:59:02 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc16-00000007tHY-3ytv
	for linux-rockchip@bombadil.infradead.org;
	Mon, 21 Dec 2026 11:57:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=; b=fFLzUSJwd5m/TO72A1ykaS3Sl0
	zJyB7lYY6gxMFfUvlY8B/3R98FeD9/I74XKPYS5Y5KWiDUfWfVwD7PQSX898N/oObDwKlt0yAy4Vh
	tTZpyhT+4W5Pz4cdYf80O8ahPJm6qEx4fwwiUGQJKmifQV8OXrq2aKGfgS4dmBq6+1YloaRITxusX
	3/pWHYKW2pjD6K6c3axmoD6TpdMY+NSpSU6Bg9WUd78DuFPm2lMa8YHR3BFrbw6y3lDEDV7uofZYi
	4I31RxzJH9XcVbK6DN+LVMLgoXmug4QBa2r/PrcqYJvZr8dUUjKETwisd1pjhIKLq6pY4NrTqe/tZ
	iBGgJG1g==;
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc13-0000000AQ9m-0GKn
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:23 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so36005575e9.3
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854239; x=1798459039; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=JoU56txH/b4fxbmVmjeSzglpJAo4rM7OtTgcWmYoztt5foEatSi43eJmJZfSKqUVBf
         tOfJ7+5OSTNxG1jewxhd2/x90gMzxYOeMVDm7ttlRJLD06JeZbrUHxv6tXdzRVBSGSiY
         17Yy6mJq1tBP98omXXWumk9Hu30O3nKd0exlVx5eI7ZVKMQ13agkP2/V8f1IcUGS0BBb
         KD6e9ajwBbZPjfKffOAum9vs4it/ulG7e2t8V1/xUe9HMdD29BsAfhJbkEdxTm4b7GO+
         qUneEY4jpAZMhnHGoJZHDvTWbwvVldZ60QIpK6hM1OwtDvJh7JAa+4SUUZrCJMrKlBTQ
         U1yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854239; x=1798459039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=thjxc3nTjnQ52ptSWFipA1PkRmytl4fgZvmTplQQD7cuvvGnmsIkZu+jqjvF+lEJjz
         O+kAb6BqTZQnc0vKj1xcNIm2O7PkJ4U20sjJrHKn10mOLS95QU2r/0UbxHQ0YJ4Q9XNb
         BNhGQpks1ulr9VMZ2P7d41AraDOjJ2apFR21O8J5uVM5xO9iM026GltxV5QcbhSBAv3r
         Tyx5uhXXj0cWBQLfglEM3sHo+fyhDXbzlhmd61Qolll/988S4Ckwa8Rv0drS4LexquNr
         dZos7vtQZ6G+vKijYKSC+k93LXyCO3lVdees9ihlL2e8qw3RV3JtuACGPrHRms4sla1R
         /2Yw==
X-Forwarded-Encrypted: i=1; AL+hErH8qDu5NruhbCyMgHl+mfsr1PKp8GJsxxKYX1CJiEBCBCCFqs0VGroc1xEAl0Z9wqCfAdNEiLjTkfnnz1bHWA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHSlb+rUCUw6+o8M1ypR/dHDpSErDY9KCWRWK3dJ3oZPIla8pY4
	F7+sNFw4KVHIDrZoCuH7mVGqZRfCEEcmF4F+/PPHdC+OXeBoFbcbEpiJ
X-Gm-Gg: AZFdTZfYHqU7XLjGe0SE8fXK7+pHlZTwfV0C5RLA2VpvZOU0Q7q3rhKU/yWZLnUChB7
	3S2sSfdg6A/pQL/+cZwKqXjI6QqddtwODKOUHlCBNSuP5J+/u/higzqXuJjYq7ZCiCi/fmhoZNO
	vakfS5MOnjFpMzh6hBFbb+scg/QV73Pu6fGfrwG17D/V7FkkRctpL0Lq+hgAIR06ILw6royN5c+
	+jKVkyQEbEzRFSwgIOBgyZnbrQJ0ExnGGS8n0fa/UgUo/qW91Btgru7BAOZQf8zGi7r7ZQH5+Jb
	1cir/iWWwOFFBtdj+m8qi5XLJPrOl5O6rbVaydt/K4Zo5Ufhk0pIyDizUBfJPlkgucb9uxmNehA
	/5ERz5Q4rDx27ThBkwVezkRN5FXc5EEPabFUoiAuvDlGnVx/NYjcoR5XYqGmM9p5z7ZoOb83xUh
	xxrtFRkKm4wFN3CIjQsl25puHNQ2m8WfFD3bWJW/eMRwidRPpo0YidzZRsnVukC6v6s7KbbYSb2
	i4hUBuDwHoIxYUgZbUVuzTSgvJNAnlRrGrlESN/KKp3QvDsDYrg2mgwNN1ijQjBFeaIKs6dJ5sF
	noJBTtGkvlebT8w+veXbgl9907xwwDIu9Fa1BJxn1X5bgUg+OLEz1VhqwzUFn8ayJxUqe0XTEMx
	+QQlkLPpY32qY+PzSWKDDckX7jV5vugQjPJH6nbty7Q==
X-Received: by 2002:a05:600c:8b56:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdb24f090dmr120999765e9.1.1797854239457;
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Mon, 21 Dec 2026 12:57:13 +0100
Message-Id: <20261221115714.99826-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_115721_521197_99E22D71 
X-CRM114-Status: GOOD (  10.30  )
X-Spam-Score: 0.1 (/)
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
