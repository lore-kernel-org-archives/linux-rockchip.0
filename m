Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3E0606A335
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 19:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AscDT0N5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XmNxEgjN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U5/LETdreYqZbiGaDi7g5Zr36ksALozgVheSvX+4NiQ=; b=AscDT0N51TwRB/6bBiielHlJ9F
	A4t8BqyePbHWWls3shYztpXqC5xjl6d4QEOEety0rw9iOQPdYfR0J7SkiiQTgP6YedWyQNIdGieAi
	uQVTMJnxr+meLZRPIV+Hq8ZS8NgmRX2rx+wo6t2pQbSkJ23cuGLsHj3V61CKXYpAzhfaLyVYZWPSh
	NfxCeHAdQNQeo7f5DGD7ov9yyYkJ9B9urLubBWnGBf4UiKWnWquH/514NwBZqSNeefGyB2DOGotz9
	DadPgQXsOrNrruWLYXPIt8BJ1lsD+U65621GlNSSiHOZ2dQD8xW30Ac5D59DrbNSehOcfvC+qziBH
	E6GDv1oQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGRJ-00000002mBo-3nBg;
	Mon, 28 Dec 2026 19:31:25 +0000
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGRG-00000002m9j-2yMX
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 19:31:25 +0000
Received: by mail-yw1-x112f.google.com with SMTP id 00721157ae682-8b92a98d179so29431047b3.2
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 11:31:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486281; cv=none;
        d=google.com; s=arc-20260327;
        b=Hyev+E5G8N/8G8of+YDIBAw5yAwRm74mnTTbiQiTwxcawhYXxfOtSO3a+0fteQiSsg
         X9YHydx7xTzTU/RSock5C+UsHQEX+/97N2QhY0I1CZrT+B7tooB0tD+YctytTWwy1GxX
         HcFYMp+jC1zZUUPZdVhhIf3X4NQoVcwQVF9VayOb9w+cIUqjX9FDYE6ZJWuxPZcTyOIP
         UNpuDSdO3zne8OQbXwBKy0J55H87lQ0hsQ8NeOhb63BJYdiMSc0f8gSD0WoEolw9gGXC
         5XOqk7spQDaDeoGds8l2KQ6i2bjK750TdL0itcvhsf9oI6HgQWz/p9dhswEvqB30SNWq
         fZlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        fh=vTZWMXFhuTeCPXH1mZbUPdqrWNtS47qyFbo7p2U029c=;
        b=WBLPjAzocsVPu76nvyB5XzveOO6KV9ic8bSEwVpJ+0jNHCWJ+hUJ9DlUqC271JKYQV
         dfkQkKMdzG7AVZUeyYswWH9Gbv1Oguvb37Z24JB7fQugBfuOWcrJDxITbGxK9uPk5PHH
         JoPw4P/T7KhwrN6SrdcVKVmpaPeMXdZPlQlsKyZVXsahHHZTxBURhyGh6ujGOILiAmDY
         7ZlcspK17WeCq8DhAu2iBi4Bb8OsDkEjW+ZiWCQ8/nCGyxVPmVW7IyWxI7w/KrvkqzsP
         CTJ+TOIm+IlYGcYS6mvxL4jtd58uVYYj1BFKYsW93DCc5qfuPqnFNyexXvkeVAdt3nwR
         ZbaA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798486281; x=1799091081; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        b=XmNxEgjNRpoBX0ckeWS6FmI0g9uAOousP2zA8ot4EycEnAQkDwcNOOaV6st2e59hFH
         s+LV/KO0seIQ5OFmk/1kPgjgo6ecNmWX6SlGTqi83J5TZkNCLfjM4V2h4w/LhM3qD0vz
         C3vHoFnmySahEX7XgVkQQHVERIl3CxvNnE61Op0h8iFtSoGAvymBFL4cYewzjTeUBshc
         L5bxAFv+uptJNU59hOrCjkOG5sAX2qrGtTPH+1wwpYuGaXE92syGMDBknCIfcvusfPcM
         /H+cQaHwlfJN12YcfTSBdnzmyYFLbswTdF2vHvIjptaPKwtgcWp3G74bmyGZIKLlWRiC
         TA1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486281; x=1799091081;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        b=DK+gpc3Rpl0kX+pCnlRZnPwmoJdhKVDwQ8XLq0RH2O4C+4oshH7vC0GsClceUL+OQr
         IRbU1hDvAuXOCmY3+1qVorj/sZjoycq+iBWF4QcRiQJu5WZGviK25Q2PtiAXiSG9Fllv
         c2IXn6k/JH7Wirva4VLKpLmhOt13/J70wDjVXi/Y+eKD08vtyfEpmEWURAbF709lIpkK
         1Vtx2zxVOzOLTsMrjDAwdx2iMB7QN8JQPZNbWSwVn7U32YNaZcrjEkKuVCdZfamuelKs
         bYQXf/z6il26F6wzS7hTVc37gLB+RNcUQy0x6UK/I9hyuKkX0ysDJQXJ8tA+ljl/kEeB
         WoUw==
X-Forwarded-Encrypted: i=1; AL+hErHxIhNhh6FYYFxdv5MeNnd9WObTmAsMFDWVIqCHpw9URJ+t9PbiqEi5kLHGHusf6LA07o/YKigDSmA2PkZ5vw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEzCp6x5K9rDxhfrhRsomg0jyEJ+Ep0nz4Kz1MScnKGckBfR/gg
	/QJvIN64zDWBI39Qk+0eYI2MUgs0upKV3HMRjZKZiyWBJdZoKkJ+BTrDWCgzovT9Ha8xMITgVeE
	nhnElztFYSZsj1HSUiHM6HdbH9vypvJ2/hldBueEbzg==
X-Gm-Gg: AZFdTZdKX9wmZJpGEQHx08QarvrT4lJBecLridI4de6G8yKcrLpWtHXwHmGItdhi19C
	Av/eufo6MATRI2CHhJTsjY+POj9Qnm9A7J8yTfQrzmQ2QAAVksbiMCMMixx5x/lnwrfTduoVlRl
	QvB3adWmsd1U43tZzDgKbGvzJX8sxqef91WllBK5kTiyswAFAtfapAk+JA3vp2YaoN04qbbrySM
	3eLaG9t7Bte9bji7v2H7i3HsBqu5YVlllH53JCVu3wMLmP308GGBmqvwuZ9crBhMPJEJ15mhBcb
	68hGeEmWmwdgGwzZpIZvXKYJG6CThTZvB6FLXye/5Axkl+LrOMMy2BwLmsSPPdf23v7tnbvoT+x
	G0wyHiO6CS3GpQ4ObeYQkrCfRvxG4WwNJIS8f5XWiHTkG7QBi1TGPmZPykjItE6zI0d77q5anVR
	29kUMxtYWJFdfH+do=
X-Received: by 2002:a05:690c:7108:b0:8b9:4c25:4ebd with SMTP id
 00721157ae682-8b94c255108mr22776627b3.20.1798486281266; Mon, 28 Dec 2026
 11:31:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com> <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:30:44 -0400
X-Gm-Features: Aa3M54oNv7HKafsVPKXrIbUIzG5mN3-xk4-Ny4D6d5E8O8yXUOxtsf8pVD3pjfU
Message-ID: <CAPGwodp8xgVNJ4CpCMYE2eVLLXzshSpb1Sww_3-qs3r77wEvXw@mail.gmail.com>
Subject: Re: [PATCH v19 7/7] arm64: dts: rockchip: enable the NPU on rk3576-rock-4d
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_113122_772110_D8DF0284 
X-CRM114-Status: UNSURE (   8.36  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> Enable both NPU cores and their IOMMUs, and make vdd_npu_s0 the supply
> of the NPU power domain.
>
> npu-supply is set because the binding requires it; no driver uses it
> yet.

If you submit a v20 for other reasons: This would be clearer if you
were to state that its use is for future voltage scaling
functionality. Otherwise it raises the question of "is the binding
wrong then?".

In any case:

Reviewed-by: Daniel Drake <ddrake@baylibre.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
