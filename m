Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0368606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 23:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gy3sn/Hu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=QGngbR7p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JfVvg62IATnHpprfo12wbHzzSqHU2UuF4M9Grs6omsc=; b=gy3sn/HuKzA9uhmeTb9FpMq5Ow
	rqg40yBIpECmhJJVMQWiN5DwGHqdBV0u/0I+MpmtqYq8R9/400wbcoWqkp297+U5q47eIRqxZvrP3
	1uZNTFYDTFIafxUhi/zTPTCV8Y9m4aKMrrZhuBMMHVTL8SyJwNCA2Cb8mXWwHGePbJUZw7HRbonum
	2TH6oNXmMmA07DiWnx+GnxVmVkMGF7S4es10LQcL/DszguvfrCjVFNy0JsrHYKGyzOdenSa0dZcXG
	ljarVmUzLrkwxg28fDqCotAYanZkwNsx1mORW6l4EzhdBi7nXW+u3rp5301xSIPvMfsYjKYJwcQ1H
	YQba70kA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLJ-00000007kmt-34Uw;
	Mon, 07 Dec 2026 23:42:01 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiL9-00000007kcu-3ykZ;
	Mon, 07 Dec 2026 23:41:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=PZvfKwMJGHeLW+R6a0kDadVRa4zB+IDqsIktFRVuneI=; b=QGngbR7pyGFVjqVGyHxmv2U9ed
	lHzHbFE2ExjDhwABBfHRyhvZG3I0PcIh/OhFK6jzTgegk8lcEHnpkzZZjA1tZya8VOOwQD4z9okLd
	Cd8mSuzpwHYP3HdHwM88cAYZNXIkaLWmMpgnaBCRhwtf0dEFViV19/u+fGmplBev7GnPDEw0D9QfQ
	bV3zGUXEkH5Gkhqn6tiWxuHeTJv05RBUC3JiswJvyLfVuGgjN9GK0/M998lqVBOBMzzdveAMdsISC
	ZMxB8HeYUn5Dzbu2468QNaKcdlA6Otd5lRl//eYSlUZtoLHGRxrI3BeQ67wDjFbESmqMpR7NLZC7Y
	vCBVZVqw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Velkov <iav@iav.lv>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Artem Shimko <a.shimko.dev@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Add the watchdog reset to RK3399
Date: Tue,  8 Dec 2026 00:41:26 +0100
Message-ID: <179668688576.2247511.4715662974868078569.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261027-rk3399-wdt-reset-v1-1-de9615abb0ec@iav.lv>
References: <20261027-rk3399-wdt-reset-v1-1-de9615abb0ec@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154151_993173_52470CB5 
X-CRM114-Status: GOOD (  11.36  )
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


On Tue, 27 Oct 2026 02:20:40 +0200, Igor Velkov wrote:
> The RK3399 watchdog at 0xff848000 is reset by SRST_P_WDT0 (bit 5 of
> CRU_SOFTRST_CON20), but its node has no resets property. Its clock is
> gated from SECURE_GRF_SOC_CON3[8], out of reach for Linux, so without
> the reset dw_wdt_stop() can only set WDOG_HW_RUNNING and the watchdog
> keeps counting through s2idle: on a Kobol Helios64 and a ROCK Pi 4A,
> s2idle longer than the watchdog timeout ends in a watchdog reset.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Add the watchdog reset to RK3399
      commit: df58e045be9dcdd5a51c2ebdf93d5146410bcbd5

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
