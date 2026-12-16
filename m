Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C958B606A324
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4w+Xf6jP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhP3QoKd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YDlZFUqxvHsSajK4ZxVhbcV0Cys2MMO3BlloNgvvYRM=; b=4w+Xf6jPomGkvolCeeRdjlDFaS
	xMYYIG5MrqQFTwr7yUIAN67q4T9U/L3x4MtNUzixCljAsWu4mUd+i/zpRIJU4Da+elSPBX7HIKNJU
	2MmWtr7zjT6HDl02IkBZo2g6lhFpew4PGR/O5nPkbG6cwVoVC/5CjNxNpBcRj6XlZidDEXGnWcusi
	7etfTFj9TBOQywQ9v41gl2oTPeo0sQN871Znkf5xE/un3GPFY8Vt6LLeJVL62U+2BUfX8nulFj65Y
	vww23xDFvtq7bq8iww/JQEEWdGAT3YPJBSDjrfbsP1cNwcqCyTDoLJAyKO8SUGKApPMLPBLDztwvw
	pkqBlHaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdli2-0000000DDjQ-21GV;
	Wed, 16 Dec 2026 09:54:06 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhi-0000000DDM9-3moi
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:51 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so8920135e9.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414825; x=1798019625; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
        b=IhP3QoKdEDHOnojO6tGNeuS41ac/VXn8++2hO+o1hk0lJTCtDIzHS5g8rz24KdYLCl
         aZmzEsFK8Ia1vhrSirqKE1D4OKd5imhFHCAEcqcC8ylll6Zb5MLqhrbjd++yJT1cWE3x
         3T6MGZnrI8XXbXfRX3JublXg9QP8tTtRWpz+sZCPGjp90fglMSW7uNfRfUsLKN3qZfx9
         Qes2P4CCwgyW3jK6IJCct4k4MJGymzT0nu+YUA3kEU/o4LlSYGeoEn6b/BxLaplIZjVt
         BUbzrksm0zfyn6TZG1CgWiryLC9lld+Zaz+6zXw0JutpUkhXVmlzWNwBzrL9nTmi9WJc
         ZqAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414825; x=1798019625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
        b=zsV2H0s9c4S8q+gtacFzqfELG6rBCfyGFW3CMLJHOfqzZIwpPXLqespyazl+ckHLqz
         pzDu+ks5Qdi4FJmtGF5v7S6ZbXZv4qereQv6WICaO6f0GCVMJpphiIO4CBND2saKuOES
         ipVu03CFkMyOpXRxE9PtNnhg+P0R0RJOpKvYY9IDj2O0Hd8nVANoueNgSFezW7BgQHtL
         nrtSBpcn/bSWU5Lj+m5HJ/O0yqwH2ZJa5k8nyFgKrCeShXb2II06oAMXvHAsv0ngGM5v
         NQwFOfwV+AeKrkY40HKawFGrJ4U9/t0/m829J+XfzDvrJXx0qKMzT2Kt/Rckz/bwnCp7
         xHfw==
X-Forwarded-Encrypted: i=1; AL+hErELP80xbIQ7XDkFIF1eUFNRuynJkDPvaJrY1jbAIfYKe9EQCJyafFUL2YjdTVExE6OB3BbswMGqKBPbSaW/Ng==@lists.infradead.org
X-Gm-Message-State: AB4q+uFgU/siRJCl79p96AiBaz4pkH7f2Z2RcASRxC96TeMCmgHNQVXx
	p1FildKbcmxVSmuDmddTJBR+nnuiWGKWcwDuDh9YTxgCyCPfn/cs2NX3
X-Gm-Gg: AZFdTZcHFFDdR6nGdBvK6aLUe3+VBFW3Mo4yG2EGkICeZnNZgX+xTOU56q/bg5OIv+w
	7EpPZDqTTKIXDEJ8lgNrNS9xuT/fvFzDajH7M+8eSzYOjyJuR6NHFSm9FwZJGxnuiYtDxnkc/Sk
	lu18/KJqP++MY8zfP4Z0C14Rm/tecXXNClvLtRL5FRKFiojvkV+Lr4VfGqnyalsrKuyIxNn2GSL
	r2l2D806y0D0OnSVDcrfTz48jyjq+XWIbHDy9Gh7daRvmm7kZvuwUfijqADx0EqZ3FrUgRVsD0G
	cMIZ0rkgjpOUOLPMQqOY9wkjleWpy9tfzWu0Om5eDvAN1Eysu+KyKxmMAB1TD4UEFNIsKAAzgGq
	P+0TgJMJQ1tXRMpmiZR/MDERWGmiNdP5phIsASF72Wa5hWQFQ4e7/LF0GF3rMtWgKAV14BPJ41f
	weFdkeuguyj5VX+N2R0tig+XW1qP5060kfth/OlBI9YOV9aqYL0/vHGRCHvbsj/paKvsic8FRVs
	ay1/Tkshldr8yDY8YPcJ49SiSPX6EKu+MaX3l83HM1fRg6lulNr5J/6+DV/PLZMfQ/i2Ree3pOD
	dLi3+CxIH3oWKyVZ0cDwjYW6RVxGwqt7FHlOOphWwh6qd19+8en8dbl+y1pifRvIewZMcbGyVJh
	TlX00XCRetvk6OzQvCRfXtShtgBrGFaoznBLIlz7cmA==
X-Received: by 2002:a05:600c:350c:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bd92e6a007mr40517165e9.31.1797414824868;
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Wed, 16 Dec 2026 10:53:31 +0100
Message-Id: <20261216095343.2504526-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015346_977039_E7F1592A 
X-CRM114-Status: UNSURE (   8.67  )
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
