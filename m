Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BD260A381A
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KOWjwBMG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhcGxN+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ctyoREWqMyXVkiQoyFU23JZ1Zu4yWJQKCc2jCVXK7ic=; b=KOWjwBMGG6FENVjMN5CWYpXC0y
	KWEK4+tbW+8iAmN5ERfAycdxOQKTwa+/HqYRkcDddUwLV8Oo51FeWFKdLBwGHRkJcrIsuzHxvQVcz
	wN33h5H2iNgY1/KRaYlgodYiuY2OfIpscclPSTOKnQMoP/0LlRrQdf4VcAYHNK3kaT1UCGaHO2J+5
	bygYdbbs80KcCE8TsbuQX6ZsPg8uRjz3xys2dbsIBG390JE8Z7htK2EjMDebtpw8LdJbiIwrtpl/A
	1jNyB8XvGVulc9qmMLfK7d5gUsTU/ccIZYE0sj4UHZ6bgZpuDNysaE5Xb1OzNYqE+5V3S9vDEUdqt
	EQQgdgtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7C-0000000Cu0W-0bWC;
	Wed, 16 Dec 2026 08:11:58 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk72-0000000Ctoi-1ZMM
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:49 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1174308f8f.3
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408706; x=1798013506; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
        b=nhcGxN+McnriGiMLcuJCY6Hg4sKns8RUC9r7oKFrwh+MI0rrwYntzjO82WjuLFoNUb
         wLfObbOxeVbMMiPbe6INqdn3EJMX50cCqnm4GIEWBR/MHF49WOyiYQOcp4lY0Zk1kdLg
         36rXEj7XpaDWGuO0T2tnqRTuN1AhPRXTLHdUfztc0/cwyjJ4kzuAUIdtHL9pai3HcVjh
         GBeevnaR4Q/o1cOwVBlkCNTC7QzBUcSA6JmJ09MHfDkHDQ7eJAY5BsSP+KkDLw8/9bjg
         ytjaDIHLnW3Bp/hg3uOnKIxF4iN4hXixgK/hQvG27HRwIfK9xWqZJJ+mR6NBGNBMd2Ig
         8+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408706; x=1798013506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
        b=oSwWjnByA3uiD8NTRnYewvInzP2Py7e7a7xmhTH+lPtDMLOfUfSXszodtkxpa4oyhE
         pUz54tZJyqTlk1z0tEifSg/G1vbl49M9Yhold9PDPY4jkppgMF836hLLTewKZqrb/xT/
         +7gcrnHyBcWECbJ934S2SvGUhHrACs6T0tChWaBK9ZifwnV8PVz7TYkORHY7XmiOD1vj
         X61CiwmWTOIz4BtC5n+EwbUSyCvbTSvbWoXh/tqwtbZ2KwxkzNK0+Z4NgzsIXmYUnNos
         QYw/fPjUHJWkvgw76W/+PMRtl3mn7B2orS8OETAccaEDLO5CsccoWO5wP9+7xFpYKg5t
         pewg==
X-Forwarded-Encrypted: i=1; AL+hErEzoPTOvgkqVbYesxP7+efydFG6N81L0+P+SuBZw4aoUhjg1pilWapbhTMzYZZrPoOE6vzfBrIaJYAkJYsPpA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFqF/ZDUKnCKcRWluYZ0FM9JatruCNPq+pDZvDiS859XgEiYMrz
	zGXSUHlXDeeUIRWV86lkZCoRyWwscPH+DHqMlTSclyGmVOWqaDemuUXGNSIkUwNF
X-Gm-Gg: AZFdTZeeQgr6j1n0uF1Y9iOMLxIl4BIG3H5GsExwN6BHRz2uX4JPhzo7ivGB9zFv/oI
	GAS2jpzbknXHiUTl0OEvV0TkLQz+B5Wu8IhDdNB4v8BANgARIJgAzF65xFqB2nJeTVP06BVPp8k
	S+tejS1ZontJwIg7LA2vKjTXyDhyEI8nouCFtuMidQvMfZuqmj2wozrk+mD6T0YBD3E0MHlDSZn
	bOTEQWyvJfFvyJcSxRHLk/qn1Sx3fBBlOuQ6CGeZM9K2K99xJWJ/YC/d5BCnN8OWr08WAzG0Z95
	LknnGIKF+L2GGIWlF24wQrwBKuKugETFr3cFNMgPDK5lOpZocqKz7Ybrn2vuvVNS46pMEKwvsev
	34AeQXPXh0Z17pv44ZCzfgRv70XXCQ+K4yy5xtqn/C935Vw5nAamxjkp+iAlVb7Mad7jg1GT8/1
	FwmFTg66/LJ1BFILoEkbBSY9oAa0EJ4j1jfT1Zp+ahJ8ue37HI58TDd/pZoPV0KzNeiEG/VEIZ1
	mz1jmI+d9utLyTvTIF8z79WE3szyAGMDP72GhgKrfOW2roeW96G+lyT9ygy98nBfnNPZ0/z3wjh
	cUBbccFCIJ2CoS2cL3YnNtVDEcU6WYdmRJROmscwCW9q4lgzhV7H+n/6fQZzohA71mGQpJ086na
	zrlMCRGajeZDbwcluDdAu
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr3149408f8f.13.1797408706186;
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Wed, 16 Dec 2026 09:11:31 +0100
Message-Id: <20261216081143.2332759-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001148_532686_65867C0D 
X-CRM114-Status: UNSURE (   8.84  )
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..a0207b76a 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,25 @@ required:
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
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3568-rknn-core
+    then:
+      not:
+        required:
+          - sram-supply
 
 additionalProperties: false
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
