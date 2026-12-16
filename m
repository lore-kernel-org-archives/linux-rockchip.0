Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A04606A327
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gt41Y3fS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQyDVFRB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F34GBwsn3fRkg8Ay3PscKPEos7EPOc6qb9VqoxwQZ1g=; b=Gt41Y3fSEUqJP0/QBEludiW5Fn
	zr1MKKKHPqhpNZnuN7ZsDZbQZqRgDAt636u2UX2oq2trys4PSBu0AgHlYWitQqajWgQaVKxiHkcG7
	Vt19yk2rGdnB2wYGzwNA/iFIiyQicufJjQw0HSnS0d7VSzSS0YWhUgJizg2iXK0DSF+SukjmmMiHW
	0b2iRgTxx2Iv3gOSiD26gS4Df/iApSMaVKbDllq6KqHQvoq2kB/da9bPpZspBSJyxutvMj199H8/p
	463pV8VOVZ5wbteRmztHBwowNO84fLRu6elU4ZU+tTVIRqusC5vJOrfe5i7BO82Led2Rv8rTnaZRW
	E18wkegw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7F-0000000Cu6s-21n3;
	Wed, 16 Dec 2026 08:12:01 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk74-0000000Ctqo-2DnQ
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:52 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso10169845e9.2
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408708; x=1798013508; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
        b=tQyDVFRBPgTH3mmKtDO1ltZ1miTs7eMXWsW2/nFWbRHPk1IXYrCb304SxP15vgEqDd
         cP8bVKY/XUhoIHrnq3VuMQebxKj+xRtD43+VwfZW1wZPsZqOFjWXQOfpUAqZlDn/LOr7
         fpL1s3a5GL8qRWBGOFt0z1Tl11u5M6lZVa9DSPNiXvjPQoqrlRbjb6i14WMfmS1qbIYk
         sGaOuUTTEqbQq75AnbA5iljPjGInx9bwCIlPEQ8JE4Ur+6/fmLG10HRFYq3b/ONEqm/i
         SphOpaxtqpbHAdjKHima7TTd9PXBrtx2m0dVzF5uY6wu8U58THmOji9QHuIzenKDT6zP
         zXEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408708; x=1798013508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
        b=1S3i+otaNMGsBgjoXmL4hz2UYxwf+HIVXBzxxIQyvlna9fJ05fTPW1D0KMJZmAKfZL
         KdXXGuIW4BlKTAslsX7RlSZaWGd9y58VS4oiw3IIyBptN4nlPsSlxa9frVCKftUGVmcE
         kW2loTbVDznGQ0ClxEjjmOzL/PwFKcoGg9eSJhUklFMqDhzU2E24fa7pV9bJViy+Hq4C
         BzTGmvM0lM4va1Y2gUtryQ0qBk2aVXAjA1Ic1tENiKTgIwS66m17bElZIGlW2VLWYasZ
         R5RNBqYmOYtWa492UoZpyZH9jGFvWQ0mnwCe5PBpJWMgOuKG18N7G2Uxi0b/Uo8f/s20
         QC5w==
X-Forwarded-Encrypted: i=1; AL+hErEZkDRxQctL+RTaQdR5Vn/6VZ8u9Bg4jeve6DwOxk6eGuns63Pvahxch1C9crzqqr1dYe+0V/uuWgXIQgiZ7Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFKN7X4nGp6aQLiSk/0jNllatHT1OWHs/6j6m+3QJfmUay52HA1
	r4AO94bj5S4wmwm1fiLVMhTPd8IJdZek9lv5aqsEhmV52w5rquYW8cyj
X-Gm-Gg: AZFdTZe+hUXswxTNN/KRjOasJVU0DUromCweKSQ9gic9N/yteO4x+08wnvsReyCKcuh
	XaL+nUZt5YwgIUSuQPKaMytkfTUOg2rctWsvEbJ0IWfd3n7y/JKB99Kl81jjAXWI0tsO4uiokUL
	if1sLiogC9opgvfUQGsZx4ZfXaXd+8rTJBiEqCUbZL7RVK2LDEnVPL9uBMBFu0IiCTpuIAxbqqp
	cAjC+ai4GnHvu8XxIP2jAsH3fPz4jxufGF14ugUnETMQRlnQ9d5BvaGpyEY9vCnPnQdn+M5Nazg
	f7gU4+unutCeV3VaBss8h0wahC4FyUyiDizxYYbftLMIywDCMA9OmWfxKPEcqAA5Q9cBUMVW8As
	yzDBygPQ4m+6mmZVuwTywSYvpPBLfVaRtjFi8J5ADwRuClkwrtvDJ0KZV6NnhBGmt4/T2nZuOCZ
	EYfjmtwOhNcPo8lzrxdqvlR6TmBUhDdOyDlWDrTD8lHngpBx69SIISyPDS+5KC1TR040qrR42Fi
	mVUrE9vEC64yqI13YkvBIpNEphDIYMXHnStKhDugbjQgzAoHkbvlrX+N+e3BAvtBHKcwHlVF6v8
	w1IN5myDqNy1eE3v3p0cYbTi/A4LPzayGm2sL/iwuq6mQLrSAnnrdHGFoIFAWsZSwzQHce7DtsX
	r5vj9wT3+9gOiV03WaoJM
X-Received: by 2002:a05:600c:4ece:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd92c72b01mr35647245e9.2.1797408708521;
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Wed, 16 Dec 2026 09:11:34 +0100
Message-Id: <20261216081143.2332759-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001150_606459_99E7F136 
X-CRM114-Status: GOOD (  12.18  )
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

From: Midgy BALON <midgy971@gmail.com>

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index c366f9cd1..9d618b91c 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -601,7 +601,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
