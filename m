Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E0C606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 16:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=US+5s3kR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZgmG3Xx4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gmJTL2Z0qBiF7BUgQ+d2kFbu4n5UCUZarjj7N4lIMo0=; b=US+5s3kRLE9zfmvTIwD2CeMy3q
	NO5Z5g9ygYBZ/4xarnhOCJKXm4elLz8NHcnXGfjHh3s/ZbM/WiWDL4DASmU/jfpi85IQzVPBu6rnp
	wO9qQsud/uoO84yvsGR4RSZSRlrJBQhVWmOLTWCGhyWHAo7LH6hH7y2e/PlFf1/l2rcs4KpV6N7VO
	7p/gZgF5noECac+YlQSwbMHof1sZhZDIYw/jFCKODImH8bNQBGX8xUeEz6SDHnAutn2ofoRlRfEJw
	P+Lb6rVLCYpAZbQja/O9RdLyY/pTfSrosncDhBZLG/iACDrY85SjtpEGyRk0f1F7+ir9t1guZSWFt
	BmhKWaYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Xy-000000088EL-1QYc;
	Mon, 14 Dec 2026 16:05:06 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Xu-000000088D0-0I98
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 16:05:04 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CCA5FC0A2BA;
	Mon, 14 Dec 2026 16:05:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7020760223;
	Mon, 14 Dec 2026 16:04:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E2887103C1B8B;
	Mon, 14 Dec 2026 17:04:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797264291; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CB9GMhKPHVETMnVGYA/Y+IRPc/EJPHTl09EaOQ5OML0=;
	b=ZgmG3Xx4HLNkNLNYEXB6LqHRIjXjunEJ6/ldp2oB4Fnsqg8VN33zmM/qH9n33zdpT1hbl5
	/qRFJzUMqh+N5qB+i4A3/KmP+typyKAZxLg9nZ/a+7oAZrVamnlfq/ZTtKgYMsYzbsVcx4
	CMQtVJN66GeNyBkIMIRr2vAHav4bo/IKBZVySMw1Sc10Ui2IksAg0GmDYflnLDvPjOlaEw
	bnVo5kZsToJofOHVY+ouQgwI6Ho2eWSudhx/H7bdDsq0XypwpnU4Fu1kp7Fx4gyBh2UYiT
	qRQFTBP/SH5zwN3smV2rJOs7jgGrujcVdXEcI+kcpsjaaINOMgbPGXFcCv55SQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Heiko Stuebner <heiko@sntech.de>, Damon Ding <damon.ding@rock-chips.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Andy Yan <andyshrk@163.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>
In-Reply-To: <20261130094346.1776736-1-damon.ding@rock-chips.com>
References: <20261130094346.1776736-1-damon.ding@rock-chips.com>
Subject: Re: [PATCH v1] drm/bridge: analogix_dp: Drop the redundant
 plat_data NULL checks
Message-Id: <179726427760.265303.6101639863784816913.b4-ty@b4>
Date: Mon, 14 Dec 2026 17:04:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_080502_263528_52717F87 
X-CRM114-Status: UNSURE (   5.82  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 17:43:46 +0800, Damon Ding wrote:
> The &analogix_dp_device.plat_data is always set by analogix_dp_probe(),
> which rejects a NULL pointer, and both platform drivers pass a pointer
> to an embedded struct member. The checks are therefore redundant.

Applied, thanks!

[1/1] drm/bridge: analogix_dp: Drop the redundant plat_data NULL checks
      commit: 4838cc2c41b5490b9c4e53fadba28fd946097495

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
