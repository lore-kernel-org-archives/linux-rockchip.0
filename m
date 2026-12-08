Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A26606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 14:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IMVJfgL/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=qnh6m+Ov
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kfiTb5dzd7XhKZNkQG3OtJLwTClN6jgxcEkcjYlNAdQ=; b=IMVJfgL/GwNZ1EZ9+k/pfstL8l
	M2ynvWowKOPbIQDsrwk3E+pVIlBM4BVxUn0g0iVevJHqbmh3tGzdmhHlWcGMbJ/uhG3UgQDPjUROv
	AKSyG8Cfq8sPXqQsBLYfbKxQuS8uD0uarPEtdArK+TKJ4khMfwGcxatfWxIvvATZx1d+V2VduDp1f
	1ZUORZC40NZ6DCVhjrAJ7aa7zuVyV2I2pKxbRRWi4baikNfuHOMBWN59kIoZ9mbW0YnYpE6N6yAzJ
	lbw63DlWRsvsDQYzYz5SnGcZHrJDIa9HNGSKiAifxW4wJLpIClx2BFaQ1OsA1w7pD+/gBjPTAocv2
	rrONBAtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawAP-00000009E6v-2C7d;
	Tue, 08 Dec 2026 14:27:41 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawAH-00000009E4u-3r8h;
	Tue, 08 Dec 2026 14:27:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=cMFWpxtPny0TWNB/RxfZ8rIYoOJv6C71gtuHzi0BpsE=; b=qnh6m+Ov3ZTxrcBMUMb1XMNdV6
	xTgqwSkNTiRNGyWIYgOC8KsAR9rvF5Q6kK0emDlTQQmdT3tz+LqUs0j2HxOqaq0apuMAszK4HgBBI
	HsT+Jg82pyJwrYkY4YlTFPYgv7g8iKpQujUA5+8kUHqdFegseUnIsDQyJOjcg9wYzIcpn5e4Vp+nG
	xLkCP9FQocc0HTLmCe94uBI/a1WfsYnD/qbmn8QCdmR/QNXGGDX6l950S0eahD/lt06HwB0ojmvpW
	M3SAKz6oijg0OsHS2FM4YwKN0ZFDWlXKTIzAyXGDy1ILk0TUZXB/EiCQI9wdpeKb2b3kXD2vwFa5T
	OEytGD5g==;
From: Heiko Stuebner <heiko@sntech.de>
To: linux-rockchip@lists.infradead.org,
	Chris Morgan <macroalpha82@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	shawn.lin@rock-chips.com,
	linux-pm@vger.kernel.org,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	sre@kernel.org,
	t.schramm@manjaro.org,
	xsf@rock-chips.com,
	Chris Morgan <macromorgan@hotmail.com>
Subject: Re: (subset) [PATCH V6 0/3] Add Cellwise CW2217
Date: Tue,  8 Dec 2026 15:27:18 +0100
Message-ID: <179674003494.2345310.3740687526954662529.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175202.3423121-1-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_062733_963234_36E0E2ED 
X-CRM114-Status: GOOD (  11.60  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 07 Dec 2026 11:51:59 -0600, Chris Morgan wrote:
> Add the Cellwise CW2217 battery gauge driver. This driver is based on
> the sources used for Rockchip's Board Support package [1] but has
> been updated to use the regmap API and devm helpers.
> 
> [1] https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/power/supply/cw221x_battery.c
> 
> Changes Since V5:
>  - Added myself underneath the original author in the header.
>  - Removed cw2217_get_chip_id() since it only really contains
>    one specific function.
>  - Corrected M to m for the abbreviation because we're dealing with
>    milliohms not megaohms.
>  - Replaced i2c_set_clientdata() and i2c_get_clientdata() with dev_set
>    versions.
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro
      commit: 89e4c72e8bb2074b71d030320aeb9c24705453b3

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
