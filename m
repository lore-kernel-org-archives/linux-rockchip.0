Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E96C606A33D
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 00:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VuhoA7Hh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w//KBDy2C/YrkZ5JE/G8u+xi6RiJ32EsAj4++AHAHw8=; b=VuhoA7HhO7eJ+8Syz5o54ASb9d
	au+gDdKS1F71ezQpgrZ4aoL/R/cQG2wt/ONhifdaXloVdz6mbnoVljAYQ1rVVjY1CmAXKCLouzbNc
	3/hY8OTX2v1TcgpyuPULud8FR3a1+81iKUkib/H0Aomtqsnt/cd9t0x5fNWfGXKANZY+COTGM8AFH
	Ld3Gm8VAmnpwI0eNSxU5Nnf2gCpWK1jEW8BEb2KOjcl9bA0OqXQORQkkEMVO0+0+87GdcLwQ4rFjA
	O9a8V6TDZ3D/D/+5c32YDWTcixtyBSVoOXF3KhDgozedRe6AjofzAWN9HiN5nCJkKoIgchhoBhckb
	+ZKLgEPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBo4-000000067vF-2onD;
	Tue, 01 Dec 2026 00:33:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBo3-000000067v9-1GXx
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 00:33:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3AE344EB1;
	Tue,  1 Dec 2026 00:33:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77BA91F00893;
	Tue,  1 Dec 2026 00:33:14 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 1FA5D180BB6; Tue, 01 Dec 2026 01:33:12 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: linux-rockchip@lists.infradead.org, 
 Chris Morgan <macroalpha82@gmail.com>
Cc: mfd@lists.linux.dev, linux-pm@vger.kernel.org, maccraft123mc@gmail.com, 
 heiko@sntech.de, lee@kernel.org, sre@kernel.org, 
 Chris Morgan <macromorgan@hotmail.com>
In-Reply-To: <20261111205627.56652-1-macroalpha82@gmail.com>
References: <20261111205627.56652-1-macroalpha82@gmail.com>
Subject: Re: [PATCH V4 0/7] Fix Incorrect State of Charge for RK817
Message-Id: <179608519210.463519.8298119306445252901.b4-ty@b4>
Date: Tue, 01 Dec 2026 01:33:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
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


On Wed, 11 Nov 2026 14:56:20 -0600, Chris Morgan wrote:
> From: Chris Morgan <macromorgan@hotmail.com>
> 
> Users of the popular firmware RockNIX had identified a few bugs with
> accurately displaying the correct state of charge for RK817 battery
> devices. With the help of one user analyzing the code with Claude
> they were able to identify a few potential bugs along with potential
> solutions which I was then able to verify. These bugs are as follows:
> 
> [...]

Applied, thanks!

[1/7] power: supply: rk817-charger: correct spelling of coulomb
      commit: 125e04a94576b96988306d199d76f28ac4af8e93
[2/7] power: supply: rk817-charger: Fix NVRAM SoC value
      commit: 150cbcfec6632d24008b440dfc04dacb7979172e
[3/7] power: supply: rk817-charger: simplify re-initializing coulomb counter
      commit: 555e82a71a2835dcb7366e3b7f0e907ae9458580
[4/7] power: supply: rk817-charger: Resolve boot state of charge from coulomb counter
      commit: 174a9932104cafb7ee1a4742103a423724e4044b
[5/7] power: supply: rk817-charger: Expose boot voltage and OCV values
      commit: 5c9b3d51d372de17d06376757dba7e067f05b5f9
[6/7] power: supply: rk817-charger: Clear SYS_CAN_SD reg by default
      commit: 1db18194e9f2d2aa56158f12a0e0751ab8e69fc6
[7/7] power: supply: rk817-charger: Clear full charge cal on resume
      commit: 9bf363e543c976eef729c656b1a470750e6b5dd8

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
