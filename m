Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5F360A262D
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eoQ0d7Nd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvXzQIaa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hRjvo7/Ksdt9u3msAB93azJcmyBaNej2kz8Ia1XqTRU=; b=eoQ0d7Ndr3ZZu6UwrPcIUUj2Vu
	UW6/8l+/tfPOVPD3GhMubjcNFrwwOp/gI/td4429PCxNiQ34/sixVvQuTCUhQyPNJyWUcMjTeN9xY
	tWUib2OnrKS45wLSej4OP5cCuJkc3ya1VVyS5BkJCRfhrgws3tNXkjmM7s0liAl7YrJaXnk7H3YsJ
	x8ZrDfn5fdQ/hTeO4jHI4j0Kcr0Tb6WPtjgGwRJ64DKIsXU31O1cgRujrJjSHH0BF/dw2+hfy+bTT
	g/26JGAO0hjpGO5BOQb2URQZoKGATuzr0mE3IeIh3w6p7uBdP6E9j5ua3sO+xaVJAUMguVRlQFK5B
	eUk+Cdeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzQ-00000005VvP-3qAp;
	Wed, 30 Dec 2026 11:37:08 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzN-00000005Vt6-3Lrp
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:07 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-49d05d51553so50448005e9.2
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 03:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630624; x=1799235424; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdW51VoEcJJXSB6/doYJUcMxwd50gx01/TTLx5dDGwU=;
        b=lvXzQIaaxRmfrbfsOcFUKEtKqUu8ppRHppFDGrW+bInTbZauFs6ZiV/q8m+gI0QuGW
         n/2nH6WEV4+GG+JSbs7QUAvAmx4wEUBgV+p/qkrlvd+w8s/CjTidVIhkfc6Ppb9clWuT
         siB/E505JODUy+LnDKbJjJn0lcySiL2sdVgy99tIvyXvkijKSKmCN8MvRtcxzezGBO3r
         Nvc425iGbq30mQMr9tzezrEjaiijkBN8IJmAY6NpJDPJ47C1G3OEszIyqrGM2AgQWa6h
         B023M/ShLzGAH15II/Hcc0UPrNgMIcM1ISP4A8+96qrfIJKo0E1VpuGVx8B0f1zUXn8m
         1c2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630624; x=1799235424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdW51VoEcJJXSB6/doYJUcMxwd50gx01/TTLx5dDGwU=;
        b=ZRYkaYMXeTfyyIgTDyc617A67UzkFJTPd6JyMW8Sa8tDIvRW/IvitMvPpmwEluPRQ7
         MP9I8Q8B9V1MwkHpJtoTBdoW8zcSXOFLtIDtY4g3stIMdqXwFXH0DRL8Y5wWxiEWZpZX
         kHF6af1MnTD4X2g0qcXP1FaQxVOwYTVdqO+FYvEGaHXAwSYNMMw/3+DoNStXaota6ffp
         33Ruk1o6DerJbHcCCk5Vu1LUH610Rmc5SRsvA0e00H6G+GYRncz1vXshuCHexvqyVjZ4
         qi1sozH33hCP44kgc+29sQFhFe4prn4/L6ePKd5KIog00Mn7mscGXQq/jBRjb3k8YP7R
         dyeg==
X-Forwarded-Encrypted: i=1; AL+hErF7FVhnLqBOKmOdjnSV6B2+Rhwi7sFhxaqm6QnrdyDWuzicw4JGVFgKef1RMZjBVYqdAzTeM8ESXFiaK5uI2Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFy/Z/43y9lh/jF04LsaFxbqCtUbhSPsxxedqy6igXAKLiyGSXz
	AOTCVJxm16q4GhqP0Q9/9C4/ZSqbuFwckLYfm/geArugO28E/Kje/QY3
X-Gm-Gg: AZFdTZfpnjnJwe0fo6l4AZ0pPgFk5fPauAuKT6YUxD7EpFCy4Yvfy0KPAOtN9cQXzzV
	6G8K4D4RaaF1LYFsiY8Vc9M5byleaOBvaOI8vjM9xfK7wVcWmONYpc/1MuAf2uaeFvOE4KUz4E6
	YykjxBA+9J+NhgykLjswRj0JhdI+CLAk9BIJ/M0a3PslZiLFAKkOoNm8dN6mhcyXgosPUPR5kKe
	FWnm2pw9pTY47xuP1+FICh0MRZkj2uvUR41Bazng/XjZzaHFRSiVAt/rhoozjl4r1qBYsjtMx9A
	REKUdMal1QdmzbR2W6cE4uzOZS7B/wFL3Dsoh+hs31qXDp88z4RPpLuRnA9mOag7U+ZcNoK6CFj
	DDUL/VarUQOrOXScG7lKEzPeQZyrRqFI1N+qT7TB22MUhg0kL8GvkfMzYF1UITe5lHewoNx9FiK
	fmwFxki0XWpkMUqH64e+UPaoJyqG14eAbQtDP58R3shTzfHO3uBga/IJYZJkWfzPfbfvQgz/C3I
	7COImYOJZ5hYcGmgwCBkA940U2hyHRG5IR8A4uW0eVdM9kUnEQvC9cySIZGiQbrgchslh0n0pKs
	xKePF3BBJ8tbKvIHtJrKTY3wf1EUjYo6PHUepaBPr6R/oZaLG2I8yf0/PJZrcQd17ed9z6gYsRT
	3h0dxMgXu/DoufYeSrqTJxkPguGowPpuPu6XueLvVdESjh5PVsxPMS1JuhHSQ7cUEgqOW+fFv
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr408454905e9.32.1798630623921;
        Wed, 30 Dec 2026 03:37:03 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:03 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/5] media: rockchip: rkvenc: Fix and extend encoding on the RK3566
Date: Wed, 30 Dec 2026 12:36:57 +0100
Message-ID: <20261230113702.1817047-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1794666330.git.daniel@makrotopia.org>
References: <cover.1794666330.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033705_880325_8F7224AE 
X-CRM114-Status: GOOD (  18.54  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

You wrote that you would test the vepu540 variant on an RK3568 board before
the next version. I use your driver on an RK3566, to stream an HDMI capture
in H.264, and these are the changes it needed:

- H.264 pictures are corrupted without the "cross lines" bit (patch 1);
- the motion search uses the RAM layout of the RV1126 (patch 2);
- packed YUV 4:2:2 and RGB input (patch 3);
- controls that applications written for other encoders expect (patch 4);
- the requested size of the coded buffers is ignored, so frames can still be
  lost when the application limits the QP (patch 5).

Patch 1 probably matters for the RV1126 as well, as Rockchip's MPP sets the
bit on both variants. On the RK3566, streams up to 1920 pixels wide decode
without any error although they are corrupted, so the problem only shows when
the pictures are compared with the source. I do not have an RV1126: could you
check it there? Patches 3 to 5 apply to it too, and are not tested on it
either.

If the driver moves to the DRM side, I expect patches 1 and 2 to remain
relevant, as they are about the register values.

The base is RFC v2 as found in OpenWrt (commit 5dfb7451eb7f, patches 183-03
and 183-06 for Linux 6.18), ported to Linux 7.4. I did not find that version
on the list. Feel free to fold these changes into your next version, or tell
me which tree to rebase them on.

Tested on a BigTreeTech CB2 (RK3566) with Linux 7.4, by comparing the decoded
streams with the source, at 640x480, 1280x720, 1920x1080 and 2560x1440 in
H.264 and in HEVC, and with live 1920x1080p50 captures.

Two problems remain on the RK3566, with or without these patches:

- HEVC pictures wider than 2048 pixels are wrong, from the first frame:
  2048x1152 is fine, 2304x1296 and 2560x1440 are not;
- for pictures wider than 1920 pixels, two runs on the same pictures give
  different streams. In H.264, and in HEVC up to 2048 pixels, they still
  decode correctly.

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

Benoit

Benoit DE RANCOURT (5):
  media: rockchip: rkvenc: Encode H.264 slices of several rows correctly
  media: rockchip: rkvenc: Size the motion search RAM of the vepu540
  media: rockchip: rkvenc: Accept packed YUV 4:2:2 and RGB pictures
  media: rockchip: rkvenc: Add the repeated header control and
    constrained baseline
  media: rockchip: rkvenc: Honour the requested size of the coded
    buffers

 .../media/platform/rockchip/rkvenc/Kconfig    |   5 +-
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    | 120 ++++++++++++++----
 .../rockchip/rkvenc/rkvenc-vepu541-h264.c     |  48 ++++++-
 .../rockchip/rkvenc/rkvenc-vepu541-hevc.c     |   9 +-
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  26 ++++
 .../platform/rockchip/rkvenc/rkvenc-vepu541.c |  25 +++-
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h |  21 +++
 .../media/platform/rockchip/rkvenc/rkvenc.h   |   5 +-
 8 files changed, 222 insertions(+), 37 deletions(-)

-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
