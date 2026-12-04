Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49FC606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 16:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pPE9KMMq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=fakxvSC+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uu0iTATx9bB0Fv9t8uPVE7P5LYW0A629LBdyMDcm7xY=; b=pPE9KMMqvqqbinMr78hsAQ997O
	AaDYWRo7/VCJBaZt3UiakbQ39i6gSaBfEBWyyxbnt35esPy+/IbmCQXCcCg2UzaLuQDtm7odvggXJ
	Cm4rkUlD0eOtmk2+4XEr4rBxN+fkV7jmylRwXsG4l97/bmzq+VYuLHSX8+xV1cQHNpO64KaBcx5K3
	9aH7m/BF68OW92LgC7cj+N5bK9OLKBzNB5MstkCf2iG7enQYXbPT+OzJidWhT8rdtl+6csqQbOvjx
	IP0UL7eu2iGe1WvmxxeGFEyemN7VSie00iA/cj0ro103QoHRnSp2A4wTIe+WbOvAy5z0e4KyNCGtK
	bT0qYf4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWXG-00000000z4h-3NOj;
	Fri, 04 Dec 2026 16:53:26 +0000
Received: from mail-dy1-f175.google.com ([74.125.82.175])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWXA-00000000z23-0KA8
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 16:53:21 +0000
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385c497bf94so2572783eec.1
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796403199; x=1797007999; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuRQJbM9uEtCmqqmtlrQi3VlXqtlB6CeADDM05aNV9A=;
        b=fakxvSC+2YK8r2ecAe1V24thIs34eXoKfqRJems092MpqKovCBB97CUi3vCyPmCAnP
         hAySehWwwcLxfSoii5kDj1R0xrTBtNcpVaW0awIEwgpuKUjGgVk5wVlu6ahRjLKOPS0u
         qJGuHRF2Py6asIkyVIiWQFa50VLSL6jwrcHF8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403199; x=1797007999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuRQJbM9uEtCmqqmtlrQi3VlXqtlB6CeADDM05aNV9A=;
        b=TCL6aOLL6zXDv9txAGDVpNscrsmvIJfgvm7MIeg7fhm468tmiKpJRQ5i/yUSKInDMG
         dnLZKgH7pcZkQaz3JbnWnSEJ4DKRX/DF+4213T45FjtpVn4/WcbBQtjMEKvvycxWHh9D
         Y3tMdejTviy+T9P6TNuDANMcLSnWVw1/DH0ImksTjjtBfTaoNdg4YqiTOUSoCtu9Cfss
         zswoySlK3qxoft8b3PwB5NXHfPv2bgGXFtGyltd4f+JDw9TTEsfyHJCvJBNtoAw2WXZG
         jXmfDoZ4PLMWKIR516E0MJ08Msr+7PJ77SFlgw3EvDPdkRrzwx6NXloIdHXAp+11D+QT
         4Vfg==
X-Forwarded-Encrypted: i=1; AL+hErEy+XqiLJhPEHGfBhONDjsRu80b88r5iegaDMhlXpK7y8BtUaFUXWqfvdvBmaHzDCW39/HoMRDuws0gVw0kJw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFZ+vYWZHmigpM2maEPdp9+83w83dVvr4n+mfMTn7g1xQ4WMTJh
	Ei063f7GfLNY7P9vvP1Ki3O9oTxPUpZzGzf0144gm0+kOmQGelD8VwfFQEmzElfBOrw=
X-Gm-Gg: AZFdTZcV09xQjsrAJEtY311c7JocAx0vgSoJTU5/W2Y+jHJmTsWprTl/da5I7QL2k6K
	aB3dy56dvT+sUBjalhO5DuD70h33EKjXZ6xy63j+U/ynjfO9kUYl2251UPbDHl6OJ3WWH2bG9OX
	qE/VGCh03i17mWNCmMhFeOGDzV/qA0thTQzMV3S1TEhDew8pcrJ0fSSSEpc5cWFJcOTlY3hrDkA
	Mi8EHDRW1eLcMz21pEwchKcpqzBQ1zUGay24ScSxs0ptbTsZpMNnoIIR8xZ7go6nKoXeUW8PxHN
	Y+CvwBjiBEj45Lzgj8lHrBjR22XEVreQWzjR8u+BslnW7Lr1pirntrmBUFSY2TiAicpJOdcZ0tf
	PAHP7BQ1L/UMGIoEiBbFvCiL9jE8Z8itGh7wOu6ll/H1Z+FZRwzfp/I8M/Vjh0vUfHTxJwzJ9xd
	RAR2eDUpEjIUDplwNR/eqT3Bzrex+qAO8qYHiJyI5hrSYNPR7duCX0Lw1H24OOmMcymsvMnBRvD
	EezLlgkPOgS907lnniFSGUKv+z8CwC1mmd+fzMeAPTzHhwvow8jBzmkfGRErCd26ZofYnKtbk6/
	GJo+Mun/YBOqjvbzMC0jTxQQ2GsRPJD9ze3+9ummYavxm6iXeIjxbXqLqWkgIiSpJP6Saxqaobp
	QvUOvbbt8v/ZE
X-Received: by 2002:a05:7301:2b5:b0:387:46bf:8df4 with SMTP id 5a478bee46e88-387521d41b5mr2153514eec.28.1796403198887;
        Fri, 04 Dec 2026 08:53:18 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm9116848eec.1.2026.12.04.08.53.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:53:18 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/4] accel/rocket: Reject zero-sized BO creation
Date: Sat,  5 Dec 2026 01:53:03 +0900
Message-ID: <20261204165303.262993-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128063844.1537615-2-sidong.yang@furiosa.ai>
References: <20261128063844.1537615-1-sidong.yang@furiosa.ai> <20261128063844.1537615-2-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_085320_141414_D2AEED52 
X-CRM114-Status: UNSURE (   9.61  )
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 03:38:41PM +0900, Sidong Yang wrote:
> When args->size is 0, drm_gem_shmem_create() succeeds with obj->size == 0.
> drm_gem_shmem_get_pages_sgt() then calls drm_gem_get_pages(), which
> returns ZERO_SIZE_PTR from kvmalloc_objs(..., 0), and passes it with
> n_pages = 0 to sg_alloc_append_table_from_pages(). That function
> unconditionally sets chunks = 1 and dereferences pages[0], crashing the
> kernel with a page fault on ZERO_SIZE_PTR.

Sorry, this is wrong. drm_gem_shmem_create() fails with -ENOSPC for a
zero size in drm_gem_create_mmap_offset(), so
drm_gem_shmem_get_pages_sgt() is not reached and nothing crashes. An
unpatched kernel returns ENOSPC here.

Hu Xinyao's patch makes the same change with the right description:

https://lore.kernel.org/r/2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn

Please drop this one. I'll send v2 of the series without it.

Thanks,
Sidong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
