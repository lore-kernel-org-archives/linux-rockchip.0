Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CA0606A333
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 03:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XG4XZtWU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7VKeQyZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5eDCngjM1IUvIl6L5uiNJISzcoZTDM1mYlztmxSxwJA=; b=XG4XZtWUin04VqEehznM/U6fIm
	1sPcWzQRnJ5Ir8p9PzqSgNK9pyiVyKufSjZh6Hj1Q8REQVNxjV2udLNv/yxdDIrO8Ef9W2t1QjqkE
	27tTh+HPGHoLKfgxg/op2FpVRqUJ9tvKjOLN9tOCepuRIoMt3EZfFy6ONoci1+xGzddwtF9QUIbtm
	e+BpFkhd/eKPiWVKhywzLaMUT7gn12wQJoL7UnFziN0Coz2ipGvnHWLyCWJGuhF2WGrvbi4KaNix4
	D3ogvFK1SDG+PFWQsLyj159de3jrIfMpjE8Iz0mH8f6CxTpy0T8t4UqO8Ha3m5cV5tQ8+HblDcioS
	yZMFbp8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CM-00000003CGk-1a5T;
	Sun, 06 Dec 2026 03:46:02 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CI-00000003CEj-3vEU
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 03:46:01 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so300575c88.0
        for <linux-rockchip@lists.infradead.org>; Sat, 05 Dec 2026 19:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528758; x=1797133558; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=N7VKeQyZ7gJ93+0d3LBRaehov4dAuc+SX2gaKZ+3byUQk2wJHqxHb960H/mna8d/Do
         umDcSFR1bsx7H/+uCeGGdgzXlzkKrmn3Iu5815maI01IidkWr0QfDpd1SielR1cWy89E
         QXMed7/N3SuAY1x20t2yvg+dGQQK7+p0n8bJ6mgtCHYK5RV9pj5/YLioYoq7bFI0esVe
         N5tkNKi6XneHzsuwFZbm9gY+z2BRHtFV2LJiOjr5eYuIoyh8uxlrMbGYr+3pHl3+nV0N
         mbpYRgsClA+axJnJwwISOvUXJMFmupotbO/74NAiM6Ub345M/8qbFH2Xa98+SE0mXuFX
         +sSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528758; x=1797133558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=PtjXxfamWXltZjl/kaqLOfYNMrKLq1NsS+y8ZHvA+8prgFzesC4CL6LPVHbmY/JnqY
         m64QGY+d9mE104kovw2E8Bg5nu3bSTOpGnU+wuyOlumkgwQ3+9CAu4XqBaTc9Kx3lkxZ
         Z1wYACKsQVmwXX+RwagdffVE3ra6FSQPmeoUp6gEantbU3lmMCvTwrG0/jsrpbSEpBZf
         94sIews2TnMyAVLi/k/NwQneFeBdGwil1KdVxWbGNKXnuB6IiXwG39yd6GCwuSTtKZLy
         ewYExDs49jA0lAQaXSSFneHtwDaHcFKj5ssDiKfAiYTC7WHYWfhLGJigSoaX86YGqmqN
         7MmA==
X-Forwarded-Encrypted: i=1; AL+hErG/2ezGT3NyHSWdkJy3yI8xJYZKei3wesVqkNqowk1JrATvl2Wo9k10I264hdyuIw5oPrCN6oL+fSHecClUzw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/s6JqAGgQv/A4AjAlZ0KWPBCGXELXzODgnstNU5UkxxHss3PSZ
	feu+1lTgknTu8PoqAeeu53LpsOChrJ3tGiU+JtpZDda2QsSmjPR3sl1k
X-Gm-Gg: AZFdTZchfELiFncLcogmfhrQ2b1xaP2OkL5mmHf0Q+YpNXLH7Hnaw6MiCSl473RhchO
	e2xXxNO/aaFhV7uDQS5RmkVxjqkZEkdxxkYG7VZhLouQLgYB4fs5TEJHrlYIdtGEs9eHFnF8teA
	Y63kVX7T7+YdT9iV6bHys7jAtq0okLoHG3JlcB+x6ngJbQcpDelOTIibKdSlYS0YS9SzwlTG6Ny
	ifi/afUbIKcnSdiOurA4zI72YP9ssJOurilqJ3RW3lUCdadz0NIwCy8zOto+kh33bY5xMXx6gbK
	e9S4RPYQ0UR6K30kujrBP7rUMsiLjcSdsz46BUhn7/LONb0MuGHen9RszdonhilE1MxeJGc7FA1
	ikGU5mjnZrGYejvxxyD3Jme8K6CPmoQYauoraIFzGeywaTNcsGEd7/MwzeDHgmukdHVainezcVf
	4VpsvDZ5IjnkwgzPPFJzJM/KjsR0C6TSnUKBueRYJldxYn6rCDkYrOVO6c8ReZkc4i0rTDm8LP/
	DHMKF/dVbagofFf3FIxSeDYDQFPmAC5C+ih04QVd0M4vzYcwgp9r+tbHp5WPgJ8rw++N6A3p0iq
	tDy7alIkLf5TZqq/c1WYRDJ49/lepOfagTxCmNU=
X-Received: by 2002:a05:701b:420b:20b0:1b2:5ecf:9bd1 with SMTP id a92af1059eb24-1b5ced721e3mr8730954c88.7.1796528757849;
        Sat, 05 Dec 2026 19:45:57 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:45:57 -0800 (PST)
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
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sun,  6 Dec 2026 11:45:43 +0800
Message-ID: <20261206034545.183825-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206034545.183825-1-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_194558_989569_67C78C71 
X-CRM114-Status: UNSURE (   6.96  )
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
