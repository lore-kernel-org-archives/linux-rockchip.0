Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7C0606A339
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 11:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cEgFxniS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5mj+zEu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OZPFvmERB1V4XgMO/AzyB5vq7HTtGZfWumbhvtYHq20=; b=cEgFxniSQjENOzofiA6rJC/RtH
	+j17S6JTzHmtyZap/XHKqhJHKch5KwKfl2nJXxyD/TLkqqveo9nVWuvY6DGjlR/IdxAkypaoFa78r
	MYKbkac1iNRUTyk1Q4YAGHRdnUpjXsWz2mTQ5gDP3civWMZ1X+rQ8NYTZ1Ot9GafgX9It9OjW/r9f
	YX+o7sJC4TPrTiOZm00KoP0Dae6CkBa5wHUDqmKQwShKtP0DS3X8bZp2IIdPYA5yikLfuLOOti4wy
	0LRDQYwVWeoHH5a8XGWBzwZHoXgluVeF6RyyrAbZKS2/XY/tNZUpo2MxFqPllp2/ISC6W+gn/Y08j
	OsdJy1Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQph-0000000AKvo-1Jvt;
	Tue, 15 Dec 2026 11:36:37 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQpf-0000000AKvJ-2Ywx
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 11:36:36 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38a18d15c4cso915140eec.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 03:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797334595; x=1797939395; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0CCixaPNUAW39f3tPaAhNpaapo9Cfe12mA+wl4Tf7o=;
        b=F5mj+zEusSfTxKaV7PgxplLaIQuIBGpTCNd3TXEUZpSiKkkN5oPF7wviyf/gQznQvA
         1rJIjzxKKSDAzfaI3iWYs6kUzfvbNrnP5VvzvooiWnfucmGkYT8E7u7TwbUTrNDV5uNW
         waPLGQSIOXU2rjj0UsJturzCiEBkU4w0mhlCdPszI+WJ7kSDrwJ+dBML2Y+DfOn7wMb3
         gu9eRtMPGqVVeGbqKyqc8gMN4gc3Mw/EKJxTEA0W2huQsDpbzJb8Fv0XG10xrdZGAmJN
         Bg1KvKpYH+paY6J8SYPo93Msahbh4BWorTK9E+CP0wJ6zgsWF/Tt3VJN/hOybqUuapDC
         Mdbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334595; x=1797939395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G0CCixaPNUAW39f3tPaAhNpaapo9Cfe12mA+wl4Tf7o=;
        b=quNbyTbAFz7ImNSnb0kPZwAld02CihgRy1pToXGyR5i9JWwKRMPnzsr2XNs+oAzzFM
         fChyAnRNj42WRLZMb2W+kS20q5XYwXGG+Y6Av+b2MIrPJT2FZgHMBICWlT58HHs2Y6BR
         78VrkLOtieUUSORn/BehL0FeerRTYfVgfWoIIL59gZDSNgGnT3ACRkpSWU7eyz2pxvJ7
         JFtvuqeIWn/TH3VjgdqwwG6+nItNr3zKjnftupwCNWtzB9O7qmmgrHbWm4buKa+W8vK+
         06Xq6LN3IKFUYrLItgXBKvynUxurAD86TyNSrPGBwM4/POxZE97/OaVQMERul9mMZMtn
         TAtw==
X-Forwarded-Encrypted: i=1; AL+hErEqy5LNecL1+pjhYXlTYqPPy6GFzzPS9Fcnt8nmJ/OvaCzwjMKkA6kB7ahN8+SImcYm/Lac4+xabACNM4QmQA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHn40Tm2e9BseLmqI2t/J2sKAK0V+ftF1uv3785G0fgsXXAFaGL
	aYrU+DX4IZE1LTbQoEqUwdZVk/BvEX8hEDnNr1EhU9OAKZ27LOIVZYViRvmo+45b
X-Gm-Gg: AZFdTZe+bzUxdIyerz64Rg2JCUY2bKZIIcfcJnKWA+1gapOoy6RwynuD7b7Taa2RfGC
	9V6MYtfvNvJpPCt7ax2v8KlXKKAHOAZIg2fue17ud5FXmrYWubZFT5yMmuZhZKjJarfmHVFAYr8
	Pnfc8bAcAkco9c0Ug8YEkM3CdrSMhLiyPQY4OBiunhAmCkxc5IuOAcuw7lW7rx+muj26PD6EcdP
	1Yu7Lq2BMmcnBkuXJLz8UFGgoC0n1z41p1uUQC8Py9MiwJLYQ/92ioDUVGTyyGs5+GTe23yY2hS
	gThlXWcz4kaThBkr2InoUGRAy+BRrWJDPJdbX3lJYQxWwZyFCYjUtQ7ZXNvT2SgfC8dzu2i2if9
	bpC3wYu3fELXCKc6GUNVnSVqQNK1xzGOPnuqw2FE4EgDWXUhOeycwz7/yBng8zmyFPsVbicTnau
	DFySV9zza+jk9HQZPe5jB/LBl7AHmNlt82sL249cnLTRuIHvRQ+pzFSgknNYQRPUQuUlilSzOT5
	KNa8efeCrIoyeOKOR+jLJBZjr9cVUW8g2y/E6F202LvmrJI1xr5SnFwSR51GA3D62JOdHBEGr2A
	Mz5f+rOX43zzIPNslzUKLWtVqYocim5gdcPdOTQnyMl7pLPXFKcQYMnC5kUcVfy69LvU0vGP2ug
	=
X-Received: by 2002:a05:7300:ec0c:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a40adea6emr2771551eec.9.1797334594585;
        Tue, 15 Dec 2026 03:36:34 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm376429eec.24.2026.12.15.03.36.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:36:34 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
Date: Tue, 15 Dec 2026 11:36:13 +0000
Message-ID: <20261215113615.2018174-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206025407.560876-1-sidong.yang@furiosa.ai>
References: <20261206025407.560876-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_033635_648898_DEB0492C 
X-CRM114-Status: UNSURE (   8.07  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sidong,

The rocket_drv.c hunk doesn't apply to v7.4-rc6 or linux-next. There,
rocket_probe() already has these two, which drm-misc-next doesn't have
yet, so this will conflict with mainline:

  97e48904cbdb ("accel/rocket: number the cores by devicetree position, not bind order")
  349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")

For a test I redid that hunk by hand on rc6 (the same change, keeping
rc6's cores[core].index = index and devres_release_group() in the error
path); the rocket_job.c half applied as is. On an RK3588 laptop, three
rmmod/insmod cycles of rocket.ko: all three cores probed each time,
three Teflon processes at once ran jobs on all three cores, and there
were no errors or warnings in the kernel log. I didn't try to hit the
race itself.

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
