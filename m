Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71405606A683
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 08:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CFwQ18MW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UBIzNlcI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nTFLDOYjMW8tVuXDNRbiry1+sPbQ1E1i+N+7+KOqK28=; b=CFwQ18MWIZfWnloRe7oZJW7TGg
	Qe10ngFOMZvyrWSaK3YLN8kky18ifLcGsKPEv7J/yv7KjUyBtiYZGqC7nwf77ogHok6R22QpfFqTK
	IDQrE4EQokTj1uUJVasD6zQolmvLiH2pQ7+Ygmke3GApp2Mpb9tSxBvg9N8v+ZelIXDuRJVSuuqoO
	IfwMuKFF85ud41rdNV1/JPewrRU85X9oLxX5tab/HI44LpvV+pUmkaTg39Wb2HPPmsFuChcxMkPpz
	7D72ACOdVZ+oZOHWpURfn+29d6Ja2jKiLYq4RRGc3paDLtmuycXLACfPhuhAGNxYeLn7ocY4jLC2i
	kTYKXqCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioze-00000005CmU-0Joj;
	Wed, 30 Dec 2026 08:25:10 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioza-00000005CkJ-0sNP
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 08:25:08 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 11DB8C16028;
	Wed, 30 Dec 2026 08:25:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B6623604C9;
	Wed, 30 Dec 2026 08:25:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 399C211550051;
	Wed, 30 Dec 2026 09:24:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798619101; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Gfc2XC5EsMV+nNecLxUAcUnZhdZRFe3aKlN5uPtOqAE=;
	b=UBIzNlcIVSR/kdqWD04mw0y++LUyXoZfLpKCwyjT7I9MhZz+4Lqyk7CzrF/5usK4hUllOM
	3bSBGAz+3jYd0tIUY2bi0w4SxLM8tobKCgbiRcCJ4mmzNh+APXoBPtlTGUBjszjGkmcmzY
	OGvyUnW3gBT1Q7MgTOBglPNue+e3Tsx0fe8n2ym5j3xN5WASjn1gzACJrkslTo0TkYSy2b
	RkWs/Pm3xj5Yb8oorDbKwZn5humYnARuTkY9vfZcGJp0CwcGu/qmN9tlqcIeaf60g44ogq
	p/Ek7WHWhbfUMI3Xx1MvT5qzd1+4MsmKLys34LxFFGJ8780W+KpZI7Bn1SJ6Sg==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Yakir Yang <kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Michal Wilczynski <m.wilczynski@samsung.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Maud Spierings <maud_spierings@murena.io>, 
 Byron Stanoszek <gandalf@winds.org>, Dominique Belhachemi <db@domibel.de>, 
 Owen O'Hehir <oo.hehir@gmail.com>
In-Reply-To: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
References: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
Subject: Re: [PATCH 0/3] drm/bridge: inno-hdmi: Fix sync polarity, hotplug
 and DDC adapter
Message-Id: <179861908786.304062.15533933002602203608.b4-ty@b4>
Date: Wed, 30 Dec 2026 09:24:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_002506_421131_CF0EF574 
X-CRM114-Status: UNSURE (   8.52  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 17:18:58 +0100, Michal Wilczynski wrote:
> Three fixes for the Innosilicon HDMI bridge, which the Rockchip RK3036
> and RK3128 use and, with the series in [1], the StarFive JH7110.
> 
> Patch 1 fixes the HSYNC and VSYNC polarity bits, which are swapped.
> 
> Patch 2 fixes a NULL pointer dereference when a hotplug interrupt
> arrives before the bridge is attached, by reporting hotplug through
> drm_bridge_hpd_notify(). That also keeps it safe against
> drm_bridge_detach() once the interrupt is requested in probe, as the
> JH7110 series does.
> 
> [...]

Applied, thanks!

[1/3] drm/bridge: inno-hdmi: fix swapped HSYNC and VSYNC polarity
      commit: 13c1716ca1a65f2eb035f2017115348d72dd3dc6
[2/3] drm/bridge: inno-hdmi: Report hotplug through drm_bridge_hpd_notify()
      commit: b60d5bcff4a1341f5c8ec137b9a73d6356ba58b1
[3/3] drm/bridge: inno-hdmi: Don't give the DDC adapter an OF node
      commit: 08734541faf9104529a9562173acb9c566dfd6bb

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
