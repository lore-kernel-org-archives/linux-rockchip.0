Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C48606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CEWESYe5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkotw8gc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0rk3H8GJ3KhzpG3wQymbiEnpR1Za71GopSBcjqQ5fk=; b=CEWESYe57WXoFTpqGLPXhmTjAq
	KmxVex24iAQ7bR/bx8T1Q5wP12BIMGlXmOUgcbFGqdEayO3bFCbK3MxE+PBS/P0EYDnIJ3Olk0BZf
	ntXKnb/KreHCvVEvTtPTviTO5yoPmcXpsnexdB/KLW48qOvU2vPBkGmb/1jUXKNFLiEi2XRb/if7P
	AJEjtGlf6eloS9Utwc4JGEwpiQxm4ICqNyNDjjddAQfwP9vX9JTYxgqlnTD/cscAWJqK7L5NY1u5Y
	MD93mCAD32pJBWXd/1X3KaSmXjAHgYPOrQbR2TohbXT7x5JVZ669UW0iS3VuEbY925WBRZLO4Oepa
	vz6ql7bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc27-00000007uGG-0z1r;
	Mon, 21 Dec 2026 11:58:27 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc10-00000007t7j-30Rj
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:21 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so36851705e9.2
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854237; x=1798459037; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=jkotw8gchx5YsCrHuupaEHPcGeUrgevyoLlsGNnVTtIV9JBpp5UONqvoTA4Un5btOS
         tBbefxnxeEWDRE+t6/qGSTlcAnvfYXp26RuAGk37LwuCdbYbcYmBH/U0sgQAEvEFfZwi
         8C8A55lYy4fO/szBa1C0CN4EPhtIGTrrgRzoxUlpAjjclaogS8RK/AE+xa4/FZGOo0YD
         pCJMzT2GXd2qwHvXvBshhdqTRPhAloHJFlMW6sCsUKshDROctXiwP2grzpEwsP5UgHV/
         rWfhVL4RvoPeLxGILZQN4SeJEGp06z0HoDjzX54krLqrApYyL6zBDOc7/xGTK2mBCq0i
         Yq0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854237; x=1798459037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=0O7YT8NnG6AzC7VuQSmN0JXKMBnj+pySjEYxey1ACv/deRpLmK/e03cTluvxApBu8C
         4P/wrsn8gHL6d/Rb4qTYhs2N2VcaFNnXynVvZYbrMw4xC6OwZX/eVvcOSmtEI9YTlX/p
         74i+x5oHZ5loaaZWJaGIhiL22j/w7l5sPjvMHLLKKdAcsUck6ityCgxZLZ2y2DNXnhdO
         zWva3lzB1VLpFle1Dm7U+ZlRaupbhvCiAxfdRQFfG6Lo8kKN0MDmFpZ1CWlpbvmjoLFk
         sdqxj8rC1X/2mtIj9MgIroalgIyByP3/FKFzqlhBAGqWeUMxZkl1fzLgS/hO8HW9atDy
         148Q==
X-Forwarded-Encrypted: i=1; AL+hErF9dvk2ZOZNEEwRPMlRikDqg18JHjklweAsCm04WNORDMPibpuxE/qu2qdvRRIVevi1UCcCywIMusxchAST4A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGnaLHLm+eAjU/6/etw62pmOEpUvn5z3G/F1Au2jsvxTEhKfnOJ
	RSlWNo6dM/3WEIL6I95JyHuv0zgwMiWDBLZWZ0GDvFq7Zj6VfZI4gYry
X-Gm-Gg: AZFdTZcvUjr9V5A0Z8n08zUYmNw51R8f+xkRES7zWRv+wrHIF12q7/3Zrg3J9F+gWLo
	KxtduTabZxsUZkEl4dDOdxB3KhNOcPGJJwKvq8jNCG95van6NoSOsjMAqGxSu/fKp9JfTeODdiB
	N6Epb+D8HvSH0TjOE9Kc8HhS8spDRKnxShrOk30G7K6W02Ds1QvL3JiJJzaQHVHzDK15OMH0DI8
	LYu1y8Ks16m/YacfaNPVtZopp4P72iR4L0vVPEIB24Nd5kpNgrggIRi2a1TJeQmCTFKtQP1ZToz
	6LHArzrveRYBGLbvnAmCZ5FrKTnJhIBVfqtTcm+1II5Es7RmmbZhm1YzcSUI9caXN+p8zhYgPDw
	SHUWnCzPgwp/dMFK5LztwnYGZKCKDSZ5DpdoGybZiuI0VmcrxFVAQCd51vufxsE/sShiYQJc/cG
	/vxTZD8sAnEtpd9gNA8wBqycfy264tsYe5uMeNiCPmxtaikd8p/efzjDVX+Ug+BxulpfVouaFsa
	E/mFi+BB/HjYoALejkY3AKvwqgEaRXHFmdcBWYFTq7SPWayPSrTCnSrG33gNF4jfu4pwY0RIUps
	iTC9qs1ylp2CKomFKIV0AX+WEq6RKC9io+aSSFOdfi1EGVbo+VooSUSPEs2yxWejGyiMzJb5ZAH
	SpS3t0MBkKSq+psCqhKtl
X-Received: by 2002:a05:600d:82c6:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdbb06ca40mr67709825e9.7.1797854237019;
        Mon, 21 Dec 2026 03:57:17 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v11 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 12:57:10 +0100
Message-Id: <20261221115714.99826-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035718_825096_CE66374E 
X-CRM114-Status: UNSURE (   8.48  )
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
