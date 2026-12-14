Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6C4606A33E
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 12:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bv5d4e9B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMR2s9f7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GDKAouCuu+FH6/8lk3iEGOli9VVs8qYC7a6QrKMvVjc=; b=Bv5d4e9BRAuHzcEsPwRQwj13cx
	tlbleknOBzw38AQQgSGjiwY7J8pH97OmX++RCmdj7+WAaC02N+AWqrifQZYugncoTOfS1jvg1IOIZ
	u5M+wd7zwmWE8wa7PeM/VU268vl/A0HB0jPpkqc95xgaFInHmqWHCkCWl55YKpGfCSb8uvzFiVGDb
	MItH6syVCmChm8cvIZt3Q8DpVAs6R2ggQXO/Wvptr52HeNnx4a9B898PrFEJxiluk+8ZnfK/lx/aI
	Bx63Ap4thYkosjK1xe1CCmQ/eajyb02E1NCyh5Zr37Zw/+ILOinEzeTGAUvUQUT4PMeQCzkrmAbrd
	vHkBEmhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Dl-00000007TzY-3kIa;
	Mon, 14 Dec 2026 12:32:01 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Di-00000007TyY-3tsw
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:00 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38699cf08dfso4977729eec.1
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 04:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251517; x=1797856317; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
        b=YMR2s9f7NkvB+Fu4mPZ+mZUVNnRX7ynClxHTD63uDQ7kgN5/dl3aiKqMAXofTJtzW8
         RTlpMgTcX7lE6LwkKritn4g9sSvYkmQO6UJvDKafDnJcSr8TiYhu376hEd6LiP5/a5IA
         g0YRep3COsiJBqBSDY9kq9t0/mJSTlD/PMVbLfMU4mq9VDHuQJlLSsaBhQwLRkTjd5IZ
         qTeTZlE9wU7m6Rf2CxXc9aEFAZEKwG/TT4VmIUNdxOcqUL7yWlwQBrvZnT5RWKUsSd1Z
         pTiD5HTgPzoiLTlPIBgODASmbzKjpzt3fuQH0qBtaYptxghLjWtcduxGdO6NQXgGHSV4
         d3QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251517; x=1797856317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
        b=UbKsNreX24ROxGcEfI0H8QfDQafqgnLb0wGTI2p2/kdP/yNzb51mSLoSmg4a52F+Rl
         oAGriXDIpOPrJ/9A7CI4cvRvnbUcQMR1pisubGKqSnotBl2L8O3VVgnBNvwYChxV3Xi7
         NU9QRvb1IcfewVWQhe8cSrumSc8PED32reknDmoen8zoNv5C2LzzISCMxd8npRHZa3cq
         iN7f3siUgJwsPqKWsf6KjyWAD6jjXg34rf5BbeQbqoGenh31Aa+JPYMSdrOssaTJzSaF
         o25HugZvlF4xzB9LsQs4ErkfVrcd8rcieY+W3KSFg/LUqjIh8kq419RC35bo2tHZlVn8
         3m6g==
X-Forwarded-Encrypted: i=1; AL+hErFyY/+yss3+tnLQeORR2BN/zell5WjqvL7dicgL+rjzE7DPaV8kQGt9BFdakYZ1ku1OM1Wdzmexdy/dJTELxw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+Xi5cQDTcTKsiMRblGgpMoa5pxZuC3J4dQQBmQSdXnHZQjIACr
	WzRs1V7DHE0Yytny5ppO7t6IDT9m0yHu55g4vxA4Nuq2Di7s3D4EFBmY
X-Gm-Gg: AZFdTZfi6TW0qLnXb63OOum4hj1VrpXwPQWkrrAuZ3aRhIWjmleHN9hV+EYW2VHmqaD
	eeKWclXQ+ujIKH+A36IyrvU8LGPeaWw6b8Awr/Mwm6SZbJEb9Z1TDpcj44hHpZObO2Ted+aqdNr
	gMJBzdSGTh8rivP43H7/3xiUZidIdP7KH32a/hW4nPuK6y5mHYW+9qA6kRCwPwnGtyOQFF6f7NP
	NQ8RYx2BIhwMMg6E7S7Gcja6I9fpC6XUmQzdlQ+RquMXJUt6vGB90azSk/5JFS8FqJXaZoNXFHZ
	HapmrhRqoi3evjRaxD2hlr6Ksvck5uRtr203O5vO6qrvignZV3HvUojaYO5n7uNIqidBt9OG6Bi
	ce/kmeyUZbDt6Zt9L8Ce3S49zAZwt/DhXAIq/NBiJ8Ts1D2H9LvS65xL4msL/2O1GueE3nRNStn
	1DD7BNOEz1CNXhh8/hmz4b/LWLBT6J6L590Z3md0JQTrgU9UTvnGIk/VJ9+cqnQZFASTH/tQl5e
	/F3V3Rt74IfLUwEsdqxHZy3cZYgmXkoe45BH49wOqIbQvmNi+39wmL0BAhJuSdbX3E2WAzQ3l59
	UsFVHHcIihEFmaGKGgt2jrLxI2rGpVklRGwBqIj/SwhrIM0PPO29i1CB79SgTOe1uydEmLsNZWS
	NjycLWf7fTUt7uls1N7X3
X-Received: by 2002:a05:7300:5b83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-389fc97a7c4mr7794722eec.33.1797251517345;
        Mon, 14 Dec 2026 04:31:57 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 0/7] accel/rocket: Fix teardown with a job on the NPU
Date: Mon, 14 Dec 2026 12:31:21 +0000
Message-ID: <20261214123125.1896111-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043158_975554_0431A364 
X-CRM114-Status: GOOD (  10.01  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arun,

I ran v4 on an RK3588 laptop (YourLand CodeBook), v7.4-rc6 with all
seven patches, rocket as a module, NPU at 200 MHz, MobileNetV1 through
Teflon. Patch 7 needed one line by hand: 7.4-rc6 allocates rdev->cores
with devm_kzalloc_objs(), which I replaced with your drmm_kcalloc().
No KASAN. Each client alternates two pictures and checks every output,
so a job that never ran shows up.

SIGKILL during inference, counts from dmesg:

                 kills  job timeouts  IOMMU stall/paging  iommu.c:157
  v7.4-rc6        10        8             25 / 16              7
  with v4         40        0              0 / 0               0

Clean too: unbinding core 1 mid-inference with one client, and clients
opening while core 1 binds.

Unbinding core 1 while three clients have jobs queued is not safe yet:

- Wrong results with nothing in dmesg: one inference returned the other
  picture's output after 3.2 ms (a job that never ran; 11.7 ms is the
  floor at 200 MHz), another returned class 802 instead of 653.
- After that round's rebind, brcmfmac started reporting SDIO errors
  (-110). At the next unbind the SoC wedged:

    rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'npu1', val=0
    mmc0: cqhci: timeout for tag 0, qcnt 27
    mmc0: Reset 0x4 never completed.
    mmc0: cache flush error -110

  and the eMMC never came back.
- On an earlier boot (NPU rail at 700 mV, left there by another
  driver), the same case panicked:

    rk_iommu fdaca000.iommu: FORCE_RESET command timed out
    WARNING: drivers/iommu/iommu.c:157 at __iommu_group_set_core_domain+0x34/0x44
    Workqueue: rocket-reset-1 rocket_reset_work [rocket]
     iommu_detach_group+0x24/0x40
     rocket_reset.part.0+0xb0/0xf0 [rocket]
    rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'npu1', val=0
    SError Interrupt on CPU4, code 0x00000000be000011 -- SError
    pc : readl+0xc/0x20 [rocket]
    lr : rocket_core_init+0x1e0/0x360 [rocket]
     rocket_probe+0xf8/0x1e8 [rocket]
     bind_store+0x7c/0xd0
    Kernel panic - not syncing: Asynchronous SError Interrupt

Both times npu1 failed to idle as it powered off, and the rebind (or
another bus) paid for it; in the panic, the reset at unbind had first
failed to reset core 1's IOMMU.
I stopped there, as it takes the board's root disk with it; I didn't
run the same case without the series, or narrow it to 5 or 7.

Tested-by tags for 1 and 2 in replies to them.

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
