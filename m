Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F76A606A32C
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 13:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IC6epoKS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGLoD99r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MzGYlLtdsgwcQhplLB+bkznJQnf9v7xdepnxmjFweZk=; b=IC6epoKSJjNQqILtEcdZRGx4vg
	I7oLXnAucJr9TKNiAk2iBL3dLlEAe7cqtggaWtL35d1NYfJkw0eUwK2Pgp2cNsCePvspnxFp6F9I3
	7EkngVc/l2FsPbrGERNrrmwaMOUcPDJHRvgOwTER+Z8VzXB+yD366nD4vpl5ZeoXtvBORpIIh/DNt
	TvLrv24pq7dLafVdAP9lLLhWNkMzuJm8II7rMDS4D2IXjuK314myOuG6olkOxyROphv6ZJeBcfHGq
	Waavk6IZuEhQ7s6bb5FkreUyaDvQ6G1GmbmoAMeYzeR/zaF1m5vR/gIG8gDdM4zs2Gflyr+NUJVyf
	3e1x2c1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7AZ-0000000EnxQ-0QVq;
	Thu, 03 Dec 2026 13:48:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7AX-0000000EnwF-1fHu;
	Thu, 03 Dec 2026 13:48:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 149CF41B1C;
	Thu,  3 Dec 2026 13:48:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D957F1F00896;
	Thu,  3 Dec 2026 13:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305696;
	bh=ggGTWE2G/QEbvwWEBMuvxBxdbUhYTFAS2zFYnP2+JR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fGLoD99rZVW0z9hIafXbpsy2PefuaW3mROnhCJmXXYMyGDG7D/QbNHrTOuTq5RlvM
	 P4fSoM49mdtKkGA8NrW0XcTn9LrFEs/MhLMNBHA0gcYM7HUAWS5o8PI6/cvR6tqe17
	 OoE5Fytr7hU6w7cafBSgAm4VLWdJnJImF3Np4uVgj1kH+Z7t6Cv/I+1yDkykXG6vYG
	 ObHDT5QTtL7JYuDbW1K3cCCLIn8bjOxtwY0DHaahDxQb7Ax2KCNoEH/7xXZIxNbVyb
	 xDLbeAwFBAa2QfLh3UlqnNIDFeKIMy1Ms1tvqTzlsZiqgMqMDD2n7x2VL6/AmAUYCa
	 V94yPo2hx1Vug==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Andy Yan <andy.yan@rock-chips.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	Sandy Huang <hjc@rock-chips.com>,
	Maxime Ripard <mripard@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18] Revert "drm/rockchip: dw_hdmi_qp: remove now-redundant call to drm_connector_attach_encoder()"
Date: Thu,  3 Dec 2026 08:47:45 -0500
Message-ID: <2026-12-03-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNAJJ36A1DGA.1NG018837Z919@bootlin.com>
References: <DNAJJ36A1DGA.1NG018837Z919@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

> So an alternative option would be instead taking patch 1, aka commit
> dcad6dd16e87 ("drm/display: bridge-connector: attach the encoder to the
> created connector"), so that any of patches 2-41 won't regress, if applied
> to sable branches.

Queued patch 1 for 6.18 as well, and kept the revert, thanks.

-- 
Thanks,
Sasha

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
