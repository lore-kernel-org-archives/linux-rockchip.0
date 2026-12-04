Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762C8606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 17:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OfweQC9l;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=FQGFLYkm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P0xI08FDLhsj/GHBQZizAwXCJ9gurn23hImPrHXHkvk=; b=OfweQC9lRDCL7f1amZvR6KmwhT
	hfAmbt4xsQyY1Yp9EjGLircBwVquH0Rihqq8/3GgfkRoov/0ltRTsIRapYxlQXDEispRI0FI5eHkY
	KDH8a5Q/XjxVSGUAxxEeYCrMVr9B2aop7aS9jB5zCWAtVTAwMhVBUEAQlqgj+Yb80dCv+2ejhrIK6
	/NlvQJaMgEkq9mUJT/VJMWtHNG7svvmc+77WiMnHLwHyNHonH6KxpxYFkDWUG21pspkvbCJfOXnZG
	2A5GwUWDDoVAXKX3wwu2DA7anEpZCQjK3qBfMu5Ewp7FJ/ZTlp6QXFGwKWkzeJNE8qI/GR7G+bZ0+
	1HQtA1fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXH8-000000015MI-1sWY;
	Fri, 04 Dec 2026 17:40:50 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXGr-000000015FK-2Rxj
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 17:40:40 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f04e3bf46dso11214915ad.2
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 09:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796406032; x=1797010832; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rfmyun7YDA3cp3oLOvS63YzGW7WbIR0UYnU0V34ung4=;
        b=FQGFLYkmPQlfG7g4jeLYFgdxaAIVse7gOYwpq6Yhn9SnGJBXV7+kb4rpR9e5mSnlCO
         mM7y3fpqIDH7m0KCGNGiB9htaf6+wjnRq1pzozRUWM15BYObSRu5X6CPeSkrTQw02ABs
         cda3C9TRmu2vmKZEQY+npNyXUObZM8XP8Mh5Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406032; x=1797010832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rfmyun7YDA3cp3oLOvS63YzGW7WbIR0UYnU0V34ung4=;
        b=qspQs/4JLaO4eOkEszPoEa6qbK0HqHNCiFfqNCEYR9lhtvrJIpR5+arzOsNW35zzwb
         pEZ+Uh4O6pbsVysVceJo/zC2oVUZvGMrZaYhqEYCy+Hw0HSOsL1z1KEqBSw1LOZ093b2
         4FXbHRC9geZ1ipQDmvD08O0rS0e8uiQZ5RqyRY5Gxg8Dr4uHs5imJgIsB0JLILjVFwfU
         0PaRA3FJ2u7bazASn0bWiRIRq60SVO9Whfa9RczO1/Geh9AxDHKK/u/CWLsKGUnnUdrC
         n8xlHsvAmpEdogrvUN+tLaV1Ed70l0c+eWODBMMWDUxr7dGrbPdwNp8Eyxb2suXAonJO
         t8IA==
X-Forwarded-Encrypted: i=1; AL+hErEdBIAfKqskxfOwqCYRdys+uKuZ+ncta1Wxe9a0YuEg6t9sxn5pzqjooU/5dK/X14ZQ8nOzFTpftZuVG6PDgw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEDcNM33CdB7V8G/IY01db2IRld7GgZiqSUU99HJ5FGmq3I4+NP
	+aBcEtYC9RDDAHj1Ef6wXogu0HL2PWH86jn8WZgPjkf/4MSzvKyxygVH6gYYPs6wYIA=
X-Gm-Gg: AZFdTZcEZzbpCSA+ouRBjYdcXWJ8xU44N/G6cRRYt5OL41jP2hjPI1VcqnYw51aq0eZ
	ZTjAhhem2fQQ0GvyhpVqmWglfDYs7KvyZFos4pCWjiBGRX0ZeQGb6T0/0aOhpjCV79E+JOrse/H
	QifqXOe3CqgUsa7bu6fMrlUbopAZfaOS/cEzLQ05XbCDgwQjx11/TzUt6PoXDu93tb3o19z69WZ
	wLiFYwjr4TcnYuEuXll3IM5AH1B64VE7reyfvZu6mqgFwoudVgQ1s+GqHRyvnmModXHIa5ufduw
	DL8KgJ6a4LqdYHdxNczoJxdd8RoCrS08ZEuKlsHK7joBe7AAu1VKkEMN3JrzKrMUMybYWBwZTLr
	5hMkENTvxrOKtdLzPhum7ERsryBXg9Te7QmgUFENzgQnPX3EH7U71AXpE3eXkhq2WXl3qFEcuF1
	MVsuOP4fHap8ELm3Ze914IF/lFbhiBnpknzGR+Qtdw+3GdIeypWm6Lcfz8iGTz3QnZrk3UDOYIp
	ibjIB6zVA8RdrsfFFtz322KUoQeJVa6OAAY2+JdVDRTe1OSH1GoJzTTak1F+c45ZLHO+i5kvK5t
	dGElcRwsa5O0QUxWBPaFflM+Egx/wPMsWo6vzNVDIloy3UD5lbQCj8vD9PjZaDzdYY0X2/Bze0x
	cn0ks7ybXBpbclgkPzSzd5ilgKV3+LG0CyA==
X-Received: by 2002:a17:90b:224e:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b5e063ee1amr2398872a91.19.1796406032419;
        Fri, 04 Dec 2026 09:40:32 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:40:32 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] accel/rocket: Skip CPU cache sync when prep_bo wait fails
Date: Sat,  5 Dec 2026 02:40:08 +0900
Message-ID: <20261204174009.274509-3-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_094038_831407_43A222B4 
X-CRM114-Status: GOOD (  12.21  )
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

rocket_ioctl_prep_bo() calls dma_sync_sgtable_for_cpu() unconditionally,
even when dma_resv_wait_timeout() fails with -ETIMEDOUT, -EBUSY, or
-ERESTARTSYS.

When the wait fails, the job may still be running and the device still
owns the buffer, so it must not be synced for CPU access. The caller
gets an error and cannot use the buffer anyway.

Only sync the buffer for CPU access when the wait succeeds.

Fixes: 525ad89dd904 ("accel/rocket: Add IOCTLs for synchronizing memory accesses")
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_gem.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index c50b685bf6df..2fdf9cf6548b 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -167,9 +167,11 @@ int rocket_ioctl_prep_bo(struct drm_device *dev, void *data, struct drm_file *fi
 	else if (ret > 0)
 		ret = 0;
 
-	shmem_obj = &to_rocket_bo(gem_obj)->base;
-
-	dma_sync_sgtable_for_cpu(dev->dev, shmem_obj->sgt, DMA_BIDIRECTIONAL);
+	if (!ret) {
+		shmem_obj = &to_rocket_bo(gem_obj)->base;
+		dma_sync_sgtable_for_cpu(dev->dev, shmem_obj->sgt,
+					 DMA_BIDIRECTIONAL);
+	}
 
 	drm_gem_object_put(gem_obj);
 
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
