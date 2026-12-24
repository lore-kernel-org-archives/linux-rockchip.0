Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDEB606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 16:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NFxdQfeZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d24EOYvm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lTx5xa3SBMcHnxFJK6VHGBSCAlA3O00bnLEujjwsDyU=; b=NFxdQfeZLpIocK43MlP4JO3fGw
	gnEgqXr9pZAKz2OvLT/crCjvKubv3E4O5oJzbO8u3N4+f8MvDFaod/dImbcW+Mifg8cA13zZNgv9l
	Xnh4EstGXlAJs5uRQ2Eft32q5S0HKgg9N8U2PS4oZzT4vHMzoIn9WI6Dq40+YaKGEcMx0f1OMOf26
	OfAZsWAl+3qSmFPVgfc/GyBzNPqGbq5OmNvs2GYK1ZmUIZx0YmoqqMFWSyT4XncJ/PrKgMJtxXtGQ
	VU27CNWeR7QKunRCjOZERi3ZoGZL3OtIdV8PmxUKNT/H+vBOckzVpfXYT0nflRUC/LUVdCMcS0vID
	l59sI45Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglXH-0000000FS1i-3XBI;
	Thu, 24 Dec 2026 16:19:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglXF-0000000FS06-3ADN;
	Thu, 24 Dec 2026 16:19:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B7AA961910;
	Thu, 24 Dec 2026 16:19:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129160;
	b=GVpxUuGKe7EeTpy0mLTh3gTMyBFXZZQo3wzxb58MKJO4chx8+e21hj2lZcMlntt7DSsL
	 iG2KsgvZgkACT21YQcSjE1WxaBExyWIMhh1+WyEuM7jSHO+mSkbDEKfdCEXjh8PELUt3e
	 sqPgE8A90J5RWVk31i1/+vDOPMjOQTz4wfeLXojKu0HNy5ls2VLR25Z58WfZEf1t2ZdIO
	 53fGYtxzEr07IdfH51DKKxfg5BhOmtxFqhlzur0wP527FhssItCgRdwkdxVPb95ZfWj66
	 1SSH90kadNjc8LEcVsrfY5+lwgntdMabaRPC8qTB4VZ/rp1ln2aOZWgiAJk3diN1cug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=;
	b=k4X3glJChJOh4Zbq8xRRf9VOlaHPKo79anVO4WaIMIAYzwm8qlg/VizVIeVXY7izWI9c
	 Rwu40WCwwZQNPZty5WQZ7fArxLlpJfHtO4eMtuJ8m7s1udlSqQCmOWPgW32CgXK/r/l35
	 usueiI70fvOs7RXFvi8H7qb4Xx/Zf3EhGykxx95O/tRN2gBhF7VNuDKgmvPMd40BeqoPH
	 XsXRo09SQxNU9tIph4Cv4kks+9Vq+pz33IbKgVyAhQb4KV15f90AHvv57M8TBiTczu1DU
	 Gk6fqT6oK6RVQWt8APAO39nX0nq4wlNSyOOWZHSEW+ztObyJhtKR0I3tvVELWT495zQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B677F1F000DC;
	Thu, 24 Dec 2026 16:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129160;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d24EOYvmoCiaqJ8fckllhwzBgbNzX70IVHFYlL+9fVZPiTSvxyA3+F3OHYNiBuvQe
	 9DrqaENvb8KirFkJLiDRdoKZH2iaigXvn1wMcU4rUJ9vXlBmVp4LojmWA9zlcJRqnV
	 rfeLfkO9PGz0yvj8xpGggde3dnItaCwtkSWopS7B9Tp0B1o4RdCmRSuwF3GWyWZSQG
	 FqqHxIGxXAw8o3LEk4sL/tgHqc50rX+HJoyPo69qBXkBt1TA1qeeMHrTU1zoCT+oDL
	 4OzNHu5imIoE/zEAoSULqvE+rQg6UbgoBcur1oM4btImQKEhP8/QyiEBB+EiK73Pam
	 RRhrYGBBRTEnw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45D67575FA;
	Thu, 24 Dec 2026 16:19:19 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:17 +0800
Subject: [PATCH v2 1/3] dt-bindings: soc: rockchip: grf: Add RK3588 PMU0
 GRF
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261225-b4-rk3588-reboot-mode-v2-1-0135b767204d@vip.qq.com>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
In-Reply-To: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129158; l=1272;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=+52XJzxPOKnmGoRhAi2gQize875iVjWkc7SUeThrkSk=;
 b=fILZ8ZVeUwnZMs05pwpwzMjC76xsZTdJQjWGoQHq9UYqYixKVxbtpZl6UBYWfL3fGzYcei0GX
 gwISB592sjZBX6Am16kDU5rQJ65/nJvplN04Gb0Y6ynu+6a9ur08YVL
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: Pnut@vip.qq.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
General Register File syscon, which hosts the persistent boot-mode
scratch register (PMU0_GRF_OS_REG0 at offset 0x80), and allow the
reboot-mode child node under it.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c..25bdf1875 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -99,6 +99,7 @@ properties:
               - rockchip,rk3576-ioc-grf
               - rockchip,rk3576-pmu0-grf
               - rockchip,rk3576-usb2phy-grf
+              - rockchip,rk3588-pmu0-grf
               - rockchip,rk3588-usb2phy-grf
               - rockchip,rv1103b-pmu-grf
               - rockchip,rv1108-grf
@@ -234,6 +235,7 @@ allOf:
               - rockchip,rk3036-grf
               - rockchip,rk3308-grf
               - rockchip,rk3368-pmugrf
+              - rockchip,rk3588-pmu0-grf
               - rockchip,rv1103b-pmu-grf
 
     then:

-- 
Git-157)



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
