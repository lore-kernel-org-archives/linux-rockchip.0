Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB810606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 11:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wi1xeR8J;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N81mHxbQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xkq2NcPt54WZUaHDMDj8PmitROTbSL7TAJpYWohM9qM=; b=Wi1xeR8JFyuBsftf87va3jmcV9
	/rRHzZ8l70njKZWbRfUUxdaqXpJS7AIa2oM6LyyDmTx783f9Y82sZOS72071UEOKp0v0z+votfqHD
	IxpMVwZrKWf8TzGw2qSjicJsV22bvP1JFHD3hroSwEJmL4Ex+q5ujyFsgH6GQBmdvJTOVPXWoSPfW
	Dc0v5ZV2qmaeha4mk2m3hVw6W9RFpWEPOQsP2UfC+almeFUQN8GaF1+maMPbzFrbkc0lDzVt++CI6
	EK3Tjs+ZDREhigBQFF/O6dFNC5ONV2HKOscMgaPScZ2NVdtbuG+DUyS2s6ZERD5SscwJgzHHhTz8r
	Y7+ObNVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW8q-00000002AI4-33A6;
	Fri, 18 Dec 2026 11:28:52 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW8k-00000002AFp-1q12;
	Fri, 18 Dec 2026 11:28:50 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F1000143D;
	Fri, 18 Dec 2026 03:28:40 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 43A1C3F632;
	Fri, 18 Dec 2026 03:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797593323; bh=RocN15QCzx66f9wPpZJJEXoR7/r1a3J2QWH96Lngclc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=N81mHxbQdQJ4bmnKYRZ0/9zX0PPaU8STw47FcYDcFNRUA5iyAPZyn2mNpMol6Z27y
	 7YuLKYzGktLcCCrraiGP8GYzBxjgkytlWOlysK+puo26GAMn/wXaBGp97QxxBZoGUX
	 oWLUVi/QZE6+gUvz8E8FI9NZANAXuC6CDkX0A0pM=
Date: Fri, 18 Dec 2026 11:28:35 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Lucas Tanure <tanure@linux.com>,
	arm-scmi@vger.kernel.org, linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] linux-next: SCMI clocks missing on RK3576 and
 RK3568 since next-20261126
Message-ID: <ayUY49nfszyvFZlX@pluto>
References: <20261213173925.1577264-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261213173925.1577264-1-sashal@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_032846_568518_2ECCB831 
X-CRM114-Status: GOOD (  21.78  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 12:39:25PM -0500, Sasha Levin wrote:
> Hi Cristian, Sudeep,

Hi Sasha,

just spotted this mail of yours now somehow...

> 
> Since next-20261126 cpufreq does not register on two of the Rockchip
> boards in KernelCI, rk3576-rock-4d (BL31 v2.12.0) and rk3568-rock3a:
> 
>   cpufreq: cpufreq_policy_online: ->get() failed
>   [once per CPU]
>   cpufreq-dt cpufreq-dt: failed register driver: -19
> 
> On the rk3568 panfrost also reports "clock rate = 0" for its SCMI clock,
> it was 594000000. next-20261125 and mainline are fine on both boards,
> and so is rk3588-rock-5b, which runs BL31 v2.15.0.
> 
> This looks like the Amlogic report [1] again. TF-A's drivers/scmi-msg
> reports clock protocol 2.0 up to v2.13, but its CLOCK_ATTRIBUTES reply
> has no clock_enable_latency:
> 
>   #define SCMI_PROTOCOL_VERSION_CLOCK	0x20000U
> 
>   struct scmi_clock_attributes_p2a {
>   	int32_t status;
>   	uint32_t attributes;
>   	char clock_name[SCMI_CLOCK_NAME_LENGTH_MAX];
>   };
> 
> v2.14 reports 3.0 and has the field. With 5b07c36129e7 ("firmware: arm:
> scmi: Add centralized detection of truncated replies") a 20 byte reply
> to the 24 byte request is an error, so CLOCK_ATTRIBUTES fails for every
> clock, clk-scmi registers none of them and the consumers get a NULL clk.
> 37032253839a ("firmware: arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with
> missing latency") only matches "AMLOGIC", and the vendor here is:
> 
>   arm-scmi arm-scmi.0.auto: SCMI Protocol v2.0 'rockchip:' Firmware version 0x0

Yes that was the fear a bunch of vendors using a buggy and unversioned
FW (0x0) notr only AMLOGIC...

> 
> I don't have the boards, so I have not seen the "Truncated reply" line
> itself, and I can't tell what the rk3568 firmware is built from. This is
> from the KernelCI logs and the TF-A source.
> 
> Without cpufreq the rock-4d takes 23 seconds instead of 7 from /init to
> the first module probes.

I may have some rockchip to try, I'll give it a try next days...

> 
> As this is the upstream scmi-msg code, other firmware built on TF-A
> v2.13 or older should reply the same way, whatever vendor string it has.
> 

The problem in all of this is that the FW is NOT versioned in a way that
is visible to the SCMI stack, so we can only apply Quirks by Vendor string...
...or just use a catch all NULL vendor string for anybody, that would mean,
though that the quirk itself is meaningless and we allow any current and
future FW to just be out of spec...(unless we consider now 0x0 the buggy
version for these vendors and believe future FW release will fix the bug and
the versioning...based on experience I am not so much of a believer regarding
FW matters :P)

> next-20261211, rk3576-rock-4d:
> https://files.kernelci.org/baseline-nfs-arm64-6b1c66d61849c4b872ff69a2/log.txt.gz
> mainline, rk3576-rock-4d:
> https://files.kernelci.org/baseline-nfs-arm64-6b1e1c961849c4b8720b1282/log.txt.gz
> next-20261211, rk3568-rock3a:
> https://files.kernelci.org/baseline-arm64-pengutronix-6b1c67381849c4b872ff6c6f/log.txt.gz
> next-20261211, rk3588-rock-5b:
> https://files.kernelci.org/baseline-nfs-arm64-6b1c66d71849c4b872ff69a5/log.txt.gz
> 
> [1] https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/
> 

Thanks for the report,
Cristian

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
