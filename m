Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CF4606A33E
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 18:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sro7cRbk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lNUxyVko
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D9Mt7oSaBNVMVhv2M4hR0cyCdfRTkyan8tRiCx5pIxA=; b=sro7cRbkL0mAK2jdib5Z/QvUV4
	sbG0eXie5wcl0I0/OqZSLwPyBaPbxedfD216NE1OMCy8PR496R0Mpp1zQiHu8xH+k73v+b99Czm/q
	00XEoqK/D4hsEmWHje8YTsBbFlXcgXhfWR/0YiQ8byGPLlx+LZv1qgwnYKcHCBoKIvEzTUcjM1r1y
	EDVL005xqeILhMignZSJPZl4p2AocrPK6x1hvqbx73YSswJ5qOljDKLl4SLAblcJc5DLOVy9vQxmw
	6H1ZGhKUMA7h3JumOw+t8ba97ppQnL3/rC6+E9UhaAaZuN+oTZi9DFdUPPNZ1MXbuZAyvXPjzVmkB
	vR4caHYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69N-00000005cZh-3dB0;
	Mon, 30 Nov 2026 18:30:53 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY692-00000005cL7-1UjK
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 18:30:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063430;
	bh=tL15zHHh3h6XGW85aXIpcboQhtxxjv1v+R/wTBe9uG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lNUxyVkop1Rlc8WTlC0QoQiQdnv8pSiQrooF/JAYq7iSC2SX4rJApQFLBhGwG9H+L
	 6uEkCVFs/mu4pDK5QKmlQX4JP1XhT4HHNNnX4yki6c4pBf2woU5lSbmbu17+xmQcIZ
	 fxn2zOz/65MpS9jfH+JyBLCdMm1c1vcPTxIh2/VtaBfE6bmBkQkN9G19em0ubphs1B
	 nCi3n8/0dfzWoJXaBrSp8ZTcPrry9OHdg00wVGgspFYJpnPNgBp7TXOlrJfGSjjVEg
	 P2Q8OR6is8MqQKmpgLM3M/y5MzFmzGJPMTlZ0ZSpGbjx6ZNKFlXA9J3fXAM9JKYk+2
	 Sjcg4ykELCpEA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2C10017E0648;
	Mon, 30 Nov 2026 19:30:29 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: p.zabel@pengutronix.de,
	mchehab@kernel.org,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/7] media: verisilicon: simplify auxiliary buffers allocation
Date: Mon, 30 Nov 2026 13:29:29 -0500
Message-ID: <179606297704.348956.12065601004868714594.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123095905.60622-1-benjamin.gaignard@collabora.com>
References: <20261123095905.60622-1-benjamin.gaignard@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103032_565095_D1DED652 
X-CRM114-Status: UNSURE (   9.06  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 23 Nov 2026 10:58:58 +0100, Benjamin Gaignard wrote:
> Verisilicon stateless video decoder driver allocates lot of auxiliary
> buffers to decode bitstreams. These allocations duplicate a lot of code.
> This series add helpers functions to allocate and free auxiliary
> buffers. This simplify the driver code and will allow to implement more
> easly incoming feature like disentanglement data buffers from mv and rfc
> buffers or adding reference frame support for more codecs.
> 
> [...]

Applied, thanks!

[1/7] media: verisilicon: Add helpers to allocate and free auxiliary buffers
      commit: 6a61e6d2716cdea3a2c75e8f1c174b3f15367a1d
[2/7] media: verisilicon: AV1: Use alloc/free helpers for auxiliary buffers
      commit: 09a169e53419f7b4725b34788c64d4a05b165766
[3/7] media: verisilicon: h264: Use alloc/free helpers for auxiliary buffers
      commit: aca0e3cfc820779d2deec948978b4fd1bdc62c25
[4/7] media: verisilicon: hevc: Use alloc/free helpers for auxiliary buffers
      commit: 8594695f3643a76f6c0127dee638e15100adca87
[5/7] media: verisilicon: vp8: Use alloc/free helpers for auxiliary buffers
      commit: f5aa58ba4d99b1d24e993cf4dabd96427d7a7855
[6/7] media: verisilicon: vp9: Use alloc/free helpers for auxiliary buffers
      commit: 5ec2c6f7155f9409e731cf2383c5946d5c31164e
[7/7] media: verisilicon: mpeg4: Use alloc/free helpers for auxiliary buffers
      commit: c2fb5a35533fe0f2afb11f43040765dfb4322b4b
      [nicolas: with subject "media: verisilicon: mpeg2: Use alloc/free helpers for auxiliary buffers"]

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
