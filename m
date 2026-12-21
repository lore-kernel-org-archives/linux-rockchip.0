Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCB5606A684
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HjYd0/eU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=SNJZhlDS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/Bqtf7d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0rk3H8GJ3KhzpG3wQymbiEnpR1Za71GopSBcjqQ5fk=; b=HjYd0/eUq9grEqM501tP4IQ0TX
	52eyiI4TYaiGC47JPMM1WZ+bKaKgJZnfL7VaZ7WTsHWBcyp/7uWQ7k6GKHhVwV2Ilsz//GjUVbTMU
	2iUCsev/DZMSZVP2Elc+YWHPZiFCutxWNolTREAzcseEhtrkB5g6VouLevc1Uev8Zw8Owm34yrXZa
	Gyc8cSV/5SWfzr6CNGJfA4uhuladte5wAOnf6jvDOdGKnjKmdBKs6xNjFtv9Ru31YbnIKUWQ33p8e
	9oDqKKF45Jx9k126JhyZL+13AQwWgnKfCaWGRo9j1bS1XNN7e5ng4ztmOS+oo7xFwjJA9YTQVakUe
	IBMv9+pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZV6-00000007YzU-1eSc;
	Mon, 21 Dec 2026 09:16:12 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUq-00000007Ykp-2A89
	for linux-rockchip@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=; b=SNJZhlDSZ2lNvh7XI/65kd+yfu
	ln5L46NQn+tdFIx5CgRCqDWE5CRMQZ2OStrqQQn7efnSzVklcrJudZx0WU89XtusClLFY3goa+xGy
	liljxE13ychPdgw8HsFm6h9FMRVOUVhuabzKIpzH/XZB62L2wOHk9uPHzDXo6sDHGAvn5UP3zOMhn
	hxaYqLFhboYWQc+UzOa4nsRXsu0lqwercBDoLNafapVl3aXDB79QBXFq3Vq+I6QJZUzJVoJtmJnoi
	wWi2QdKkWAge+2HwOy5nBThEWKUpJAkUwPXFsMwBuNEdCbm9ZhcAQ7ldARvpEW7YNUBgIzxrTbLKf
	m4mMILIA==;
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUn-00000009yOi-0PB2
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:55 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso1594310f8f.3
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844551; x=1798449351; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=A/Bqtf7dA2iQRoVaWbFvQijaqZO7gXThU3lmfmpFPHzdR5rd8ABWokaNxsLRwjVNsa
         ZyqrlgvsY/sL5T/Kow0hoUlDv1lhMZ+QOmb2FhOq31VYUkeBWdAZIazevPaFE7yrOn8M
         zbFMIVvI9h/RSWP+FYYbjkYGDrY7ReVNRmIxO4m/BKdd9lGuhXFRH+7VdYMW2/okHWC0
         cFFLS+ZS/yD0uspXGleCv9vpekD1WAZ3J4KTsFP3NmNvjewA9SpAFXiNpEQLvq1z1N+D
         dCM1R/GLzVFyElzxHa4Q9/VNBgilaU0Qe5F9B0yB+yj05Mgrvd88v31aolnzkYkf70qq
         ZWIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844551; x=1798449351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=T2lguvzTtDyTLFPBQfLROIv+IyyMC7jjgSGSIa/VhdnRU+ojxPlru18mFEvpj/myhk
         GAQAd5aCSKvymQmcs8U/On73JQsFCpuUmKaveFjvprNy6gSBN+1lhStDsg3z6DMLIDPK
         f7h9/ppv2tO/FcWACMmJT7ULTLFKHfOdbCgQOKI/0a2Y6MF9ar0PVjhttt26wwMQSYEx
         UY+8v8F+2rGvHMFzGCsUlWrYqhlJBCCIaeNdhLQAiMXI0Sgupkl9vLtrzNbImT31tbku
         qLHK7s5TdZb3Ef7M3GqCYKVkb4wVb7zLcHmSGXw6QIPcexFxK6dkvyyW/1rlZXIMphga
         IBxw==
X-Forwarded-Encrypted: i=1; AL+hErGHXjs+kYYO6YYvHaXhU7ox03yX61HFhXhi22YQvW+IGcBVWAIu1uinYe7HB4PAmclMC+jzQ3ASaTEdUL0o/w==@lists.infradead.org
X-Gm-Message-State: AB4q+uFrZkt0QDJTbdkEaH4hVgtrwkKwUqgMVRHp2basphlJ8XcTgS1n
	zzEqTyQlumEr+hIsKQeoIusKoD1eMwfcBNaGDcAF0m4ZJ5oex5i6ucm6
X-Gm-Gg: AZFdTZfts9jDYqsYgCOLLbC+cGbjjazbMMYoXuKF6rh3r7CqxYti5Lzr3iqQ7h8EPWk
	+puOuQN1XH3aJZqsrAO4f0bzvWCXyEu4nGElSrnGM4EMusbNcOOgMWpQ3y7EUAqLLKebeiYIZMD
	H2Hlj8g5QG1iJ48KQbgTDCs+01TrIlThsOAoNB2I7lSeXnfyqy9vbd1INmTCaKZNn9OQsHqj1rI
	U/nrpBjMsehjhfnrDR0XGiOULxngs0PBqeK6u56XaLdorHAyjljKJwdMl0PVcqwgmSQOgz1UaKM
	rzceOQCz8c7PIZdJPhEKTpeTtpC737NaD/Sc8IF5ccF0CEeLWmU6GPIpshGRdpaUIv7M5ZuZRrA
	W1V4/2Cmypq1UbRVgJ1J5TiujGJI4kqwNDkW5qmTyk9G44CcBEiFpuzxx9RuFUE5L2fDly+3tbe
	Y4fZuzvbIhyZtI3FI7O1BpfCjurxBVwKjzQgTwH+hXPRDXqs3ZG8vHR3fLEY11fz80lQrk02dOZ
	sI+1ceIua9Y7C7vgoc6IogFx0sgBVJ2cpkDxInVCs1EXptup0gWnQC68pRyGBGsCTcbSbtzRfUD
	Aq/x0GLZxJzlW7geZAqzR/fhJKsMtiSuQfdjTqg9ezmniGwCd5f5e4K2s+BSnjg+a/98fPmw4lT
	CxG97Pn69PdyKLoednMxx
X-Received: by 2002:a05:6000:288d:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4eee4625ceamr11265593f8f.45.1797844551177;
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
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
Subject: [PATCH v10 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 10:15:45 +0100
Message-Id: <20261221091549.17221-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091553_155905_22563F99 
X-CRM114-Status: UNSURE (   8.37  )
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
