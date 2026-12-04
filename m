Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09ABB606A33A
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 17:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oJuLuEz1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=iHmEMp0/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8iIrEfOt9S/zOUHEYQrLMMi+/QBpFJ7tL+v7tadWAWc=; b=oJuLuEz1sviiw16fSiutos/Adm
	APg4ZXt051VctsXfSegHPZIqAjGeTiNepNXRSNDN/bTetMVXpnWh5476Dn+/jHdPa9iO95T6743Ki
	9nH/4vPTjpOv3DTEiMXSZim6V5h1pom8RqgrLna31otFxo63fCYJscZlGw7vLd+LBWVoNzx2PzsQw
	cxYMUGXM/nTfXjMM+nyHSSgyNl9ot4wmlGhv+AgAjW7Jk0SwuXCAm8mGx0Z3e6BaECwQFDmpsury6
	ZqvewTebgB2sLPzPBR2ucyk4vSKseKFniopgKP5Fn/IgX1y9v30eCR466okQnIV6W96N2JlnF3SfW
	St+KH0Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXGo-000000015Ew-2kCO;
	Fri, 04 Dec 2026 17:40:30 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXGm-000000015ER-25BZ
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 17:40:30 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so643865b3a.3
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 09:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796406027; x=1797010827; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ouvb2HldZWjaqchzVPJBohuGf03xEXampQ9L63/XXd8=;
        b=iHmEMp0/+XsD8HMEDLlp+Pc399tsbWsL8WLKgEwcZPE4EOWU3UQzuTuzgtFPoghNAC
         IdwgpvaICr1ueFH8BuiJYr6n0kJAKm/Bl8IYJkouf4SIbxYjmVlvjyknXF76jEAyGDVo
         lwqXuldq34CHRf8QIoqFrh6IPflQESI/Es0M4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406027; x=1797010827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ouvb2HldZWjaqchzVPJBohuGf03xEXampQ9L63/XXd8=;
        b=NJglB5Cj3HWAe+kaZJ/0qizbv4r+HjxzUIcqP+WkJqvZdwCMx31Q6W6DXCbDlrRd3m
         Z2++N5AGsrH6q8UO1TFRrWJ8d797IHxSfWac8MkPILAkB65vQQ6ydg6GSM337SjGtB/U
         QNUi7AApNrfHYFDpkaiytrCUDTrgv1XdnDGadIKr8JJ4J93+WQvjwqZdVQDJpccRNm07
         rAKQEvTHzWOZKVkJRRngZoG2TZc0qc7hDbbvksJHXgBqgKsFPf5VH3m2qZu4e0eEfB+X
         Hv0Dd2UW5vAsTboEkr1Z/zZJAiIzEewnfSNKILJITo2fHNjIkzY756+EGLm+Tf23LdVo
         hycw==
X-Forwarded-Encrypted: i=1; AL+hErEmPNGOUvkdJQ7gxCMKu+BAYZhdNHerK0KCPsJhEEM8eff//zz0Sc3lm82j4ymI6b29P4aHNSwImZe0Kf1c9g==@lists.infradead.org
X-Gm-Message-State: APuU4Z/wWj/QH8P1yZ74Mi/7FCZE9322CWtD/jX+N5rYYyB3ivpr7qI/
	UYqrZ8ai64Od7Eqisrke//2/pKQtiK5rjkXLogTxgYzINHRCr2ZuHbKQPkF6YpshT5xetwYdmZS
	IgItGFj0=
X-Gm-Gg: AZFdTZf4ZNomJjyySuiJ7GsL//YPBiY5WRy0MA+0XbW9YA2PttMJjxWKC4MWf14y8Nw
	ktTEo2eryjThLadMP68c9m3kwYDyTZWd3VwvY1bsDNSMeTzzA7Lsnx6Ov89go7wDB04tDljscUe
	bOppn6jIk/xmLOR/iTRC9FHpOBEC3Mka9kMJFLmiocagFqs1d/X0CHbiPhzmFOj9JpxjDgwhIh9
	5t46gwBTXvpFc1111BIqxJgrJICvfahioAIiILQUyuOjDDnont9i5UKPUGTL1yJWvtVnYxIiFqN
	dS6h8R4qCgOiHsaPIh4TQckllUIKkgprVtUkYwzwt0dYOWCGMVqEKn+QasYKsyMnV0945/Q3p7F
	cdBXtTPvRUdABGrD2F6EKIKJrcVtMq/mndrSG1anggsVG8IxOpD+M/eO0ha+VeKXd9uWr1amsEH
	C9mEJRv9qnjIrAJZAMqjlYd8DCamvfT/rwaa5uZI8Q5taxVP33NsCuVoc8X4oMCquPggh03APQg
	vLFCx+FWPRARKhKFme5y4qo5Sksy0vpWgJQqZYsizf0NntRx7nErEhcMhqMDzcdxS1mfHL//9hw
	dQBFrOoFNEeU6iH7BlyV6YgRzestzuxPnwbIUxW0as3s8BFQCic/lG+wbuIJi+JiFDAMzJeJjxo
	8w3S83m1VWZia
X-Received: by 2002:aa7:8895:0:b0:8dc:6d4f:3cea with SMTP id d2e1a72fcca58-8de2e4d5df5mr2352275b3a.44.1796406027572;
        Fri, 04 Dec 2026 09:40:27 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:40:27 -0800 (PST)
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
Subject: [PATCH v2 0/3] accel/rocket: Fix BO creation and prep_bo handling
Date: Sat,  5 Dec 2026 02:40:06 +0900
Message-ID: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_094028_552766_048C5B6B 
X-CRM114-Status: UNSURE (   6.34  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three bugs in drivers/accel/rocket/rocket_gem.c, based
on drm-misc-fixes:

1. Store iommu_map_sgtable() return values in ssize_t (avoiding int
   truncation and leaked IOMMU mappings on >= 2 GiB allocations), size
   the drm_mm node from gem_obj->size, and unmap short mappings on error.
2. Skip dma_sync_sgtable_for_cpu() in rocket_ioctl_prep_bo() when the
   fence wait fails.
3. Wait on DMA_RESV_USAGE_READ in rocket_ioctl_prep_bo() so PREP_BO also
   waits for in-flight jobs that published read fences on input BOs.

Tested on a ROCK 5B+ (RK3588).

Changes in v2:
- Dropped "Reject zero-sized BO creation". Its description was wrong
  (the ioctl already fails with -ENOSPC, nothing crashes) and Hu Xinyao's
  patch [1] covers it. On top of [1], 1/3 needs "git am -3".
- 1/3: rebased without that patch.
- 2/3: reworded the commit message, dropped Cc: stable.

v1: https://lore.kernel.org/r/20261128063844.1537615-1-sidong.yang@furiosa.ai
[1] https://lore.kernel.org/r/2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn

Sidong Yang (3):
  accel/rocket: Fix iommu_map_sgtable() return handling in create_bo
  accel/rocket: Skip CPU cache sync when prep_bo wait fails
  accel/rocket: Wait for read fences in rocket_ioctl_prep_bo()

 drivers/accel/rocket/rocket_gem.c | 37 ++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 13 deletions(-)


base-commit: ae720e1e682846a3c23ba572d96a38f46709bef0
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
