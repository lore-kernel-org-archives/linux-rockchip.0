Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F12606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 17:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LEzMlVXG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=koQq/uCw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gBTMSLjxGdrptHcDWZ0GHRK1bybiMgJYsuru1MmmgOI=; b=LEzMlVXGSdrQ3R2pdebjfJNQLt
	Qd9oBShD+Pb4/eO+J+eT728SzOlZhEAFwMtcxJESl5Ua9jWeEboM5BR0q7a/nWY8ts9vYFrgpJEeb
	m/r0S9ui1VDnzJ8wVP1OyZ8pp/OGpVtB79vSs93it6NH1t9DUbPqrJ+nlmPMLj43ZYYlJEbEulDTQ
	6/u09Q73lHaT2zzWBy2yp5PgrJ54npLoo2tfKgNulGrfxQxvVAu3/NyWgduUKTe8BKfeLW6U95xV5
	zn/ulyx0ffC9ft57o4xCERz2mnO1HZPdbYUDtLv7WWg3LPxnoL9iihv6xaUGZ58s2o9zhAb7/y9pu
	zW1Pj8Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXGz-000000015IO-08F2;
	Fri, 04 Dec 2026 17:40:41 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXGp-000000015Eu-0GZt
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 17:40:39 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso648933b3a.3
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 09:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796406030; x=1797010830; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6PSF4tJuzmn0rh1shUo7H0o0GSYQHDPJknqHbZkKkSA=;
        b=koQq/uCwuUEpdaIZGZ1p6aNV1yV3W+YqejwKrhFS4lyBSU869jdKzZEBbVvcJllTMN
         LoWc8Of4tpB5bI7K4rb7jF1YUQ+rjq5gswdZQci+YGeB8ZqcFrR+1orRQxuNhiJRYMHo
         Imv6vXwhiFhuH007mLzARLVCM74J5KBVuzf2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406030; x=1797010830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6PSF4tJuzmn0rh1shUo7H0o0GSYQHDPJknqHbZkKkSA=;
        b=vSORuoj9C6r3bBKCSyd6jUkKc03wG2HWmnhEISvyUPZIPAzYvo9YimWMfSn6OVFmat
         xOdjm4h3rykOLAxn/3/ymmxl4O9NIU3MGuIHXYRUPfwvHM8gciB2ZKyiHQPA1YL2P0Mp
         VpzjWYMJ68/vBj46x/QIeZAR4Kb4rfrYTXjoXwC/Z/MhVJrxk3FKuN8EhRnq5wp2e6R8
         EGu/py0NdOfAUEJAmIjOcJjCC21zj8h6NA/YYhu/UfibrpWLp0rG4nLwnX6JXvl9eafT
         Sj0h9BlRy+RyIpcl4vkJn7fp//LCP9Rc4Ert0RliTOkPs10Ps+jn3hous+CK+UGkDw+e
         fHrw==
X-Forwarded-Encrypted: i=1; AL+hErGRh7A65n3Dx3IB2lp3d1rHRrjTro7ibBdJCih6htaILbKK4GpLaGQUsmgNybM4nhBIo3fGrcLMnMv3ZQBnEQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9kT8K2PDwE/OnS2XQz+8NnUkQb+8vbVBzX/rXPOhsokUOTqIVr
	++sq40IJXVvVVUrIp20qMrRDjdjYPp+RbgTKzBuI4aGQZVC39Kg9SKvhYErOx5Xive4=
X-Gm-Gg: AZFdTZd1IIR7TvazSM1Fpn0cLbdrRoZynb+Bo4Hc3lCSx9PBQbOSyln7bfvL1KlI+1P
	bP5xsGVYtPetr5+k38m0MCWzBQnccyMhuG6aiDXB3C+LYWm6UU5tlAMXYGf54BDdzkUEm1IciR9
	gD2Ypgo+QKOZfprnlB5cCSiIKUZNHVA076qml/PdIpelQaacWGazrar24kurmngmXe+e49NwNGC
	++1ubIyoN8hD1Ub8ABmLvexzI/xmF542y0e+4jfK88C9k/JFfjIrRsC0wQAKIaln6ghKzvGaEOr
	25sPjZbzvxCl5qmc2hBccd05uTFEsl7Dpb0uCKFVVcoax4dvJeppsQuWuC7imhUFdOdWX0QhL4j
	XYU8SAo7qPpV326e6lXZIfiKLHKAqR0lj8HzbeyOpZHGfY3hfwprIXBJyMQlRuYRnYCPbpEGpyE
	0ePbhQISrcC09LnhWYyhk14iUre3BRKGb6EtRaxwkBA8UN6IIGmU2oFnShyqrxt0hrxtrEUeU5z
	BEw51Lj4JWTAdCBJ6ej7TLP37IjJxznKL7QejiFldRtNqWv5NQNmaw4Exad5kmPyzGcH6An74i4
	Qfu8r0TFVZy6o8Hg9lPovRKomQpJyi6P5sQP4oTQvfjp7XSq6ZJidMMe0BCgimu87dsJhQ/O7Lw
	Sj2TfuwoRLeNX
X-Received: by 2002:a05:6a00:2d0b:b0:893:1336:4816 with SMTP id d2e1a72fcca58-8de2ebaf3d3mr2884908b3a.57.1796406030068;
        Fri, 04 Dec 2026 09:40:30 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:40:29 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] accel/rocket: Fix iommu_map_sgtable() return handling in create_bo
Date: Sat,  5 Dec 2026 02:40:07 +0900
Message-ID: <20261204174009.274509-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_094038_400554_088C4000 
X-CRM114-Status: GOOD (  15.63  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iommu_map_sgtable() returns ssize_t, not int. Storing its return value
in int ret truncates any mapping of 2 GiB or larger (reachable via the
__u32 args->size) to a negative value. The error path then removes the
drm_mm node without calling iommu_unmap(), leaking the IOMMU mapping and
causing subsequent allocations at the same IOVA to fail.

In addition, if iommu_map_sgtable() ever returns a short mapping, the
error path fails to unmap the already mapped range, and the drm_mm node
was sized from the unaligned args->size rather than gem_obj->size.

Store the return value of iommu_map_sgtable() in ssize_t, size the
drm_mm node from gem_obj->size, propagate negative errors directly, and
unmap partial mappings before returning -ENOMEM.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_gem.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e0f1..c50b685bf6df 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -66,6 +66,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
 	struct sg_table *sgt;
+	ssize_t mapped;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -77,7 +78,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	vm = rocket_vm_get(rocket_priv);
 	rkt_obj->vm = vm;
-	rkt_obj->size = args->size;
+	rkt_obj->size = gem_obj->size;
 	rkt_obj->offset = 0;
 
 	sgt = drm_gem_shmem_get_pages_sgt(shmem_obj);
@@ -94,19 +95,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
-	if (ret < 0 || ret < args->size) {
-		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
-			ret, args->size);
+	mapped = iommu_map_sgtable(vm->domain,
+				   rkt_obj->mm.start,
+				   shmem_obj->sgt,
+				   IOMMU_READ | IOMMU_WRITE);
+	if (mapped < 0) {
+		drm_err(dev, "failed to map buffer: err=%zd request_size=%zu\n",
+			mapped, gem_obj->size);
+		ret = mapped;
+		goto err_remove_node;
+	}
+	if ((size_t)mapped < gem_obj->size) {
+		drm_err(dev, "failed to map buffer: size=%zd request_size=%zu\n",
+			mapped, gem_obj->size);
+		if (mapped)
+			iommu_unmap(vm->domain, rkt_obj->mm.start, mapped);
 		ret = -ENOMEM;
 		goto err_remove_node;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
-	rkt_obj->size = ret;
+	rkt_obj->size = mapped;
 	args->offset = drm_vma_node_offset_addr(&gem_obj->vma_node);
 	args->dma_address = rkt_obj->mm.start;
 
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
