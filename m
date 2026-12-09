Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF77606A33E
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 12:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rX00VeT9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=iZcVycZU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pB77nj+Fkb7jcS44F4npn+OsJYVrkqkdzYyUeEJZI1Y=; b=rX00VeT93uEKreRApXsO0yBLk5
	hW5n+aEtsTUil716qh3yV0mhs1tFnvBaVVd2N6rHKnaBIHj35Z97TAl0qgk3/v5C5qlFhJ1vqVwI7
	Ia0+XGGTdO/VFfnHXX1YW2AmuBV3SML6aKIdi8RjVFEg+/+AoY0888FPmAcr459ZsP9ljm/YXYl7L
	3tiCAUy7TZdJVb/8OmC+TVHfsP6CNUQprW05CmYXvOslV1NxB/W/Rzz16uT5uMTtvEhaP0Qyz2Xwc
	UTzokVXaQmu0Gh+kRvLw65PVXAr9ZX+uus6j0bGvtyiaqJEJufbui1ITdfV9LyGHrimTrsFLgi+fN
	Jj3JIuHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGbK-0000000BxhA-2DaT;
	Wed, 09 Dec 2026 12:16:50 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGbH-0000000BxgK-3JJ4
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 12:16:48 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-33fb4680717so1906844eec.1
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 04:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818607; x=1797423407; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
        b=iZcVycZUUHWqmn4p07crwJGrvXyxunnWYeYZAIjTvuKa8kAVjh0u1k2uTUmiuxcbvA
         Ijo0WDOFL5aKm0B9leJSQT5o9uNzEx4sEMEh4qKhYAOU5CM3q2HHnlXeWEDISI6G7JRj
         pIGbmDL1D8PvfD3NCOaLGbt2j7eZD12Nx5ZA4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818607; x=1797423407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
        b=nOzMPTR/K4hQqQJKX8d4d3lMGNj9ZVo9re+Nlew5qood66oGDifsuD1Wy0tzY5aRfC
         /zy3aMpanIxaG6RBOgPMvsLxr6G2Sjuag+Q4Q0rQ2ePyWYIPXjb8pnI4FYiGcPnIjtke
         sdKfA12GXcek/Qah27Cp4U2hdRZSFUYoANs3Z4gj+00UZFFCaZvdsyy1RI9NmGL/ffKf
         WXbavPqBsbB9LEKX06RGvjSxvvlWADlwk7KHXl7vz7UD+Pwcv1Ma/Mc5YLcdb7yuGsHK
         omRkhWmfhSuC3DAoF3133sxSYb4awRYW0+amLSRSKB46nTd6LulsNiBJXalx2LlDokym
         tliA==
X-Forwarded-Encrypted: i=1; AL+hErGeIGSxiogMwcR6ysiPd5VBNOwjtKPXJhmHxxu/AFQfud16/+JDVKwQCOhICEe31LKawrGaSzL6iV0T/dHo/Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uF7vy+9KLdFepGEklyFQSPOn9s+vbJAggRWRYXsN/HFIM0z9rZ/
	lUOdrJe/x9w2X8rBYbBIURXRgAtq0R93RrITOrAt+3dVIx2ZBIcU+6KwidcMUvo7pk0=
X-Gm-Gg: AZFdTZdzhcdKBZlC3gOFfjM3sjhSTp2R2NHBiPvAdBRNVahHePQwtGCHK/QR+eF+wne
	PDVPQBYsgjD2KxULkdY2qyoGXG9MygoPK7cHwH4LeY+gsqoDbC9YCWv+Nkdwk9IgIq6LbV2C5wi
	88dCKNg5kr0wLebkoieNPLBP1efHI0NwzgT4EUD7ybz2mjFrY76twLiPcN5LJ7eM+Een/kx1jth
	3LrtMCfyCoO4UF4trCD5Owzry78120QOjD5EIUgp7nXWPBuNnA2UFUnmE19AynW4PNNU7oNZmnu
	IfXDusMMjN0JJXEMNFdV6XpZeY0E6AhNXsOnwwM7sfBEvLkv/vR+A2tyiGsDwQdppJOEcSCzIKh
	u23ZTazlmdMwVvKegsInWgxNi8J/l8Okm8iQVucR0twQADtJEmb6VaSiIAqY2FcUZSaP+a1dwZ/
	q/aw9Nyts9BOxc9TdN3Hw7I2sgUW+p8Gp8toRioXiZMKI9FmucTE4gkg2DP1R+REEUbEDxrHkNg
	9MhKSgEjhgyPGMPEJzVaqvr8AMQh8I1xlPth9/4dTac6KBFi0IxeAQPMGx23nvBB5BwCozMjv2L
	ABuJwqxKfXoquMOJUi4s7V1jtVBghtmjyINdSkL4XaKo81XPsWok1n4Td/UCHCcSWPFbhjCaPO0
	Yc1iIbQND7RaC
X-Received: by 2002:a05:693c:894b:20b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389bc3bcec9mr2422833eec.41.1796818607025;
        Wed, 09 Dec 2026 04:16:47 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:46 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its IOMMU
Date: Wed,  9 Dec 2026 21:16:17 +0900
Message-ID: <20261209121618.432800-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_041647_827205_27F190F1 
X-CRM114-Status: UNSURE (   7.52  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 07:17:13AM +0000, Arun Iyengar wrote:
>  	rocket_core_reset(core);
>  
> +	iommu_detach_group(NULL, core->iommu_group);
> +

The detach is now outside job_lock, which is fine: the scheduler is
stopped, the interrupt is masked and synchronised, and in_flight_job is
already NULL, so nothing else can attach or detach here.

On a ROCK 5B+ (RK3588), backported to 7.2, with jobs that time out
because their client was killed: 34 "Enable stall request timed out" and
9 of the iommu.c:157 warnings in 12 job timeouts before, none of either
in 23 job timeouts with this patch.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
