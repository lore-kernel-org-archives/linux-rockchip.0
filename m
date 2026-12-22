Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A42606A337
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2MU5BIVr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvXZskMZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AmV84VpcmL1FzjlsFVRwhtL8ARpzMJppo9gA6efgzI0=; b=2MU5BIVrjuQl0dILxds/Bo5l8z
	yaOq34wxif4/GGkb6cGzUZDTrKPJOjRJNwMv30letR66AD6jGQgM1bDNR+W26sNBovYtBXHjUKxrk
	omDCJmG59SZtPrAdUm6SGgMIMXJKxmlfIHODYmM094VmT8M2XtouULuCrZxvjuLAx/TTZLu5ed5Nm
	JH8LwoPo6C4+ie7lq+d1C3YJXMRzYfB38LC/Jh3B7KewIGuyUy+rytaLgSa+37ErcWHMF6OPK5vPp
	zG1h8JhpT4EXYF2Znk8CmzTOwBg0mCUYaqxwhJbrB8N6iR/kzJU67LFb8MZV4GyQ7mD0z/15lwzIL
	KeW0puhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0B2-0000000AnMT-1up2;
	Tue, 22 Dec 2026 13:45:16 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Aa-0000000Amh3-30D4
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:49 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ef23c94113so821942f8f.1
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 05:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947087; x=1798551887; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=;
        b=dvXZskMZLFiRv71OuQXllbtHxknCl9vT2gRhKYA0trjLNWBEC17c6PLA9e3mAewMfs
         GH0Tenih4jQCEtkcXagUpIQ2R/1cEWbkfjKbFEWdkD6PkKOtzcsTtn49vKGxjkpLasHX
         IHJdZ7O+afenojkeAEEYaqL4GufoKVqV6mD8bPrcFEhxyNBSJA9lEN9pzVlXG6l5zo0G
         c8n1IxossJT69J1ykinjNBLnWOcqaFbaWU5rNlbBEeC6K6ln+rgZc43WcX32n5hjSj3k
         OGBq7DES7uNovPKLtv5U2UjV7bfhEAe/U8KtKS026pZG6L/A53cozC5Y+Mtqvk7a1kay
         Mq+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947087; x=1798551887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=;
        b=NHtLxbMLMwSBfdskvCUB0FqiwqG2acKDA4paZujqDnReeMoBeVUGnDDDkTIBCBw4ss
         AeO4ohrzT1BkVH/mTQxX+xPDzxbXO9FWMCjHH4h/88Yl/0uQDta1nxSeHmLmK5Gz+VYp
         SZgy2puyo/7TctR+eJriTfO7Ee4JzEklHFEMH0VEz2sos2g509dGC1yM3knQ/4kEoS1+
         /SusRPM0xivaHe2mB5sAaxQcvJJHFcbBi6BF0v63LjSRHBdrHkiElBcNNe6P0DUKBx8P
         /wI9NR0yyl28a8/5deklmxWrt4ks+KSL4aZzm/HtycEXQkjb/EdU7D7lMxsQDuvU6c12
         Ji0A==
X-Forwarded-Encrypted: i=1; AL+hErGj/kwLPnnA0g/NREApFg8a+BPCXEJpLOMVsboE5x3MOKTRg/6u8aZa651pdGKzje2Yvl3FRX03oSEL4Nm/ow==@lists.infradead.org
X-Gm-Message-State: AB4q+uEa5nZyWfr0LFdQe94H2CuWU606DcQm9CinkpoiauCa1VUTcPgo
	uUr2gFLhG2uNxUi8Bq84LnpW2+I8xD34Dy7C2BPcVArWQ86aOLUmnasY
X-Gm-Gg: AZFdTZcmUSTpIz1NNpMzupCq8zyD4i1Xk/ZlluXVIEk5ITtSSBOOZ7WXqabGkL+FFBw
	REuMuOWuigY9fIYjG2bF/VqrhI/1nRlKGYajBa7WlsYh8Cz0gcIkPXs/Uswn3kP63cWo7VPGjhm
	UE4AWqcKR97ARkYc60xHc3U12jkgH/94thGsTMJGxzCftmhyynM6slGVllAC42tCkXXP6n85Dpu
	kkYopUDmaild6yy4fCemRkcTtTYx5eyzp5htdoZQn8cFmgKqrZinvZ0c2x3CAMFw91Hdkg7/IY4
	WCWRJBlPLUUlQ0ZFvCMGj2k/4vzs/ga4GgfZCuTuc7HMqbNfqJOPygDT9xunn0C5kSR/MtKAnEs
	QByRdRuPAEIN//dey3HqmacNsv6WTxFAGXYi4U5QkkwZCYR6csnRmWy8XfVY3QfIFrxYFe4ZTtz
	vv/BMn0UgNkHP1y1arLfzIuxlEI6QJ3twwP7rfefyFXB1f7RxPXGVcUQaFLJoU5Xokx+j5am//P
	jJB8tAxWrXeAl0zfiEiAWuLZ8MEGN3XVf4vKxBrSBrJx1MaDVuWhfYnNMiaf91t6U3GSBdco1lB
	z8LGflvSp/o7+3NQcjV71kWoLBCcgbjLsSCRH5kcfV8Xk4tzc4EsDwY0b/f2pOiJNdfVuqYrRpg
	QtZgY1rpFIbljJju4c+8E
X-Received: by 2002:a05:600c:4c29:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdccf5d1e3mr47084905e9.14.1797947086920;
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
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
Subject: [PATCH v13 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Tue, 22 Dec 2026 14:44:42 +0100
Message-Id: <20261222134443.120120-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054448_767623_6FE2057F 
X-CRM114-Status: GOOD (  10.21  )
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
 .../devicetree/bindings/iommu/rockchip,iommu.yaml         | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..9fd818928 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,11 +23,19 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
               - rockchip,rk3588-iommu
           - const: rockchip,rk3568-iommu
+      # NPU MMU with the generic v1 fallback so the node stays bound
+      # even without the rockchip,rk3568-npu-iommu driver entry
+      - items:
+          - const: rockchip,rk3568-npu-iommu
+          - const: rockchip,iommu
 
   reg:
     items:
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
