Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91C2606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rucn/Xmq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQwkZl+d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8RLs72zj+vk5pPMjCCjdV4cB59F4X3FpbJ7udqxSAbQ=; b=rucn/XmqPFSAaZEvs7b525kzCm
	ZAxAC7KD6vv/vkroO1imzTHZLhr2og/hCce8plnyTKFFbxdrfymzK3jfKBIimj/G5z0AklnaUrvf0
	Q6KeviB4mb/lCjex+cImOChTNPZmN+W00U4UGR/uDV2cWiD2MZOxO2bPecZQwwF9hM9mPtBKq9c7O
	OTvQFhcbdjFR/AhhX1Cpe4YMfKrIVNxPcSfSA7Ybve2pQl+eCRrqpqauYp8/8+iu+Mhvk9TnZf5Ji
	OEoG/Yee3xfDEYKwvBHVxJNrifu6n5ZvmzUXh/FVevu/ZYiMGRCBdcHh11C4LUYGv3R6hSd0xuFL4
	iYYUsjgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ81-00000006tm6-0THT;
	Sun, 20 Dec 2026 23:15:45 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ6E-00000006snR-2HRu
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:56 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so32493305e9.2
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 15:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808433; x=1798413233; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqquBQSk4jlrMN+RN9meOyWbkPOjEt/O0IyRKwommtg=;
        b=aQwkZl+dJ7X8mvZiafw/ChvblDG6bZ/LbyeghWNOYw2X1Vew0CsU6KJA0eNPBW99R6
         3Lyt9Fm8pHLMhhqj+Saol296c/4JrJtRtczcbMHNOTF8DTY2KLh9dkUFKw05a0QQA1YC
         c+d+E4waUILqOi9Yedt39hKIVT823WZ/QlXlwPcXlnyATajlv3bPxPOgs4RY5ih5XOLB
         gveIEMQV99b0/CXr7jvW7tpsoToG79PFlk3HAZJufZoVvDL48t3Uol6pUlgEHWFmFXAB
         l4DrqIdJXlN4NKEssgaUjqaBgKj3NFGWW4l75trMy82R4StWfRb1KITkbKbPTy6ClOld
         lqNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808433; x=1798413233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqquBQSk4jlrMN+RN9meOyWbkPOjEt/O0IyRKwommtg=;
        b=1UamPbYgjs8iVHPXZXWnBKjwKjPiF3s0yYuzr/snRhPcL8N81+Q7+rNAQnF7+yg3gw
         87WZNIduV7FeGQZfw3g9sHf0MMDhVd2e9ZXBjZHuebLMnuXEscZmyCsjkX7USbgJEo4r
         O6WIGtAMaAwE/NhyAayl/K5C6zPK7wL6BiWkmolIpMBh5i3srF/0mPCMozB9azJibXtc
         582fgcpBju+tiJrI1s8+OoTTA29zAe21GTJK1AmQy9ns9uEDbJCO/nuXef6MIvJcBjvb
         pebBMMDbWw4dYl4mgknH/8W5dsgfHMt9E9OSjndjuD9JV6Pei4RHNTCqI/vLRCNNz4LA
         FWIg==
X-Forwarded-Encrypted: i=1; AL+hErFCgLSpzfkGYdBIPhzVXsop8PXJ8nWWtworW3IKZfYfzcSi5xccpwVkGmG9rzwoxtb7O1su7bbts3EUvdGKfQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEzQMSH9ZocY8nGNToTxSDkUbfvNeLZ6eJphsaLO5B7nOQSAPtY
	RiR0TRAJ/RvUofHXGfolYN00m3FRwqnl3qRXOmOhRsZOCoFcB/3TQ+pq
X-Gm-Gg: AZFdTZd8yVopqRJLnMJgPkweY2OPj7pctNeVzREiZlUfVyXyrTod7VFZ+nRPGitxaGr
	NKl24yYHsvO0PtJcc/WrZDRrfW2MiFg1a1oTpti/FBBIEnL2/5/GaUJgAgr2pGQmcLe9lD8mPs3
	CB//GyaacfpLH/gYKPNBgX3VYtCUXoRi/96LJRuu7d06ILY3JkvJopaOAcB/eCgBMrsuGHLfcj5
	kZurJnIvWEX8wejlB3BweBq+/67/Uoxs5cv+UTe+umODRuWPicFOUSOBAaTi5Li2cnGwuD+E0l1
	wkZcTM+N+hSrOW9l22PxYh309It0PWtbcR/vsYbGlJKA7h+4wPXN4tahVHkw9UMZY4IwPYXSSuy
	qAs5xs3emfFJOoV/zgiV4AY0wCDVnQ3+haXv438mPsDEf9f3A94IQ7TAxe8tN2rCTBM4AzS54Z9
	SUXMgNgVzbnHCj2d6wB75AJ/fXBkX1C54GrtVhad2F74AFLVPCgwQe8C1EoE2U5P0Ho7fDeQVo8
	d0t0s/uj1YCPbgbYXoPMJntgVUwEvQfkSG/AIArmB3XyDnykSyk33UbebZi8CoLu1qz3oJ0Ezx6
	uRAvWKAjyMwZM0otkXRewOpADHlvXWnNqK2aWcoSDywGcrSU0fEddDIg/KXGmroSdph4B2MD55X
	uieaAg7b+S89rGSFPm2i+6IJf
X-Received: by 2002:a05:600c:310d:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdb28a93b2mr90738255e9.6.1797808432781;
        Sun, 20 Dec 2026 15:13:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de66esm12655377f8f.39.2026.12.20.15.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:52 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Joerg Roedel <joro@8bytes.org>,
	Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 00:13:51 +0100
Message-Id: <20261220231351.41262-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <fd4e087a-982e-414f-89b0-96505ca2878a@rock-chips.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151354_645112_9B1C8C54 
X-CRM114-Status: UNSURE (   4.78  )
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

Hi Jonas, Chaoyi,

thanks for checking -- agreed, and v9 (sent with this series) does exactly that:

- 04/13 gives the NPU MMU a new compatible, rockchip,rk3568-npu-iommu
  (added to the rockchip,iommu binding).  rockchip,rk3568-iommu is left
  untouched and stays on the plain v2 ops, so RK3576/RK3588 fallback
  compatibles and the VOP/VPU MMUs are unaffected (matches your Fluster
  results on 8 GiB).
- 13/13 maps only rockchip,rk3568-npu-iommu to the constrained ops
  (GFP_DMA32 page tables + 32-bit DMA mask); rockchip,rk3568-iommu /
  rk3576-iommu / rk3588-iommu are listed explicitly on the plain v2 ops.

The ISP MMU has the same v1.0 limitation and can use the new compatible
when its DT node gets added.

Kind regards,
Midgy

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
