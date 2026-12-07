Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96221606A685
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 00:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SoNfuB8h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=sNLEXdnZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W/b6DUb5FO2JuWSogdlXFH6vdKF77zABkKVv+zfhoSU=; b=SoNfuB8hw3Q2RHG/pihcTFXDs/
	3ssip8zJu3ppkoIEL9cRHdI4E2w7bcI+qXPmODIzmyQLdKlXVPuy0odAUQxfY2kQ7mbtxo/oATyZF
	dQcQRF4vnMjah7ZI9StxPgijCZAyVFfqXSR/Od6b7s58uAdcjnycPswwO6NaHd/7vdiJkPSaqsAPY
	Dr8wpUnlfOV5gcgbQ8StwNVYPhk8Pz/QdLoSa3TWdAk7GHDvWQdzvuhee19+HvmlkeXjmNtXdrc6g
	xACKhI0eejGbUL5X52ib0UZUI05afmbOY4NGnnQ0E/PIp9L8kIwZlBThIJmOxri7h9/6KhnxhvT6R
	Ptl1AVjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaijm-00000007nDB-0ehm;
	Tue, 08 Dec 2026 00:07:18 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaijZ-00000007n8Q-1vLw;
	Tue, 08 Dec 2026 00:07:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=GxVGvByBarZxtot3woRgVY85P+QoSeX7AgWStkNZixA=; b=sNLEXdnZa5UnINt4lWAGY9I/NW
	5JG5dGF6mD60IEa1F9zo7OE0jnEvLVXTTWmtIepay+p4UiIwaaDdDNO4ug2MurxAGnf1jw/Sgqobw
	6JRXU55YiarXxvTV/uNjxublR05JWgBWnOfPXD+wBdd/DObEfJ8L3dm8J7lmjhMUPeKBoY7P65hSZ
	FSOgMjD+aGc6EAociWZ9hD7SwPjRCk488rSfI0T2mso/oeuexzoxC9KI8MqUoPuPrfFmvsNCdXsmX
	1lwBvwZL2mQcnYSU0V90yQ95sNalbU19B6OAJvLtSIXQjkf/aNONKlPANN94k590UEiBAMYk0vwt/
	d6DZym8w==;
From: Heiko Stuebner <heiko@sntech.de>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] clk: rockchip: Do not gate rk3066 PLLs when the GRF regmap is missing
Date: Tue,  8 Dec 2026 00:41:31 +0100
Message-ID: <179668688588.2247511.13115629835497034144.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205083117.2603316-1-praneethb2002@gmail.com>
References: <20261205083117.2603316-1-praneethb2002@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_160705_830250_B12C2214 
X-CRM114-Status: GOOD (  10.35  )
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


On Sat, 05 Dec 2026 00:31:17 -0800, Praneeth Balasubramanian wrote:
> The rockchip,grf property of the RK3188, RK3288 and RK3368 CRU nodes is
> optional in the DT bindings. When it is absent,
> syscon_regmap_lookup_by_phandle() stores an error pointer in ctx->grf.
> For rk3066-type PLLs the registration code then selects the no-rate ops.
> Those ops still install the .enable callback.
> rockchip_rk3066_pll_enable() calls rockchip_pll_wait_lock(), which
> passes the error pointer to regmap_read_poll_timeout(). All in-tree DTs
> set the property, so this needs an out-of-tree DT.
> 
> [...]

Applied, thanks!

[1/1] clk: rockchip: Do not gate rk3066 PLLs when the GRF regmap is missing
      commit: edff9a0b85ff7e3091b52e4cd8a3c1776ff0c4c4

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
