Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF992606A330
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 17:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KpfU8vuH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yA/ulRe9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5wQe4UnLpJAK9wyunlz3YAW0zY4vDofjJatKYL6lcxo=; b=KpfU8vuH1pWdRJ5BPGQQ2t2SEj
	j9i4ZYNYKnatLnFLtcQkPadHTt/M6eAsoDjVdIZWM5BGScgTc08Mgr206ZZSIR4SvPkTlJCCMDIJl
	oZDekRlpl376JzegnFMrq5pkZf1U2uhjraceikMiLOfzWx7gSn7vOSky4dJmB8b7MYvUXRFQqigcf
	mKdN81xlDji8W3GBj7V+PBZCeqtk3+a1dKD1YYVW9hur+ErqPvZ0wutur6ZpBp+gmCsSK7AF0IwkJ
	RJpVgEQg7Hzi969rVDa6W3aJ4KWm9LGqRVLXax7nQuLKQdx38nSr7FjPq1tqf8qeoAw3V4710vYOo
	bGChOXMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayZT-00000009lAn-16Xd;
	Tue, 08 Dec 2026 17:01:43 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayZL-00000009l7l-1z16
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 17:01:41 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1b5d60183f9so1079980c88.1
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 09:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749294; x=1797354094; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMkIoLdkXFWap8qIm/63psJUBDnYjzwEJetmya4Hfik=;
        b=yA/ulRe9jL9ssE9kgMxThS/c28UhIlrqA4aDW5bQfe9nr6XNkBarM7V1HFncR5LeN7
         CRVWZbvk7Zm/t+e2u/1x6pjDlhC4QmrPkmqFFwKZxcHBt4/bUuFBXDQLqHXItkWYCtnQ
         AnN0VZinNOLX1bSoy5FwdFz47qtTwMEuh8cqW3tOMUwEvj3rd3xkV1BUlRYXnuKJMQeU
         jWkhZ4Zm/w4KRls6MrrLMX9QR0/C3o0JH+IQCNMxBdPkQAlKwCkn2oHL/tBhdF/e4+tu
         oUYq6ilFTh9Z4PD97JJW2c4gACmr1VSJZpGECNe+nMIvUph3LTi7ElPQRKGx4zV/svSc
         rfgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749294; x=1797354094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GMkIoLdkXFWap8qIm/63psJUBDnYjzwEJetmya4Hfik=;
        b=Nig0zjzQ4+Q95BkzEbgZ9ShzpvLcdCldexO11mt0aVZiRPf6FDguvNthkKCXwoZgno
         ei0oq2d9XvozPFLWA3PQg98nkdiRS9e2+AldTBY2+BEnghzawawTgIbHehUTqhkGAisW
         4VySp2SLzkFNqghgsTnBirwHoS3hmHDM8k9LNqLUM9N/dvkb4AvxQtx/uFhoPGoO0LYC
         zaffnDfWN9aHc8G1MLgrhDFDftOqPugGLEz2hiXp4xnE+juhL9koqNymIb1jp/R8k/2+
         4ukctr7LZiwdbW+Dq6/FIlJdKc76b3a/BQRpVJl8+fyEfC6xoOSRTRr+Tb/Nyx/7JxjW
         RlRQ==
X-Forwarded-Encrypted: i=1; AL+hErF3fCX/ZaDEJKbTFTQUuSjPYlo99+MddFaHXQuobQjEviDoAhagdzGcKnd7r5mYxTOssEf6/OtjHySJHPUvPg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8+Wulg387r+4Lyd3LU3UuMbRa8oTh3lXfc7GOmhL95xTm9a5xc
	9KyGCItCjwAJKPXm+DQ8gDcO5G1hj5vnD89sAjfwCRUIAZEv6RkYo1OY
X-Gm-Gg: AZFdTZedxwFTLAcRNW+VaUw56P3uCmgIwtUT2jok5500sfzZSCmNdfNayOT6O5hG2//
	qcZ//3VQCuicT0XMQaA7gZZENzjZgSWH03RrHXqNAvyO3V67aE9WdcQfOqlO/78HLTpnxz0PIkv
	QbmPSL4ZaXNApV6P4pQKpMaaPltO+eqeL+RpHWQjZhy8uO/9ISkhUs+nf4rtyz61t/3fGeVNTAb
	qabUb9MQFZ2+XHYFr218zTp5OCB28gc2HP5J5iSbIbFuLgHVZhs0nR/MJtSBtJvYI163NOv3pe4
	Wlj8TQWjXGPWTyJ3KX8WxYkqgKISCYbKttUFutcHCjyzcnK3Fe261B3ZkxiTP8wvlnX1/BXxxNU
	Gikr9Llex2LBp/mjeHlMfrpt16ZhrV/JamE2SRui+FjlXPEITaU4bYzqVas/yOnWwQ9w0g6r/np
	1TZ8ZN0Lq5ujmAe5g4G6Ef95fYNCyCinCZRjOCpVX4ZkyfJuMZ34BgpRPuZj2weNyZz881QUPhT
	TOy2yJWM7UlUMJ197MlIZJuw339bEZhk14OiKGR1qfBNh/FfKyaqNqTl/uhE++I5wFiJ8V+C2+M
	arm4Sa6/UnlbgptT54bOP7wdkgxjYsta4LEmhIqhE3OdPFuXo35IVjI7mKQxcHwuUSyC4R3CkeU
	=
X-Received: by 2002:a05:701b:221a:b0:1b5:fdd0:6025 with SMTP id a92af1059eb24-1b5fdd0622fmr179405c88.8.1796749294261;
        Tue, 08 Dec 2026 09:01:34 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm53657877c88.0.2026.12.08.09.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:01:33 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Simon Glass <sjg@chromium.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 17:01:26 +0000
Message-ID: <20261208170130.1280475-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com> <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_090138_841885_AEFB1E88 
X-CRM114-Status: UNSURE (   7.02  )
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

Hi Angelo,

Thanks, that helps a lot. v4 is out:

https://lore.kernel.org/r/<v4 cover letter message-id>

I tested it on a Mini B from RAM with the root on the microSD card, so
booting from the SPI NAND and the Mini A setup are the two cases I
haven't covered; your Tested-by on those would be very welcome. Note
the NAND partitions in the Mini B dts are those of Simon's U-Boot
series, which matches your setup.

For the timer: with v4 the kernel should say "arch_timer: cp15 timer
running at 24.00MHz (virt)". With v3 it's "(phys)", and user space's
clock (date, clock_gettime()) can then drift away from the kernel's
when the firmware leaves CNTVOFF nonzero.

Looking forward to the Mini A patches.

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
