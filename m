Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB8B606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 13:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4LsHCWML;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dDZDeQv+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GdCGDXZuJaQirESs4prajDYeoSUCs/1cL4jgQ5TYeVY=; b=4LsHCWMLkbYHlCMpev/dKR2sjr
	L2nvwmMZeF31rifQzxRhQQ6PiQwzSHE6+5zPkXOcr+NK84Tw4FpQZbi/IZcVRUyl1cXKQAQA7Uafr
	8+SYRY6y8IvSMDiC58FCtRBBrrLYmZ+3tEpZUlLvu9G7oklTW30pN1ob4juKQfq7J1AZOSVlXJ+ke
	Yqtkqc4Io3/iKmmN0l6gHY01HU/yJ2+bclYARG2klhRz4D/wctj5fZBe1yzM3O+FD2hM6QUUdwIg9
	FiLBoC1gOUThpJVLxsl3E48PjrcAAbcG/96y3XHhJAekAZ26BTXmYHb6RIs3bpyVFBBLfyOJtYw8i
	7sGJCKIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNmM-00000008EGL-1zH3;
	Tue, 01 Dec 2026 13:20:18 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNmG-00000008E95-31Gn
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 13:20:14 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1A6F4152B;
	Tue,  1 Dec 2026 05:20:09 -0800 (PST)
Received: from e121345-lin.cambridge.arm.com (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 05A7B3F7D8;
	Tue,  1 Dec 2026 05:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796131211; bh=PFwqVI2gDqItXXnU1J6oOFpXMM81TqYdJsWcoIHBJ/E=;
	h=From:To:Cc:Subject:Date:From;
	b=dDZDeQv+kWZSXl77yEveQ8kdhqYbb4+iTdsybTWVHgRkh2C4M6uniOvwPMH9kAVYM
	 6L7ehv1r0Ao/jfu4GBIDPL2FxyU07zdaUYxqvcbCECe2S9AfJeI3Vhpm4GolF1BgJn
	 clyNkAQImZbp7sikW3z8Y2rJKxceF9tehBk4H9b0=
From: Robin Murphy <robin.murphy@arm.com>
To: joro@8bytes.org,
	will@kernel.org
Cc: heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org
Subject: [PATCH v2] iommu/rockchip: Clarify of_xlate
Date: Tue,  1 Dec 2026 13:16:03 +0000
Message-ID: <ff3f2a5137ae91b5519ffef242837cc7a8abf87c.1796130963.git.robin.murphy@arm.com>
X-Mailer: git-send-email 2.54.0.dirty
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_052013_097603_F0FDF5F9 
X-CRM114-Status: GOOD (  12.02  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Technically "leaking" a reference on a platform device which will never
be freed anyway, and only under catastrophic OOM conditions, is entirely
a non-issue. But the number of attempts to "fix" it with additional
pointless checks is getting tiresome (and only made worse by LLMs...),
so let's just hoist the refcount drop up to avoid the offending pattern,
and add a comment on the general of_xlate flow for clarity.

Signed-off-by: Robin Murphy <robin.murphy@arm.com>
---

v2: Rebase for devm_kzalloc_obj conversion - turns out one should really
pay attention before writing patches on a branch that was left in the
middle of a rebase from yesterday...

 drivers/iommu/rockchip-iommu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142a..f7dc97e64e52 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1184,7 +1184,13 @@ static int rk_iommu_of_xlate(struct device *dev,
 	struct platform_device *iommu_dev;
 	struct rk_iommudata *data;
 
+	/*
+	 * If we're here at all it's because args->np matched what we passed to
+	 * iommu_device_register(), so iommu_dev is by definition valid and
+	 * referenced already since this driver is currently bound to it!
+	 */
 	iommu_dev = of_find_device_by_node(args->np);
+	platform_device_put(iommu_dev);
 
 	data = devm_kzalloc_obj(&iommu_dev->dev, *data);
 	if (!data)
@@ -1193,8 +1199,6 @@ static int rk_iommu_of_xlate(struct device *dev,
 	data->iommu = platform_get_drvdata(iommu_dev);
 	dev_iommu_priv_set(dev, data);
 
-	platform_device_put(iommu_dev);
-
 	return 0;
 }
 
-- 
2.54.0.dirty


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
