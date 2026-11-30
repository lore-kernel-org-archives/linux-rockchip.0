Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B2B60A2604
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 18:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fed8AgWE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jreVhSLh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aCDaW9BmRrI4tT8lt63fXpUCYPhvb5hK6N52Jvflc7k=; b=Fed8AgWEU1A1EvBG+LitZiitFS
	89iZrRd+XrVg09msknyuPJ4L+SKegwACv8i3q4HJClH9PhCGyckP9Q4QNCwc+c2MgkiF0qWJepgLz
	LJqCe2MSetssDVBhtAGbkIn3dN37FtZ93pWhoRWSWA+1ezbLKsoHvcucmU7e7BbDi+NdysAf0x1Lw
	P4UxnAmFwbxHf257IPxxMa3kTM6PMOckhfVThyn8dBPfPix2qUULg++ImwKSau6mJVFd2W9y0ZGjr
	+VIyhxgm659b+RRSsLxXdnyPwoODhid5kdyHAjrvyOOMEu/SuwRkS1TpF2gKAu/v8d01P7f0TE0tr
	u8ANASmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69j-00000005ctG-2UrL;
	Mon, 30 Nov 2026 18:31:15 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY697-00000005cOZ-38Sx;
	Mon, 30 Nov 2026 18:30:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063435;
	bh=KadujsNWnn4c+zy5mSVVgS0tM/LiJzg9Y18AaWSsN/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jreVhSLhFVqZSatrh6pLujkFfacWiYgNZW/7yLirAMvxJVJEUjtvkEA59rG+4fquI
	 PPv25XNTFybOCmWVvisywdFfxw0UNocCTgFmyT04Yf5s08fbWvV3joiG/oxVvkNUby
	 hGjgqRIdFAX9exW5UzmWz7eV/VtDtrveqcIpjwNHi++EsskoW91YMjOtCJ1w5+X08W
	 3+pVMOrxo65nJBcGS8T2cYH5nR2Jnxk2Z6Wj5EBtEYGHULa76UG5zwZBd9GhdbSB8+
	 O5V3IQF+USYY4PUUyIqdxCxWBrPcohe/i+Kv7rKbkfXidX+mFHUJSDXPkxU23ZcciD
	 5GalLI0KdW3rA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id DDD4617E0A61;
	Mon, 30 Nov 2026 19:30:33 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: p.zabel@pengutronix.de,
	mchehab@kernel.org,
	heiko@sntech.de,
	hverkuil@kernel.org,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@collabora.com
Subject: Re: [PATCH v9 0/4] media: verisilicon: Create AV1 helper library
Date: Mon, 30 Nov 2026 13:29:31 -0500
Message-ID: <179606297704.348956.8235403491770813728.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125122825.236422-1-benjamin.gaignard@collabora.com>
References: <20261125122825.236422-1-benjamin.gaignard@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103037_957485_754E8350 
X-CRM114-Status: UNSURE (   9.50  )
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


On Wed, 25 Nov 2026 13:28:21 +0100, Benjamin Gaignard wrote:
> Regroup all none hardware related AV1 functions into a helper library.
> The goal is to avoid code duplication for future AV1 codecs.
> 
> Tested on rock 5b board Fluster score remains the same 204/241.
> 
> changes in v9:
> - Split core changes and drivers changes
> - Add V4L2_AV1_REF_FRAME_INVALID
> - Rework checks in validate_av1_reference_index() to be sure that
>   all values of ref_frame_idx[] are in the correct range.
> 
> [...]

Applied, thanks!

[1/4] media: v4l2-ctrls: validate AV1 reference frame index
      commit: fe3cf051968eb8b1f7bcd21d01184dd1ddc538cb
[2/4] media: verisilicon: Use V4L2_AV1_PRIMARY_REF_NONE and V4L2_AV1_REF_FRAME_INVALID
      commit: d15afc1af346f69c84864980c2325f5bc5735a19
[3/4] media: verisilicon: AV1: Fix luma size
      commit: 7459c0b007fe21cdbaa0b293fa7f984b6c6e220b
[4/4] media: verisilicon: Create AV1 helper library
      commit: 615f958f949398b4d209ab0e6046b169d70fb87a

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
