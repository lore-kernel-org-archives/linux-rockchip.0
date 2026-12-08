Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442F7606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 17:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2g7+kA1X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQbZSNyZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rzwVQ6GiVZvHCp8oEHjMOkmZeKemzRIdGYPPgF5S+RA=; b=2g7+kA1XKUVfseYzXcXTC+RsmE
	BGup/WpA5+GlPXnIhyxdqlfr0M0NDKzUuOlvIMUZF9+JOVJyBp2s6pjeoBWc2MtgBo0S4j4ftisrw
	2+mxury7dUyxuhFM02DuecvcCTGaSaiYhecAdpJjMSU+AhXN7QbcU7brWq6yq+2lrk7BetxagFa89
	R6nwdFYVTZ7Msfc93XfOzfK4lkoHc4gLJaRDOgRtIi9PpDUE03htSZsTQHSV+j+i7ceNKJMpyteDX
	dMcI26x2VIDH9kmtnfKK9buSmYP5FSbkFxD0GsdkW5Gcr0X1uJnNnKZNa0rON2B4tN6vzWo0YH0Wy
	DY7aQMeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaynB-00000009nKC-2VKj;
	Tue, 08 Dec 2026 17:15:53 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaymZ-00000009nFu-2WJJ
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 17:15:25 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-3874cf7625cso6099061eec.0
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 09:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750115; x=1797354915; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NfEycvGb3Oj/+3JYIoIBAQcwxzSHzewS+HiPXDQHQyY=;
        b=FQbZSNyZ37YZjTPTsR/2cidDIkIYLLRHHvuQXhDZHImmXkoRIuj7kFZFhynRvd1dvA
         /R0t0cmnqKMEtF1mcy9EKP7Qq0Rkts51ZmyCx6V2QxJt/f/4SWiJ40IVfDNpuhaN0FWJ
         h7ZnaxIiH6TbVi2A5+wxxRwDTyimytS+YoGuSy8OakLSauvYhYPrUP+33FBU+Fc5uhqr
         WjDORSq07AZFGM65k22zLxU86xkBMoPEOr6bCsIm1Rw86ItOkGafHzkF/DagPADl2nFW
         ULuwMoLubJdh0puJDCjpRFt7nVgOCKRdz8sjOwc9qkLHpybWOmnVI56YoZ6Yc1oYUg5X
         M5lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750115; x=1797354915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfEycvGb3Oj/+3JYIoIBAQcwxzSHzewS+HiPXDQHQyY=;
        b=aStppQLiPPOuabCAVgX5MXZtXmJ8YuTboLZI9Fn7Ln049qPrfwu8cObnxvjr5NBZUt
         XWbc8ALjBOZiVS5InOM5pzqgvV0dLEUROm7yerVOdsevfvC9+sigkqtCwjHl+TfbxK/v
         vzy2I4lGJ1sa6jsRIizOJcWR2oUKcDM5PK2hHpcjPQClWs9xr6rXwRT5H5M68jLzwqDI
         30v4rV6zzntjvWZaqraiZRIotIQ4E41Fjb/CgXfqgeI3ZCPXhD479PsGcmJWoIVEl8sF
         mv0+PX9QVUG+wGgGLzjJsX93N1fEZrs+71E5Fzbb0+f+mJqDAlbdv/26+9UQxVJg8ajl
         UfKw==
X-Forwarded-Encrypted: i=1; AL+hErGZBRA7zuXD1+MVuxKB/BgoQQygqBatv9l9nK7HCZXS+7xd3YxFxT5vw2ac5sPPuNd4IYxicHZtJtxfJfJpYA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEArLhM0HueYbGDLRJ5il5kDfXn5gceR6a/Xsy1NlHL5QDb926D
	MnXMEOXnIDTU8WQYrRTdZ6a2Q/BI/ekD8rK0LVaDLan682Dn8SLZsAtm
X-Gm-Gg: AZFdTZfX/LxrgmN+B6rCL/UQz7tjKICqJ0A/X03sTAC8043IRm4n8QNXa6f2wd7CNPv
	jt0p7VR0WbHekFUqUWGP9HvBcU7PokgIulrD5MsaXFrmq+eRhEo4mqZ1IdqdMW3zieY0QZQ923F
	OpNGOuCP0kEzWRJj1et2WNcu20cNeu4XqukjXJ9WlCV2JKyeUOQoXbmvKc3Fr0pDKGVgfhR3t+p
	cibUai5p4Nv8t2KCzCs9Jg+RwWfapMQEDf+ja5VZbnaJt5VeuSWEnVTSVtxuwE+4EewXZJS0coG
	lhRCRYQLqHdmPEO2KGmrJzU9uHgfT7+eDDw0u4FhMmfmwS63K6NjATVy6YIyt3EISBexVl7MTgH
	C20y9eUYyUnTzE7In9NbZ7H3/gw93x2G51lkH7Kc+EODwaxneWnWZjcI3hphvyeBGwwEDEM+06F
	1e3CXK2VNI4VcuIoX5IfaI25lIkIjMqdbokyVNZ/6U/Bu88ctJEsnP/g0s0CDSz8FZC+cX2gs2h
	XIszvljaC5xaULZku7OGPhNuhjxoEQYu8xOSxsLGE35JPOdOdu9SqkpfK+hF58xdoMJ5XJCPmk8
	4r3yc6OwVbXTI0HmEB9iISL++6lMzetUA/CWt+KaFTIYSgLmP5yp65Ku/pRK5vs16w8YNkS6rTc
	=
X-Received: by 2002:a05:7301:905:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-389bc59de69mr104199eec.23.1796750114281;
        Tue, 08 Dec 2026 09:15:14 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm55130351eec.26.2026.12.08.09.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:15:13 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Fabio Estevam <festevam@nabladev.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] ARM: dts: rockchip: rv1103b: Add the virtual and hypervisor timer interrupts
Date: Tue,  8 Dec 2026 17:15:10 +0000
Message-ID: <20261208171510.1282508-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_091523_706854_E953EC27 
X-CRM114-Status: GOOD (  12.14  )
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

The arch timer node lists only the secure and non-secure physical timer
interrupts. Without the virtual one, a 32-bit kernel that isn't in hyp
mode falls back to the secure physical timer, so its clocksource reads
CNTPCT while the vDSO reads CNTVCT. The boot firmware leaves CNTVOFF
nonzero: on an RV1106B EVB2, user space's clock ran 110.46 s ahead of
the kernel's, and came back 110 s off each time ntpd stepped the
kernel's clock.

List all four interrupts, as the binding orders them and the other
Cortex-A7 Rockchip SoCs do. The kernel then takes the virtual timer
("cp15 timer running at 24.00MHz (virt)"), kernel and vDSO read the
same counter, and ntpd's offset on the same board is 2.8 ms.

Fixes: b4dc241c68f5 ("ARM: dts: rockchip: Add support for RV1103B")
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
The same fix for the RV1106 is in the v4 of its dtsi series:
https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com

 arch/arm/boot/dts/rockchip/rv1103b.dtsi | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/rockchip/rv1103b.dtsi b/arch/arm/boot/dts/rockchip/rv1103b.dtsi
index 39f78e073..0408f9f65 100644
--- a/arch/arm/boot/dts/rockchip/rv1103b.dtsi
+++ b/arch/arm/boot/dts/rockchip/rv1103b.dtsi
@@ -40,7 +40,9 @@ timer {
 		compatible = "arm,armv7-timer";
 		clock-frequency = <24000000>;
 		interrupts = <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>,
-			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>;
+			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>,
+			     <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>,
+			     <GIC_PPI 10 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>;
 	};
 
 	xin24m: oscillator-24m {

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
