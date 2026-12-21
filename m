Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A60606A332
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GGjKZkyN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=p9wzWYXc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhgyttvA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vM2KKpA+xcf6KndO9ea3eJ0c27+gBE/R+1RF+QQ01YM=; b=GGjKZkyN/ZaLOUZMaB/J9i4DV+
	H3mvwgQhof7vDeKXYf+Z4X/hFslYiDfBAQCyg9kq2oapR2TEJt3XeAp7rVG6XAWGrwu+he0nZjQPp
	KIDV1/i/aYWjSj6yTOXPwBIxvj5DtfafnjMTZhsppnjuJhvp7iHsAggyeUjHWCkjpnPJ3h6smig+u
	ZbPBL+Uds1SteTmrf6oQonGTGQvU1KUZjYDM5HzcNemlEt/1zfrZaYo7YoIOIpwkU1GPTMg20/94E
	iU4Wi376p0W6XfwaIFwAhfxNnS37dCSxtAwzgOlBZYlaJTXnXmZqKLnZt1mDCHkhhblpIgXSf2cdE
	JyWr5p4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZV6-00000007YzA-1BpF;
	Mon, 21 Dec 2026 09:16:12 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUs-00000007Yl1-2yhX
	for linux-rockchip@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=; b=p9wzWYXcY5SkbX8/blHXCvCxHt
	7aHxKJtH0244OfeNw44ylCTSBuNV5cTCs47Mvq7ucsX+Tmi4d+7xX6jS1+fEQK7Qji3oKTMdo0TqI
	XUkBp3T+EtL891k+H8gZMCAQ+pvX0MpVKxqE0uG7gf3Gi5TgPsr5m26HdTSuBVoCCgBZjM6RJeTtx
	qoDKUn2w9OC8+IJeXjtMAO6M1H8JH5QXVNzt4CQmCbtlZFQWvw3Dhh71sJvGe75jZLedbnmz3fjAw
	TGaN6rZ4uACylnVeR1h3rg2/frj8XjAKBG6vGYqiI/fBk6pjYfs5A3NaaAufXkb8IwxR1lwMZaYhX
	tW1X+WDQ==;
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUp-00000009yQ6-0Wfj
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:57 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1832427f8f.1
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844553; x=1798449353; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=WhgyttvAUoY8bClQCGDfFa2Vr3fcNwvO/WhEaix6L6Zj9N5I4ao9XE4QHv2b2SP5Q/
         Keuhupc/8x/OBnsOhDYVH+LVpC6eoQoDk0JU3Td++WuiWBOaEz4Ws/BUmue/UVkk0g0G
         MvZeXUbHxIjzUhB+CRR9SK4bWXFXxQLFY+zjJcHFzch+kcrUga+mUMjZspZsuthwvogy
         nqPVKGkSZwgRDuISeLpjKwBvMM2ExPR99q2ImkRWifDKU6cgH+Ooi0+mltTL1J44I47F
         x2jK1vmhub0cdnYzvyL/vhoSWKjqXTSOFOfK78vqNd4o4F2gie9TtGf67Lx5lWc9T4fx
         JHvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844553; x=1798449353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=x129uCZfAe3/srkhyDNxnHv+tNxddoPWcLr8vt0Q/hOFdmG/da3sFb8F9HpBF0vt1Q
         uD2wi4wAYvsFdIm7mpqDhUiBHS1hiNm4DZqWTN0ln8OCqUCdCIjebKrO4mBMfVr4OBhM
         nALH7iEzNd8/I2xIHHmEHaqPb/llBQAehNrPaQpDd5KSaVFi5uVsDnrh77hS4dufrEIG
         sZdNIl1qVFy8WpvOxWz07DRtwcvJTI4V2c6BwbcQ/29Hf12/zMJpADy324PwyO8HkMr3
         VvzgdIXBbo+OpdOrf0G0Q0oV8BuQnasnpKHR6gaxjaCue4nCSD/f7R1ZnMsDCQZA7SyP
         d+Zg==
X-Forwarded-Encrypted: i=1; AL+hErH1BJdstqykiu/j2fNJgNo4IN/9oHIzZiyIVkeH6LtSTo2+woN3sgfraTyJNn3jbkyl5o7xPUJAbsSe52nnyQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH5J3DQQs62t5/thcvGP9bWdqno2oQWDt8+hnL3Jj6gzkpJDM/i
	30IVrq8oYh5G6+9yd1rhJftG92XR8jVHVPQOlvJU3cyKod361qb1zHdPaxMyp/Jz
X-Gm-Gg: AZFdTZeOFEeOwe70DHHKR/qnR5bK5PdskyiXBAHpGqgNceBqKkTAEakSTb0rOqmd1BO
	QohCmlODqX9XoiBq1VkEBC5T7lZG4p/lDyNu7C9vGF2F0LcPryIw7HOzYOIaM1QUWBJhYCYu1bj
	soCICNjYMUDM9VmkrOOoYeqnwWmnvE1CcCCBle/yTaqCK7qcRLx45j7/6JU2cXyDMroUYEE+QLz
	+QUXnhKBlP4C06DkgRYCRAD5rX67/BQbtMDxlm40lYq8zzAOeUG6hAI16R7EXSMAFe/3lGGuuuL
	vGDD6/q1ITjuCKeNSir1f7a1L4tBeW2OT7fYFKANbL72y8PfkHz3jq6Ld1PeWh77R9L41d1UrL1
	RS5qqMno59SBqx7Ya5hUPIY+YZQ0AuGT4kVCzJXTh0lGDHjyujrN0L1bGjXHcugV15b9MV+JUEA
	kbBofFb+FPET5r6w31lOzeNiv5XJUjNQRWv+iFmPs16g/qICz2l61QJ/A/n0st/BPMjH7TUZf+U
	uIr5X6uyl4N7fVoTfvAgTChaNoVxJkmyHdCLZPdaM3BlvL8LrLiQ4y3sJph7J8vwRZ+AQCYrMjY
	7w7JFf6BELWxmzX61zOrFxzQIQ4tftPHQ9Am2EVdbAWHSiZpohAzPZN/JhCsvmmnC2F4rrvDMXS
	/0CVKH44TCAPhQORog9iRaj/4YKP8rFEu0VKtm66s/g==
X-Received: by 2002:a05:6000:1ccf:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4ee522165d2mr11533443f8f.9.1797844553513;
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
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
Subject: [PATCH v10 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Mon, 21 Dec 2026 10:15:48 +0100
Message-Id: <20261221091549.17221-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091555_264965_84A5C0B3 
X-CRM114-Status: UNSURE (   9.16  )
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
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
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
