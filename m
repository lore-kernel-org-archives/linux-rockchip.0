Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E69606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 15:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jwiEHNZo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=bhF9OvuF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BYEGOy6jClgSG6rOe7gTlXFnWbW7eKz5PLH9/PKlBbU=; b=jwiEHNZoIRAprwQQ8od/h0b9jO
	43fsPCyGXABrp/jEZPq7iKFQGhjUoikplWN2Z34z2JqrPasTIKD+SYIVRRvjxp4Loci7dNytIOxp3
	68FyL1zcgybqkv4OU77eO6Jkuot/DCupidhtHhAhdbO4QSb3AMkx8lDTJ7m8uRGT45vDMKUfKM0a/
	nfIDpwQqVL5FXDtuxykLNH8fhsHUSJXhpZENyR8SRh42ZrmWbkOf8y8P0u4sSqiG8pysIK6A+Y8g4
	/mBjCfPpfQr2KaY5jANA/rAfVZR3NDD4F6+ug6pVNnIsIkTBKGDSCkwiZ8MoPQuKbRT7r/O7/aL7f
	YXRKkwiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUgM-0000000B2d9-0YaB;
	Tue, 15 Dec 2026 15:43:14 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUgH-0000000B2b0-0DOs
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 15:43:11 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1602011eec.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 07:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1797349388; x=1797954188; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbbtNBumGIX0NK3gzmmpWoOXFxRt6t683xpbR6168cA=;
        b=bhF9OvuFchonbnt2pfCeDrReYRT9LXSK6JR8/bjrJUOBvOL+qgJ1OlXl43aMNLAO71
         4bW9lSCK7CsUjIUlR3yhOh2C83PhakIp6tqgMLywCxquJbfMwkioyJyalWzunp777IJF
         ELYybelJud8IyZ4RJbNwyGBo0pG5M45ubnShg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349388; x=1797954188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tbbtNBumGIX0NK3gzmmpWoOXFxRt6t683xpbR6168cA=;
        b=IHrbx+I+t8TkgRlv25MgEDn4aEklocb5yNficBuNTVifcAfTlbUVbfw/Cg563hbjy2
         Ao1KKXtDgIzeqCEu9Wzp58lzIsBgCyZ/Yp2sev+N4w6Q/H9QDp3FVaQHEBEfzm8dHC4h
         nxCAm/0o8arrxW9xdRpVmGCJOvaynql2ncaFOLjNMFfHnKIccC4Q4Kz8p9CNtcYf7vVN
         wYmspptbdOhp8WGmOaq0fQfLZok7DYct52kZt1A+NMtbsISw3mXeeKV2nnDkheNVRN1i
         yER0VKJw7/oW/RYfBKstwhxr49e95gc2GSXCTUwYDc0O5wt+Jp40dpOZWH3X5k2TLa/4
         BAUA==
X-Forwarded-Encrypted: i=1; AL+hErF75BKKKop/zjq53MxzllOaEv3R9AjDj4NsFRDiYUvCW7pfVJ7iKvm18Un6KhnGLgWRM7WtMBZwgHjKhb6voQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGvw7l/ahzHxT+GjvNioYseE3lfFMFcPaedE5eW0SwwlGzQvkJO
	pyPhigAYxYM4i0Jyk1shWoI468FLW9YdjaASUzbetIX2LvVxVZb5nrOr35h+iBasFyo=
X-Gm-Gg: AZFdTZdSo49tjrHGsoOSNQXOAWn9Nm6PfnoL2ivsQa6JXAYLxJIWN4jyLEjQEQfv12D
	S9ZEcaloaP0gpKaQ5WJ+0OW1erhVz45eNeuFjMW1Cm0qqIQjpnhwBL1VfRoZMpvRuJaIj2y8w9Z
	17OWe3b8AmmivcZPxNq5hdu+7LWDcydD9/69/HwdhuDCFhZcYaYoZq1xvi9A8FajKHfCFqAJ3TA
	pM5Vz/1coHCEjFE21Hd1Jg/TDJPGHVpW4AXBliZDFM5lxlMZ8pzkR8mZfpkPigypmzS7h/G9YUQ
	1ck82IXfF+5lFYtmVaE7s85nNRSYiuqzSNgVj4hTEsf9yx73lVKSky+tjJrXaxviT+1VZsRy+4z
	b3vyutZo8+X9VIAuUM6WWyn5YgQeL6Wft3yXaAr4VnXJqnP9cZL/EvDCqxoH7kz6c7Mbo/InSTF
	FHkSzk3+c74PFGb1wDCdpfeSNjXE3wyubOktO9KQ+7N7vk7c2EOlALf+zVhMtxOxfG8qwgV7eFl
	NDda/0li5SPU1lb/oqMaVLIeN2llLOSxl2C+BdToxW8ryCbkMiea2o0Z7uIM/VuyZWq+6Hn4qBE
	jn+XxkjX/M2FmTU114a68jopnXW2bfoRxdsTuMZUdejnPU2KYXE5p/RLIlfIS3XNj1SUqQIZ/yT
	2/OyKslxwzyx6
X-Received: by 2002:a05:693c:8858:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38a44756150mr1750352eec.22.1797349388121;
        Tue, 15 Dec 2026 07:43:08 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm5136988eec.3.2026.12.15.07.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:43:07 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
Date: Wed, 16 Dec 2026 00:42:18 +0900
Message-ID: <20261215154218.1035635-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215113615.2018174-2-weihong.guan@gmail.com>
References: <20261206025407.560876-1-sidong.yang@furiosa.ai> <20261215113615.2018174-2-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_074310_507664_80C94D32 
X-CRM114-Status: UNSURE (   9.88  )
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:36:13AM +0000, Weihong Guan wrote:
> The rocket_drv.c hunk doesn't apply to v7.4-rc6 or linux-next. There,
> rocket_probe() already has these two, which drm-misc-next doesn't have
> yet, so this will conflict with mainline:
>
>   97e48904cbdb ("accel/rocket: number the cores by devicetree position, not bind order")
>   349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")

Thanks for testing. The patch is based on drm-misc-next. On mainline,
git am -3 resolves the conflict to the same change you made by hand.

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
