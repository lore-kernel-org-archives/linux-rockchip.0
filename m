Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14F7606A692
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NernKWZw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0xjDMm0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xetaliLsLXYaxvNMk8orKeolUqTqs2AcefH5bCoJu4k=; b=NernKWZwoNbcgzGYJqCm5yQs/s
	hVfxE9MJxd18SUYL9vYniUGODr5+A34tAgzdkNNi/hnnU6OsWGCUWjTcybIWHTkFNM6PIyRU0Bz/p
	ZfHbEukBgiX1qXIts+2lbDh5B4B6SQRVMkc1pAkbXY+d4C2ZdCv80xSzcFG39qIhnKJ3BNuCTeiJ7
	oA515tiJmhQQ4PgAalAuTkUdYaSBIOjv0RHLrllhZZU/dBDFDi3GOjehXLg+dkwLyJ0TPXOQoPEH6
	oc1eR/BcCD3Pmo4wi9XkXbgudtmlY/C/+3yS2SNcY4OmNBg8DEdctdl/HL7WNFpISWtaDzn8FdfbK
	z+aHt3mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7I-0000000CuC6-0Ryl;
	Wed, 16 Dec 2026 08:12:04 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk77-0000000Ctto-0Mzx
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:54 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1007618f8f.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408711; x=1798013511; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
        b=E0xjDMm0+IsVYXScG+lZzCHUQD/9kNwcT/g2ortYXZvXguK3u6/J9hRLYt9r+mAFUN
         CTRQdz2HRSnmPqYIlwPahMRw/0j4pqeB4N6jG+qgnlYEJ3tGBn4+v2GmRn+nUDxmaUou
         EuP39vY/7qi4OHJ96BGD9TRfKyCI1DVHCcrXFGiu+ATvb7nJgelOOxDvxDUOQrfCzuj0
         INUo2ApRSlTu+4gp50328WjkXe3eQWafwrvSYgalvKQA5UJoeWcnFFZbfrXIgZKcuvU8
         SyDRTJCztSJQc2lqOdZKpWyRST9kIVRxwnvAlmf8Jw3PFFuTPDbYh4u7nW8l1QjgtmlA
         2lrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408711; x=1798013511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
        b=UMOvsk0mtcRBVLLs3OaePlNDHxBm7kCge3Y/+P7kdfwG5kJhJ5VPJA2J5XbePDbq22
         3sqpDj+8gTDtlIZPSxIHLiessNdnRpF9JkhET1ga7HSSISUK85tx3qKicNXn1tiJQoYj
         kytdvYm+Vaoo3jSJsn9XnSb3g/BSC/+4PCmBTtlHKGJWWVqu6YTIjF9z74/SIerte/K4
         QL4P6RyBK6BIVOB8twf0qEjOCHKAx+fGzG1flXyNQv5mAmaMomJDUNfYp399FOOFHPN8
         tEUV2yqnOa3K/uff3xANU8Tq1v7VmgQBLO46BEKJdTIRGR9WTDtLPJi34jllOFmsMWfW
         vqoA==
X-Forwarded-Encrypted: i=1; AL+hErH41X4wYSUGz2MGgcah7t65CvLuNVjlQb2cPDwsj7h0NxWX/vxScvQjiZZEztNESIv/tnq3qq9zqwV17L7FZg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFQ+wUoYZv9IQdqIla3foh8Y8NHZhGg17M3K8oZiNN7urMn1HrC
	on3mQi8kNdJzRqWiv2DJsHJAwEgLaS0vb2Cdujz6tWX0iPg7OuckhecY
X-Gm-Gg: AZFdTZf8XIq3PMoCVGWU36PFmPyCB/G8gAmsLsm2MKrKLul+L+yTGiMkKM7GTSGl3QU
	Jisv0VmNFU2MLbGS9MB8NGcEjA1kQyOkUR7qxiMtDLNfY/3HWzFH7pU0sE21VHajU3bdUgupNDr
	NDJUllSTHPKCyB52fL41XJBELfHinL6gTBdv2x4Fi++8KLhW1jzuKbNXCdTvKSwReGwjFEJIYgV
	Df/S1wiBqBHK/Ho+M1eiQb4ch0zbOboqpm5EThVoPAk0Ow62JsAPBCkfWdsomrv0fasj3GCDjuD
	8qiau4OuC9QcmftN9yPEN2R158JiD8V12sO2DkDCDJ3cp2HtVVEp1N2571SFJHz3xvO6K/TcpkH
	j72jhM2MjO20Jute4p0/iOek5IYDPFi2mxydXFxttaylsWYoUP93eoOyf2fRkzydz9sUAbuQctc
	NixVO461oInlLB6lsEQuyTWvQCHTHAzcbkV7MnMGo38E13JqzWp+5FsuSwlNjYdF8XN7D03pnwX
	u9MQP3z/E/Walk2yJWnWF5CL3cqe/CYKOjoupZ/KeXlsPGtfgr02sUqZ/SCH9UpBNCJdlAPM3V2
	OKj1SKNVqxrzXdp62EaiERizVoqJx5wz2H2AdaVTDHKJ0DMNevzMG4O1FM9nI5kTcpaZXIPiFeJ
	JsWmUYf35SsOtmWJ7XbtN
X-Received: by 2002:a5d:5d81:0:b0:4dd:cb63:db6b with SMTP id ffacd0b85a97d-4ea7f94e40dmr2828026f8f.42.1797408711070;
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:50 -0800 (PST)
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
Subject: [PATCH 07/13] accel: rocket: Add RK3568 SoC support
Date: Wed, 16 Dec 2026 09:11:37 +0100
Message-Id: <20261216081143.2332759-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001153_424187_B00C5B2E 
X-CRM114-Status: GOOD (  13.42  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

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
