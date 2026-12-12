Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF42D606A335
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 16:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0K/Qcyf3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=129VlAWE1Cz9EFBeSlkvi6C65sRnnKij++24Dy7bJPg=; b=0K/Qcyf3EUSYGygOMgg4GkUE9n
	Cis1s1xfTCek86BFsAqrulN9MBnjZgOpSykzf7XdtzoTglx4011Lj9W2fiD0agMraLSdNf108Az25
	TKS0tOOPEFryZumt6CyECNHO05bz5qulW6i1bzAydgfJ9WVZWsJuwrnhHbpQOUg4Wa9ef0taisYEI
	t34m3bTwR7X3aNzk2kzAEMAiAtesBUNJpjIGgmhop6sEJpw/Ze3WqSPtdTwBkrZJ45BPScXSnI8Xk
	VOgWrrb/hJD1rAIEosxdJw7TCIsEjpohIRDnKPnbjKw3NpZD6x7LHrNFH0n5oHqj1GcwbVBcsU4RJ
	l8csp/Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPaJ-00000003IhM-3UlM;
	Sat, 12 Dec 2026 16:04:31 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPaG-00000003Igd-1llW;
	Sat, 12 Dec 2026 16:04:29 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNzB-000000005NJ-2aaH;
	Sat, 12 Dec 2026 16:04:21 +0000
Date: Sat, 12 Dec 2026 16:04:19 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Mehdi Djait <mehdi.djait@linux.intel.com>
Cc: Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] media: rockchip: rkcif: fix the MIPI stop path
 locking
Message-ID: <ax1wg_L24sdZxb26@makrotopia.org>
References: <cover.1793702189.git.daniel@makrotopia.org>
 <744eeec346f96d580a9215c657951f5a737e734e.1793702189.git.daniel@makrotopia.org>
 <avstwwwxx0KrGe23@mdjait-mobl>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <avstwwwxx0KrGe23@mdjait-mobl>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_080428_508394_7992988F 
X-CRM114-Status: GOOD (  16.63  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mehdi,

On Mon, Nov 16, 2026 at 05:25:52PM +0100, Mehdi Djait wrote:
> Could you please add this to this patch to fix the timeout issue when
> stopping the stream: I sent a patch series to fix some issues on the
> rkcif driver.
>
> I fixed also the stop stream timeout issue and then I saw
> that it is quite similar to your patch.
>
> You can give this a test and tell me how it goes:

Thanks, it is folded into v2 1/6 with your Suggested-by. The two
belong together: with the source stopped after the wait, every stop
completes from the interrupt handler, which is exactly the path that
took the state mutex.

Tested on an RV1126 with an IMX415: from the last frame to the exit of
cam, a stop took 1.13-1.21 s before, the rkcif one second timeout
included, and 0.11-0.14 s with the change; the slower stops that
remain come from an out-of-tree ISP driver further down that pipeline.
Ten service restarts and a forced line slip with the restart from
patch 4 ran clean, and the interrupt stayed free of unhandled
counts.

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
