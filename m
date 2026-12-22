Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DA5606A33B
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iiK3b5vK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3vPdgXJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mSkzRH7kp4KT1evRD0KZPiRoA7LDDXXRzHyVkcXfU7k=; b=iiK3b5vKNXICLEF+Y+7QABfIQJ
	ld9hPCF6CdNKGz3YpFhLMScX88J77GRQi1hZGGk4+8qRK6ARUor22/2RanaAansgk71NO4uV6oSxX
	3bzNMlB+5k8lig4tVXjkTbW1JxySoVv6Ta4B5hWnyCTYyz631PSdTkGo1e8KLlzB2tLU9Q+xKoCjL
	IZET8IUJfyyCq89fWhsyDeAXn/yinLDFTNQhs3yzho/a8JwxU5IDxNR93Evk3P5TvDNiJ1Nz4ySUg
	CGpJGfXpCtlvChJ40Jgu4MN+BvLuw8J00SpdQkZY2kEhnqKWlZO++4VgugHgflEG9kYfFeGxFgjXH
	45TExuGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Ax-0000000An9a-2BTB;
	Tue, 22 Dec 2026 13:45:11 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AY-0000000AmeR-35CN
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:47 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso5610595e9.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947085; x=1798551885; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=;
        b=n3vPdgXJPTrlPf4Rf7uyzZxuBjXbwp8pHXsL4iGAR/tRqLItrz8LOQJn9lyZyKWaA1
         R1xVm1uC/MT2jPcw0fNnj2XXQZk9UXmwaA7jAr62laTlmMRI+yhU3qwMnAay6McfLMRc
         uZK21Be/e4gMHWQwABlyEcbWmgim1yPdW2pgCIjb0llKYmQzE+V2FuWfTfdH9hjacjCv
         u45z/aZJT1BOBRIcaq90D/TOIsMb3YWz0g4pxjoa2BAUlWvjS5CAbPvBhfDd+sVifTyE
         13W13Wa/j9Ezpj2vkz5ICakAfI51s+d6Ws9YGw7kbm5JFdeNtlxP8mqncUfBZLv05Dki
         f84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947085; x=1798551885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=;
        b=EacYr9HrZ8qehZ07B4Ao5S2I/qun+Alk5Hlx0G+PH+spEMSraiMq/4kwrpE9AN+u65
         3yX9jz6L74q/PkmutUvRBYhK/kCv6o7hDlH3A8xLdFWUW8Nq7CXzdUZZvlO/eiu0RQfO
         Sdmq0qfUxmql1JqwvbxcVYzgimr0yo6wr+7IXq0iRv/56exlHSpbuzndlFupuuNU5lo0
         eiziXnZHJs9cDLHT81/+/Z2tJwCu3HJDKj+/22rlc/1kLKYf2NOvqc6le7KVb2xeNCJe
         7hjJoMka1qfmtLwbiH9cEGxzts1tO7yWHvnHDrVysvCgbobsiL4QM87MXaf9dS3iGe2C
         vJIg==
X-Forwarded-Encrypted: i=1; AL+hErHvJyB/zGAIlHTH1Md5vMZalEo+E1KMtF1yE4Y/zoTqZxXP8N2r7s001JMQ3o/eSuHDcRcQc2Clqsq5St5KFw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEhW2a5nTFVYc/u3zYN2feT2qWZAZCjrov/l00DCvNXe8poe302
	GGvEvmrJzWdmBhCF+DjSZ0Rtr7em8AZLLKwlK5eGq5MmMVwp8braAtyO
X-Gm-Gg: AZFdTZdZR6VEf80M/s0F64Rzn51SYuRVKOpGdAoA4QvqzABDyUU1sdbbL4vDx/vAqlx
	LaC219snaMHZ0oiUyFE4vwqn+hdWtoO+rzCR7+LHREq9WtX8uM1L1iJ3gEw8YXTN+lOm3TC2U9j
	hbTUl/pG4PgLjrK8eEMVoIjZbAeOGsSNj4LmWPCDhzCa+vmbixd9Ta3kq/zfzSZgOZqqFgxPngg
	k4kyH00XJdJYjznB2/VRRnn9/vOIXdt/GXCMjT9/lXqKwYr6a1TUaWKpUP4SipeDG2udfCL0faw
	tEbK8Zc0hY31jZV6NGrq8QD519gkIVVFHyeMaw3Lcb9E+v+R0hNQkyO0cdC8N6tyoXp78Pj1nTE
	WUQNENNLvvLNBgj1843u2tFV8PVcXrMg7fn/pxBmx0k1xXn8cNY/M/0ayDnUPVAW7TUw11QpU97
	PKrPeKa4LFXbarjOH0YmcN6JgYf1uHxmJYjDvHpv+z3kprEB4OiljVCm9WpAWjwrBJOz1Y7vmWQ
	/inioQzZVpRwskBfExeziGfPnf0ACGAelfnLToQUktzXOph22/WCrW+mwFhMI3lS+l07F6tKCpR
	tXkXJozfvQ+POEg5iFfAxsj9NKiP5kq7ij0e5KdZd2HXNuhmQ6G7ymB4CGpYTaL02bMqH4W//Ee
	FZvsPqEabdUe/ju/WXAmB
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr41700385e9.10.1797947084702;
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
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
Subject: [PATCH v13 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 14:44:38 +0100
Message-Id: <20261222134443.120120-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054446_785176_2D5DB10B 
X-CRM114-Status: UNSURE (   9.01  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Device-tree side of the RK3568 NPU support for the mainline rocket
accelerator, split out of the combined series per Krzysztof
Kozlowski's review: the driver series ("[PATCH v13 00/08] RK3568 NPU
support for the rocket accelerator (driver series)", sent separately
to dri-devel) does not depend on these patches.

Changes since v12 (sashiko review of v12, 2026-12-22):

- 02/05: assigned-clocks on the NPU node now lists only the CRU
  CLK_NPU.  The PVTPLL compute clock is SCMI/TF-A managed and must only
  be programmed while PD_NPU is powered on, but platform_probe() runs
  of_clk_set_defaults() before the PM domain is attached; the rocket
  driver now sets the 200 MHz rate in its runtime resume callback
  (driver series 03/08).
- 04/05 + 05/05: the NPU MMU node now lists "rockchip,iommu" as a
  fallback compatible (also allowed by the binding), so rknn_mmu_0
  stays bound to the generic v1 ops even if only this DT series is
  applied without the driver's rockchip,rk3568-npu-iommu match entry.
- All other content identical to v12.

Note: 05/05 still benefits from the driver series landing 08/08 (the
rockchip,rk3568-npu-iommu compatible is matched by the IOMMU driver
change) for the below-4-GiB page tables; with the fallback the node
binds to plain v1 ops without it.

The whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict; no warnings remain.

Same base as v12 (v7.4-rc4; also applies cleanly on v7.4 final).

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board.

Midgy BALON (5):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu
    compatible
  arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible
    for the NPU MMU

-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
