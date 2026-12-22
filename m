Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32AA8606A333
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mSwEkuJR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fE7dgnZL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D8Pg9Ce5iTrv3FSHH9qws2wT8EJDhXro2RZRaBDG4PI=; b=mSwEkuJRQZcubbYF7f0isl6WEC
	egHwekdRVDr/UVb6uSpAMIXGFAMqwtfxOzvjetQY50TGcRUP1qZuPj5BgeEj4mjrykwYiSH/LV6Rx
	a0gqQaW8486odBK8WRcRft8nQhyN98Pqodn8YWGJL4OIIfNarVlOX932qng+KTTzYyZ2Zr8ruC8ri
	/nqvjquqKS/Ppi/S1TjAIKXunYzMw/PT/qE7A7UHmRBq+E0xcCimBXJCyGr+wSAcMhR2bAleVDAMr
	guDJ86/LM+A+umWxaBf0g8eNKvh/v1dLy1rxv74boHJytw3pF7NmBm7zaOs160fW9irm2riDFN4in
	4R8smLgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4U-0000000Ae9L-3yaQ;
	Tue, 22 Dec 2026 12:34:26 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz44-0000000AdRj-1DAI
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 12:34:01 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso5638335e9.3
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 04:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942838; x=1798547638; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=;
        b=fE7dgnZLz937lOWLC4nWeDLtOh8DZDI8MNjTsLAUcFie+COPHeAPH68hOtKrCZEum0
         UrpKv5apjkEuQkgusLbCCR+lw9AXHRgOx70T+9uPYy7YOWXMieOifXJ6xU8bjRHX0YUc
         7vuWOr09SagNEHW5vn9gHZhyxsbZsEscInKLrIaCSYgftW5xI3XGU6UF59/zJ9HPIzat
         aNPi3Zk5z8eGcthwLgoAWfxBoH3KMFIyfGUleopKKHf3EPQnoI0IOwUqF5FTFQYD0rRy
         uNll9+ptaC9eJqtjJNB+NqaYbBW3kTObiWr2ooeo9Nmfi0YPC/ibIDsyFTC9b20miDhF
         8k5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942838; x=1798547638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=;
        b=aEuiQvYuHiSsDOcuVpP1lHAQEFU3wSmMG+Crr86lmdbLn1EoayUu0bV/Cm29FAWpIX
         9Rv5t59nHjTVQtAbLG8DlNp7NU4J/ZXJnn3KFmJHybN+QeF0zMfizxvledzsZ04hnLsf
         YJV8Gm0WJT5GgWI/whjTQxa5LXxIiBmZ0IWVDZ/wZ6qwIwPCPhLKTZwWsjcirNkUtxhL
         8TWfvO+mDzkl+H6QEUKzUzxkcPM+xre2l5sKj7He5IIf0wBBlNgp92odYXuERa1AdeRA
         0sdBFi30Ck4SFxHcA9oYdNSBa6uaPTr/4HZjfa/R6x8pdaZnX3qsYSiQwA8RXXW+bgoR
         fJBw==
X-Forwarded-Encrypted: i=1; AL+hErES9kz3twCmE0e8mDkHUr37wWLYe0nXpAmIPJwOwUxzI5Ok6A+7itYstaqIuc7ttv6f7JWBt2/rkMjOAQa/fA==@lists.infradead.org
X-Gm-Message-State: AB4q+uE6Hb39jehqJZ/j/sPKmmbiMXBcaA3phYLv300sOlYed0zsib8i
	mz+T3L4GEBzKxkqWZ01No2XXEZupyDZ2HbHTPhk3taKcr8qq2oPnUEnl
X-Gm-Gg: AZFdTZcyfdK3nyw/6RYPlSJDtMfkFynj55QKMboyf28XS8WKnjIMGlZxDj7E8xtO2Kd
	XDpc/YNpKUIPcwT6JgndzyOIRx6RttNSjCGj+x3+8fc6VIhdVurTj0tOe+j0pRFjZYpXehZ28Au
	2BxwYo9gRomqigdJJjqXN8AsG92NBYpj0Ouk9qHM/fARhCs9PzkGntgTXF8vkmaJd4vPgsW36qR
	O9BZR0Gyiara6LohSerHr+YdbAQ6o9N16F2fagvchYy27Vc0KMApb4P2HzUTHB+v8Mi8DA3NLar
	4lps+VdTd5p5SawRdElV2yycNAmywYbtjTSC8FdabE8/vFslQhGNjx7yZkHmwrpHRo4ufEAixa7
	Oo8mndAf0iwLZ1hsmFuMGP0jfvmflXUcN+RQBmcjD30WbDtEMkL3YYrWg6P2oIUOwaubtT2IoIF
	vZXlDixyfdwXgGscA+MFhnXFuDH9ryTarqqx4eJz21RppL8AAqVMmfz823G6Ob6V5blNQbDh3V5
	vA9f2NsdkzWB7WdpZcdJk2Kj2WLbTl7zaeMqxf4M+POQDzDIz4wYlxt5woSAI578GElV0dhVBm/
	5wtbUeLesGiQaRjhOODMRjjIeezTVzftH3ZxSeYCX9yaBBasjJU9MWngiy2x+wyOHNp+GM4Tu1f
	1Z9MSs+zjnqYgQ7ULwzbP
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr37003655e9.24.1797942838231;
        Tue, 22 Dec 2026 04:33:58 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:57 -0800 (PST)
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
Subject: [PATCH v12 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Tue, 22 Dec 2026 13:33:53 +0100
Message-Id: <20261222123354.89289-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043400_354032_88CC5FC0 
X-CRM114-Status: UNSURE (   9.57  )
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
index 6ce41d11f..e8832710d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus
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
