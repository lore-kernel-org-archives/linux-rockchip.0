Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63625606A32D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 13:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mxfbqO2N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADpfp6LA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N6O07gPJ/hecwzL6a3K+aR6gWCaZLI5gHzq0m1P7PDw=; b=mxfbqO2NLixGqxqnFyz4l4Ch1w
	CUexrJuHARlvix/oplM6h9X0REWdu+QAyTDKOw1xSKJeiYyi3CXR8hDLD8eCCfbNj2P2uopxpmQUq
	i7yAOWrJE6s4k50LXYqG0NkzBr4zqJtSzs6i2xLpr+SwVFWOknfHTEpc0sKsIpbxj/wpZGVXWqbEA
	msHSXrhcmpDwwuy/MYeWzHnwTXoWvcDDbZaLtpWfCxHeR/VIpYaaeak6SUByHlHjTzG1fglkUKhoZ
	rdw4dsvPPMEXtiugZzuTVbOHAeP8Ln/ZTF7WAixkMHLcAIOMoHSs37qmNanBiocScbkZJbkNvW3Wh
	VpJS+QNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavHN-0000000958G-1kSR;
	Tue, 08 Dec 2026 13:30:49 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavHF-0000000955O-1Xo5
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 13:30:43 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2653926f8f.3
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 05:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736636; x=1797341436; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UZ5x2jklMxCqpowp8cUMo+e5y+5QrNdwu111aPXE3ho=;
        b=ADpfp6LAZFwhpEWF7RJbJEfPlPSWMOGjTrX/1i4SoX/E/wy8GDMuZD0MG84em1G1Bt
         nKwH9+z/hW8ytCZPDCoHOmVE4FyeMLz95OzhiVIydVyoExGUD91LeplKW0AN1DBlS+gv
         d1g/2/pLoPpbPnLP4V4RwgI9VC6eAq3OQLenzlYEGolBytXMhZTw6Yovrt3/EUFJ7nsx
         DySRp87drMETh41IL13r+aIi3KtDjLGbA14+0ChaSK0XqLo+cIka81bb+4jWZa5CkF05
         FSIJmQcU16EJCuFIAlIGD3hP/vhpbsbA6VCkYqRHnkMYQ/XIJhkOn6XjfkGt5GbOm7YI
         Bpnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736636; x=1797341436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UZ5x2jklMxCqpowp8cUMo+e5y+5QrNdwu111aPXE3ho=;
        b=uSzhpfEVvbdmPRJ8qMAzBzjs+AMAMfZ0RIk31ImVPtMfq2iG6OA3WtYQLVfoU3F+1N
         /TEejqp27g6wfQdUZrLVZ2nuGI52eTm6PIG2AkiYmGlcl9FmnWcaaau/UjKnsmRAFytI
         icFiY4HvR5KIICQPHTTunwf8XJIk0X1UqmP13yx/Xbyy0tyjo0ORMWyL+FRoCIqSqHnT
         Zj5PdZ3MLPfsr6rdTtPcWw/mASNk6vDssLqYKoGX/ObyI60rCNu31+lasMjNsjoshW06
         NTDmaP1IG9u4BP8/HGoBt/gATRoeEvChzr44EQyEbWe8FQ6ncaWREV11ObR+jdU+CN9Z
         ovCQ==
X-Forwarded-Encrypted: i=1; AL+hErEHLpNWLMXQaWc/sORcS39SnAmcZq8KXnlyS8YQBM13mSKwy1u/7L8TFUizu3yMQlvocWt0UoAAjQGjQOdwFA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8O1ZU3h2y/oLX0vlx4/ObQl4iO72WaX1zcO9ej5T8Mmg+0cFiW
	R8nerKON1seONyfeX2E0qVH3ERMoyMw5qTWIGembnPBODyrHPHGYO7vc
X-Gm-Gg: AZFdTZffJWH1/jh/yxc5uOyyIj0gKsvr9D4tQFmdtp7EgFX2JCgNh6qrU8h8RLzk5iX
	EKE+qvJrDmWJNQ4CMpulTfLAU9uhr1BqpzBVYweh8fpukJONeThPAcVzzUgcZhIabx0mc9J50/k
	ys5IGHpaivDGCopzHoFSNKBLF9gMYGtFGQTUaVD/MpUyUks+QroYuMZpQUmtiuhx9hESKtHy3z/
	lE7b4K/EP+IT/+XSrKvkEua9pQahz8vlo0iHFC3uS+V9z/BHTaikW5p2HAY8wOJ+IOodB0r0r6y
	aH/K76HxcPiO9o+GMP6fUv6L8wuuGCl7Ck4htzbz5Lpp60lsULthiqbxFmZ4s0l9fBeb2zM14Fj
	3dMAliWVM0/bY5kmUFc2IjctC1yAoVmoCJf1QMjmSP9ekc4ryqhKnMW2lEz5KiPWf54SNXZfhJe
	ZpH9Rjm5KehHYh70LtBdU4Y6qMJ3KIkl93gPJ1BRiGyfQnMIOiBZk6ezXfrFz9qeEQrTf1QwgtZ
	7kPuld8l1mBBJVM7cJeiGHBBmhhCB8kpE5qzEIWkhXcEbwoOkggGRIm5YYmlEi/HeNGwUDFOFnE
	oYqDvuhT6J25TwQ1umGH+Rm7x1I+qh0NbQvw6Aqs6wBawY9FaBAnCPyWc7HRXqpWigyBParo
X-Received: by 2002:a05:600c:34cc:b0:4bc:8dd:dafc with SMTP id 5b1f17b1804b1-4bc08dddc4fmr36808795e9.25.1796736636206;
        Tue, 08 Dec 2026 05:30:36 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf5325sm48626485e9.1.2026.12.08.05.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:30:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 14:30:33 +0100
Message-ID: <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203145959.700574-1-weihong.guan@gmail.com>
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_053041_439405_3C489BD1 
X-CRM114-Status: GOOD (  13.00  )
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

Hi Weihong,

On Thu, Dec 3, 2026 at 14:59, Weihong Guan wrote:
> If you don't have time for a v4, would you mind if I carried the
> remaining patches on, keeping your authorship, with Jonas's review and
> the timer addressed? Either way I'm happy to test and review.

I'd be glad to see a v4, from you or from Simon.

I have a Luckfox Pico Mini B on my bench. It runs this series on 7.3,
with U-Boot from Simon's U-Boot series, booting from the SPI NAND. I
also use it as a Pico Mini A: with the SPI NAND erased, it boots from
the microSD card.

I can test your v4 on the Mini B, from the SPI NAND and from the
microSD card, and give my Tested-by. I'll check the timer issue on my
board too.

The Pico Mini A only differs from the B by the SPI NAND. I have its
binding and devicetree ready, and I'll send them on top of your v4.

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
