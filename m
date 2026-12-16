Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAD9606A331
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 19:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k93lGwnR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ly0rTc1X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xgquJOlA0b1fi5O+h+FDGj77EA8nPgUadIVejhdWIQA=; b=k93lGwnRDCvKuKY4bCAdLsihqM
	U6WjQt/+at4U8xLlmAyJBpRyNoIHy2cCzFIMI2fSRf5wvs4pyW5XLSpVxgrWcQVN3bxOSvVbPVHBG
	sGjwRZtsyPaw1bzcg6E+p5IW912OSVEbtluuV5SS6RouqdIOuPlITJMX5ief00RbGZ6xhY9soI8sY
	8VAQZCA56od/4kBLi86esjsx+5JnCWCjh5CkTFTJq3qJu3Y4w5Bvp/nfNnP0qYP6jbOZa2xrQbE3X
	Kg0+6s5ZWQdUzJBA0TplzofqoAD9FZaLnjvWgPwqxZ23KdnZjsPk4V13w8ynu3GITy/xgy2Y9YNa1
	3NiHdSkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdv0v-0000000EzSV-4BVQ;
	Wed, 16 Dec 2026 19:50:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdv0u-0000000EzS0-3rvb;
	Wed, 16 Dec 2026 19:50:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3D084417E0;
	Wed, 16 Dec 2026 19:50:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93F41F00936;
	Wed, 16 Dec 2026 19:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450612;
	bh=3m9DH9u7tfwfPtPf4qdC1mMBMTB2zVv//FJnb38mG5k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ly0rTc1Xwgs3LLoMcRARKOHg2FeXO5vYSi++jbTzMmBLUxjyzqaNibhgbnhHFrN6h
	 UtxnnKKhuNJrYLYPUlSNlpvqcMcUfC0K/IQNYr6ltp2TVTnnYVjBsBT5Cx5bWtiSto
	 6Q0sM4ZkkkdwK18jSKlUA0FjRNCNknKtvsyV7EpBhWga+nmv9qrwfLGkJDXSix1z9U
	 PtSwuSwGkAA0GkBA3BPgurAkx9d573hBM27Gw4dtHesZ7pK4BQPjXtcqwCXfC1IOW7
	 AQ8DB0FjR/Hw8e2VREkRC/2uPXTgXzM3DSAbs4NhI/yZZyyUe00N1K7Db+j4M+nNtF
	 OY67sMIgTGXKQ==
Date: Wed, 16 Dec 2026 13:50:10 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: =?iso-8859-1?B?TW9sbuFyIE3hdOk=?= <matemolnar88@gmail.com>
Cc: Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Sandy Huang <hjc@rock-chips.com>, dri-devel@lists.freedesktop.org,
	Maxime Ripard <mripard@kernel.org>, Andy Yan <andyshrk@163.com>,
	devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
	Albert Esteve <aesteve@redhat.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org,
	Damon Ding <damon.ding@rock-chips.com>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	Simona Vetter <simona@ffwll.ch>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 2/5] dt-bindings: display: rockchip,lvds: Add RK3128 LVDS
Message-ID: <179745060995.3803810.15227232349477815753.robh@kernel.org>
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
 <20261206-rk3128-lvds-v1-2-09543f8e1e9f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261206-rk3128-lvds-v1-2-09543f8e1e9f@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 06 Dec 2026 04:08:33 +0100, Moln=E1r M=E1t=E9 wrote:
> The RK3126/RK3128 LVDS transmitter is the shared MIPI/LVDS Inno D-PHY,
> configured through the GRF, the same as on PX30. It has no register
> block, clock or supplies of its own, so describe it like PX30.
> =

> Signed-off-by: Moln=E1r M=E1t=E9 <matemolnar88@gmail.com>
> ---
>  .../devicetree/bindings/display/rockchip/rockchip,lvds.yaml          | 5=
 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> =


Acked-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
