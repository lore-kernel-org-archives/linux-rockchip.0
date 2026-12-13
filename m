Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA7D606A31D
	for <linux-rockchip@archiver.kernel.org>; Sun, 13 Dec 2026 17:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vanhOdiI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsRlyzNa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TmGf1e5JEhnqEmp6dIZrXRH0ln2aQ7xqb4nR7bbSLh0=; b=vanhOdiILwfx5Ms0X7tQtHCxEi
	iqEmfx9dcW9jWSYq9lgWg2f3qzhb7YpJeDx3JddXlePluRitWvnGg6VmzNTao4N1vw4iJBfvd1zCN
	jmoH+oNbQK93TUV1XZB62oPupo1mBwm8jlLuvj2/EagJOUJ+ulXwIE62ZKPs3sDEMV7diOVIFT+RE
	uxnY0kjK/QbOsf5mQXIK7WeTAmY+ifpRA6MTXM55gcIzITRcFQUO9WaLVs9XPa/Xi8SzjcdeY7oiz
	53g5KVH+6sZNkNLsFBiKQ4tyJJMu77A6wbdPT2y86OpXjiYb8H4ZxDFYZNWBnYYL4GbPduXb87cHq
	52VNvigw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnXn-00000005SAw-2npc;
	Sun, 13 Dec 2026 17:39:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnXk-00000005S9l-13Te;
	Sun, 13 Dec 2026 17:39:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B514940224;
	Sun, 13 Dec 2026 17:39:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D2CC1F00936;
	Sun, 13 Dec 2026 17:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183567;
	bh=DknK8f78U26SN9A3F95DFrzclue0SmAP7sjqOX/1gHg=;
	h=From:To:Cc:Subject:Date;
	b=JsRlyzNaKZjquE7dZCORGZYrWDj51vBqhYP9stzUXUCybIYoogM/4HbqiS/Qn+62L
	 mDY/a5VEZcu/d5dQIqqCAa5aj9jNCIZ2xRHBMyUCKRtt/rXKIEGtasH+mmVtaz/DDv
	 8B5jjoGToq8l+PXKJ1VNzpYBUB1nwSNPl1DngDJZyxSfl/Li34BxR2ehcK956wbqll
	 8eopbfqEG7itb6cjGpUPOF6yHfsMlDxoQBFmUmP1k86BsjhiddeKREXspsiwCLb9wd
	 WjqD13gYll1/KmKuFjqgx8OcoNuomr7R4XFGU+/Tw1dVWKIe1DigQ1LROdFU4pClj1
	 2xwcRwh4tB91g==
From: Sasha Levin <sashal@kernel.org>
To: Cristian Marussi <cristian.marussi@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Lucas Tanure <tanure@linux.com>,
	arm-scmi@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [REGRESSION] linux-next: SCMI clocks missing on RK3576 and RK3568 since next-20261126
Date: Sun, 13 Dec 2026 12:39:25 -0500
Message-ID: <20261213173925.1577264-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian, Sudeep,

Since next-20261126 cpufreq does not register on two of the Rockchip
boards in KernelCI, rk3576-rock-4d (BL31 v2.12.0) and rk3568-rock3a:

  cpufreq: cpufreq_policy_online: ->get() failed
  [once per CPU]
  cpufreq-dt cpufreq-dt: failed register driver: -19

On the rk3568 panfrost also reports "clock rate = 0" for its SCMI clock,
it was 594000000. next-20261125 and mainline are fine on both boards,
and so is rk3588-rock-5b, which runs BL31 v2.15.0.

This looks like the Amlogic report [1] again. TF-A's drivers/scmi-msg
reports clock protocol 2.0 up to v2.13, but its CLOCK_ATTRIBUTES reply
has no clock_enable_latency:

  #define SCMI_PROTOCOL_VERSION_CLOCK	0x20000U

  struct scmi_clock_attributes_p2a {
  	int32_t status;
  	uint32_t attributes;
  	char clock_name[SCMI_CLOCK_NAME_LENGTH_MAX];
  };

v2.14 reports 3.0 and has the field. With 5b07c36129e7 ("firmware: arm:
scmi: Add centralized detection of truncated replies") a 20 byte reply
to the 24 byte request is an error, so CLOCK_ATTRIBUTES fails for every
clock, clk-scmi registers none of them and the consumers get a NULL clk.
37032253839a ("firmware: arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with
missing latency") only matches "AMLOGIC", and the vendor here is:

  arm-scmi arm-scmi.0.auto: SCMI Protocol v2.0 'rockchip:' Firmware version 0x0

I don't have the boards, so I have not seen the "Truncated reply" line
itself, and I can't tell what the rk3568 firmware is built from. This is
from the KernelCI logs and the TF-A source.

Without cpufreq the rock-4d takes 23 seconds instead of 7 from /init to
the first module probes.

As this is the upstream scmi-msg code, other firmware built on TF-A
v2.13 or older should reply the same way, whatever vendor string it has.

next-20261211, rk3576-rock-4d:
https://files.kernelci.org/baseline-nfs-arm64-6b1c66d61849c4b872ff69a2/log.txt.gz
mainline, rk3576-rock-4d:
https://files.kernelci.org/baseline-nfs-arm64-6b1e1c961849c4b8720b1282/log.txt.gz
next-20261211, rk3568-rock3a:
https://files.kernelci.org/baseline-arm64-pengutronix-6b1c67381849c4b872ff6c6f/log.txt.gz
next-20261211, rk3588-rock-5b:
https://files.kernelci.org/baseline-nfs-arm64-6b1c66d71849c4b872ff69a5/log.txt.gz

[1] https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

-- 
Thanks,
Sasha

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
