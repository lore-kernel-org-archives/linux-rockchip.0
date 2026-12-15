Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11C9606A32E
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HkkbEK7M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fhUNTLJu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYlnKhS4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PJfPVBTvsYRiscJ6UCeJeAmlx4/AGqzQoY7LjCT4l9Q=; b=HkkbEK7M5xE1k79eEn+7wxSPiE
	V6cs9EFgICxeYkJSUYdP/XMYFuNuYemJnMKuT6ZtHmMFK2uOpGuG/bgGL1y8SOAUEIipPI2/AFutI
	by/qW8O+OWcsi40PSWfzoqxyxEB4aS53JHXAMSuMqifrbGA+9zzV/oKkVC0mOYXxc/JNyrXEKSM99
	+4Cn0YazAoxRr6hyafO9m0MSv9kFPs7//j47EVXwRfnxxha6ySDDtDO4g9hkgZKo5vxOD9yC4+7W1
	UMI6rYZREXqve/jcT7qfGOLNrg0OHmNVG69rcbiY4ZnvYTJdYpFptGZeqaKUxRuQZVokoPzfl8UGo
	vapFh6DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0w-0000000ADME-0n0g;
	Tue, 15 Dec 2026 10:44:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0g-0000000ACj0-1YbX
	for linux-rockchip@bombadil.infradead.org;
	Tue, 15 Dec 2026 10:43:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=; b=fhUNTLJuoomeBnzeRgAwjT0TzU
	NAPxii4VF1ECBhv1P1serq052CLo2pFfw3CzsI1fAyXDxHpj9JzbvBIRvtSfwbdtXx3Ov0/zop0lE
	NslqAWePefTRpdDB1X/cyfj+SShqNP79a8c8iABDxG9yBGFKW+TziTD5dwZ5+ERUcnnYHkRV27uF7
	/eIUIQks82sXHYoUO2lNwHWc0IZNi9rRW9qtXjgmwznmVLynNG/nLzVYWBhDpI3Q+vWZMYBi92NGD
	D/r/W6aoBdKVhFsnk56fm0SxB5LjMQqnf/cYAACChgD/l4XFe7FPlHIZFMCfZR2AwnMSgKZmloZ5p
	+HXH88IA==;
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0X-00000005VYQ-1S2W
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:52 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso424674f8f.2
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331423; x=1797936223; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
        b=bYlnKhS4BW8MEGohZRRZSG7z5EVitg3F5K8GEhWTPjV59e3X9eIPaEoBVluXzugVqw
         eiOXJt4erqp/OHGwPwzinMyq65bdKfDkoe+ka+7x6D7BnsRA3M1Gwa5BAOxVZ74Xuvx6
         uSwiIzrDJrWoDCj4m3nj9omb3kEF+BC4LtjqJeyfX+oSlze0SEb3tTDU41Abw2u1X2p4
         NU/TRR8nw+2xBZNsqWNeq7enxm4yYayya2MywmBiehR7jirRq7cZ4v/4rMN3BFoNWXLb
         JuxHFiMXIomNpe30ZtJ5ebZGvwxZAdoJ8Y3h/NNYuiJrrg1meED5Sz+cvq4+JO8RZmtX
         3d0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331423; x=1797936223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
        b=cMxOrgcCC5OsFoIa7uP4zNK2aAu8SQAmRmv5dlJSHLJqzmodxxhzoxNFc3JfICR+Lg
         rBcDIm7qByBZqyOAWYwUpOZgOtxDdyjTEpzmppa4abFEoxJ2uaMdcr+JTtZI0p0aDsTm
         cxLWGJ2xwam0VHRr8SHFFqlzCFFFEgg9cWZ6coDYhSAqDvC+dvnHJEz1u/ctAuZ7cjl6
         Qu3Wk18vJY/TN1CL0XliPJWO3IePtW0u1dMoem033IUqO9RnSuo+5Kdcn27xxBcHc2jl
         riMR06XKKuVcYqrIEiImclFSk1MHwy9tXq+S3NQVHwXwK8b7IAKaIRC1BQH7HKMWv2Oh
         2D4A==
X-Forwarded-Encrypted: i=1; AL+hErEd5eWxPInWDa52pU5u69Jnc+45rZVPjX24ROg64pZgUW6Yxs2odDn4wauK3+KBJGnZqhIZLi2RRllbrgkGvA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHnuDCl6VfYaJ/WsIottkdmAvnwjnJjBzxdm48+QnGJb7Fxidj/
	ijh0y2szux4kmkDVStZfO4f+b17OCCBaOebS2z/+WLM3rgZubxMIB+J6
X-Gm-Gg: AZFdTZfQM5GmeVELJNw4dN+EjCQ1QELXPGbu3a5TagE/nIrxfgr43dx57JTOGhrvAfF
	UvsKkyQn3UEgtNLiD9hkVEtv4IBno4051NMvx0DuDU19e+DrI2XUMhsx+FDEGUc5RudgD9z3FQj
	dEyZJw7Qlk9j6r7gx9WTa0nEqQqJqzkE6MJci5jNn92s+PkXRBaUi3YYPKzoYnBqNak97j6kwCF
	D9eLvRu7DqO+R7s6LYfb+jtrmecZUWf5E/HGt4i/1ysyhcaAbxn3NFo3+PisyojsU6TocfInCNk
	mDIJmASrxeW/2gb+4kumU29zC6xVWrFpS69pd4c0McmXm1UIqguv8oBbgwQbgGL5ptSaVJRTkLO
	SbQsQLkRkHVXHfqOGVrC5O7xbMdstw5aQkMBDATGvDBLQsSe+lqGGiK4PmqCu/PBPHrAvWkgCv0
	q8XD8kPx2RVmlqPTAyor1jlFpVuaWUQCrOFGadGwMcUX/wLNDXp+xY8DwofDQHB3lUh/bgaqfbm
	hYMBFzmUSp+2thRWNU3W+7AUZsabUo3f2arNicUM2MdhW4thxkzF+oYG4+aZNn8fs3gjsXPg2YW
	3PEHlVBcwbbpECezzLpt3tqkxNqfiA2TS7pDfbeCGlgqmVWWR058sxr/uYqLGQaRbUMDb4MFtRj
	TJw4Ayv2n0hlRV+0u/9/Q
X-Received: by 2002:adf:e001:0:20b0:4b3:e605:163c with SMTP id ffacd0b85a97d-4e55a30706fmr11716228f8f.42.1797331422916;
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/15] arm64: dts: rockchip: rk3568-rock-3b: power the NPU power domain
Date: Tue, 15 Dec 2026 11:43:29 +0100
Message-Id: <20261215104332.1959585-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104348_667890_29A524D7 
X-CRM114-Status: UNSURE (   9.72  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.1 (+)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

The RK3568 NPU power domain needs its regulator attached so genpd can
power the domain up: without domain-supply, vdd_npu stays disabled and
every NPU register reads back 0. Also give the NPU SRAM the same rail.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index fe5350f2f..95715a450 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -860,9 +860,16 @@ &pd_npu {
 
 &rknn_core_0 {
 	npu-supply = <&vdd_npu>;
+	sram-supply = <&vdd_npu>;
 	status = "okay";
 };
 
+&power {
+	power-domain@RK3568_PD_NPU {
+		domain-supply = <&vdd_npu>;
+	};
+};
+
 &rknn_mmu_0 {
 	status = "okay";
 };
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
