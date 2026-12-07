Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8A4606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 23:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H7/0WoAw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=pElbwsRk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ApjNJnpLSqtntj11mpR44WDeuKvzQgms9L9tB2ECogk=; b=H7/0WoAwiadUDrlD96ommXC2Zq
	FvOVHc262M1nEmINTSc/q8ZFFpf78YKv2NuCeOKYWRRxgT3hw5eTdEC2o2YPK2tCSvz+4cweJ1YI4
	zPG0dEOMudd2KvRYdZLO6AU0yWhCIoq0yIHjjjoAkeh1oOLJUKHK7FC8nhfe9kAk2a2da8uPT8TEG
	5i2GoeH2bwmCH5j+Evv2sn4SG9686fdumuYBFgTLJ0tU89mbhHvz7E3GMuCHry07xb6qSHS4/MMKj
	h0xVgWvho+1Ei8kbUsdiKv51yrvVZM+nb+IkYG+5sL5jNlJPv9Wk/z78GLa5KeeuZJFRYo/ccvZYC
	Vf0Ofi/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLO-00000007kyb-19ak;
	Mon, 07 Dec 2026 23:42:06 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLA-00000007kd1-1WNB;
	Mon, 07 Dec 2026 23:41:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=yrBKqeN3EAUp4T1YAmLZ8ex3y5h+sDIJr4lTjCJmrb4=; b=pElbwsRkm5r2YFKwPsnKnZdAZj
	OqUtwKuUpRO982wIWsgfrdMRq3lLeQiMiaRh9sly2r4Jz1C0eD1C/kjvBlJh7E90q1sP7K7So+F+o
	hbGHuHQjL5xyZsMEJIzsJSfHkKtIm6J0iNwki5pxlkkkFOSIJuOpr2xaejGk/WaJohVZu6yPiewPm
	17Do4gVLeDTZ44DhurI6RfpvK/YXEvXb/9r7Kot0PMp90qYuDUGFGijYDkrbN+C7ifh5yPxnbZkbI
	znJljLCyLri43FUVcG1NqeGLb7huPR8AuqRdnHLJ1o6JdIWPAATtXxTKiq5PBvnfzn5rUz9pOaegw
	W+FN+JfQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Add Bluetooth to ArmSoM CM5
Date: Tue,  8 Dec 2026 00:41:24 +0100
Message-ID: <179668688582.2247511.12045873828173015720.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127082340.644739-1-gahing@gahingwoo.com>
References: <20261127082340.644739-1-gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154152_406924_148ACAC8 
X-CRM114-Status: GOOD (  10.05  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 21:23:40 +1300, Jiaxing Hu wrote:
> The CM5's BCM43752 (BW3752-50B1) has its Wi-Fi described, but uart4
> has no Bluetooth child, so hci_uart never probes it.
> 
> Add it as wired on the module schematic, with the HYM8563 32.768 kHz
> output as LPO. The binding has no BCM43752 compatible, so use
> brcm,bcm43438-bt like rk3568-9tripod-x3568-v4.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Add Bluetooth to ArmSoM CM5
      commit: 68481fe123ff77964b53b5ef61743279fda79c6b

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
