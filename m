Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BFF606A31C
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 09:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=agU82Fft;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3W6up2i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Date:Message-Id:Subject:Mime-Version
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1dHRiUyFRhsRN/uo9S1EFQuptAX/ndtvBtA4x3j/+CA=; b=agU82Fft0z6tmTxjjQVH2+DJBM
	QmA2Hl4mhBQR53FHHFCLU5Jw/cVKlgH2i3K3x/zXuBe0DyRefHbTAcsRqe6rpwKM+wRh32Mbkw2uR
	5XliyoA5nrCF8HikwIplk8gjuHqI9TkTll+Ojr94EwQhCAohpvNrzAc4FMIu9DTgBb8BI8nPrscuI
	jOnUjlM2p+SvMwYjtzRI7unXWRSQRcNkW0N7TB3fRWr1BErtrOV9tPnbRbx4JapB1oCpbXOqnQD1+
	kC++sUWcuHQL/BerJjKiTa+Fbw+7eA1r+A2J27UjYnTr3lUj2GwnjlNshKyj6ZHIR2G3JjeB6RQ4S
	od6OoU0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbMj-00000001mAt-1OW6;
	Sun, 29 Nov 2026 09:38:37 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbMg-00000001m9O-3JCX
	for linux-rockchip@lists.infradead.org;
	Sun, 29 Nov 2026 09:38:36 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso149759f8f.3
        for <linux-rockchip@lists.infradead.org>; Sun, 29 Nov 2026 01:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795945113; x=1796549913; darn=lists.infradead.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHw9mRGDQ8OihYPBsAutX8aFwDq+KGLyaDqzyUHqSpU=;
        b=r3W6up2iOHgXv84MVU57MM4QWo7wU0ngiC3AvNqmH+VmuJgj6xO3tryzWqARHVrxNm
         LZUT9PQQ+rVVHBCQixNf+LUM+hkMFzszpC3uBTKKQcDSCZDO+TbCfq34nkvBBOSR3aUB
         ekbC490v7rsY/sGOtNBCESoDZB2Yl5BJ+AlCupV+zUO62UqktDncMftPeYQni5E54bdO
         OC/mroUMRUnoKWcgJU3Ou1sF0nfpdqwYylyjYu3SsneusTQeHv2tAGe7NkIMluqMGrTL
         aw1/LRO50s4xqs9ApxO4Qp3OqAbqX2tCxuCnozeEgykCeAMA5Y7q62N6m9awGbiqqIJU
         bH4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945113; x=1796549913;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RHw9mRGDQ8OihYPBsAutX8aFwDq+KGLyaDqzyUHqSpU=;
        b=baDLP1tJ1oxwSFp3MO4+/25H8hwhiqhFVDhljCOesywt7kHCl/DnsKE69PHJ95A65R
         ncSXf5K0JJTSRQfRA0d6sy0WyYwWyxihSe29ivaHK6fjMDLLs4JcJUt7YB6Zt+eEH8pp
         MhGiR6y/e43lo8fjaKykb5S5TVYaUR5Ql0/o1uNd1J7/ckAN6nGEfGfRS4/jZzCKretb
         dhTqCvn9MEgSkMtgkLT4Qa2BZgBVvJtOIxgTM8dYK/wFNo7cXR5cp6eaydVyJfCplzWD
         oEe8wetJwSpFRc/PDbIzH0UXF8mlJ80ZiN3qucLlx+QAKUBydCdY7cchusC+mVLDqrMR
         ILDA==
X-Forwarded-Encrypted: i=1; AL+hErF1oGjklqgYTBgQKGa9yRayGWIJymQBFyP7E+C0Wk8TVSwT9u50BmXMpQ1/9+OtBQTOfGFa3mluDco/hGqwLw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/xXdRRIVWGAU8KxhOoBuY5u7zDPRv8nfd6BsVfB4z2HQTADhMm
	Rs65I8JJlID/T0gO1D1uCTn0RtO3gL0BlKgpfKYhGXwBIDNpffMgfGg=
X-Gm-Gg: AZFdTZc2d7OVx5nLViDvL789J1VwmUVKj5EcTFWyrTRNPT+/k/VW4BKt9LtwL5eVIuW
	uD0BkCldSIF6jV0WTjZa2222U+6lmD14xdnyO4D1/ItGtbv7QIaTWKosqXF2Y0IiBZteK04x9uI
	82kqo8/82kQ1M0onExGgwUJPTu4XTFUFeh0VNAK71/pJcYC+4TbuBDXX21niixLb0ipk7bwAEAT
	J6NTA3c97Labjy9/34xvEvBQZe7tVE09g1EGbSiELKS6XkQ7vwIghWTZ8NuXS50DTz9sQN/IVEc
	DxHvc/NNPxeIKwreNEZyw/WVPmvVHlLOPj1j1xzey8ZJ9vT4TDG3lgqlX+dmmU+6z38nz2Mst/O
	IfigHxwiWfM7159QDpkBhBfSSLmStU3XpgT/amip9noPfRBI6hkuZuXuwktVCdI8lTVgMArD2o3
	kaydohclS8772tHOhJ8FMFKFK6vf6+E8u4NH0bXtVTfztF1TdJDLQixNplhK3YwVN8UtINEKfhR
	s94NA2oWwlGQjBYPJg2F8FwcBYX8aaF2f4roQJ/ecODiyUzHvYHNmPqwsdXvpc0qfREPKLxc23m
	QIV28SnqHT5e+jsLbxPCo5bPbtabQx364LeXUP0RHutUp1o2IpoO0wy5Qow92NbrKIJoL+VMBJn
	6TN70
X-Received: by 2002:a5d:5d0e:0:b0:48d:f831:2681 with SMTP id ffacd0b85a97d-4abb7d465a9mr65540162f8f.38.1795945112814;
        Sun, 29 Nov 2026 01:38:32 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm58407009f8f.44.2026.11.29.01.38.29
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:38:31 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: rk3588: VOP IOMMU faults at boot while the firmware window is on
Message-Id: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
Date: Sun, 29 Nov 2026 10:38:19 +0100
To: Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_013834_841361_755A1348 
X-CRM114-Status: GOOD (  14.89  )
X-Spam-Score: -1.1 (-)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Cc: iommu@lists.linux.dev, dri-devel@lists.freedesktop.org, Sebastian Reichel <sebastian.reichel@collabora.com>, Lucas Tanure <tanure@linux.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding <damon.ding@rock-chips.com>, Jagan Teki <jagan@amarulasolutions.com>, Jiaxing Hu <gahing@gahingwoo.com>, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On a ROCK 5B+ (RK3588) booted from EDK2 with the display on, plain
v7.4-rc4 logs this around the VOP bind:

 platform fdd90000.vop: Adding to iommu group 7
 ...
 rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00001d
 rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00030b
 rockchip-drm display-subsystem: bound fdd90000.vop (ops vop2_component_ops)
 rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810000 of type read

Bank 0 stalls. Bank 1 is paging with a page fault active, bus id 0xc,
and never stalls. The stall lines and a page fault come once more
about 13 s into the boot.

This looks like what Jagan Teki reported for RK3328 in 2023 [1], where
Robin pointed out that resetting the IOMMU while bootloader framebuffer
traffic is still going through is a problem of its own. Lucas Tanure's
PX30 patch from 14 Nov [2] deals with the same kind of master at reboot.

What I traced here: the firmware leaves one window enabled (Esmart2 on
VP2) and it keeps reading its framebuffer. Paging is first enabled from
the IOMMU's runtime resume, the read faults because that address is not
mapped, and the stall times out. b10d5920cafa acks the stale fault, but
the window is still running and faults again at once. A 7.2-rc5 tree
without that commit logs the same two lines. Jiaxing Hu's patch from
23 Nov [3] does not change them either: both banks report paging
enabled, so its check does not trigger.

As an experiment, on a tree with Collabora's rockchip-devel on top, I
disabled that window, put VP2 in standby and waited for it before
letting the IOMMU enable paging. That took 22 and 31 ms in two boots
and the two lines were gone in both. The hack does it from
rockchip-iommu.c by writing VOP registers, so it is not a patch. I can
post it for reference.

Where should this be handled? The driver has no get_resv_regions, so
iommu-addresses on a firmware framebuffer node would not help today.
The reset that Collabora's tree does in vop2_bind() comes after the
first paging enable: with it the page fault line is gone, the two stall
lines stay. Or is the firmware expected to turn the display
off?

One board, one firmware (EDK2 v1.1.1 for the ROCK 5B+). The plain
v7.4-rc4 log is from a single boot; the Collabora-based tree shows the
two stall lines on every boot.

LLM agents (OpenAI Codex and Hermes) wrote the instrumentation and ran
the boots on my board, and Claude helped write this mail. I went
through the traces quoted here.

Francesco

[1] https://lore.kernel.org/all/20230330131746.1475514-2-jagan@amarulasolutions.com/
[2] https://lore.kernel.org/all/20261114133738.52817-1-tanure@linux.com/
[3] https://lore.kernel.org/all/20261123235154.315460-1-gahing@gahingwoo.com/

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
