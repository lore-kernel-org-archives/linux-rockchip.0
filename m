Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC4B606A6A9
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qRnmCDeN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MD/gyE1B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4BuV+RJvspBwxBDtzWQZBxal0e1Mom4f+cSshLdTlK4=; b=qRnmCDeNn7YGWqrhe58EyBnMZp
	0qtuCLlnSSj18ingONErjeAS8KBwxeZoZiGVTuGpm0oTTXevBre+CUlaVn2hNGX32yaBmBbOYZvKB
	ihJkgo6QYRgAEoK3fAdAa/pP5wPdbX+tFWmFU4Ey6wxREEmTXJBBAjD6m0NyvhGDSQKP89U2zBbqO
	Ht3WDkdveJxx4B/1S/Q6LvU4iAJfp3vQF7DRF8nRVahE/WKHYkJtZwCdwhiVlLmpYWGpCYwNG1oMl
	okC7a1aYEAqEECJBncC1Nh2RJN3tMZT/6USrr7xLizhR5UsFpxIPvoqJrOIu3kGB5OyDpKz5BLVUI
	mEQHjpmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc13-00000007tBL-17F2;
	Mon, 21 Dec 2026 11:57:21 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0p-00000007sns-4780
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:09 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so4471435e9.3
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854226; x=1798459026; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=MD/gyE1B4CaGtcPSN2ejmXUORjnc3m0gdYStZygRr17t8rdFjmynH3o+SfQU5/XPYt
         gbhPCdyE9+5Jb2CFnE4qFgjwfx+pto1uL7mymuiw3M+/3bTSYvlHQioNkMrMXZoROFhU
         VJPX6RUGLXpe09xgfBVweMYvu6mzL7WFwmpwDCOkzmmIStIMcqHHFbBHUX05ipOFSYz5
         wi2d4YATx7mabWzjQUUmaqStnaGyHm/9rofb9srYmhBbNtjy56qFd5RMiuRbNHZfro0c
         fMqL1Svfjc/SshO2zqBFbfxBWLOXJaBw+/E+36rRnqXGm4MDbqnaKpx46I+wnBrxkCR8
         exdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854226; x=1798459026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=eHnt7lpY6/nAtYQkn6KV2nyAMstLbpgJKiHKpZDitn5Cv5zoqZyg8Hf+drdULInSNG
         6TPwCxlKXS6Jr6QxIox4a9fu8XagbsXCSSzJM4tMwxvCz9Yy618cNWwP8ar56AvezpMU
         ZCiEKvVwaLfIdTj435TZoy3HXwmTuffPWnss9chUqfYwsmxsVcD0JT4224TOMZeC7oLo
         vpY6TungbS0mMi0l28X9YndkfIOJm3A3g5jFrqW378Mk9eXqs4JxUpi8LHmdPO1mdBbi
         20shWfR0RPRyWBj8MAIAESWZpt7uMQoESECR1iMhs+yUX35RIxqPJC40Kkdr8K4gKE/j
         /fvA==
X-Forwarded-Encrypted: i=1; AL+hErG1H9l32V+QfMuWGbkXoHEE2UnxSoPUf6IfAcT9G9+VqWo339BIUxliZVWaRz6O/86ftC3Q+T3gzxGM/fymow==@lists.infradead.org
X-Gm-Message-State: AB4q+uG/QnNp6F+eBm3aaoNHVAQpX5C9fn2VGEbZEogDTbe45Gg66z8M
	MefptnQQXOkqCXNr+XguKOf3yTsi8tcjVfkSt3DqxjqqvcC3/WCnvXC5
X-Gm-Gg: AZFdTZcz4HitvIyVh/aZid3+jpD1JOS4ZjThOfH2oAJUUztsnFcu77MZ3vi4e8Z5zPZ
	C3aPWUOgNooVO5D5YTvsWIUow0oLmluji/+DSfMD6Eme/sRJrGdOHzz5lfmXKi0jtkylvDRhdH4
	TVWin+6sW57+DmzbRQTLlJ0VLqNxIogjk+AGhA1+aWHlhgpCt82++q5gUWL5al4FNFuo8O1XZ1x
	iNsukQgj75cHL3RHKVl9sQlCrvSJx7G5xuoyZ0RwmYDg5qhUBfV77O9s9TIn8gAWK66gGNYb6Fv
	L8oCH2BbesXSxO0jk2TnARc1tbXF9q2f78Mq7tSLfp6hVgHtDMg39CvY7yGHrz38xRonyS/5lTB
	7D20aqja8x2Q7dovFExTZLbWBvGlKWE25lsaZR6SqvQj4LN2bahffARoXh+atgdDOI9zrnVr0Hi
	MohzvSv5agh0tNQ8SJZAwdSU3SjNfvvB8Cip2d1zsTjKmJziNGvDYX3Ycu/X6CohvaHeLbJH3O4
	BgTJlk67FMwu0UnKAlt6wGRnpfAGgVt+SwTdHhy2TvxY47yD++AoakLFAVZyCaYJ65tLGR8T00U
	kjx37wbx+bgB3CNgjtW7iRLMK5MxFRbKEVXpWTm/39wXBDXxYhVVKYegA+VQJKszrY9VLBczXKi
	jpuNxve40ipLbaMp6d82x
X-Received: by 2002:a05:600c:1d2a:b0:4bd:972f:d350 with SMTP id 5b1f17b1804b1-4bdb253d906mr121073775e9.8.1797854225833;
        Mon, 21 Dec 2026 03:57:05 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:05 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 03/09] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 12:56:56 +0100
Message-Id: <20261221115702.99742-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035708_070631_CAF29DB4 
X-CRM114-Status: GOOD (  13.26  )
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
