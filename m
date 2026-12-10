Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60C5606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 02:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rCzwCs56;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=uJbENtLQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:
	Subject:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=0D0Q+NJrxCa3ncuTIMUl7f/CWzYqBu68k4+fuhnV3/0=; b=rCzwCs56CNgWovHkUihwTA5jpL
	prXcYY1X68XMDxLa97GYf1bKbBu4+HanJCnxzQeysoRMSy6FxrL+ezBpnlCViBq+XgSUIGomIVOF5
	KbeZtAvgKIIX33D79bUYlC2mM/uxkkP60IUwJU5qgjBeBHxCDJ5nr4dS7iAM+sdgpnGq7jjnpy6jm
	mUxP6G5EFz4WkLC+KB1eY5Zm0CPq533zAvtxgfKXW+4IAfV1jTHoEdReb6vdSRhhqsYE0PjRmZe3F
	ZvsbFAqBK3JDSwtPYPnxUq/PrtFIPO/julcqf3l4tUCA/BrI9pxqPK+WzO4KqRaMWowl7UrQJVuxV
	I/Rq0DxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTdu-0000000DgJO-1wmV;
	Thu, 10 Dec 2026 02:12:22 +0000
Received: from smtpbguseast1.qq.com ([54.204.34.129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTdr-0000000DgHv-3pNW
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 02:12:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1796868419;
	bh=CCMZhrw8KV6hbFjtbkwep1QwNnek+WwJXUcDRnpif3c=;
	h=From:To:Subject:Date:Message-Id;
	b=uJbENtLQRBnge7jVnFBTJ8+IuxiU8aAaEdvhqQsw8yDP9+mE1OY7erP9LKgkxuInp
	 N70tMqg4dY35q3ijSD0uK0GaYSa4tmlgmmi0+36THoRvhNQndXVcykCkLYhEXc8Iid
	 mJOXKcQEbqFFtVPC3h1W1SG3/qAMoPPSAQ/9nzK4=
X-QQ-mid: zesmtpgz7t1796868417tbecee2e0
X-QQ-Originating-IP: P1mORb299IpdApxhNLk3BykiOepw5Sx16Rh23nXRTr8=
Received: from DESKTOP-8BT1A2O.localdomain ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 10:06:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 929752949652369488
From: Chaoyi Chen <kernel@airkyi.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: [RFC PATCH 0/3] drm/rockchip: Move the VOPs to the IOMMU default domain
Date: Thu, 10 Dec 2026 10:06:48 +0800
Message-Id: <20261210020651.167-1-kernel@airkyi.com>
X-Mailer: git-send-email 2.17.1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MdoRYM9mYrydGMiwGgYOieyG60vgCYjWrCIuaKN4ZswQhS7RYjrzYDhI
	HaQvkPSvKAKHr+DWuDI1WTubpqTUSu4SMd6HRqMoRDPiwcyFMu2EaGy8QYPBl7kPsx/XEeB
	woKDO+VG0xg13MdZJSVxbgswZZx/W6jp2FPv8/6ixNGfuClX4wEr10vvwpwcfwcsxtsi+ox
	xIW05a3hzUt0Pjw+kC+sdTy62wVR6u8ncP+Q9LbIINKckRAlZPYNBHssydD5BEaDlGJsTbS
	bswMeAdLTh6OBpda91thz5r4lsokKrR9E5omVw+hYdga4RFIAFcD9FDuT+iSvKnQvWqHgmu
	QMNBfU0kHUI+Gh0iSOZr5lApWzKnZbQbh5oBWk18Fx+1Z5hPORsMwigKWIVFctSN2Lgc8C8
	55zNaQQXkMSGUr6wJ/wHQPzal3ipmR2wZqiNgr8oLslCWC/d3JlVE8VKmpNz4kwSzb+uzOI
	CLyFAGnv+vI7vJzC0WztO1/6Vmy24gEzCrVGFtRVLXMNpv0BN192iLSxKEDS84xfcymP/wx
	tLiXt3l+auKqyBoCIVxHesDjx3+1n22JV5uHngiEez2Ukn+RWLPdszJWbV+6lOt0yz4X+i5
	435zzjPXvydlwlMbjiV5jt0KRTb0AnStLe2LiXWKQsgQ780zt83Oax06SJyMupVsCvzqdha
	ed2RkHenzPHDlOQUHeX0hsfQ7mneEe95AJetVRNvVt2LcucHHCs1RSwnzab6cKB6LBx4APK
	fQNCFHrHTW8hdK0IqJpA+ffNbMaZESRjPvDQTRHUxiwsB9bNMu+PL5nIme06Xhw+zfxV4ba
	q1+cCOGMgn4gf6XCdmGJb9xnxZshsGvRg6nrt5wfIuiH7YILUklv3GsVQjv44RKgdhIsSeH
	5wAd2OQLW3pIEIlxaW5ZN22Ib0SWQDTYcZIZM08HvXD2BHi9/NpDTtcQ9zbfXvwFo+Amxcg
	vrxpnGRSP79Kx2G0B/eiCXNIcdObqOFH6FdM0b79I6CdPKhvQtk6WCdMvj+7KuQnkImKr1Z
	S3gm05qrvBwHQrGWW0
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_181220_429118_F5F3AF0D 
X-CRM114-Status: GOOD (  12.82  )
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
Cc: Simon Xue <xxm@rock-chips.com>, linux-kernel@vger.kernel.org, Tim Surber <me@timsurber.de>, Sebastian Reichel <sebastian.reichel@collabora.com>, dri-devel@lists.freedesktop.org, Francesco Saverio Pavone <pavone.lawyer@gmail.com>, linux-rockchip@lists.infradead.org, Chen-Yu Tsai <wenst@chromium.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, linux-arm-kernel@lists.infradead.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

This series is based on a suggestion from Chen-Yu[1].

Its goal is to convert the private domain used by VOP to the IOMMU
default domain and to replace much of the custom GEM code with the
GEM DMA helper.

To achieve this, we have three patches: 

patch 1 follows the approach in drivers/gpu/drm/exynos/exynos_drm_dma.c:
keep the core-owned default domain on the first IOMMU-backed VOP via 
iommu_get_domain_for_dev(dev0), set drm_dev_set_dma_dev(drm, dev0) for
allocations, and attach any remaining VOPs to that same domain with
iommu_attach_device(domain, devN) (detaching on unbind). In addition, 
we drop a large amount of custom GEM code.

Since VOP always in the IOMMU default domain, 
rockchip_drm_dma_attach/detach_device() is no longer needed, so in
patch 2 we removed its calls from the VOP1 code.

One more thing was left unresolved in my discussion with Chen-Yu:
the VOP2 AXI reset also resets the MMU. Since the MMU is unaware
of the reset, we need some mechanism to ensure that
rk_iommu_enable/disable() is called at the appropriate time.

IOMMU does not expose a direct interface, so my idea is to adapt
rockchip_drm_dma_attach/detach_device() accordingly. The key point
is that iommu_attach/detach_device() indirectly invokes
rk_iommu_enable/disable() when switching domains.

This is what patch 3 is intended to do. It introduces an empty paging
domain, so basically the flow goes like this:

- rockchip_drm_dma_attach_device(): empty domain -> default domain
- rockchip_drm_dma_detach_device(): default domain -> empty domain

Therefore, we need to carefully insert these helper functions that
explicitly control IOMMU enable/disable around the AXI reset and
vop2_enable(). This looks a bit ugly, but I haven't come up with a 
better approach for now.

This series works well on arm64. If arm32 is used, some
additional patches are still needed[2].

[1]: https://lore.kernel.org/all/CAGXv+5FnL8HXNSmUSws6Lzzy0nMV8kj2Vs3yZ3EAh=ScmizCuQ@mail.gmail.com/
[2]: https://lore.kernel.org/all/20261118-b4-arm32-iommu-dma-cookie-v4-0-0c5561288e22@nvidia.com/

Test:

I performed the following tests on RK3588:

- bind/unbind() test
- enable/disable() stress test
- resume/suspend test

And basic GEM functionality, including:

- Panfrost GEM -> Rockchip GEM import
- Rockchip GEM export -> Panfrost GEM
- dumb-buffer dma-buf mmap/vmap, userspace mmap

Please let me know what you think.

Chaoyi

---

Chaoyi Chen (3):
  drm/rockchip: Use the IOMMU default domain and switch to GEM DMA
    helpers
  drm/rockchip: vop: Drop rockchip_drm_dma_attach/detach_device()
  drm/rockchip: vop2: Restore DMA domain after the AXI reset

 drivers/gpu/drm/rockchip/rockchip_drm_drv.c  | 187 ++++++++----
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h  |  13 +-
 drivers/gpu/drm/rockchip/rockchip_drm_gem.c  | 305 ++-----------------
 drivers/gpu/drm/rockchip/rockchip_drm_gem.h  |   4 -
 drivers/gpu/drm/rockchip/rockchip_drm_vop.c  |  27 +-
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c |  28 +-
 6 files changed, 181 insertions(+), 383 deletions(-)

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
