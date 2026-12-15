Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0D2606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XgYgMEF/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJ30XApY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yn3S8a/Zk9UEnuTDN0OwuBZmJTGyqCve8Lwy69WTEoY=; b=XgYgMEF/+VzmtlLW0LjfiCkqKg
	sKHu9PyyQDXOT8s10n5LYrwCuiv3Rmj9ms+RowBmB55+Wa7UVh/hl/xE+Zlp2QuT6L7Qxr5/Wvh0t
	Hithww3K0TA18ACBlJA19Vw6ANZiTCRu9g9jbN+YNWbhwMnzBxHvZuCAOApOeN4LA07/NAFvfMzWH
	PRklY+Iho9t3fNo7za9O6nsd0bvtDX8L1Q7FIYzm1165Q3v0Ql8CHJ+ZnO72M6osxAeHjbRrGzQG2
	XGkwMgwMzhGpu/mIcZat3ZFK20xA1i34mo4Yk38LP4pHq23VM5SL2Je/41E0elQEQ70GYkPYxGmbU
	tjpN/Bkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4d-0000000BEYx-0v87;
	Tue, 15 Dec 2026 17:12:23 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW3X-0000000BEOL-0JFH
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:17 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1a3c08d6928so1551401c88.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 09:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354672; x=1797959472; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=;
        b=zJ30XApY+rkWk9byXHd+J7Qlrbunk89i1NY2QFDjeuGIfLlfOak3fa/cZCchO/nKlH
         OUVhp3z/rAHeMUiM3P7Y1oPiR0wDD40nXZEv1+mNpZIEAi0ubpxA9VSl+wyItf2y/+Ai
         +qKxdB6bqt/g4Z8lrLcZQ7ejxohDsWtLlNdBeT2EDej68m+065rS08Z8l0vR5T0P6Ndo
         wmDniVkdibT9s4JC0KAOnjax2r+r2l4RtxSHFtuQVsqARzzllJg/HeVbG05yzT8uCQ0r
         oMzdWHjzq2tpoyYtV/T+AzpH22lGcAJ7xicLrtF7/O3VGL14OZJN2MLkHaC0Z12r/LdD
         fiYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354672; x=1797959472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=;
        b=zqOxv6oyVaSaARY0kB3F6X7qUnAPyAtB7tKVbLudpjZEYK9yUzx6oaVoHhWH/Dy7lP
         FvLvXCTT8TeB3VJAon0fqxzVXab9GaotWMBGhAdQ2r8TvFZ3C/nbz2lVOr7uxPxpObF6
         9+a4SCdeYPm6iD5ObX7vOZg7Ld/TBFvYhfVfbF0d5oqRhKK3rTndZj29PW2xZI8/Qvw8
         cWKFhDi25pbm5igv57MhgDYwfWOc4fRHz5BdSRFx4xetP2pgYMspE4ScdEDjfiusTl/X
         Pk1FSNZ2dVM+/J7fMnUnM9f1c0XHdzYO0/4MMVqmZgFSmqHuTi1xCBwNO9nYqBtdrgVy
         DBvw==
X-Forwarded-Encrypted: i=1; AL+hErFx2UQ5HjFWwPV6KPsxJQqWX5SHMiC0n2vGUi9wyFaFHuoio31WmcTEr8LT46i+GLCh5BJAJ8oiZRVEKhp8zw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFJDNmyY1KMOF1NV07eQEkmJi5yVGfSNIooDUgzk0YufdnZUDTi
	zMTnILW+mwy69Ca8KLSRXkLNz9pK3TIDOomoC7XJGtBp13lzTQ4rAVoF
X-Gm-Gg: AZFdTZf5SZtZdfcmashBG986RaQTvIuX6YLqarGJ00pxEAaVMCCfj31v0PvtZtGmLlI
	6u12CxHDzzKlbII3+8J4jWdq4gbpPGZ7huqi8jeeD8Dpz94uSY525piTQkNvYBSAYH7jHJBNxkX
	XZksbkKv5lhLgsCPumF3tkdye6NlXvTTBdrO4bMM/EVf0Rvg3qyjc+e8+V/fM3tM4yYq31yGCKV
	3D/cWJQDoDrjxgiHH3dWbX/DYoVVe/0VQ2xqf6nE0kLSWAzLQS+5euFdDPotROurEZ+cplPUHjx
	k8zuSMCs1HX3d9syBGV4aAQ+eXlFlkckucGSC6oXFjqjZZqxQPay2PLBAJqSZm75cD20doEJD+c
	8TPOE9vKRYN5gIyTDHcFP1KFKrQ0urqg0S9AVETGQpLVUH7p/99MhACce5Qzz3Uqfqaf9dOERSH
	nVLWiBH2aMG5EnKQJUKOnDwpThETZDlizMZW31BdXYD/UPKIY9pvQtviCZh13NdLblxpVjdWqqi
	DsEEm3hSHzLG5ST02T48vkepxBaKI6ns9Jn8fzvTD3XyS0I8T8eVbAObUohptDneDqW/RtDnUC3
	3LCCk/XkN/dOnmw7B/BWSGJsPELuF33O7eN5lZJppPfxWq3rj+izZZtf4Dx01GwJsjpkWcuCxOI
	=
X-Received: by 2002:a05:7300:72c3:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38a40782aefmr3860065eec.3.1797354672088;
        Tue, 15 Dec 2026 09:11:12 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:10 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 5/5] media: verisilicon: rockchip: Limit the JPEG encoder to 8176x8176
Date: Tue, 15 Dec 2026 17:10:47 +0000
Message-ID: <20261215171051.2074901-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-5-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-5-07357d84a64b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091203_694839_BFC4E702 
X-CRM114-Status: UNSURE (   7.87  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 05:00:57PM +0000, Arun Iyengar wrote:
> Limit both dimensions to 511 macroblocks.

Hi Arun,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, Sergei
Khomenkov's stream-limit v3, then this series): 8192x8192 on either
queue comes back as 8176x8176, and ENUM_FRAMESIZES gives 96x32 -
8176x8176, step 16. No frame that large was encoded.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
