Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB2F60A5BC7
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 18:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LW7cOMoC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=X8HpqyGH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ofnQF9Wg9fRtPMxrgnl0wnykrMC2Uu6Q96IONZeNXuE=; b=LW7cOMoCoucvxtpEUWEF3iGEZU
	MJy9lgFoVdB8/4Pv3p1YcHc29MFe7gg5rAOGYXS5MOG47EVVV5w76rZfjqr8eHxHvexglWIjXxdQj
	ReLlw4hUnyyE041pM+QCq6TK4RRHFVmyk4dDIMVPZ43tnt7M0eIQ6Arsw1nhzocFYIGod0qItWyaI
	g98yZTSqMFC3Ozcd2JYvO2ZsO/vPWLdObXxP6q2cGEZyqzDgAZ8gZVxv6I8uBdwFX64erZP+rUejd
	WhfOCmZnwbLgOqhgXDTv8ZRQgsMPCnYJZs56s2kawabKxmFFuzyrv1kM14KCZkm/phevt4pHfOtW2
	+UpkXeZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69X-00000005ckA-1X87;
	Mon, 30 Nov 2026 18:31:03 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY695-00000005cN5-1gJG;
	Mon, 30 Nov 2026 18:30:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063433;
	bh=95BM9BMUFqHRUER81wT5jxZ80zFQbpw4B2ou+FuKekw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=X8HpqyGHkpGy+jlK9y7oxVkdE3WtKYKbCfhLIinWiEoT6YLP/NkpJ2399XXRl7AAx
	 QwkPPRTbUBamO4K6DKWmkk6Q4ZN9Jyl0Jyhp1WkONDQmPRzKb98eINRgQ+Gd+qIG7t
	 00XFudq3eQEITZa7tmjAxr9+il6FYIknXSuD2dhf7iAh0IHUl/qL5a79A7HkuLUnXZ
	 DBucTNOy47TNU+Pug9QRk5Fr/2k9n8K+rKKIaF6FgCTKWTQvO0MdC6sbMEfWfZwBzY
	 NUrxp5qGeVcsk84/IjF07ch6ZXcUMvMGepNLbae8Br1HmbOtLYEcN1C0iEWiUXWUcQ
	 4zkZ1TEZZzERg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C082117E0E34;
	Mon, 30 Nov 2026 19:30:30 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: p.zabel@pengutronix.de,
	mchehab@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	conor@kernel.org,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@collabora.com
Subject: Re: [PATCH v6 0/3] media: verisilicon: remove unused variant and code clean up
Date: Mon, 30 Nov 2026 13:29:30 -0500
Message-ID: <179606297689.348956.13164210369115973770.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260930151241.58233-1-benjamin.gaignard@collabora.com>
References: <20260930151241.58233-1-benjamin.gaignard@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103035_593238_3A0F022F 
X-CRM114-Status: UNSURE (   8.48  )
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


On Wed, 30 Sep 2026 17:12:38 +0200, Benjamin Gaignard wrote:
> "nxp,imx8mq-vpu" variant has been tagged as deprecated since 4 years
> now. This series remove it and make some context's fields useless so
> remove them too.
> 
> changes in v6:
> - rework patch 1 commit message
> - remove pw-bot tag from commit messsage 2
> 
> [...]

Applied, thanks!

[1/3] media: verisilicon: Remove deprecated nxp,imx8mp-vpu variant
      commit: c2860fc0edcd999990564464b518fbada705967d
[2/3] media: dt-bindings: media: nxp, imx8mq-vpu: Remove nxp,imx8mq-vpu
      commit: bc38ad1e92786ca21bb26d6d774521184881dc05
[3/3] media: verisilicon: Remove useless internal fields
      commit: de3be265186f52f0e3abd8de87b579fa4286731c

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
