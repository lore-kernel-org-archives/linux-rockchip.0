Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07937606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RQG3gdrR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=TTbDICFk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8aGBoYm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4BuV+RJvspBwxBDtzWQZBxal0e1Mom4f+cSshLdTlK4=; b=RQG3gdrRYQoKNadFQNMwkAG7h5
	Z+W9yVxjWqdOzXCzHE73jFh2oBXQ1mV8nsoQXi2KNqqNgpY68MIM3BR9PVBp9hCsrWqM/tZmAsG3b
	ZHQYTLdqoafeNWG5j1lylHg8ERr4EgWYe8dUj8zIqR6K292GWf1nZQ9q50EM4375OPSJ+iBJ5kCL3
	Bq72d2vu6v3/oIOg9YLQz/JvJt+ulhT43RDoQN5YQaTo28ottd4IWXBq8PAAUw0AwsmeFh+kiaVjr
	u1kY0f/MwZ+q8rR9HJXSGNKrxBexD2kxBwUbBZwJ7gzosTLpubhzUzEaIgYVLmuIG6D5abphBX0jW
	3dPEGkmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZVG-00000007Z9v-1JL1;
	Mon, 21 Dec 2026 09:16:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUt-00000007Yl5-0HjO
	for linux-rockchip@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=; b=TTbDICFk6wdaCsBIGs3utY+9cA
	DB01vaBcD/QrNpK5bsXPh6df1XXciLCLZPBxMIOShKsxMJbrPf14+Wm4LnzlUxE7FfGwH5YZwcwT+
	wxiOaK/csHe/WsW4gtLiM2c25w9ErmiyPdX1S1xStklh08TVz770IyLwtVUoIpGVmXP8uV+kKKKDg
	5IfKFenOwmeHDtxssGRdf1VlIXYTIAUfFDvTsjtGZMNqSeDCYVbUqeTbRTy/Hm1chS4HWDItRcEU0
	YtyodIK7eivcKiCbt4MqYUisShVHxrrHmr/eQB71x79+Mi85H1V7DSFN19XC1V/BWXLi3rJxnTApP
	f9S4chLw==;
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUp-0000000AJkX-1ZUe
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:57 +0000
Received: by mail-lf1-x133.google.com with SMTP id 2adb3069b0e04-5c565597922so177012e87.0
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844553; x=1798449353; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=g8aGBoYmt6EdC8PCbCGbIciNo7ZW5YQQtC2HHoK+yNQWRldxzc7BzBzh+KJC6s30eK
         9nl2YIqbOyhba9j+9ZkBxGklCtla9L+z/cSOTOvMZ8S0/qELtqWRr8L1C7Xcyh6PxxqF
         AgmcQoRCC2pjj5legPmWpBVFcERKt1bpeyzvk4xG1Z608/GyG8t1Y2GZDMvfe2DVGzsx
         Wfmuvkws16By4wwZWRBD12en1yvOtamuowjfAHl8qQqQyRVzt/4sshvy92xiHIkatocF
         WzF7bvGRTNJecSSnKg4Kh2uTAVEHHc5TCBsWEbyBeZSLS9PKdN9iPEm11BYLGPKVXAak
         9MQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844553; x=1798449353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=EcgvOQZ2nMB0TYjn9r7CPR2uWS69I+L6mRIlBnDe6svcaKgZ5LwGuOJyNYyd7cS60P
         LWHUZrccRcrJfD0GXeB5G9RSTwNF4jbkBV2By436jrzckDwnNVLRqEXGQCnsXAsIzhjG
         T6OXUtwW4N/I/3tztYer7tRhxnB9Yrylx7HkygzoZ5jHCO8HFcNoleZqTxLv2Wuw58C8
         MNFRaKxj56Qd3HKhhWu51WI4Pzbu33uPd3VB7ToA7puE/WMf+Zbh68sqXqIzVdhE314A
         kiRLhDE2rZsZ8atrdSxOQd8tuQ/fY1HpURNpi8Ew45pEtuxgxvnPL6P2JVwO6BnTBbl+
         tgaA==
X-Forwarded-Encrypted: i=1; AL+hErGREmuuqDtx5NomgIP6To6oEWf7yt/kiGqmiEnLfyUEAkBfGfgvqDcYr7LkGEr1+1+vf6L3jPjw1tW8BAqESg==@lists.infradead.org
X-Gm-Message-State: AB4q+uH6AacgLq3cW2qqC5LMj+WnzRInhTO03VVt0tIKVYTgeY4S84LB
	ptIXJC39td1QCmdLuFiP07TBZOyktmOzg2L6WeB+h/ovb4jsQQ1ghcKfkyJN93qP
X-Gm-Gg: AZFdTZcUZX0AGNFZo5VdZDHfG4gK9ZNnbEOfRVT9DYgJHt/e4tWoomZcxVxH3wYJTxm
	/ABSV5inzE8MB2AUP3KptSegs9JNgk7UWFCGbid8xaGc3wDSdxI1T+7yWVIbt0d0CMwwO2fIlob
	yZ6A2bns6+v/VzgzCBmSYXiRHz8PcH7lZOrcWbcDsK8XB2xjAS4P07EgaBEOtvS7f/a8R+K7d0o
	uIOU3oebiN81aoowEvL5QK+xTWZrXw4Mqj2EPp2icLiIYEb1cKM+kNgrcFEc/P4z/NYrb8cJSst
	sIbYsolqIvfMHaaxAVFy+vdf5opk6XxfOZNvuDCRXR0z+SFRnyittikj+Cnj9HMqGGm4KSXj3uP
	VAuxdKnXQMgEakMfTgVDF7rZzgnJcIxr+nH1eRA1m42+jt5kyTA5/vqI0XT/S3Ve54DmtLUO2Gr
	kBaTvpmAJQ6PcHyHrQv4fYPiHXzym10eRNmNFgKzHDJAOpsk+9obO79mSTorfYcDBZPiyHsgUHn
	Uzh/q7753HKhkB+ae+UUMkVyItY0gGUI8Vrm5OpaXT8sFNaQnNC6KRtR2JVlUctoi/w9ixS4/FX
	Mr46jiSWpBChY8MoPyVARg+l7P5T3GlKzvN7k3g/ooZsriqEkVRhevZn4gaaES0glP2WJ6C04dB
	GmNfscccB5ZYjYdeZIdyF
X-Received: by 2002:a05:6000:2dc5:b0:4ef:d91d:1d15 with SMTP id ffacd0b85a97d-4efd91d1de5mr2995638f8f.55.1797844541626;
        Mon, 21 Dec 2026 01:15:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:41 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 03/09] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 10:15:32 +0100
Message-Id: <20261221091538.17135-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091556_131350_9FECEB52 
X-CRM114-Status: GOOD (  14.17  )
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
