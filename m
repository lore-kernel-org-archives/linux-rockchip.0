Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AC1606A31C
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 08:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DGmPrV8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oA+oTePEk7aKY+rhqwi7xzgGCMLFBxMKCExHnxXOJiQ=; b=DGmPrV8kftOLEWg6g7I9QnQ7gd
	0YWJJjkUopERJPLwSkExmmGDjtNoyp0z2VwiqGp28EURZxBJl1qwHIXzriIFedmtY02N+8zoOv6l5
	gvgjAy3hVqgJZN5GF9es7iylPSpHxfRC5VwDzVTWjjwl7yv1J4/mz91O800CdqUHp0krZUDnSx4tC
	qWlyDnBU+ve8q06BHB4tI471JFsXiM4EMWAPPRRQ/J2jIvPmj4ESLBlYhWAT3T5LzhoiVJnPDat+n
	80PriDRlY311+HGeH+10ukxg/SHbZzE5P4j2Teg4aYD8CCxEzH5RgJ9aC3VjF4JP+a+0VBHZXIeWE
	EcmWIQSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwsE-00000003me5-12d0;
	Mon, 30 Nov 2026 08:36:34 +0000
Received: from mail-vk1-f169.google.com ([209.85.221.169])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwsB-00000003mcf-0YwD
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 08:36:32 +0000
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5eadadf23e5so7139375e0c.2
        for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 00:36:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027789; x=1796632589;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
        b=AIkg6wrDcfz21COqy9sDRIPe+jrqhGNK+ZQki1i/5t9wU+CgGixd/Qb8jMCJ+i616F
         fzBQe4w48xNNcl8/8GJB6OXWaOteToGZHewj3h1LNeZaiFnNxDDMTxjBY2l5XROls4rd
         l+vZ/0+JpHGsq2ni63iW5AaQF7qgMM4JGkdmx/BYGC9LVjoKywDtJabJtFK5OoyePEdC
         vcZRtMeWoLuzPW3woSNV8UA0PspIsLbtgke0JgMMcQXVlvUufkGL4PoCCsxsQA0sSicT
         ED14gAeKMZnZFmre5Ez1nV8UjYWP242B+t2a11eza4ZyMqK6Cwpbxr0u45Y29HhyTXAH
         UKIg==
X-Forwarded-Encrypted: i=1; AL+hErHaKi6JfwNESTbgN2wwq+C83A5LRDpedPfcKiALi3XrGFKbnl9uWaSLO8MbKWbh072J1HTJyTOF73txpxdIrA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8VdUgYqCvZ9kteuPmfwNj7qmRVZkLzsBPWbqA4zpyr5Y3L1dWr
	OoCtbE3Uj+3oA9EBarWQbAj8TuInUUrhzFN0PiEYHNIOee+DWJAbfN1MGEjgc7FZ
X-Gm-Gg: AZFdTZc2S8gije7U81DoxfFD8/EZTQ4i73tAmv0jDEEe8AZyAveZgRCI3MVbTMVUGkI
	m+lEjr+pOvWQN6ybxuNZMMp8ig13ZnOmq+bTA3ukuPV+7dZF1GD+4x91Z2++KKkWVDoXAfBMBtt
	xdS8ca0mz0jbWzcse/EAHSIhJv9lESAYafp5g2AjNBFBneBKpsRwBNgdmFoIW8tC5VfS0LI+i/R
	8XTfvrhigFsKFt9v6ZdJYrjh2WWFJng6IS5lSzNCjVu3SL2AXhag9RbQqzkvZA3lV2EX7B6AVMf
	CyXcwGPMoN9/FXPXwX6+xmcg4ZL/oVAOyHGCNKt1SLLr6WD0IdE4jb2q+R5LwbXr50eB7hzXMgO
	f7/SfTzGYWz5Dc/R09DboU60ReYeVolpBUlHn0U49MlPpxKnx4TwCdRyVvCpiVuzeZxqQRJqc5c
	RjY9JAVlEyS4f/jCwhHAypAc+Vsu7mn7AS4zkcCSCPEnDgGJoppKe48v678JtN/fHM38tKuVgbW
	bdbZ+vTKr6/FAJY0tbtEaQdNPU+A8azxzO2SnxA3fFnVjfUenaOI3ivfYB4yFn37buTfKSHvRdx
	hjdfyW+JubtBn0H/pDTfi1AEPdZ3Y38JUHNAwa6y+DD7Kq09culty5Zsyjpv8tYxAto6uyA=
X-Received: by 2002:a05:6122:1d55:b0:5ea:c90d:d1b2 with SMTP id 71dfb90a1353d-5ee8af14e5dmr21109696e0c.13.1796027789368;
        Mon, 30 Nov 2026 00:36:29 -0800 (PST)
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com. [209.85.221.170])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b60b201sm32310318e0c.14.2026.11.30.00.36.28
        for <linux-rockchip@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:36:28 -0800 (PST)
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5ee3a3d281fso6469380e0c.3
        for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 00:36:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGG0syLHaKAZX/aSgk/9RjPYo59+TlN2QzcWErKzgoI5WrQdqrIcUsZu1ucNOJ4ABb5WeFq4OGcPn4b6b79hw==@lists.infradead.org
X-Received: by 2002:a05:6122:4f9a:b0:5ec:b6d7:9c86 with SMTP id
 71dfb90a1353d-5ee8af4a6a9mr20982604e0c.18.1796027788396; Mon, 30 Nov 2026
 00:36:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795094688.git.geert+renesas@glider.be> <awyaZluUxJKkStsG@x1g10>
In-Reply-To: <awyaZluUxJKkStsG@x1g10>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 09:36:17 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
X-Gm-Features: Aa3M54ppsbAw07rxi7d6jCOCNz-g8XEpE29N79D0meWC2wdxWntNl2AIVEscFPY
Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
Subject: Re: [PATCH 0/6] clk: Improve consumer field in debugfs clk_summary
To: Brian Masney <masneyb@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, Russell King <linux@armlinux.org.uk>, Paul Walmsley <paul@pwsan.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-clk@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_003631_181230_EF1EBED0 
X-CRM114-Status: GOOD (  31.98  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

On Sun, 29 Nov 2026 at 22:35, Brian Masney <masneyb@kernel.org> wrote:
> On Thu, Nov 19, 2026 at 02:40:33PM +0100, Geert Uytterhoeven wrote:
> > When a driver uses of_clk_get_from_provider() to obtain clocks, the
> > latter show up as "deviceless" in the consumer column of the clk_summary
> > file in debugfs.
> >
> > This patch series aims to improve that, by introducing a new variant
> > dev_clk_get_from_provider() that also takes a consumer device.
> > When callers provide it, the consumer's name will be shown in the
> > clk_summary output.
> >
> > Sample clk_summary change snippet on R-Car H1 Marzen:
> >     - sata 1 1 0 62500000 0 0 50000 Y deviceless    of_clk_get_from_provider
> >     + sata 1 1 0 62500000 0 0 50000 Y fc600000.sata dev_clk_get_from_provider
> >
> > Overview:
> >   - The first patch removes the unused "dev" member from struct clk and
> >     the "dev" parameter from clk_hw_create_clk(): it felt wrong to add
> >     yet another user of clk_hw_create_clk() passing a useless device
> >     pointer,
> >   - The second patch introduces the new dev_clk_get_from_provider()
> >     function,
> >   - Patches 3-6 convert users to the new helper:
> >       - The Renesas clock patch was tested on R-Car H1 and H3, and
> >       should work fine on other Renesas SoCs,
> >       - The Rockchip HDMI patch was only compile-tested, but is probably
> >       fine, too,
> >       - The OMAP2+ patch definitely needs testing,
> >       - The Renesas pmdomain patch depends on work in progress.
> >
> > This series has been tested on R-Car H1, H3, and X5H.
>
> Jerome and I reviewed the core changes on patches 1 and 2. Feel free
> to add those to the Renesas clk tree if you'd like.

I had planned to send a v2 with an "of_"-prefix added to
dev_clk_get_from_provider(), and the OMAP2+ patch dropped.
Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
