Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57679606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tQLKnn7w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfRIk3Iw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O+Fx2dblYdo8r9KbtVno4WSDH7prPnYUZDzCakrG7Xc=; b=tQLKnn7wDYDTpiXK0sFYStiy2L
	ZBV19R86r6iXuwMranaWlz/Zi/Os9qix/KwLDvj7OO/oJ8kWAP/cHfK3DeoWAtQtRroGbd8rEGZPk
	EKwII/quD3eLDP1QWYQdJVGp521QPkbpqwf/27lz9CT1YSBjzIMSTLU8p99YKNVPusf8K9tZciolw
	ok61zsX4FyjqWcdOh9/BFgGGcJGUpCbdxr5ykbQ6wBZebPPPtDGQew++pidFYI+o22TZqbyqpiwNa
	4h1Ea6fXo9D6ucNk1iRKSBRHDgl004Ewo4RMQBmGKYCk8lCM1neHMgKDPNduYntUXh38vWylAhNLA
	nCaGMYIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4X-0000000BEW0-3eXj;
	Tue, 15 Dec 2026 17:12:17 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW3z-0000000BEOm-368G
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:16 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-3869f03af6aso1200092eec.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 09:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354683; x=1797959483; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
        b=dfRIk3IwFCjk5v1BLNGZJ8ROCStublwOPWq4RqvhwRS5NG6PtYvVlhRfRMBMQyjsyc
         h7pxkHrLilIqpA0rw6EE3KE0eLCgMowAAgXGre2OoxwOt1ir3IEi5CBg/nAvG3c3hEsF
         avtFrasUyPxdS4NZF/hpasRY68Bg1RKSCXcyxpIzwqgPoMTUEgvcgWoHLMWNJw/yiphK
         Mz/1eATFhtvyvdVemdXpATqdXzFBnmFQ0vD4qXsYn9UqrXGsbbWl4VMnesHwv/XTggev
         6k4Bulfk3akm2G3lgN3o4V6N8sCbMW++9706MxpQporbffD1a/3HdDf8Oml4Pj1Jp7v1
         Q/1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354683; x=1797959483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
        b=OHZYxxlLlaAJ52rVIpogR93mlcO5/Cgx7rcWbd5IB5K1NznLtGyOC58am+axhmQBgG
         UQsSdGMF0PtUm36IOKJ0k16DspLZOxB0dPUBFhw+dlK/IJGvhSXRHUjkOmuHaBNk85tR
         NjjUoZ0/fYXqNbHfEuzCzfljgsihRggRXJMv9XYby69QyGxOn+24RRWVEc+Tq41wEcPM
         zPgRNMJvlZg6abdl15YDqySGpCY8/jY+os00lp40NWPh5jB01KFfqicB8ZgIv2VJZJ8M
         XZrx4cLlBkmuXiGUbsysz0PkC0tcH5UwRC8ntq4nkMm/9R3RDXPKZYSqZRtWVOSmdFqv
         +6QQ==
X-Forwarded-Encrypted: i=1; AL+hErE7EOKfNxUw2bX0g8+s/yA3VPKmXCaTvfWazA7SAHhgeWGJqrwfq9pX7qr1XApIj6VH6nsWhiIZN7/DxQqUhg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEeGUD9djQtxulKcA82TIdCw2LFLHiAddn0cq020ma3a2BuIl9k
	0WZCHF00AdN8TnMRcSacPOREs2HLHf5nbtrdEqppJpmVJtYeo1KGO4MT
X-Gm-Gg: AZFdTZd7WCVMe+tRI3ETW+2+ZGMtSvgAcQWvCVF4cB5OC3LgAUeF0mURTNfVqgQo0nv
	6jDu9Y9ViH8tYGJfLpLMuvlOcUgH6P4snMLyY4eQDjCtYZvpaqNfhL9ukx+xjPjiYDxklj0A5HQ
	pdJ4eY/yJk464YlCkckjqm29kqoX4mcD8snqeNkgo625hZeE5T41k7i00cjOp2V9zUnSvZVRPxH
	a7hVUO0q+HIO5Z1yC2x0sN5qzRQ2nhvbGrIpjdjDLEb5Ugcm8oe8FG3I9/XXmIckltp8pVIjfjF
	ufn4O2uwKymEHt/C2+/8y9wxYQnp6UDLbjKqhHWB1coVbMWil8RZSIowSkE26zB9zrmfaKzZ+c4
	TcxoIOUSM9aUbND3F3+Pg0OFSmlpEwz3M29cs9W5jLIJTCAj/zuJ/ac9HSha3A6BhbIqwP0qzz+
	lw6i2mHB6drOKOh+5wHqPez3eb/yg9MOlM/Ht44cXnmjTRW3dIB8HF/Tlb70cT054DDnJuLJjyg
	wW6EaiVQyUUDNW4CXmgvkHZ/F+V7n5ZpDCO6GYqAD1mGyZXlqv87dfX0nLyRzTmILP9DqwemwQ0
	PGBRDc4h9hDiEzTMWx/byHXEk4YXwlD7EvOtMTG67ObnFHTgbrTSRgnshLH2BnPhgnQ2X2/uq/U
	O
X-Received: by 2002:a05:7301:4705:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38a3ea82985mr3037831eec.1.1797354683011;
        Tue, 15 Dec 2026 09:11:23 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:18 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sergei Khomenkov <shomenkow@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/3] media: verisilicon: leave room for the JPEG header and one stream burst
Date: Tue, 15 Dec 2026 17:10:49 +0000
Message-ID: <20261215171051.2074901-6-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-hantro-buflimit-v3-3-780903970ca0@gmail.com>
References: <20261124-hantro-buflimit-v3-0-780903970ca0@gmail.com> <20261124-hantro-buflimit-v3-3-780903970ca0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091203_681311_4C380911 
X-CRM114-Status: UNSURE (   9.04  )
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

On Tue, Nov 24, 2026 at 04:40:19PM +0300, Sergei Khomenkov wrote:
> Add a minimum plane size to struct hantro_fmt, set it to header_size +
> 64 in the JPEG encoder formats of the Rockchip and STM32MP25 variants,
> and raise a smaller coded sizeimage to it in hantro_try_fmt().

Hi Sergei,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, then
your v3 and Arun Iyengar's "Fix the JPEG encoder format handling" v3): a
sizeimage of 100, 600 and 700 reads back 688, 688 and 700. Three jobs
into the 688-byte plane ended empty, with no fault.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
