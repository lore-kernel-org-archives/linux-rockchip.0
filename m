Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1AA606A325
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 15:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XGihym9f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrK05+Ws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RwQYOtPYl2Nz7oVAqR5JaYwkN4eGcZG2Ur2moKlg+T4=; b=XGihym9fZrTZSmVLZvw455KVl7
	IIsF0jV/Yn1eYgYfiGhWeQ0qFaBM8/PkX5sVPMn9gwm1dFIIjjaOwAgGcJEE7mY6fCXAKU20Fbfkc
	YNlqflm+6WOpSDQA6WC3d1qrai8kzfxT5l/O10tqME5jtFRHZ5+NZEbNI0mydMbh6mlnGxD4Qd55c
	up43byxB4cb7SjiFJ/G1o+Z0OhjFk8DlWM8KwDbDTI30CHKUJ+9ljGnmQxNv6MPQhIexvTyP9WbDG
	YH6QlDFFQQo6Cy7kH5s3pHW+63jppFcndY15OfostT3iRKowftvBXTaBe1703vbJnPxutpE06pUpQ
	VHvh0Ylg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2c-00000006Txc-12ou;
	Sun, 20 Dec 2026 15:41:42 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2E-00000006Tf2-0xEE
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 15:41:22 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38aad6102a7so552413eec.1
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 07:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781277; x=1798386077; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=vrK05+WsnfpedWE3HfUMxmoYkq6fNPOfH3TCueretzQjZaofvEdBLlALfVTni+wEn1
         dsX0n3g6RSPFkNxpnMh3UfEzp96FvbNXCG9X+DjiR8G09nCNQrm8biU8lDVMuTU9C9Ue
         3qQcriWbSraGpAJegf9HJqqi8tsDe/HJ6wse8mrbkecjkAh1rlbtr8+DC4hXJoqOJ85B
         dF/dY2zZ3Ju15OvkVkCKfd8Hccb1q4e0VWeNbGz+z+KUp1MjWeVd2zejMXnwjrsIYGT7
         IrMVTZApSA6dKjyBmiVkpCYEeqqQMOXzeClu16YYqocF5wzRGt4ccPq3WAe/ButVWbKU
         t3Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781277; x=1798386077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=FtihppLH0qkJwc9rHRbA5/UCaToTXLuINN9Qg0+RFXZRDclRfMfc7I5Jij/waluNfV
         0NWwayaulVJa/q/x+JkpA4HitxzvLQfVlkQYSgX1Dd5qsh1d2Eqk4I5qfIdPzSmQfqI5
         o6obv/DXmnWku7UHIRFs0gYgrMqr7rsd7ite662le3I9UkSjgV+D1oQEFJch+pzc0Vst
         KiKaLENNwTtbGyAcbRcDXGtZQ7VUBVGJZ/v93pcm80T2Op63g+LLYOectmxlYKIQO+CC
         o6lj52T7JIW/R4YKG1JB6bk7cQgaDBubDB+NG5BVfBTe9wKMFfL5SvmjKsxKSnI6zGHK
         ZEAw==
X-Forwarded-Encrypted: i=1; AL+hErERm5avOJLZ9ukYK1KjMwhkg4w/mB7H9jgq/SBYGNBARy7CgMGRONX2ypJgdJzQL+ZAqJyJfPaqYbtu+cD1LQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGWZ3DlcrxwnAHfprHizbNJhTWOyH09nC08glph8ZeOYuD+VUra
	DKNiwIgkoDVpN+Fa+9fAT6/l1dTr8iSxAlCcozpRXF768FJ5eEkIOqK3
X-Gm-Gg: AZFdTZeIyTUrxPdheKHR5MokrWeETiU1z28cv+hzFgb9PmksGxIYSY0DbbraHGLm1K2
	Cp/jSsDIwrQ9KByuL3GAtsrdyqJL/K1txkASQj0DGuSmu/6ymOCThmbedcPA8vgXN22SLuBzRd4
	axXUHXnKK56agBWFA+BbzIzUb12AQOnqSp8kbsXN0v3+Agzy9qwdWVzCH+mVqkT19R6SsL2LRj3
	ALND0R/jorwV2VQ6begiDnrcuHlN7CChy6hlxAe3w9KnSc36hRNiQ1X01HV2I1n9SXLCgE/TyLi
	RapqyqEpFUTZC4IaiRga4876zJWaSJEVUOpNvI9Ox+nVadblIh3anzTg48rnRQZHRvXxQsHoUCD
	yZTKuPQfrB2Spdbc4X07EDgfQ0cbb9t9VSWkTG2NEKNwko4GPK5T+lcB5wi+W5CyxyjtPIjG3b/
	3uBhEHnGyMMmkhuPJm/9YM0eOsvvmJSly8m0xvIN+NnzQMzeQuf9OjPOiXEqofUTV07hRJmxqcI
	TiKyk391CCZFls0t3JWPOdlpLrDHpye0MdgBCUaiJ3gw13ITTNemHdNp68rNHivTlkJqCqTSbIL
	YO+82cJTS72zEukcd+MZdAqkOMKa2Z3pvce+/pm6bS3dGqk84sn7/mkdbvYj1uLH+q7MKD8M1NL
	cbQugX9WmKRPWTg+kRzqC
X-Received: by 2002:a05:7300:e402:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38a99bfcd23mr6685324eec.0.1797781277303;
        Sun, 20 Dec 2026 07:41:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:16 -0800 (PST)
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
Subject: [PATCH v5 3/4] dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
Date: Sun, 20 Dec 2026 15:40:54 +0000
Message-ID: <20261220154055.2545623-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_074118_291810_59363BA1 
X-CRM114-Status: UNSURE (   8.78  )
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

Add the compatible for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2 and a 128MB SPI NAND.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Place the entry with the other Luckfox boards, in alphabetical order

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b16..2f7217051 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,6 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
+      - description: Luckfox Pico Mini B
+        items:
+          - const: luckfox,pico-mini-b
+          - const: rockchip,rv1103
+
       - description: Lunzn FastRhino R66S / R68S
         items:
           - enum:
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
