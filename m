Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E993606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 14:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1PeAYWPd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=o+srPOOM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Mime-Version:To:From:Subject:Message-Id
	:Date:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ma9zLG/L8Rb0CQelwjkDTAFDBuaJyrkSpWNiW2nx23c=; b=1PeAYWPdJhSGwgsiAS9Q552yxr
	+3KjIcIWyCR2sW9jmTOn7Vjr6XEJDF4ENc6rj674igdzXQf7BRFOhde+1U4AsYQHJE2V9UOX8XTS5
	32RQBSiOXAp6KFJhNamA7ndVoywlRzwNjHDM86O6vTn3y1dzRZCQrrJvYdW8QDxnDqQfpSoxrFXLg
	TRC7Dzwy2QPBE9Hji/mzKmt2Bo/Q7lTjzMZGDcuixjcFmXkxZ8hC1gwsGySW4LmTHUhKYVJhrU4VC
	MKMfAwWSXRZY1Cxj0KmvZMFKU/stupxiPeW9wO2JwcDNBNExHJrl295VSWL0tpsIcGO0lAuphvu9C
	nG25HFag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeL9-00000008HNz-3I72;
	Mon, 21 Dec 2026 14:26:15 +0000
Received: from out-104.mta0.migadu.com ([2001:41d0:1004:224b::68] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeL3-00000008HMn-103L
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 14:26:14 +0000
X-Envelope-To: linux-rockchip@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ynAkuyWHRnymVXz12Ps746IIXCVWLlRYaXj05138fLw=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797863167; v=1; x=1798467967;
 b=o+srPOOMzgEMbqTH2dkix9BPzJyrhYVdfcdtn9t75pSPNb8NgxejRSy5Nfa16RtEjFCDdT/D
 iFlSXY9WEZOg383ysRy4Js8c85G6H4T2xz/BnS8oiWU3ftMfcHOXmyLmPiUOb54El1KgwSedlsE
 i89dz5vY2DbsdX8Dv/tjMze8jvNPnScY9OD1vSpnEmau308ZtKAyxtrUdOGTFsq7XMLCreK1H3+
 +iEc3d4TVGztfKLcIf4ZAAarkkD1xHHLuOK8b0fqG/aVh8DvcYhPt8kQgq8G8oM9VtxCZw8R52Q
 8RuIJEjdImBrTFYpsYHtNUjj8sh1oesTyeN2fAo/5HhXw==
X-Envelope-To: linux-rockchip@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 7f088613aee78b0e;
	Mon, 21 Dec 2026 14:26:06 +0000
X-Mizu-Trace-ID: 7f088613aee78b0e
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 15:26:05 +0100
Message-Id: <DNQHAW9EOWIZ.GOINHFV5I50W@cknow-tech.com>
Subject: BUG: Kernel panic with v4l2request on RK356x with BL31 from TF-A,
 but not from 'rkbin'
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: <linux-rockchip@lists.infradead.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_062613_055702_7BF7F570 
X-CRM114-Status: GOOD (  10.19  )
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

When trying to play a video with v4l2request HW acceleration on both my
NanoPi-R5S (RK3568) and on my PineTab2 (RK3566) most recently tested with
a 7.4-rc7 kernel, I get the following kernel panic when I run this:

``mpv --hwdec=v4l2request [--vo=dmabuf-wayland] bbb_sunflower_1080p_60fps_normal.mp4``

```sh
[ 2935.833434] SError Interrupt on CPU1, code 0x00000000be000011 -- SError
[ 2935.833461] CPU: 1 UID: 1000 PID: 7135 Comm: av:h264:df0 Tainted: G   M                7.4-rc7+unreleased-arm64-cknow #1 PREEMPT(lazy)  Debian 7.4~rc7-2
[ 2935.833470] Tainted: [M]=MACHINE_CHECK
[ 2935.833473] Hardware name: FriendlyElec NanoPi R5S (DT)
[ 2935.833477] pstate: 20400009 (nzCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=--)
[ 2935.833482] pc : __pi_memset_generic+0x170/0x188
[ 2935.833497] lr : gen_pool_dma_zalloc_algo+0x30/0x48
[ 2935.833507] sp : ffff80008646b660
[ 2935.833509] x29: ffff80008646b660 x28: 0000000000003000 x27: 0000000000000780
[ 2935.833520] x26: ffff00004839c140 x25: 000000000000000a x24: ffff0001f7670080
[ 2935.833527] x23: ffff00003af3c400 x22: ffffb77744ebac60 x21: 0000000000000000
[ 2935.833535] x20: ffffb77744ebaed8 x19: 0000000000003000 x18: 0000000000000000
[ 2935.833542] x17: 0000000000000000 x16: ffffb777c1063cc8 x15: 0000ff13fedd1654
[ 2935.833550] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000000
[ 2935.833557] x11: 0000000000000000 x10: 0000000000000000 x9 : 0000000000000000
[ 2935.833564] x8 : ffff800080580540 x7 : 0000000000000000 x6 : 000000000000003f
[ 2935.833571] x5 : 0000000000000040 x4 : 0000000000000000 x3 : 0000000000000004
[ 2935.833578] x2 : 0000000000002a80 x1 : 0000000000000000 x0 : ffff800080580000
[ 2935.833588] Kernel panic - not syncing: Asynchronous SError Interrupt
[ 2935.844645] CPU: 1 UID: 1000 PID: 7135 Comm: av:h264:df0 Tainted: G   M                7.4-rc7+unreleased-arm64-cknow #1 PREEMPT(lazy)  Debian 7.4~rc7-2
[ 2935.845846] Tainted: [M]=MACHINE_CHECK
[ 2935.846178] Hardware name: FriendlyElec NanoPi R5S (DT)
[ 2935.846639] Call trace:
[ 2935.846861]  show_stack+0x20/0x38 (C)
[ 2935.847196]  dump_stack_lvl+0x60/0x80
[ 2935.847527]  dump_stack+0x18/0x24
[ 2935.847824]  vpanic+0x16c/0x368
[ 2935.848108]  nmi_panic+0x114/0x120
[ 2935.848415]  arm64_serror_panic+0x78/0x90
[ 2935.848774]  arm64_is_fatal_ras_serror+0x3c/0xc0
[ 2935.849184]  do_serror+0x60/0x80
[ 2935.849472]  el1h_64_error_handler+0x38/0x58
[ 2935.849853]  el1h_64_error+0x78/0x80
[ 2935.850174]  __pi_memset_generic+0x170/0x188 (P)
[ 2935.850586]  gen_pool_dma_zalloc_align+0x34/0x60
[ 2935.850998]  rkvdec_allocate_rcb+0x12c/0x250 [rockchip_vdec]
[ 2935.851515]  rkvdec_start_streaming+0x54/0xd8 [rockchip_vdec]
[ 2935.852024]  vb2_start_streaming+0x70/0x180 [videobuf2_common]
[ 2935.852551]  vb2_core_streamon+0xe0/0x1d0 [videobuf2_common]
[ 2935.853051]  vb2_streamon+0x20/0x78 [videobuf2_v4l2]
[ 2935.853498]  v4l2_m2m_ioctl_streamon+0x40/0xa8 [v4l2_mem2mem]
[ 2935.854013]  v4l_streamon+0x2c/0x40 [videodev]
[ 2935.854461]  __video_do_ioctl+0x33c/0x400 [videodev]
[ 2935.854911]  video_usercopy+0x2d0/0x7b0 [videodev]
[ 2935.855346]  video_ioctl2+0x20/0x70 [videodev]
[ 2935.855749]  v4l2_ioctl+0x48/0x70 [videodev]
[ 2935.856138]  __arm64_sys_ioctl+0xac/0x110
[ 2935.856497]  invoke_syscall.constprop.0+0x9c/0x108
[ 2935.856925]  el0_svc_common.constprop.0+0x40/0xe8
[ 2935.857343]  do_el0_svc+0x24/0x38
[ 2935.857641]  el0_svc+0x40/0x260
[ 2935.857924]  el0t_64_sync_handler+0xa0/0xe8
[ 2935.858294]  el0t_64_sync+0x198/0x1a0
[ 2935.858624] SMP: stopping secondary CPUs
[ 2935.859043] Kernel Offset: 0x377740800000 from 0xffff800080000000
[ 2935.859578] PHYS_OFFSET: 0xfff1000000000000
[ 2935.859948] CPU features: 0x0,80000000,02800054,02300a42,0802e21b
[ 2935.860484] Memory Limit: none
[ 2935.860839] ---[ end Kernel panic - not syncing: Asynchronous SError Interrupt ]---
```

I've also seen it on ``CPU: 0``; the rest incl stack trace is the same.

AFAICT the difference between working and not working is how BL31 is build.
When build from upstream TF-A (tested both v2.15 and v2.16), then I get the
above kernel panic. But when BL31 is taken from the 'rkbin' repo, then it
works fine.
I tried TF-A v2.16 with the 'DDR firewall' patch for RK3568 (1248db70b962) 
reverted, but that still failed.

My kernel has the "media: rkvdec: Add support for VDPU346" v3 patch set
from Christian Hewitt, but I changed the DT register order (following a
similar change for RK3588 in b481c11cd20a) and changed ST and LT refs,
also following a fix for RK3588 (in f0b9d7e5be06).
My '7.4-rc7+unreleased' kernel also has the commits from media-next as
some modify ``rkvdec_allocate_rcb``, but that did not fix the kernel
panic either. FWIW, without those patches, the panic also happened.

I build ffmpeg based on 9.0 with ffmpeg PR 20847 + commits from the
``v4l2request-2025-v3-rkvdec`` branch (self-tests fail when based upon
9.1) and with that I build mpv 0.42 + mpv PR 14690.

RK3588 with BL31 build from TF-A works fine, thus no kernel panic.

Cheers,
  Diederik

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
