Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA3B606A6AD
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 14:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xD1+sYra;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqlVRp6o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9xJ00s7h1M0kW8j2A1hs7JnZACXNJUIyGiVkfDjbhOg=; b=xD1+sYraVOK+qb7e8MCfi7Sn7g
	iVmmZhoHZC3up8CS4cEDbNmd5nMocmHGhNGdckrSaBPcyiZrhK9YRC9Gj7yJ1Qd6AHwWpTES6XzeG
	YHp77s+jRPNjLMCHjX3l/rCkSgkrEUnNbRHvXhKHmRdpGEI5Fi2l1bvEcsatEhWMSEk36tRDaAVPt
	ZIHhzpvHOFxlsKA//nKPWZ+1ncBHpl10i6HFpULppAeDz+pC5XUwZTvoIc7g7P53QZ1OAaQP683TN
	/vvIUjMun3iPp0oDc96TM1EzFk5m2zCyd1Ehr5FYSt+nY2HJisdS0Qv9oi3DXFvHY4Sbup8ImL2Sf
	VgOrSUUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIX2-0000000CEtC-20yW;
	Wed, 09 Dec 2026 14:20:32 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIWz-0000000CEr4-2jcW
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 14:20:31 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1507567a91.1
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 06:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826029; x=1797430829; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=vqlVRp6osNTzd8+8ckfje1vrYwKeg4PO48YcFRjA9j8Tb0REHesaEUiLf572UKT5k2
         iLVN1UhQKIfx3ohcDHUEYOvh/HWTEeqVq23qM0pFpiDAamuiGuNLGc6hPPIdD3n0q6I2
         Vbf0y8E6+z58NAgr1UHBPnfu95IwFO90108cBwoocEd+Twm/Ri84QEHa+oV5/eHxmp6L
         gEuXqbsNoABIrmhptNWWI+zMWvQEeN54O9PeCB7EHIc6CiXsNAUp7UrqVpY7aNFozxqZ
         h/DJTCwdVI+NR5UPuKQ1gMQm31zm8K+BkOy0z30HOPOC+rEWzWrpI07ZD1reo14wP0uI
         /cSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826029; x=1797430829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=rpCVhDc/HwyJnogYXvFlwxHfgOD717qbZWwvoquah2cycriksppl2iKygalfMFd7Ey
         uYHVp9rBoxxNLE85U5nnZMiM9RbBFlb6K0XkZNpAn0ZkoNqYrh7+1ehB9YVmgJyqmmfL
         jp13LHy6faPX+he7PX9KF1Oqg2ES9gRnC39xMl1kPtpWC/fc+UO5r4lyB1voa6ROOzuC
         3N9xlYdECuGLsps30MbcfRIojBX366rSve/yX1RcnQVtdh/rsGeJECE5WDTP/UobwkP8
         5CNTrK+YS150m7YCxowVhQzX901LqEQ56HylxizXfgs+s2ygipBNMPCBOrQ6HTVrMnNx
         QUmg==
X-Forwarded-Encrypted: i=1; AL+hErFsFAv0zi162A5Tv2Dv+8vXyyChsG1kw2xgf2oJVTSQQO02trBGuZc7YPPBj51MYulyDZqFqEvZjR/NkHEUtA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGiO9jyjMiXDf+TNtTkqovE76HwHRsOFrY1pj2ww2YRtw0NDiAk
	XwOZ4+C4X4U03PfKv6r2KuirkDK8vXSNgPr3DzdUn5m98n0zhuUwKs2P
X-Gm-Gg: AZFdTZfKzO+YetNfaEHOONPikqyN9Mh4MTj48ikZjI6EF8vsQgHVxk/5liVm5+KTsVX
	Ol21FuBeY4WaHYIwY8XdD5utrJhWUbZlHy4zuTe3RcS9iEa2YGKvENE+WbzkBkji6UYIWjapvv5
	OeJxg+UqXMpdj8GFWNVR48skcovh3sJrxEtfY4lSdI0rh5ZBcZGgI8wo+8IOuGOdxZXR2wHxTzi
	DKDNLiYaiko9RHHq6HGO0iiBnYRvQeX7JInDb23T/+yyD9YaUDlphsENcTlCE7q8kOU3v7aN7qU
	9AUJfORHtwjwViH+cndSALMatlqu0K3iUXefUPmuurNZ240y2uRgAXWO+Yabnn86fAgaUorhUCK
	iS/PCrTPIC8P7p0JCoMWG8IGk0BP9aBxgQoNPmN1fGCYEFdozLFy5977sOPMGtTE8AQRQ8NCuM2
	CjimatnanL/AXcX2zvfETvMoZ9k/xhWpJO7gmNuZ3dY9ktjN3G15tpf73Edit/sX/LY9l22ZhAn
	rfdfI8LdBuJeD0SbdGE7fRBbwfS7GcUXBsxRq9rG1UedAoGCsp3/TPyXCilcqTt19g3/OIZuaiN
	GNkIbYBOTKNEYHprHqIukwbzIHGigbWDnW9+W/9C6EA0xN7kODXQZPD0xpJ4S5PKKh/iN0kBG1E
	=
X-Received: by 2002:a17:90b:3848:b0:3b5:35eb:5ea8 with SMTP id 98e67ed59e1d1-3b86f3494cbmr2231475a91.24.1796826027959;
        Wed, 09 Dec 2026 06:20:27 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:27 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Wed,  9 Dec 2026 22:20:13 +0800
Message-ID: <20261209142015.722249-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142015.722249-1-jerrysteve1101@gmail.com>
References: <20261209142015.722249-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062029_705016_5DB11492 
X-CRM114-Status: UNSURE (   7.36  )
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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
