Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D1C606A33C
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vUFKqfuZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Ja7WTW+R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vi2mAp8K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wsqiaIVEXGsAMSuOhHHIcMi871P6dddOKVI59INFRdg=; b=vUFKqfuZ/tMHnFnJ9lPir3GZbK
	3RgGeeNZMEqQ2NfmZjhiu1hbDF7fqyVIL6yQGvmXhNBCo6uTiPZ/NUJpcvVvzuMM/fh/Do9zYNKku
	uFV1TQMBp5qi1vrJaVaHiRcOhydfxFUqBIIsQ+JDlvKISaD0xglY3DYv7NsFeJmV6Tvg3SnNtq+G6
	LFTRkjjt+qDMFqNcf4ZNbHchE9ZH6shhwzucz2foiI4Vs09kPfxysVUtBD0RNYVy4wNx8bXtAu4Re
	uv2nBG/lP21zsAtR9neuh5mugEqSpjPb0RvdRx8VNl5wBqw1QQyqZQqMB/3MGjYq3BhqHvN/jjeya
	HMlMWKVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0x-0000000ADPP-2uwj;
	Tue, 15 Dec 2026 10:44:11 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0g-0000000ACjl-2SKr
	for linux-rockchip@bombadil.infradead.org;
	Tue, 15 Dec 2026 10:43:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=; b=Ja7WTW+RVhlbMDpwgnykbrSv89
	AoSW1stjGOweiaf5MylkMHkigYhg3N1yN+xY7OVjvOhtCgSXVmcvGSgXPZS4wFFrJht6sdtFhtTuq
	VdiResmvV7BQdjYkNAucZfcuE27cgGJ9VKgLGSjKg13qp8Rrvs+n9rfWSz70Bw7cXh+jmS4DVvfOu
	BK+gxfhmiPgjH0WqJGKgddmzH1z0PGjydSKGMGVyVHeYQAb0phx9lBXlDU0vbGnvBR3qWJuhAlWDE
	enWcCMAWbb5lY7d1vkRIHBMpitRiC7YG8RD/tpzMLG9PVEiUNx/rG/w+oXQyYIZASNU+MZQ0ZErFF
	0iShzYUA==;
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0Y-00000005VYV-0U4D
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:51 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so361260f8f.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331423; x=1797936223; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
        b=Vi2mAp8KZ6F2joXul6tz2SJ+o7PTacLoHXdFImXAR92f7DMkP6nkjEV3FphrXzWycR
         giV1k2uY35xzMlXNFYYLKgbf/092AU282d44OExTgefQPw6LTV+0Mka7+PJvgRrAgs5q
         ZzhjNBJ/b4YaVDynZ2Dt/pQFK5vtNLZN/z4Ag396ACevrZPMmJXTzjZf0sF82/lQEC1k
         7+zhRKiG0Qt7tj6hR0c1xhJmuLCiSGmYCccqaSNvZ8XBjjPBoA5z+TZCWGPzamLnR6WB
         OewA/LQr1uS3cpmfW9TMakfVpqA/yDG3Te+CPkrDzNPqY6ympfigj8ocBkvvdZQHIhK5
         B01w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331423; x=1797936223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
        b=BtANzB9JpmiYetrhhrUURPYO5LVRetBqwnLIPqwXUvCseSWkufXhmmi3luZBRExiHB
         ZOUf2PrqxOhpfLCBTxut8cbwGAF/bFShJV74JUHYxnf+WJ4dX4e/t7q3cZPlyqbrimq0
         yO+kLKZ7Gnc7Vg82/P8UaTfEBYWqYcl4kcQk+6Li0Z5NvZ4HuKxgmGF+FAqPyzLtfZIo
         nTRdq+xO9RZDMjmEGHsvgbXF5X+r2xVrqPK9y4fhpFxkLz31Y9qTKbLS3poqbdS2GZqM
         DLkxK+u39+Q2R1de8pKIRb8H68vrJLJYny7iyZ8B4+2mI+ZELl2AjeNOMbIQNYM0jrce
         +NjQ==
X-Forwarded-Encrypted: i=1; AL+hErEzGegLFRq1kjz2dfjY2lv48Rnn81hsl5lMw3SpXDfXpa+jvdTmssioO+2dpM6NzeEAktykjgp22aOmwN0cIA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFieZ0kCv/n/84zN6hVzJosB1qRg0gyWxWMnFW7CqneB6YVNCSk
	LFVv4tgpmynSFPGjgq0uu3pIA9BKBFVP2HWIw+ZH1H7vCqd2IHOiveqO8oOwaiEx
X-Gm-Gg: AZFdTZfvQOEgkwNnQyWdnhaNT/OGkpL6UfRq9oBFOFjYskEZd6m1odZGGN70tonQUKi
	NLa8NdJPmr6o6HYYZe1ujNnKO/50JmvqaO4SmtzPOFDJpvD6jlykSUuOYr0PG2JnDV/odsY+Jj0
	vvvWb/B4WvVn7+HBD5VI+3kfnl6p/kobUuGmFcTqCTRA5MGgBUOmoJOhWOrPro/G/WjSF03PRQc
	vRUMQjIjxRiuVWWx4vA7X5S4kjvc2Nnp2pu85aeFu86/Dn1w2PlOOzaS9fDVNCvInpohU3Mv7Rr
	7rfAm0F/McecRlO+bBw3L75kGZwI1BsZ4bvP9YPyK1zKiXYiumVdFfC0bBTWP7hC8W46jdlzuQ1
	3zvBZG2fOvQYjhtjYKaXVjdLVs0BGsZgaEhTyJvGdUR/DK8sZEbikUrAN1hWCHefE+N8FswCCjl
	jIftpXLv6WlDtGoe1xcRHtRfZiLT0xZloiOuYF/eWt+zTNbyuxo7X6dmho06AczMvSuVVFszK+1
	dsiduEGWPOxMlnioz15+sfD0vL4+LNv9wCx0CBa/QWZMWc+QsUu9Z8W2RvlBK+0YC8mZ5acLDaT
	il/C242fBNnBRzBs7IRYFbAuTRgiB3/DsM1ybswaOs0Si5Qdjb5fZXkLUt7e/9s1NOAMq82pUJc
	=
X-Received: by 2002:a05:6000:2c13:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4e5587fc6cbmr16360826f8f.35.1797331423520;
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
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
Subject: [PATCH 13/15] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Tue, 15 Dec 2026 11:43:30 +0100
Message-Id: <20261215104332.1959585-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104350_411252_6DC32582 
X-CRM114-Status: GOOD (  12.77  )
X-Spam-Score: 0.1 (/)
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

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to GFP_DMA32 when
the SoC's dma_bits is 32.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..3a81ebf09 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,6 +6,8 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
+#include <linux/pagemap.h>
 #include <linux/iommu.h>
 
 #include "rocket_drv.h"
@@ -72,6 +74,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.
+	 */
+	if (to_rocket_device(dev)->cores[0].soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+
+		mapping_set_gfp_mask(mapping,
+			(mapping_gfp_mask(mapping) &
+			 ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
