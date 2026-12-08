Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB39606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 09:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oeZyUhFX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcIzxn9Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OFN4xcwWeekhE25bDfqS667pxtNArPGNiAws/BCPWrw=; b=oeZyUhFXdyhEgtC0VQusgBVX3F
	lQ/6aJRDiyLMz727gUuNM1iLALseC99kkE9Y1cHSN/Kfv9c9R7DFQ6ByY55eM8C1o1brJAv/Y39pB
	1Ff4Ku3Al6+owXi4ljqrsbVmj1VJqUvINxZ8CYE8zluU3a9dflsc9PSBYKg5dg1PzrpjG3U6buMdQ
	JfCw2K6Q3J9wMMNIp2asc9GBOKdlM3F1n8IdFmkTDtvNpS0eG7Pht2qbj7x7653j+jj2znoCVhPdD
	vAIlNjMQH5y3TAUGQcbcW0pARgv4TwvWfLK0E3XTxQG3Dvh5kAlKYj0GWXg/mEtX+Aj+QtyLchIEu
	s/oXZaUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartT-00000008fyB-2jtO;
	Tue, 08 Dec 2026 09:53:55 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartR-00000008fwF-1BY4
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 09:53:54 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so3598665e9.0
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 01:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723631; x=1797328431; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3nG02c7d9eK7JolHT8JXm9/Cx1+G3w3FOaujWqkwqc=;
        b=XcIzxn9Y6eNGdrgs2hjvI0cSpmCVz5NF00SPiTZoBZT979uMHcTyXWawh4i3GQl4rx
         ZA75+nZTYZuKgprvM9vV4x4UtlRCMmlsweC+xHN0yIJbX3DpnxjuRWn822U8DDermGMv
         F4YI3SuFG9NP/wXoso5ez0/6VzlkSBQsi9qHF0PrWkUY96Iuh2Mb4KILfX1FNVDi9LvI
         sWIrxZyxC9TTw/bs+Eic/GVv3/D3bCVvetGldjeJlZhQQHpeRaWII2LYRp7wMEOULRXD
         inFe1lc1xG4uQAtw7X/jVv/4YfjhGuFagr412581obBeBVyWbLa3FNdJWDS69kDWHjns
         wczg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723631; x=1797328431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3nG02c7d9eK7JolHT8JXm9/Cx1+G3w3FOaujWqkwqc=;
        b=N6+OhBtT4jrrrS/A9JajapD6stezQTP5m+cK7nroMlfpRrDAlQ/+uhPKhaa1lp98Nz
         ZFoksRcvCzdREA+6wvu04M77w78kNgsiMpnzI4gKtQ2tQy0OtPFsHn4jvB5yEGV3xsHq
         9xLBGEyQOW5kfnUL4YswKIMKZDQytXxTU3RfH4cJceP654v9WNnxMmulwn5xO16DoGU7
         GbnL2ewfQMQqyxPZ6RfVaDNrBMALLhtu8cnZIPVlAkTZJC/aGW9m48Mi8WDW17MVCqa4
         QKHnUwnI37alHp4jDrPmxeJv01edV6h5RUtVIn6cnQvgmeSWKWqJ1pZkDl6ABkRpSCqW
         8YZg==
X-Forwarded-Encrypted: i=1; AL+hErEp/b/Nlb8Npc8q/k2o8Jv8nA7LSlVXjTKZhJMD6rY+a3RSuRAxwQRz0ILcPW+PUT9zx4jt3u60tSetZjhy0A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+nP/ariqmk2SXoBbOJpqDvWOisJV6uFRMrfIpSYqWoixDPAe0v
	GZ3NMQP0veg0/MzAGX35pl/U4BUvtpGZ9kbDlpYahNqE7pvcGpNOzmo=
X-Gm-Gg: AZFdTZd1cnPcykSRez9OfdYUB1iveUAZ+CkxfZlHdetG53F8x6DiNvdmNB+FgPY17BT
	iPcW5tjZ28bsDqGRmuaKGoEvVYSUZ+rll6JsdHGoL6SUbE1wcMFqNU/sm8kxMmyervmDDf8b/fl
	cVuBmZk8RTvQGA5SACEBaAmA4Hxf6Z75jsBsmmecZO90Dd0+RT28A0vcx0TIsQP/dLDbgOY14K3
	Wfpqn10D4Y4Gm74igcMUZr5RhHJep+U3sAcSxqO9VrDm6Tmv3ZdpT077P/JYIV8h9PKbSfIn/G8
	mAfWHyu3UX8aY+M+XyA8QPBFodT0YEmzQJBG7I9+QnaGzgxAtVUxjWleADy8OIcao8/ppq5NIQr
	WjrBaa2gTxreRLUkvNTJFR49Xn098aPpi7ZC/KMewcOi7CQGAR7oDopH8cmPNpqzJuZ48io2erY
	kD/U+ttvRmq4teGr7pP+SYxPeEl6UwmHwLcKEQsda6etcEOmx6rsnPC+G++1JqpJ7vI00WIfglf
	qZBdpl9EPVQAawQuC7WRztGGP2sAZxMD4NYE2Xa0fdtjUzBk2X78OuCEEPjiS8bWi9lcymkQiCJ
	HN2U/x2nBuKgBD/iu94+rXrj0bSM/g+o8edv9bLcjG69PUnBK1PH0Q/+O5S/ORVM5IrRbMN48jh
	Pr+rxdluyNtyxoM1N
X-Received: by 2002:a05:600c:45c3:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc06baf8c8mr42518465e9.8.1796723631162;
        Tue, 08 Dec 2026 01:53:51 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.53.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:53:50 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] media: rkvdec: fix the clk leaks on unbind
Date: Tue,  8 Dec 2026 10:53:37 +0100
Message-ID: <20261208095342.67877-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_015353_361944_68B56820 
X-CRM114-Status: GOOD (  33.75  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is v6 of the rkvdec unbind fixes. It answers the sashiko review
of v5: remove() did not wait for a job already running, and patch 3
then cut the clocks under that job.

Patch 1 reorders the V4L2 teardown in remove() and now drains the m2m
jobs before any PM or IOMMU step. Patch 2 is Jonas Karlman's fix for
the clock reference leak on an ordinary unbind, with his authorship.
It is his WIP commit "media: rkvdec: pm runtime dont use autosuspend
before disable and cleanup", reduced to the reorder of the two PM
calls. Patch 3 makes remove() suspend the device also when something
holds a runtime PM usage count, as power/control set to "on" does.

Changes since v5:

 - Patch 1 calls v4l2_m2m_suspend() after unregistering the devices,
   which waits for the running job, then cancels the watchdog and
   disables the IRQ. It keeps the IRQ number in struct rkvdec_dev for
   that. The watchdog is cancelled after the wait, not before: a job
   running at that point was never finished, because the IRQ handler
   finishes a job only if it cancels a pending watchdog. New subject.
 - Patch 1 no longer says that unregistering stops new jobs. An open
   request fd can still queue one, MEDIA_REQUEST_IOC_QUEUE does not
   check that the media device is registered. The drain covers it.
 - Patch 2: the note said I moved pm_runtime_disable() below
   iommu_domain_free(). That order is Jonas's own; the note now says
   what I actually changed. The message also says that the leak hits
   an ordinary unbind of an idle device.
 - Patch 3: v5 said the driver had not resumed the device in the
   probe error path. That was wrong, adding the media devnode resumes
   it. The message now describes the older bug there instead.
 - All three patches carry Fixes: cd33c830448b. In v5 patch 1 had
   none, but the remove() of that commit already freed the m2m device
   with no wait while requests and the watchdog existed.

v4l2_m2m_suspend() waits on the context of the running job without
taking a reference to it, and v4l2_release() frees a context under
req_queue_mutex when the driver supports requests. So remove() holds
req_queue_mutex across the wait. No other driver in drivers/media
takes that mutex in remove(), so please tell me if there is a better
way. The wait is bounded by the watchdog: 2 s for the RK3399 codecs;
on vdpu381 and vdpu383 twice the hardware timeout threshold at the
AXI clock rate, or 2 s if that rate reads 0. An unbind can block that
long. Jobs that are queued but not started are dropped.

What this series does not fix:

 - A file closed or still open after remove() drops req_queue_mutex
   uses freed memory. struct rkvdec_dev is devm-allocated and embeds
   the video, media and V4L2 devices, and the video device release is
   video_device_release_empty(). Every kernel with this driver has
   that.
 - Finishing the last job queues m2m_dev->job_work. The work sees the
   paused queue and returns, but it can still be pending or running
   when v4l2_m2m_release() frees the m2m device, since that is a plain
   kfree() with no cancel_work_sync(). A one-line cancel_work_sync()
   in v4l2_m2m_release() would close it. Would you take that as a
   separate v4l2-core patch, and should it come before this series or
   after?
 - When the run op fails, rkvdec_device_run() finishes the job itself,
   and nothing waits for the rest of that call after the wake-up.
 - The probe error path can run the suspend callback after the driver
   data is cleared, if media_device_register() fails after adding the
   devnode. Patch 3 describes it and leaves it alone; I cannot test it
   without fault injection.
 - The watchdog writes the RK3399 interrupt register on all variants,
   so on vdpu381 and vdpu383 a timed-out job is finished in software
   but the block may not be stopped before the suspend.

Patch 3 uses pm_runtime_force_suspend() in remove(), as sun8i-di and
sun8i-rotate do, but its kernel-doc says it is meant for system-wide
PM transitions. The hantro fix 8f9ab25ffef6 ("media: verisilicon:
suspend the device before unregistering it on remove") calls the
suspend callback and pm_runtime_set_suspended() by hand instead, under
IS_ENABLED(CONFIG_PM). Which form do you prefer? I can switch to the
hantro one.

Test: ROCK 5B+ (RK3588), one decoder instance, fdc38000.video-codec,
five clocks. The kernel was media-committers next at 04b69b3a8acc,
the base of v5, a local rebuild of Igor Velkov's "Do not keep the
clocks enabled from probe" from the list posting, and these three
patches. Starting from 0, after one unbind while idle and six unbinds
with power/control set to "on", each rebound, the enable count of all
five clocks is back to 0. With the same sequence, next plus Velkov's
patch alone read 7 in v5. I then ran an H.264 1080p decode through
the GStreamer V4L2 stateless decoder on /dev/video0, which worked
after the rebinds, and repeated the sequence: again 0 on all five
clocks. Nothing was logged in dmesg during the test.

I also tried one unbind while a decode was running, with and without
the series. In both cases the unbind returned in about 0.1 s, and the
decoder, which still had its video and request fds open, then oopsed
twice: its next ioctl in v4l2_ioctl() and its exit in
media_request_release(). That is the first item of the list above.
The counts differ: with the series all five clocks read 0 after the
unbind, without it they read one more than before the decode. I do
not know whether a job was in flight at the unbind.

Velkov's patch is not in next yet. The series applies with or without
it, but the numbers above need it: without it the idle count does not
start at 0.

What I did not test:

 - An unbind with a job known to be in flight, so I cannot say that
   the wait itself has run on hardware.
 - lockdep and KASAN. The new lock order is device_lock, then
   req_queue_mutex; I found no reverse path by reading.
 - Other SoCs.
 - The series on plain media next without Velkov's patch. I only
   built it there.
 - The error path of pm_runtime_force_suspend().

The driver builds with W=1 and no warnings after each patch, with
CONFIG_PM=y and with CONFIG_PM=n.

v5: https://lore.kernel.org/all/20261204083123.30740-1-pavone.lawyer@gmail.com/

I used Claude (Anthropic) to draft the commit messages, the code of
patches 1 and 3, the measurement script and this letter. I reviewed
every line, ran the tests on my board and checked the raw counts.

Francesco Saverio Pavone (2):
  media: rkvdec: stop V4L2 jobs before the PM and IOMMU teardown
  media: rkvdec: suspend the device in remove when a usage count is held

Jonas Karlman (1):
  media: rkvdec: fix clk reference leak on unbind

 .../media/platform/rockchip/rkvdec/rkvdec.c   | 26 ++++++++++++++++---
 .../media/platform/rockchip/rkvdec/rkvdec.h   |  1 +
 2 files changed, 24 insertions(+), 3 deletions(-)


base-commit: 04b69b3a8acc04460cebf03820e2ee1ec77b549b
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
