Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2D7606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 07:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VGftBaW+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=FHIeevIs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Subject:Cc:To:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PEca+KOI1SlWCNO4MsmTGqIPY54LQYB5NXd+f+vnqYY=; b=VGftBaW+m6EGUNpEs9CQgYH1uX
	y0CEdgceXshLra6jwi49Zv8BZxuzDmmou5TV6OxpqjBYMDeDcKr6/db18C/PceGImToCMr5ESq0Yl
	k6X4wL3KHvDRrkYWxCS9mPGECEz7w1P0yYDv3s7Yk3DDWXhIKx6uoUm9mheQewYl87MmXorDqghQa
	omNkm8c2iASbzf1ZpSwvWdb7zj7Qy0klLYoFh2I/sfaQPfRbFp4YCl3Axs/gsuN2WB4rW/yJzoTgW
	DrpG2XXoHSFpK0oS+lkEc5BhgjeD2Jz8fslRwhiWsWZ0roTbOLuRN1zt1hdgJlQCDy4jAgNFDJhwP
	29EbEk3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4lV-00000001jEO-0Byl;
	Mon, 28 Dec 2026 07:03:29 +0000
Received: from out162-62-57-210.mail.qq.com ([162.62.57.210])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4lQ-00000001jDV-2Fyl
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 07:03:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798441394; bh=SiGZqqQ0PnECZuV02sp3rxFGtXdRSUYE7vBZS1u9KyY=;
	h=From:To:Cc:Subject:Date;
	b=FHIeevIsTCqr9xx4ttG4bWEieGLcYc1ZKVk4Mm2u5tjlqCc9RcLpeDvm4qouo1SqE
	 OXIMOlRFAkO+tMi78JgW3Yi0SNKoN7Y5bU92SKfAijQaxjihCJ+G5Ww+acIrTbj9kX
	 CTMT2wTx8FIUP/ui9grahBoz/zGIJljiRu9HcaTk=
Received: from LAPTOP-CMUBEGLT ([121.249.15.193])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id CC38AE3; Mon, 28 Dec 2026 15:03:12 +0800
X-QQ-mid: xmsmtpt1798441392txnl8jwsd
Message-ID: <tencent_1B2F027D3732F58CF8C6D4145AF075A22C0A@qq.com>
X-QQ-XMAILINFO: OKm+IaUOOLVaneE4Uv6IJjYpyvM7c6WiXrdGGspQ8qZYM4ILsQ/aqfXdpo6ev4
	 faCaE8LvP1YP/nPS64rnNcNWRJ+1/aNvRFYypVjg2ZncU3t1W2FC2bT35INSNh0TWyRGppNlRqqo
	 Dp5b7uLh4Lrnwt32ubfgLx7jCTOimbwccB2Z1v8R80Ip5fNqlr3LzekAgpcLw8FGmYufmEWM8fTi
	 F/AOJMw5Zf9imvdYEjfex/tVsxNfaKcFdvjUBFxu9Gh1XJ2amO7XyUJMYw+myUQk5FpK2aLK6kKc
	 tG2B23JOQ4LMZq1pJmdZCE4xMDlkh5YyiqvD8y4/JeXsHHCkjUrSwS//KFFx62e1PDzBLtBe6yzL
	 UqzjOJszGumu75qsVoURg4XwFWUWpWHyemjRWIzthRJZHKQyTSgntgHizOdPcUvXOQYT9jWM9hrS
	 99E6bxiObErv7mekbVPqknW/QoWvY4nMWXDJZVw8Qw4v9lxX4dJbMCN8xQ5AI6MgDtVQ2VnRpv/l
	 r6m/H6Xkg0vU1u+yEgvW4XxG2qfJ0UMsaS2uf7v3UXncpADVArdng49c/BIcL+nwxiJmQ6gAWymF
	 lvj/lvkn9JRITTbEZsBmQsjLir9urbf1gUvZziZ3mGZGLoEFqMkvh8onuck/B7W1SrAy5lps55k2
	 CuSRnJbY3yABGRMvuZP8zwF20MCeev0REPDYuatAgrqqMpA/XAl1NHQDHORM0ofdBg3+0HV3vST7
	 l8YL+tcwdr+z3eBgQVKHN6e+jOuaI+a7grHSqgavLiVM/14637P5ZWMkjeemOeWJuU9ZIewU+iUw
	 XORSy5IM6OkN75ccWmp1qYhFw0s2P2qkd7f4dliC4QxbGZngyXGPI2CzpVkCg2G+OmiO0mC3UWK4
	 032cHIQ6Ql9+BnO51L/G3U5TA4KJZLiCrzmcj4bey75Ui5L7DVxZgc8k+Ly40ufLpGdoOqGelbzz
	 R097voGuA8puDSYhRN73Cplskf8h50aXcL08841VovI4N2pyY/42YO2hlk3gF3sAqfMfWVgc6azf
	 affWsjmh/drm/72dyPMfqqkH7VQj2XnaB3cGbGCsldd9S/ETGJLmMMQUnr30YA43Mbkp0eovvwhS
	 6iqsOLNX0Ga5e6NCz06l2YPdMsKfSwqIgPDuva
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Xiang Wang <2502644103@qq.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Xiang Wang <2502644103@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] accel/rocket: Fix iommu_map_sgtable() return handling and leak on short map
Date: Mon, 28 Dec 2026 15:03:11 +0800
X-OQ-MSGID: <20261228070311.1284-1-2502644103@qq.com>
X-Mailer: git-send-email 2.54.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230325_105573_31146131 
X-CRM114-Status: GOOD (  12.15  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iommu_map_sgtable() returns ssize_t, but rocket_ioctl_create_bo() stores
the return value in a 32-bit int. Because args->size is __u32, mapping a
buffer of 2 GiB or larger succeeds in iommu_map_sgtable() and returns a
positive ssize_t that truncates to a negative int, causing the driver to
treat a successful mapping as an error and jump to err_remove_node
without calling iommu_unmap(). This leaks the IOMMU page-table mappings
while releasing the IOVA range back to vm->mm.

Similarly, if iommu_map_sgtable() returns a positive mapped size smaller
than args->size, iommu_map_sg() does not unmap it on return, so jumping
to err_remove_node also leaks those mappings.

Store the return value in a ssize_t variable, compare using (size_t)
after checking mapped < 0 to avoid signed/unsigned comparison issues on
32-bit COMPILE_TEST builds, unmap any positive partial mapping before
removing the drm_mm node, and propagate negative error codes from
iommu_map_sgtable().

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Xiang Wang <2502644103@qq.com>
---
Testing notes:
- Build-tested on arm64 (W=1, zero warnings) and 32-bit arm
  (COMPILE_TEST, W=1 with -Wsign-compare, zero warnings in rocket_gem.c).
- Verified boundary cases (mapped == size, 0 < mapped < size,
  mapped < 0, and >= 2 GiB sizes) with a host-side ASan/UBSan model.
- No Rocket hardware available locally for runtime testing.

 drivers/accel/rocket/rocket_gem.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df..2e3a305 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -66,6 +66,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
 	struct sg_table *sgt;
+	ssize_t mapped;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,19 +95,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
-	if (ret < 0 || ret < args->size) {
-		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
-			ret, args->size);
-		ret = -ENOMEM;
+	mapped = iommu_map_sgtable(vm->domain,
+				   rkt_obj->mm.start,
+				   shmem_obj->sgt,
+				   IOMMU_READ | IOMMU_WRITE);
+	if (mapped < 0 || (size_t)mapped < args->size) {
+		drm_err(dev, "failed to map buffer: size=%zd request_size=%u\n",
+			mapped, args->size);
+		if (mapped > 0)
+			iommu_unmap(vm->domain, rkt_obj->mm.start, mapped);
+		ret = mapped < 0 ? mapped : -ENOMEM;
 		goto err_remove_node;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
-	rkt_obj->size = ret;
+	rkt_obj->size = mapped;
 	args->offset = drm_vma_node_offset_addr(&gem_obj->vma_node);
 	args->dma_address = rkt_obj->mm.start;
 
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
