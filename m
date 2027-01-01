Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184A3606A687
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 15:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UqTmDsBd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQO9zNRc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=//kkZs7ZeA373EWIQAf99qtivulc0yTrES8gHE0xhQg=; b=UqTmDsBd6NMsb1qGZ2NgJzfYqC
	pWyxXcvIsUMMuBynTvdjMGqvKS7lVHP5WJ9Y+dtmaSNcdihHVamim3NqzrGJkD/GyRyPrMLAvObI4
	PrQEcZ0Qpen+wxzEiJFgz8NmXDv7OUkoqfVajk/t6RblkVhsHJtYoCuj9LYE9EHX+hB//4c42FjGv
	1BItHrYU4Z464i66P1/RXbbSqWyKjMkSeoakcvXmA8I0j/wSDFrRtD4l8Rhn32PjN1lrVI5LNwlkA
	8AP8MeYcD9RAmnCe6uUHxtMgUv6wl/5AnFKJRgW0GPoyG9DiOIQvTeDpQASTlK/E288ldCtZtWyiK
	vtDrTfbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWd-00000001bU8-2nWt;
	Fri, 01 Jan 2027 15:26:39 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWZ-00000001bTE-2Ql0
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 15:26:37 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38adbe81e8dso10417444eec.1
        for <linux-rockchip@lists.infradead.org>; Fri, 01 Jan 2027 07:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817194; x=1799421994; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YlG7PHb1zMCaR5pXaFkVr2vu/M3FqWbMIgiNej4cpc=;
        b=pQO9zNRcD/GaVrHxr4Nu62wTg5xG5obGhoWFDv/QQtQhTPl84rnQdFnfrkNjWI3B6z
         0CXw36FtwgLovfP+54xKs3ab0T71pwkSUtVroo7hhcWpMeWITULbqywwPIvlS5ceCF60
         XBUtNyELTIAZh4ged+lOkqwriVrtilH1HefNij5gKRvHgBrOZosTBdCo+v+pUXI8pus/
         n4Fj/r2lcnSj5eCEeaeNq+Q7aSQty9hYZOYujgFwYT6bKp+z28LatxjOZqxpnGh7Ooph
         3oetVeCRJ2aEqadkq1BTFJ6hGnC9+S+RsiYZ2g1L37eJ8AvO1RgoD48OarIUSo+JwaX+
         9MEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817194; x=1799421994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YlG7PHb1zMCaR5pXaFkVr2vu/M3FqWbMIgiNej4cpc=;
        b=vnf3mQvxNZ049+6eqX9C7afCEgwKzCJuhXZ7Ixr0fxTOppRAjJkYiETpLimhVGMuuE
         IAe7CczhgrtelbR+DedrqBGR7eyTWDWi7KEi2tnza8AII87AGoVz/9MbWM0mSzOjhulx
         /bpPKskmKWUZxHmLS/tZrvTn/AWXTjtVgbWW9aOYm19EWWSKDOcKOshGDS8z2Uhk9kFp
         7xAYUtVjtkNoJ6MgW3LlCippuMYlPu9bjp1Litm9gBifxBUumwUkFA1vsIK6VI/Ig9Mh
         sAxXj49jQE6lPi6ABZh6rKsjMmKuRUhMMPEyW7q/XSsukYUBELCnddFu6AqZ70zwAxjv
         2vdA==
X-Forwarded-Encrypted: i=1; AL+hErFn3WgElEUSdEDP15YnfTIZXpLmTjMqJ//z+H2paOg69djFOZTp6VdwVdtpns6eZQpdi7AWDQNCEqZ+33DkLA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEFsA2JOoz5onaxpE0iU7DIxPLXgk/lVIudclTp5H9y79F5UZpI
	M/DzFbNvJNoq+84GStmVqDPMqSXdbP+BEB9oue7o6vfXpVlcdIyQM+Oi
X-Gm-Gg: AZFdTZdHzOp8e+dwGxBMjMSn7cwLVCK84lHDQPeP6hLWbIu0s9cU07ZV5mb94UCQfQY
	osaYswe6ZicUbIcAPHhNsVADHW1KSoc8m92sFNcysfG85v66tUgBwKoZ1tHC2U8WHcCCrLf4LsO
	WsCDF/OgM9GYnOsvxOQxssJYNVTu/qzkAYYB2YUMCfzxrnNpQchP+aCLg0U6W0ypV5CIw0pIDrD
	g1bLSkd0ypTkrBfdXKh2WYsskifx6D57ZI/lo4uVwfqv35r4QD0xymvxsrxoIY/LMi7ydjZGNAE
	dqlZ6ijZreSTl8bgOQhnYSlr5ccDcn+DJCxKBXWlGrKYAUBhl0kyDbdTkUDjvpYJyoWukctjNwJ
	Hb4pfvK2fcOVpfU4Fxig/BXH0uIxXGAOJG7hcQzTm1gX3PIV9lfGLt3DkUf+ADjp3JaLyHpJyzB
	FVTur0l9hIju2eTQJbcnvRTLgrFx8b+De5J138tdGJfxjjQHw2pBxSoxKVqgAPUO2lsMCvHpbtO
	a/ypOtim5yRadZBAVZj5mvi76UGSngMuEPX4ZWWThhNcBMVaalwUOCKSMcAoyo/ttAPJmHti5Cp
	IE8MYe3ZaM6JwOJxqPI7Q2ivsAwnXlCbF77fjfzcBSONLJq8+dsdLgery0V1j+qwSott3RfbHqJ
	IQa4HdwpqzMihi7DU
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id 5a478bee46e88-38b18345ef5mr52833949eec.5.1798817194337;
        Fri, 01 Jan 2027 07:26:34 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:34 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Gyeyoung Baek <gye976@gmail.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] accel/rocket: Fix the removal of the NPU cores
Date: Fri,  1 Jan 2027 20:56:24 +0530
Message-ID: <20270101152618.1e69f08d28578c16@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_072635_621344_88D431E8 
X-CRM114-Status: GOOD (  13.93  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for probe and removal of the rocket cores, both for stable.

1/2 locks the two against each other. 2/2 releases the resets, clocks and
interrupt of a core while rdev->cores, which they point into, is still
there.

Changes in v2:
- Two patches.
- New 1/2: two cores unbinding at once could tear the device down twice
  (Sashiko).
- 2/2 has no devres action any more, which would have deadlocked on
  rocket_cores_lock (Sidong). Each core has a devres group instead.

v1: https://lore.kernel.org/all/20261230104711.12a127184be9-utsavbalar1231@gmail.com/

The lock in 1/2 follows Arun Iyengar's v4 4/7. On top of that patch only
2/2 is needed (git am -3). With Sidong's "Count a core only after it is
initialized" or Midgy Balon's v13, one hunk in the error path of
rocket_probe() conflicts: keep their lines and the devres_release_group()
call.

Tested on an RK3576 (PamirAI Lapis One) with KASAN and lockdep: v7.4 plus
Jiaxing Hu's v19 1, 4 and 5, with the resets and clocks still taken the
way mainline takes them. Failed and deferred probes were forced with a
test-only parameter. I have no RK3588.

On the board without the patches, 100 runs each of module unload, rebind,
a failed probe and a deferred probe give 1400 to 2800 use-after-free
reports per test, from clk_bulk_put() and
devm_reset_control_bulk_release().

On the board with both patches, 100 runs each of: module load and unload,
unbind and bind in both orders, a failed probe, a deferred probe, both
cores unbound at once, unbind against rmmod, bind during unbind. Five
runs each with delays added inside removal, release and teardown. No
report, and the NPU still computes the right results after it.

In an emulator of the board, with a delay added, unbinding both cores at
once oopses in drm_dev_unregister(); with 1/2 it does not.

With Jiaxing's 3/7 the resets and clocks no longer point into rdev->cores
and only the interrupt handler does. In the emulator a DEBUG_SHIRQ kernel
then reports rocket_job_irq_handler() reading the freed array, and with
2/2 it does not.

Left to Arun's series: a file that stays open while the cores go (7/7),
and a rebind that takes the slot of a bound core (4/7).

Utsav Balar (2):
  accel/rocket: Serialise probe and removal of the cores
  accel/rocket: Release the devres of a core before its slot goes away

 drivers/accel/rocket/rocket_drv.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
