Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24F7606A322
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 17:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NDQ6XbvL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=M9CXjObb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tWlJmAC0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:Subject:From:
	To:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hFi/Jzl7dADEGYFuMYvozCvyBJg8XiqOb1LJNYJnCn8=; b=NDQ6XbvLxp17DNZYu2Z0YYxxgK
	yzCS8Cewjs5Q8yY6km+8WZzOj4XgGlEhGIflGm3Z/j5SQJqIHSbVE3zVHQHzHKeMXl9ryWI7rzeEM
	VEEtI1MAXzSsMYh416SzXQEPuy7mcW9ei9KVcnNAbr4hc6YLTVIwsUlJdLuJLD7+i984gaXcPIv7Q
	Am4XT8JURjN6HMCZUlCRvDOemXzQngHX3ucg4IrrUZJwYJbdqQjsGpBzhm0ou5zdef7CbJMtp4WPn
	r/vDHbzB4bYVW41wQjhgJ96mc/QWoj0kBp6GaOB5zFzTe8Mz+GsZxEW+4ZHn5shGdR0gXLEq+PPya
	445acgSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRap-00000008uy9-1Uoy;
	Tue, 01 Dec 2026 17:24:39 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRao-00000008uxr-4BnO
	for linux-rockchip@bombadil.infradead.org;
	Tue, 01 Dec 2026 17:24:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:References:Cc:Subject:From
	:To:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=2lTTW55AZwn5qzO48m5Oxv4ocH+tJyqKNFzvLa66Twg=; b=M9CXjObb5y1pJCa4dB1qr3OTh1
	GMwxZH1U+UwAXwtHbakmKIc67jmwFSoNme87JcHFmNx1b0DM61IGHLKimBEL05Bca4lCaEPXJ4yri
	wOkrVSQkwWe6TN0rNJPFH7u7Vnrzb4wJ010TU39CfyqaMA+sONdcLjXn9+xoagVGk+fhCZXeFsB5f
	uatBZexe8+z7SGYh9nuN8zWo3jOrqyQ+auHrL5iJEPJJ3qnGytyDIilHUcPHV36ctIaML3NFBVr9T
	pOAwUMiWb6/g39OILFtUBCU1n6o28y2+kr1+vjLqeKziZg0WFoss6QQulYNOrcM2X3Mj7ALB29nwP
	qzfp2Apg==;
Received: from smtpout-04.galae.net ([185.171.202.116])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRal-0000000BK1x-3XYX
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 17:24:37 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6AE60C2B9C7;
	Tue,  1 Dec 2026 17:24:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BE38F607FC;
	Tue,  1 Dec 2026 17:24:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 89CBE11EA27B9;
	Tue, 01 Dec 2026 18:24:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796145859; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2lTTW55AZwn5qzO48m5Oxv4ocH+tJyqKNFzvLa66Twg=;
	b=tWlJmAC0zNgxb2O/OBZt21OCjr0goOQmWRnI8VTtaVCqdaLycESs7GWLi/eBD6siDjt0Fx
	p1tFv78EguL356CsaN5HTVwBLKDl693TS79AVfBHJEOhEtIqwxV1r5PeGMgWXk0ELT2/8p
	sGnqwspQq8EUqIL9hZK4uQ4TRnjt5xCfUVGDA/W5EiGPko1F/n2iRISafw1Qq21iGozdIC
	irmb4vmcxgnfpjez4b2el/HJbMrtWkpHgJVqEdwRoWf8VBtrmPuUNErkBiOc0c/ci+F9nC
	FSw4qIt6oRipFCUys335zMfpCobFzTUXIsrwWxlVsRruVagXdC0ReyYIHEQ4VA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 18:24:05 +0100
Message-Id: <DN9KKAHI2OOA.3U08E3R4PJ4UW@bootlin.com>
To: "Damon Ding" <damon.ding@rock-chips.com>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Heiko Stuebner"
 <heiko@sntech.de>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v1] drm/bridge: analogix_dp: Drop the redundant
 plat_data NULL checks
Cc: "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Marek Szyprowski"
 <m.szyprowski@samsung.com>, "Sebastian Reichel"
 <sebastian.reichel@collabora.com>, "Sandy Huang" <hjc@rock-chips.com>,
 "Chaoyi Chen" <chaoyi.chen@rock-chips.com>, "Andy Yan" <andyshrk@163.com>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <linux-rockchip@lists.infradead.org>, "kernel test robot" <lkp@intel.com>,
 "Dan Carpenter" <error27@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261130094346.1776736-1-damon.ding@rock-chips.com>
In-Reply-To: <20261130094346.1776736-1-damon.ding@rock-chips.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_172435_806996_A37FF2C8 
X-CRM114-Status: UNSURE (   7.26  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 10:43 AM CET, Damon Ding wrote:
> The &analogix_dp_device.plat_data is always set by analogix_dp_probe(),
> which rejects a NULL pointer, and both platform drivers pass a pointer
> to an embedded struct member. The checks are therefore redundant.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Reported-by: Dan Carpenter <error27@gmail.com>
> Closes: https://lore.kernel.org/r/20261127191930.YPrJQfCE-lkp@intel.com/
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
