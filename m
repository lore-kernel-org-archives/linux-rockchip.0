Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0F9606A32A
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sJTR2Hmz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=jv6F10RS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqFI3VXW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4BuV+RJvspBwxBDtzWQZBxal0e1Mom4f+cSshLdTlK4=; b=sJTR2HmzuyVoiFG2OVNnM02Sgp
	uvRhuOpF1dV+hEi0kr/PQirxOTP9V6Ap2ksgWZqIFG434t2c9v0tPPJMu5gbEyacyplzP4/MNf8EE
	iV9OpXPjzUgLVo2YiHPuKWQ2XhGscjZf7LkOgNWneOtwA8IGkLg6zmxrX3JNyK/d0VRjAz6slHyOZ
	wxDDiYfbSSSwHp4rPDxBd7GTGygmDX/dOtTgU64ecsKr8Xs238FWspq8YVbsxA7ggNIjait/s2t8u
	C3Das4hMNXML0mlSnIOs8yOtQmBBmM7s3j4l2xr8Gv8a3WHgEU5K5HK6b3Z7ouDpmyKp997TbdhuN
	RS3aeWSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzCM-0000000FO0z-3sIJ;
	Thu, 17 Dec 2026 00:18:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBs-0000000FNTT-2yIu
	for linux-rockchip@bombadil.infradead.org;
	Thu, 17 Dec 2026 00:17:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=; b=jv6F10RSg6x95Rwn6ERvj4q8vf
	A2qpRptgaqfMwT1qqfxAZlsMmIDqf+N22RwNaWNbWOAlpMWvHb96uMYVA27ShmBdEJvgAb6oLzgRz
	8dIgG8xmfJgwSqJdC5Aqi+yEFaVeac55yTZDv5dCC8EGhnrYdazap3pI4kV4LSI74ez5D0IMzdZnc
	ouXOr/XxM2PUxIyT/lBwgXNM2UOTBK8ar8V1RkAoBJ4SJTVRGIyNSR7G2ZVy2+s7c6wGkyWJcOyBg
	5ArJfPHJYAQREYaXcKvePXQ7Y2AlEJ/qHhLiSZR4RQvAmy4gnlXXGxdSChKHcwYTwOiUswKHjeIkF
	kcLauCaw==;
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBq-000000078M0-0CQx
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:47 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so1875715e9.2
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466664; x=1798071464; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=eqFI3VXWWsSYEq2MFPE6yeunKlAWl9JM+0BEhRptQWy4YHvW2UKfOTHieUvEboe8ZY
         GjS3U5LM7ifKpeqWiOfCpH8N1QCICRfxqKHmB9/XR1YUnOogQ9n9MPj1mzA3xDjt2qNV
         yIXQbFtvYn/flQzgLqMgBZNnRLMUwnf2LMnFgY44w1m/u+EokoMQrYR70fJJ6r9zAcJ4
         s1hSDh7hbsX7606LC/MLiUxi4OguFB5nk4lSTzC9SYhlw1yfBZASE4L9lKFLirua3/OC
         ivwgTSWxCqRk2xvjRUmG3VFHGkueFoA7OCl7qIYZHHXQqnd0R2SBcrd8rf//wbQmATud
         ZZMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466664; x=1798071464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=b9+7LbIcW4a9bUfFEkpyC2z+JDJjv1EoGmIsB1bn0LL0iE9TzDHGwVsu9dK/sHLSzg
         FAeraWxF1NTQCS9AaEfcVBlzFNVXAITPHnfFcvn3CgFCK9LzsXZ151ju/uNcivsSh6DG
         KSgD8IJEJ8Eu8pl/sJCbhIyXfvNjZ5TvwGAlnOuhLKVVnreHte1py2+R/b2QmIthbVfC
         hEiYgYKSEmQMHhwtf/p0PAvuQFKT8iWB8Reo0oMWxO80DY7n22yS1Jx6hSO6lZsKc91r
         qPshL0t9RrFc5sVA+pxYaP4HDC8Im8Y2ooTZnUt+eIYowNZXpgPuMl52Ddt3x1Aggge9
         1njw==
X-Forwarded-Encrypted: i=1; AL+hErHhhgkUqPzsmHEomoPI9fjdDxaEQNv2DsmQY4oNJ1HBSSOJU0qS4M8sctpTLWNYYvXagd/EM2aUM5nGC0AVAw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEyCilL0KymxNMYx/BBgrOTiPA7Rapsrm7jYODJCV+Z3ri8rbbD
	JTYaXHExkzKy/oLz3eDAZHqIw7TPZZWAjgE6wojWHdpYTztVoZDCKXrX
X-Gm-Gg: AZFdTZdvTJqjAj7pS/E0aWZ1WZB0IpjROTpI52nKufaN33XX4Pxw4dIzQBSlnEcTi+M
	Id8HWrj42lWpoNe3wT2nLByfU1/DIwWbPkSnIER2mMvwvDX4DG6SuSPaY52Sb08EBHyr5UXjj6S
	KlrxfmEVzkERPrSl2tVg4ltaAAXvKmh3EPFenxOR+CiW08CPgaoPOeowidLgXenXoCWKLBBBz31
	8AxOJhV0HIjOE31SU7EwCY1AJcQCaFyHcr2wPr3aMObKaqkjkm4VOvit3SwB5xQIokTlc+OwKaF
	HPf3aVx6Picj0TIUkbf3ZyW1vL8Y3HurVQZkCHIYht4WFvILfKXuHEElSGPRFaFcXo43JQ2H6ZR
	L+wRaraw4l95N2F2DE5z/x3w+iIv/VnkGpwoxu9UCDBMN6J9EfHEbRlUVcYq45oH9ElalGE6gE+
	+8FOvbjIGI/bBHPEtkNcdl9i2xpqkJZpvCOnhfhFs/Shw2sNpepNiOpncBs031yEwmxt2waFsc9
	PGBsRJrnHgz0bc4EmQZPPpyyPhwCcx0j1VzJMHwcQfd4bESVy4xSfoU7He3DiYq/FF3zQUl2A9b
	IrNHG/v6ivSq+cHDd+d87oJ8jIcfYRN5azae/U/9TOSiI3Gey3V3ESvNuImp5ZQS0DZMrT98tjv
	o/x5BTf8a1Q2B8ssLGSpaoHjBpM2G/krEBeo1VSlCb3G2Iw==
X-Received: by 2002:a05:600c:474a:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bd9e0ce4a2mr2080675e9.21.1797466664097;
        Wed, 16 Dec 2026 16:17:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:43 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 07/13] accel: rocket: Add RK3568 SoC support
Date: Thu, 17 Dec 2026 01:17:29 +0100
Message-Id: <20261217001735.3242899-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001745_985457_98AF56B8 
X-CRM114-Status: GOOD (  14.39  )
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
