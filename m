Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D46E606A323
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 10:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fFDa7M7y;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm2 header.b=mN+f+5sO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=tZGQrODT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/ufAs6pM2gdtz5qIvcefQW0Hngyh7XZgrguT+P5VUiw=; b=fFDa7M7ykgkOh6BsrNBeq1829T
	gK6Oa/f8ycD0ovnkVtiuDAu169ozrk1HqYc49+3SVsKdqueI+3r6qE5Jj+3TvRo3hbC00KyHR5RdZ
	j6rjamqFPLxQ3YzVXDR/2ku31N6v9S1v1vWVHBq2/L6FZj11gtasST3cersTi2WZQQMQK8tUAftW7
	UsIHcV8KfAXNu4mQrXqyWiFBqxQ3kE8/eNc36gwQ/J2uL+V7K8Mzx+3CDLEebDnSt+w3YssGn+429
	XYUaNBu4NAfHE1/K6YeY/U9KzY1zqAImofSX2NpuifdZ2skT/iPkSx0KFtfsEuzOXWgsnVYc7bnUm
	YRqR5qaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbmA-00000001nmo-2Oyp;
	Sun, 29 Nov 2026 10:04:54 +0000
Received: from fhigh-a4-smtp.messagingengine.com ([103.168.172.155])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbm5-00000001nlL-2J1E
	for linux-rockchip@lists.infradead.org;
	Sun, 29 Nov 2026 10:04:52 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0035A14002ED
	for <linux-rockchip@lists.infradead.org>; Sun, 29 Nov 2026 05:04:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Sun, 29 Nov 2026 05:04:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1795946685; x=1796033085; bh=1JHCpF0wmCvmD5xBxyBQBJRhN6JTKE0/
	iqBI+kMc/eY=; b=mN+f+5sOzpaMDoUvBscVAW5HrRnFuJ0OEQcFNSvjPSIiqolQ
	gMenTrvlfKH+fYQ1v6SGbbHliTNLtv/Ea7vGs6CkMP2IVp0eCaTC07PMAo8U2ucA
	2dw/wnvNcACrHoAIweR0THPqqfSCWxbUIQMbrL2GFlfU+F4vYroGRaebOyey5xeU
	+Bw/YqNgRwnxWyqN2TGJ1gCJp7YEF4qm54oSsN0MeXd/x+ngiS+t+751o7mOKrrx
	Lp+aLw7M7H7kHgT7xE9i07jPNqr6lFNnRDL6Ws54cBHtPV2fW1YZA2nwh+26ixeB
	09ShyhHmUA8O6zbGvlLRuysDXxsnNOC9ltGYeQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795946685; x=
	1796033085; bh=1JHCpF0wmCvmD5xBxyBQBJRhN6JTKE0/iqBI+kMc/eY=; b=t
	ZGQrODT5hePrW72xkbuPwGuYihLe/eJn/18RBgRRV1KTW3BNsrzMfaw6KmFT8ouM
	KeuMUoCyy3UTf6j2M73Y4YsGrkl7T69yN9wo/E1mG6V0Ksa/RVHSHDGMZfnxyMPf
	x4tB/pub3/SSO7l7w+t0gALMu8Fn2YDz5QLLFeXwFvcybLU5bmmKK/vAIqiWnfDJ
	aMDnNlxB1LL9LHKyrO/2GUplDIB7aaMW9RrEukCgvxAkWxnWqDeeqt7CPpBf+VsK
	ZazNbwFfQw61txRQ6dAGIT64KO028fvg5NtnpsiG764tGG8Kti0PkFMwB+hgqEvk
	T6Bz7r5S4EbnV6VRKS/Zw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795946685; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm2:rsa-sha256:MPQnRjK9y8B24qsI1MMHIShL3phGP/pCQJHrT7x+Hv5bo7d
	Okjg+SZWTU9cOUjMJv8t+Icvvno8VCfSNyL7m0iFzV/dlwpWCsaCo+8cJLtNpYSO
	b/ewuisC4UZuysDiJjqvmGaFBdwG8NXUOK3r9VfxNIjwGIt7stB1PRLmTx6hrnb8
	ESPGWSPgE+nPTAsPtvs3K7fBowFjwnoOps6Nz1Axbh/EWr4X+xN5dMN9WUqEGdL4
	DyR40aGmfPt/NKllG5m2kmXA3fLwWbnLcv2+fMSfrsVOpoCm7CrwoV7N2bQELKzp
	RCCMfNSV6qPlsTF1CwdYtd8PoV8sX5upcImIhSg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uN2LKgRcjdGn9KjD+mUXa/V0U99Dfr2Zt3By89vwTSo=:1JHCpF0wmCvmD5xBxyBQBJRhN6JTKE0/iqBI+kMc/eY=;
X-ME-Sender: <xms:u_gLa1Ab0Hb1_pHfpNiAnYNZWi-Twh0MzOllJB-Su0OS08fW4pYCPQ>
    <xme:u_gLa8QcDrrdwPkLRF_2JKSBkJFajGEya8ChVZukNIc-VQBAC5Ns8xJWdYcDlXyHy
    hz1aACO7Sj8A7PcdJFL3l53QL8XgZmKzAN7pXCHD_Ioqy6AgRdYWqEf>
X-ME-Received: <xmr:u_gLa_R2Ka2elfoTipIyn0FpbZ8jKxYFkAoC4u2b7EpOp_RkphEtjAn8GG_5r_jOYf828BZN>
X-ME-Proxy-Cause: dmFkZTEHM+rnMrhx1aPg1rsUFeAqSdTUz68VfzCEtfm6GvON9516IkStZTf4ndOL+XiyUR
    3Tnvpt3qWmEY9u7GbHT/oMqs915101BFoSFYNrn4gBX69GGy7YzmFUgkuH0UvVh3CCRHtf
    LAWcZ6sVPqjCZUDohSwY/ATuW8yK9UzNMqA6QeBIGfJ+wEqgoiKoyog4Vo1v32bHlacn7M
    OJ49O3HhtWvTMqpp4x1DahS5bCeG1Q9TQqW57e4JZNXUNCGSwiTlvQhTo907R1EIoSeuGI
    VKKCfpFb+GO3RH1Bxp7PiPRfFB2898AzW6A+nznntsJQxyNb4C/tTErAXnYzPtHz1cqKgW
    JMR4+5Pbfu7aOhmZI2gFJhQgAJ1b6A/Ym+yHkSCSvnGq7s+jjxM6qCO8EYV2jONWpLK892
    5FAaPoVPy+wBdcdL6Rqb0JLYpuHxl6DyOvxejeGzLs2XBP/4zY9FLGlJ3LwJ9nV8v7cyPl
    5CSRpW9fLtRv1XNX2uyj1ymz4MGNi+pOOFf6P58aLDzS6fTakJgTXbcupTUAEQ9sKHGTfC
    Yyz0L6dEMYEg8LFmpwdzmP7P+iYdY3sWvkh6cp39v2ZS8bCt0TfhIvpXMROgzOKAJ/nG2g
    86PXWhjnEhSrVeM86vqjFCQAcbMhC6L5+Dq3jEyqyWSTg4MhUEbA+mhCRDFw
X-ME-Proxy: <xmx:u_gLayJ1kZ7GoglyeCMCZJql1VAYq0kEFwQ7uZrgMcZltQKw_M4kNA>
    <xmx:u_gLa-EqOkbAjcHfqbkJyazt3S8EbqC_6GeX2XQSKfmyRnsjSEoAKw>
    <xmx:u_gLa3QerdJCarUb-_lfBcomYfxbT8rMOvc-kTMfY6nL8W-lyNl-uw>
    <xmx:u_gLa_U4qP0P5KXjwiGMLFVqNZ6LQ2UY6tL8DQFa4dyfntDjW9grKA>
    <xmx:vfgLa2Shtg9W649EkTUpBT73eqkmpmn5-a6AtS0FJiT7PUg0iFRcHa8X>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 05:04:38 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
Date: Sun, 29 Nov 2026 23:04:36 +1300
Message-ID: <20261129100436.290926-1-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_020449_953486_AA9C0441 
X-CRM114-Status: GOOD (  13.73  )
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
Cc: dri-devel@lists.freedesktop.org, Heiko Stuebner <heiko@sntech.de>, iommu@lists.linux.dev, Will Deacon <will@kernel.org>, Joerg Roedel <joro@8bytes.org>, Andy Yan <andyshrk@163.com>, Lucas Tanure <tanure@linux.com>, Sandy Huang <hjc@rock-chips.com>, linux-rockchip@lists.infradead.org, Damon Ding <damon.ding@rock-chips.com>, Jagan Teki <jagan@amarulasolutions.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, Robin Murphy <robin.murphy@arm.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francesco,

I am seeing the same behavior on RK3576 with my EDK2 port
(edk2-rk3576, https://github.com/gahingwoo/edk2-rk3576). When booting
Armbian 7.3.4-edge (with rockchipdrm built in) on a TaishanPi 3M, the
firmware hands over control while Esmart0 on VP0 is still scanning out
the HDMI framebuffer at 0xff190000. Shortly after the VOP binds, when
it is first enabled, the kernel logs:

 rk_iommu 27d07e00.iommu: Enable stall request timed out, status: 0x00040b
 rk_iommu 27d07e00.iommu: Enable stall request timed out, status: 0x00001d
 rockchip-drm display-subsystem: [drm] *ERROR* POST_BUF_EMPTY irq err at vp0

This happened in 2 out of 3 HDMI boots where the VOP managed to bind.
The 0x40b status matches your 0x30b (just with bus ID 0x10), meaning
paging is enabled with an active page fault. On a DSI boot before my
fix, the same pair of timeouts came on every DRM enable, and later a
BUS_ERROR.

To work around this on the DSI path, I added a quirk at
ExitBootServices when booting Linux: it turns off the window, puts the
VP into standby, and waits for DSP_HOLD_VALID. Essentially, it is your
experiment implemented in the firmware. Across 32 DSI Linux boots since
that change, I haven't seen a single rk_iommu error. Take that with a
grain of salt, though, as most of those runs only captured partial
serial logs. The HDMI path still hands over a live window for now, and
I plan to quiesce it the same way.

Regarding my IOMMU patch from Nov 23 [1]: that originated from an
RK3576 NPU issue, where one bank kept paging after a core reset while
the other didn't, causing the all-banks guards to skip the stall and
breaking the force reset. You're right that it doesn't help here when
both banks are paging.

One data point from the OS side: my Windows display driver takes over
the live window without tearing it down first. It avoids faulting by
identity-mapping the firmware framebuffer in the VOP IOMMU right before
enabling paging. Getting that seamless handover on Linux would need
something like get_resv_regions in rockchip-iommu, so that
iommu-addresses on the framebuffer node is honored. Quiescing in
firmware works today without kernel changes, at the cost of blanking
the screen until KMS sets a mode.

A CM5-IO running Fedora (where rockchipdrm is built as a module) showed
none of these faults across 16 boots in September (7.3.0-rc3-next). I
suspect clk_disable_unused gates the VOP clocks before the module gets
a chance to load, though I haven't verified that yet.

Thanks,
Jiaxing

[1] https://lore.kernel.org/all/20261123235154.315460-1-gahing@gahingwoo.com/

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
