Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBB9606A334
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 13:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pEOk080v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zG2oxNan
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=stGZqChYeEGTR6L6rmKwo8SqdgcY1Mj1a4+cY2gKInw=; b=pEOk080vryaBh3MhF9w+c5Wzvt
	vsMDsM3zYMeUV3L7wVee/zkLNov8/YZNPVAhhfNMD7MvxmpDBD4eQ5XCPbXDriF9CjwYUZ8DgUZPX
	CXA+5uMbn519QfxJDRZZnOBpcnYupaHS9vMAoXodkPSzsWZJKK6nSBJjnWGdDBsbfJJEozUmwtvDB
	oTw+ozMT0hZzZZpbCkkMHl5laHzIhdGWiKXA6q40u8+Q7qS8b8IXFsPRq+ajJBqrNtx9aQMTloJqm
	8ER0XdgcRosPz/da0idqXwJtBNWriVNXJRErjZpn+ZYuNh4nZuHkqplchLvL10zZiaDzC5yOWRrth
	reF9gj1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHwr-0000000CA3x-0Y2p;
	Wed, 09 Dec 2026 13:43:09 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHwn-0000000CA28-0iJz
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 13:43:07 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b402824d07so615649a91.1
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 05:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823784; x=1797428584; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=;
        b=zG2oxNanli1W/KlAyAaUmsaBAUad27Lghk8S2pAE5XTHzRGk047fyTW9Pn8FH4lcAO
         VbssseGG2mz3FDRjAwbHDsegZw60JWY7T0PKpyQJuIIu2uLnoPY+7U0RXwSFp9tMeXq6
         KIiNSxb4RQqnDyJ1+uawTJlD2B1cvOmzsg8kgElYQTn5QDoFN+JlukRYbfdE/9xsj8/5
         twTtXgcJlDLdMBNYMO6OyjBiXOAKRIlX+vlOazoH0uCesEkCyFSMJjl9snT+LEwnaElp
         yoNnxjuapdNkxfW0atMuu+AMGQMIbkdtjm4QFUJbzHlTavvIUJnJahcagtiQ4Q1M5Gjs
         f9+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823784; x=1797428584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=;
        b=JfdZzCro8v8IlgHXyf3w6zVuCtkl/PyOhZHaTq0rYeoWlMsDa2PyPS1W4RTLoVwkYx
         /nn/06vY1b+PzEM3hG91tzxva8FHqwyFEHEHgBd85iUv/U77Ej5YxjndN1XLcHyjx/6d
         xMKtvWAupLaSE2Plw5hzANQ6LwjDJCb0s+67feXiFwbEhz4yVmw7M4SSanQEQoVzDdo6
         9qNpZRbPe6nuXH5z5qTBYg1hPOvtGnIz3vW8p6LlWDJJCXKwN9XNnFypGYFErvlDEmKJ
         nPx/So5VcpOYJOAkfB36K0xql+9YsHYGm4y/jcw7jXPwNkfMk4Z/kErysASqKzAZqtmo
         rrAw==
X-Forwarded-Encrypted: i=1; AL+hErHx2sJvVfag9JANR0mrzAIZWesui3ig1LNnSPUeXIj0mbkrIsaHU53Zv+VZWfPnmXbUMQ+kPnDNGAKmbcURuA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHLiOBzWsyDwvUZYKK2/e3xBTYuvDa1LPNpUGMKmrAgjEnbIEAc
	EWbXGI8mGpljTuJO0x8uM1C/Rq6KO2fJu8pj679lnpr6GdyoM+8HFgft
X-Gm-Gg: AZFdTZfQXvcI4H5hs0yLT17whRgmeftpniM1lJwb1ktLEg13SVFs3Wn883PkDoMkvTT
	N85R/sOgkND1IYvyKG5Kdh65Eee1J3iChHWHB1Cs0eGK5qRCbhuB9xu3ToKmfTH8qU5xVTF9uG3
	rWWY9ccv9clb/pzV+U10HNGrXEC6xRow7BGUd981+6ZorpuMnZklQ/BB+mSrnF5WSoh2mNTfWIr
	Z/btHu9T+5JyHLgKjX7yE7zpW5s3kXdO3t9Qj+1pPLzmDxr+zHwpJ9+j1/sgZ2YLpQ1f9aZbOgp
	JZZyd2mIUVdpIgsb6hl2GzoMWFHiMWZOmDwXcngn+o5Pk+QQxk+VUKKqj7H2QJKYkMYk2T1QNzH
	0nvlpKd3YJzczixzvJCTalcIMr+rZDomBuxrtlOcHQjNnF+Fw1SJMDSBDdTgTOtdGNKF8J7FwlW
	wbFTT96bzFxSxurV/XlIh1kdnzPZ3QSZJyuFGYd0XjTaOkRC10gy+raWnnA4bSsxXTJQEnMOseb
	62hmlK+xiMHms67OQTlFZeJBpCc4evPqQShMNf8RnnItCnl9qlUrQ6wsT5SsIRSkCfn4PW4zaY1
	YeNwPYAD+sioFg9jOtMDXYkQE/3K/dWdHc1drpvkKkI/Ayv41bU9OARchXZ+o1zk/wiTvPYQ1uV
	KqSvvQL0LWMW73C9OSye94NNOpGQ+GYLXunt7Bp+7iBkg547DM4WaEJNZVtJDWJU0
X-Received: by 2002:a17:90a:d2c7:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b86f55428dmr3129648a91.57.1796823783715;
        Wed, 09 Dec 2026 05:43:03 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:03 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 0/3] spi: Fix and simplify runtime PM resume error handling
Date: Wed,  9 Dec 2026 21:42:46 +0800
Message-Id: <20261209134249.28957-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054305_203366_6C71B348 
X-CRM114-Status: UNSURE (   9.45  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes and simplifies how drivers/spi handles a failed runtime PM
resume, by replacing pm_runtime_get_sync() with
pm_runtime_resume_and_get(), one patch per pattern:

  1. an error path that returns without dropping the usage counter,
     leaking it
  2. error paths that call pm_runtime_put_noidle() before returning
  3. setup callbacks that ignore a failed resume and access the
     controller registers anyway

Patch 2 does not change behaviour: the usage counter ends up balanced
as before, the code just no longer has to undo a failed get by hand.
Patch 3 makes setup return the error instead of touching a controller
that may be unclocked or unpowered.

The patches and this cover letter were prepared with the help of an AI
coding assistant (Claude).

Yiwei Lin (3):
  spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
  spi: Use pm_runtime_resume_and_get() to simplify error handling
  spi: Handle runtime PM resume failures in setup

 drivers/spi/spi-fsl-espi.c     |  5 ++++-
 drivers/spi/spi-nxp-fspi.c     |  2 +-
 drivers/spi/spi-rockchip-sfc.c | 12 ++++--------
 drivers/spi/spi-rockchip.c     |  5 ++++-
 drivers/spi/spi-rspi.c         |  5 ++++-
 drivers/spi/spi-s3c64xx.c      |  5 ++++-
 drivers/spi/spi.c              |  3 +--
 7 files changed, 22 insertions(+), 15 deletions(-)

-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
