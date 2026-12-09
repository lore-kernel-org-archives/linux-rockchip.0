Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A04606A334
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 14:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LxQ5wuiq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7rSJDFS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Il5Vn/w2uloYmjtAz83hFzbEdfBub/97Yk17n+lCNFM=; b=LxQ5wuiqb5zXKq7ZaL1rUdfL+0
	McGjGZOvzQMNRRKdsZ+ncVlfAb1skrS/UlpHFP5eajB7JXgQUorA7BYtRLjgPvGpbZ3y/0Uq2h5sk
	lEvuZ6Jeth237A5qwRXkp/KNCMr7BXghZty4O9UHJ/Ju6jttFNljX4QXpj40Tpztxm+tR+jZ9RIQa
	zKFkvQnsgBbp6+RWK5Orngxqecj54Ht9Zg6hk0CQA3AtfVFbQ4aKzCJIrQuk1U8QVNc4JHucCrnS4
	c+X9O8MPBfFxg3OIVBB/v9sChXprf/WtS8hQXyaopl5pq+BXxZAzNkNAUyS1MewlmRtEGXjti5KKJ
	Q8i8y61g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIWx-0000000CEpr-0QNO;
	Wed, 09 Dec 2026 14:20:27 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIWu-0000000CEos-3G7O
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 14:20:26 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so447323a91.3
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 06:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826023; x=1797430823; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=;
        b=h7rSJDFS8IY82Ct6gvVcD0JrgDKT6APAqgc/OI6j1rEF2KLSjPeXxZnsyJXdDPlM0x
         iE4NXDtIGj7KcXz5uZaM0FCSdRRMBXBt1hrPS2xyZGwhtvAkvdxnELNaOWCwLIUHMHc7
         CE4CLIM5ckGsx5v6WALwNKwhrNYG/ZCF2ot+MoYnEJl93gUo+2RCsxpMYqX2wsL3QJDS
         IlbpD7y15n0lfV89A+ZFt7mZWc+swL57v1w2MDW8jsrlBBrWTDu5dT4y6Llg45FKTC8l
         qkOO5yVdlEN1kmRvRhuBiH4r9CSXwbGWysjGV88LJopud4BLVEoBL4Vr5qhpcROIdW0O
         QgAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826023; x=1797430823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=;
        b=pmdEvw00guNZd6wtYmw39qEzdlI84xcwJjShmTqans6EQK953wa91rI9DR/Uo77mCY
         vmHbetCNoJXTXmovGrFX3Z1d7Jt7xqP7ZGpsCKDGJ8FOGVAcmknJLB8T2g4wvU7iuXZ9
         exzrvmz0vsWFVz46jy0V+WVefZTcrSlhZqQeC2iKjIIYKXMHdCaZVP7H2grDm+TtIf6V
         77JWrrREcRkU8Ra+2Wu9jGq8mdodS51IfLx+TB2HPfC0Y0NWFRl/+oC3tqJydI9TOQDo
         t1H5ARvHR8PKwwtoiN3SgIPigea4zwa/Z84WEoMvqrxvzC7Y4ZPxrZWcXpwuMCu599aE
         arbA==
X-Forwarded-Encrypted: i=1; AL+hErH0bOhyIUM6qFG757oT9IRoLfeK37sQizp7RFBNO2SfbHmjXUGMSOy/ByEgCRfrNDL6+hJBt5IbDAx6r6Viwg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGaHlH7TvItTL1Keq7PJgAeKeK9innxe1YsxgHYaRn/KGuemjr7
	3dWR054maXUzGWI9n85FbtbSgUFUJ2/ahTgIxCj/Qj7IxruxCrLrj70W
X-Gm-Gg: AZFdTZfLxVBoI2+Y7YT/1nOnN35g0FGnXvTqdDlRokv20WS7Xv9qogcc/CzooesiHEG
	ohlErI0FQXQWhIV4T1/1VvizHPHTK7nyvuaewf4XK4025BAZFHVTraJUwpYDGxIzrLaMlwyyAD+
	pufSUN5QpKMrsSXX4kI0OgY0KrhLAfFts3HtdQh4AYREInFMP5q3cKayBU32PKgVMGHwxr6nyvS
	71DVXcaO3ZP/cE3/U5ZEDr79YfVnB3/cuklHjAwSGAhwXAg6PAl3yzBd9je/LOh5XPfhtBPml4j
	qpYHXBi/apC16IrCcEOtMG3PRgpHf8zkr1iSi1A3edZuQwlNC6TJfisQltvyBlES0m/gF2U3CDK
	oggEeupLLke3vs+Er+ZF1TrST75d/Syt7QbGY4lAhhS6ZwrFejq+RtKRXANdiK4T3yu664Jfotd
	jovkKWJLxLiBsXaXyfov1gjjv2MS8onlNTEjvidyjFy1P/KTd6c97FlabEW8Yct6SMy9AC4l66w
	QgIaDiHatJEDTKMjPpSBNxhSCcwLe90/hiGeuaqvNMJXqmLncHxWx/tvK6APzbVaab+qMvmISDM
	fqTKsIaJAO6tAOcrcNdkWc78sub7MhTBmHB/VKjRHkUKqoXFxnANc94tDYpuAGGioqah7/zSE8h
	EBy5OiFdZgQCR8vA=
X-Received: by 2002:a17:90b:5803:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b86f35a6a0mr3457000a91.21.1796826023260;
        Wed, 09 Dec 2026 06:20:23 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:22 -0800 (PST)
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
Subject: [PATCH v4 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Wed,  9 Dec 2026 22:20:12 +0800
Message-ID: <20261209142015.722249-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062024_816205_79654F98 
X-CRM114-Status: GOOD (  11.48  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Changes in v4:
- Fix the Acked-by tag of the vendor-prefix patch.
Link to v3: https://lore.kernel.org/linux-rockchip/20261207124838.434594-1-jerrysteve1101@gmail.com/

Changes in v3:
- Use generic node names for the vdd_arm and vdd_logic regulators.
Link to v2: https://lore.kernel.org/linux-rockchip/20261206034545.183825-1-jerrysteve1101@gmail.com/

Changes in v2:
- Add the new DTB to the Rockchip Makefile.
- Add the ethernet0 alias and drop the redundant serial2 alias.
- Use generic node names for the fixed clock and fixed regulators.
- Add vin-supply for vccio_1v8 and vccio_3v3.
- Drop regulator-ramp-delay from vdd_arm and vdd_logic, their settling
  times are already described by regulator-settling-time-up-us.
- Add compatible = "ethernet-phy-id001c.c916" to the PHY node.
Link to v1: https://lore.kernel.org/linux-rockchip/20261205121507.52434-1-jerrysteve1101@gmail.com/

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 258 ++++++++++++++++++
 4 files changed, 266 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
