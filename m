Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0C1606A320
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 18:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z78q6glJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kYQsoikR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9B8v4bhnAK7jBYVl/wVVvIWL95tfsDJRoSkNew5/ElI=; b=z78q6glJP+uMXr8TudjxMaxUwA
	K4foCVncFjehdZnaQHXDLluhBoTACaz1jlscPDRsnCG9dEsyGdppAgSIrhhfLOJ/bAuxv7GoR4TNm
	ouIvcvvSUFEuvPaBQni9rHZ+peY/E8kcPG3NHsU1Vh/8OmTfDqWkmHLtcIoPqEZbHeuV+0m4w+ed/
	KxJhDKWNvuGIi8H5PbhD4BpTIWpw/9HS6O36xnrJs0wE+2fRKaTldHo/ab85G5j4jIhytTcBsV+wq
	pRmGi+0RqC3kcQJ1IEczr+XFe952uXm9hSn+ynMWlwf8UogS1rN3nJ2TOmlB/aYUGCvkaR33JXq1X
	4YFmXhiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6AK-00000005dCh-3Lm0;
	Mon, 30 Nov 2026 18:31:52 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69J-00000005cTH-0Sy3;
	Mon, 30 Nov 2026 18:30:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063446;
	bh=5vKIiXWbXznVX5zqb8Ax0+tnD3Q9ntoCi+xBXEbr1C4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kYQsoikRsVDtL4LQfGQfXHMvOl2C+kfmghNQHou6AssWMtSSshJBQIVzQTdO//l0S
	 LjWWOHk5yLfjFtDxYJZZkkkHQKXf2o0sQj6Ovl5lH4gXUjjyMLMrf2+bECQGZqwj/T
	 tU7Cqm7uoaAEnpB9+HwCNpQVfFtxD7hAw8Atn+ZOW4/Y4NwRbdczoJJ4BaW29oJygN
	 QQrMu2+CMenY8IE3dbZ/7r5IzX02tmPIZUbAvkIP0oshzbHnkv2oAw7rrwKoKWK/NK
	 iV13w9VW+ff/X2+aYqUbcLBWER/D045n9WF2xCwm2Pt+6Xp0CcdRbRewPOPdM9keG4
	 InFmJ7gXt7qcw==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E661017E12AA;
	Mon, 30 Nov 2026 19:30:44 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Igor Velkov <iav@iav.lv>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rockchip: rga: Keep the clocks enabled without CONFIG_PM
Date: Mon, 30 Nov 2026 13:29:37 -0500
Message-ID: <179606297701.348956.15015374398988054516.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261102-rga-runtime-pm-clocks-v1-1-1bad7807f037@iav.lv>
References: <20261102-rga-runtime-pm-clocks-v1-1-1bad7807f037@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103049_364797_7CC3A294 
X-CRM114-Status: UNSURE (   8.69  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 02 Nov 2026 17:48:57 +0000, Igor Velkov wrote:
> Only rga_runtime_resume() enables the clocks. Without CONFIG_PM the
> runtime PM callbacks are not registered, so rga_probe() reads the
> version register with the clocks disabled.
> 
> Enable the clocks from probe in that case, as etnaviv and v3d do.
> 
> 
> [...]

Applied, thanks!

[1/1] media: rockchip: rga: Keep the clocks enabled without CONFIG_PM
      commit: bcc468d5729bee156ea28e02ca2aba84c9ab3cfe

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
