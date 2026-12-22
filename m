Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4A2606A334
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 16:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vBhd7IT7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWdtih4v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1jeGrlSeLRk3wOah5ZBSz0sotYThQ/nlTfJZDpJaUt8=; b=vBhd7IT7JpknSymzavO/aycrBa
	XhDmIyKhln0HPAZDSCBzcMUTYgm9n92aL40YC9D4nPsZA3paD7IWn1fnTrtSyuq9HogMGPR3jFEQU
	Zb8khcy8tBZt99WVeRQKPUvWUSoTmxvB2TD6Tr7krpvJP4YmL60Mo1b1fgG/4RQRpeGyooyawfnZ3
	L/oNttkuKMVr5pYV31JqURKqrAnbDePTNrY3aWoYGP+9JUwHL599Zm/kaAdySs+rD4LVihnejJuM7
	w+/bq6QdbQaf6W2Xzk9eN7gshYLU+UoixN+WdzquRWIh6IHYZORViC/3tOcUFVQrfMPcAvil2k3Tk
	fv8irRiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2vw-0000000B5Y6-2mGA;
	Tue, 22 Dec 2026 16:41:52 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2vt-0000000B5X2-3qLW
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 16:41:51 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38acbc73b74so1305093eec.0
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 08:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797957708; x=1798562508; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhsCDuedLe4kpY/djW39CsOrH7himUNHbeXc3BGbjIc=;
        b=WWdtih4vhN0Gi+B/PDRamtIt5vsd65hplGPf0jKsfu8bpl0AvHr1AcH3hsgidgsnr6
         oNTRHfmzhEQWo737vhZsBlC5pLvZGtT4sZvHBhrRhFUaJ0NPyQaU9V8DjdZJzOiNY7yW
         Onjo4gM9u2iVJeQ1hSm1HWaUP0wP/pOVwr4kpy+ewGLYUMfbMAn0buNGut/CeuQi2DLr
         DVBCAN9OLi2Cexz08bWeVhEeQET/k5y22QOmDhzPzaP6KMGBv3ad93OWEMJPSBzYrdNo
         btcTskmIMY6Flug163q+j3MHcXWe9ONIOwVKDSV4AwUc+tLoRXy2Klgdm9MqvUNy5v2e
         O0Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957708; x=1798562508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhsCDuedLe4kpY/djW39CsOrH7himUNHbeXc3BGbjIc=;
        b=jJ2XHAxkSO1fPdm7TQuKKHc3SbvbkkWVTS/hkKj2WRcEdy8C1Lj2D5jgbrZEOd3eb4
         tzhWLwnHH7vv5/vG9Uc0F4rt3UZqwr0+XkhKsSQyp5NCXDLZK0DI05cnEfPBAcwb8wK3
         JuBo6PpEbEsJakBrIs3kUCV4MZuapmyf5hZpfEfOrUP6trvQCQvrEqaY2nMP9N5nzmz+
         U5uFNb0AdMw0katIBrFHYiAyFwsEDov2YHgi2WLzYPoC6BrGpowEPJztjBTT3SSZs0Ux
         uUW1YPdMaZ+n/fKSBG2J3NeaC6Tx8iP0WRnDMWKZRfYr78BwuoG+iLvqSME6enp1IYjE
         BYpg==
X-Forwarded-Encrypted: i=1; AL+hErGwmRyKcGUoqCetAsaUIBAfEE1G3GNe1vtwx5J2ugMqXGYhtetCDzUBXGSt16mzjiRCTcDD8lqtyzpWi5Q3HQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF49YQSbZ0w8XuONSW7DvievhLsAyIe0jlzDv9432NMO9ye3H0f
	g3WF49PQO62Sf1DBkILhg74KorKphx7gXnO4+Old1bgNDFXI9hsRusDF
X-Gm-Gg: AZFdTZdLwK4oxAfz4/2+GvAFLGTHvxxilSnd5QK/bL2nzKcwxBusc+zEt7NcDxr91Ym
	DuFU/BSORzGVCpen59NYSDB1Tg0mebBmX1qzTMeXDXZuDH7DOPcqHKQM3ZUCgqBwG0V7LIApwld
	EisZTR1SbggzgsJy/U456ZCEWgAxifGWmmmFn1/zH2Ah9s7HTXf+Aod9ztAWJ9RYCB91Fx0STY2
	0dSUYYQC2KRa0DY3rnNI65BCxK7IYtJ1Y7KN+Lz456BXR7Rqv2mH96ZkDahQ6+CRpBbHQGUIbjG
	Sho1MGjl5WSB8idv8/x7ko7N/gdQGcjia9fTBuXTi5/qHGVMbsKNHEC+V0mM+uHFBOZr4TmIrCH
	tPv6M2I/sLl07f/2RIifF/w3SjDYbyQlYJvxEXv5QmHL231nZ0nsm9XZMzRRtB+U9UwsEjyrSul
	gKsNhHTf8DCmvO3bupAKcbHUfB7/DO5V3z6BYsUfD4YMGq9rI0wPLKHh5JmWthgzGIYVXLPeCjq
	Ud0w8D4SAbjQS2/Xjl1/8TGjGlM3JAF2OC6gsJte5WjB/sGy6kXcTitj1IaFR8NFDq43+SFASRq
	Oiz27MQONx3H3wNC767k2HCIw58nt7jOz2Q7h2Opvw8WBz8dHa4ycyC0FNsfz3l0WxY5qqO+HS8
	xg1N2D6Sp51ituSD/bt4u
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr4366202eec.6.1797957708437;
        Tue, 22 Dec 2026 08:41:48 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm36323651eec.19.2026.12.22.08.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:41:47 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>
Subject: Re: [PATCH v13 00/08] RK3568 NPU support for the rocket accelerator (driver series)
Date: Tue, 22 Dec 2026 16:41:25 +0000
Message-ID: <20261222164127.127623-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_084149_959655_421494EF 
X-CRM114-Status: GOOD (  17.44  )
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

On Tue, Dec 22, 2026 at 02:44:25PM +0100, Midgy BALON wrote:
> v13 of the RK3568 NPU support for the mainline rocket accelerator.
>
> This series contains ONLY driver code (drivers/accel/rocket +
> drivers/iommu); drivers do not depend on DTS.

Hi Midgy,

I tried 01-07 on RK3588 (YourLand CodeBook), as for v8 and v9: rocket.ko
built from v7.4-rc6's drivers/accel/rocket with the patches applied, as
a module for my CodeBook kernel (rc6 plus board patches). The whole set
applies cleanly and builds with W=1 without warnings. Two problems:

1. Bisect: as sashiko noted on 03, 03 doesn't build on its own; its
   rocket_postclose() hunk takes rdev->reset_lock, which comes with 04:

   rocket_drv.c:140:34: error: 'struct rocket_device' has no member named 'reset_lock'

   With 01-04, modpost stops on rocket_core_detach_vm(), defined in 05:

   ERROR: modpost: rocket.ko: symbol 'rocket_core_detach_vm' undefined!

2. With 01-07 the NPU interrupts get disabled 2-4 s after the module
   is loaded, at the first jobs:

   irq 106: nobody cared (try booting with the "irqpoll" option)
   ...
   handlers:
   [<...>] rk_iommu_irq
   [<...>] rocket_job_irq_handler [rocket] threaded [<...>] rocket_job_irq_handler_thread [rocket]
   Disabling IRQ #106

   and the same for 107 (core 1) about 5 s later. After that jobs
   complete very slowly, with the odd "NPU job timed out":
   mobilenet_v1_1.0_224_quant with Mesa 26.3.2 Teflon takes 4.47 s per
   inference instead of 13.4 ms (results still right), and four of six
   tests from rknpu2_matmul_open (a userspace matmul library on the
   rocket UAPI) fail. It happened on both loads of the module. On the
   second, about 15 minutes later, jobs timed out back to back, then:

   rk_iommu fdab9000.iommu: FORCE_RESET command timed out
   WARNING: drivers/iommu/iommu.c:157 at __iommu_group_set_core_domain+0x34/0x44
    iommu_detach_group+0x24/0x40
    rocket_core_detach_vm+0x78/0xec [rocket]
    rocket_reset.part.0+0xf4/0x148 [rocket]
    rocket_job_timedout+0xac/0xb0 [rocket]

   (the WARN 04's message describes), the nputop domain failed to go
   idle, and the kernel panicked on an SError (in drm_sched_run_job_work
   on the fdac0000.npu workqueue). rc6's rocket.ko, loaded before and
   between the two, ran the same tests cleanly on the same boot.

   Here each NPU interrupt is level-triggered and shared with the NPU's
   IOMMU, and the IRQ is requested IRQF_SHARED without IRQF_ONESHOT.
   04 moves the mask write out of the hard handler into the thread
   (rocket_job_handle_irq()) and adds two early returns:

   > +	if (atomic_read(&core->reset.pending))
   > +		return IRQ_NONE;
   > +
   > +	if (!pm_runtime_active(core->dev))
   > +		return IRQ_NONE;
   ...
   > -	rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
   > -
   >  	return IRQ_WAKE_THREAD;

   This looks like what sashiko's Critical on 04 describes (an IRQ storm
   with the mask moved to the thread). I haven't narrowed it down
   further.

Sidong's runtime PM fix in 05 works here: no core stayed active after
any of the tests, including the ones that failed.

Please drop my Tested-by from 05 for now: it was given on v8, and v13
as a whole doesn't survive these tests. I'll run the next version.

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
