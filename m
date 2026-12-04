Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70314606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 17:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ea04qOdh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=oFAY9bAs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=QlIRR/1R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qMFmERKL7quDjrw8cgcTdpbyy+hIvxyNKFC9Bke8P0U=; b=Ea04qOdh8h9mbfdBNDipvIkG9w
	jxBUip7FSWEMXkpCHseF2KOxzkMNEwce7f4wCsddq0j/B1noHnUfIWKLIEmZieR2+IpCVByW5KF5w
	VYLznUSyjHCFHP5bcRY/aIt51I3YO9NFKBEf/lAqsMLa+iTRo6fhxODh+iW2zQg3wQ1sI7lX2AToR
	uitnNlIhflJWteovQg2R/B5NbWnsl1Y8GJJgpMurlOLtBmnAjAAWXkKP9A4ibxNWIe3hFuYEw0sfg
	v0QkZUrhj0XoR7tIJ28z91aExDHP4D7yPo0o+QS7nq1R4f7mua532Z1B33TWO9ico5cYp3/CgsDr3
	bubNFOfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXGz-000000015Ig-0taC;
	Fri, 04 Dec 2026 17:40:41 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXGy-000000015HU-03Ha
	for linux-rockchip@bombadil.infradead.org;
	Fri, 04 Dec 2026 17:40:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=tpqdnSuB+znhrxcoUMf2zcADv34Ykf58TmOPlqIPuWk=; b=oFAY9bAswfQvEC4Qid8JIjSYU7
	coAEppNarsPKxVqF40XU1OwaABMqwKhw5KTWJ61SoxY3XQi7arK6YbJ18nShgJxJcjzuqlouNkKo8
	NRW8+YKgHbKch2+i1rJyx5I0S79CXYMQ8ofTtmjMDkes1dD431lr9NCFiVHnI0FNV7g/eA5iIFDE9
	rrZqMGnwJUpU+yI9gCbPbiWt9cZwOUgaMzqzMq+kI2oqNYFARIS7qoH6i0RXI2nxpx+HisE2VsSKg
	LvryMCuoOCw7cjK02Z0QYf9waQTXRnAYVW9rn8vHZvovYABh4W8YW1+3eRDsHTBzsgTABeXAi42r/
	Olt8RZOQ==;
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXGv-0000000Edk7-1zNH
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 17:40:38 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso938670b3a.1
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 09:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796406035; x=1797010835; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpqdnSuB+znhrxcoUMf2zcADv34Ykf58TmOPlqIPuWk=;
        b=QlIRR/1RELmX+5SDi8FfM+9NVWpO+KC5vJp2qT0KHUcCSzAeB6Ev2VYSIV/QAcZ8EU
         1G7id8itPEaP4j2n5Q3Ky9p2RRyjktqYjBKAbBbkbkYkIhV0B0+SEXhHLA2SPclHcZJo
         pfU83vJQMUAng73u0Fig2co9UWuBqaWw5OuSA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406035; x=1797010835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tpqdnSuB+znhrxcoUMf2zcADv34Ykf58TmOPlqIPuWk=;
        b=ZBR+OIZGOXa2/GzFMyu87BCkrl+kE8XuifCMIxOTsdj/yO5LnzpNFGQFNJLII5flEE
         wqmsLX0o0cBnlnYSwVIyqCgRSeSU2nOGfnV6lm4AKLw5mF7Dm4Uz0Wp/h5MM0sCD+6sB
         Gf9L/8iyhg4HkMc1DMxJ/JyEtzG9hXLilABIPnvsUq7NnOfFw0rIsNUI1Ek5ynbpJGK6
         hUv6nsJenBjOZKrSiLQYVEbUyA31ZJ2YzzX2YBb1eClrRr+eNuzfttcwiuLQg7bCfgmN
         RM9A6XbRV11oa5CAlgQynM0aY4RVzlniRzhTcIUuOuhtMusfoh7hiTTPgQT1IpafjXHz
         65ng==
X-Forwarded-Encrypted: i=1; AL+hErHJZyOIxduTk0OGcbR/+r1OPSxGMt1KRBNINJxX4jjgpyfgWCTT+i/Uv1Wl2VGwIpUxSshtf0GCocT2GdJOHg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+U9zXYdJsJn38+m34bki/3R1VvJSeVLXt1I6bcg5Pc4kevKCi5
	gWS5WFDVh/RaQtXx6zShJHma8t6HdDDg1pFXMoQxEULL1rOHVk/dqK874kyxwi1vwSw=
X-Gm-Gg: AZFdTZdjWxpM+O8VBvRN9Y+21wQaM0MyG3WDoHct/Hh9rQoVeciWYWUj3aku7idRyTa
	KkkAf8fxgLb4LSZiNHE6dEbcqXXakFg6Hm3TjZ28Xhr1N0F44BkBo8KYDM4EmVMLzUjOqFSxNmP
	wVtALWMjKjqJr6g/DHfTeGedcp/cxCMSm2BYcrlzK9G7q+HccE4Od7zx/JKEJbMER/VfXP4RfY0
	f3ScXWTYniUyrDu/LKGrrFHjGAtLhIsI/R0skU1RK0we6DAMnrHa4acv/FMG/uOEGfSwMQRREHO
	Vq9T+ca++6jgCW7Z34jb8Sfm/c0fJBkrUKCWzc9FKVY0vBuaru9EstNnxGtbS44cSjkYDCjOC8z
	Ufc829YXHGuuv4/PWZ6WSbS8H5fbRbtYstLgsdLwMXgVkE3E3YPRYfa5G0/f9ksuezmoim0eHxe
	4j3J2w/R3kqURBybhQJXzPIhNVyQ1h5zscTjxauHF8xsi45V5FADSP/mSu8hKFOQlGarRaQG4QC
	pSg7X7gGVXxGz7oNA3Sa3KJGuRX/5BEUeco12m28yC2+u1Sl/dDZn60KwzNYq58JsdLZi+iWl+G
	oRtY52IBeuw4mLZBmTv3gEZyIM/1NAFyMJ98WY94xoHUYLNmcEZTQ2ZiSyfROKcmthOWj4OoxfJ
	9M9SKjCTsgEfy
X-Received: by 2002:a05:6a00:3020:b0:8a0:2cfd:87cb with SMTP id d2e1a72fcca58-8de2da10397mr2765416b3a.43.1796406034737;
        Fri, 04 Dec 2026 09:40:34 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:40:34 -0800 (PST)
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
Subject: [PATCH v2 3/3] accel/rocket: Wait for read fences in rocket_ioctl_prep_bo()
Date: Sat,  5 Dec 2026 02:40:09 +0900
Message-ID: <20261204174009.274509-4-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_174037_385345_2CFFEF1E 
X-CRM114-Status: GOOD (  11.88  )
X-Spam-Score: -0.2 (/)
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

DRM_IOCTL_ROCKET_PREP_BO begins CPU ownership of a BO and has no
read/write direction flag: userspace calls it before reading an output
buffer as well as before overwriting an input buffer for reuse.

Since commit 4d8cb7be620e ("accel/rocket: publish read fences for input
buffers"), in-flight jobs attach DMA_RESV_USAGE_READ fences to their
input BOs. Waiting only for DMA_RESV_USAGE_WRITE therefore returns
immediately while an NPU job is still reading the buffer.

Wait for DMA_RESV_USAGE_READ so PREP_BO waits for both write and read
fences before transferring ownership back to the CPU.

Fixes: 4d8cb7be620e ("accel/rocket: publish read fences for input buffers")
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_gem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 2fdf9cf6548b..586b7230872d 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -161,7 +161,7 @@ int rocket_ioctl_prep_bo(struct drm_device *dev, void *data, struct drm_file *fi
 	if (!gem_obj)
 		return -ENOENT;
 
-	ret = dma_resv_wait_timeout(gem_obj->resv, DMA_RESV_USAGE_WRITE, true, timeout);
+	ret = dma_resv_wait_timeout(gem_obj->resv, DMA_RESV_USAGE_READ, true, timeout);
 	if (!ret)
 		ret = timeout ? -ETIMEDOUT : -EBUSY;
 	else if (ret > 0)
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
