Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4298C606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 09:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dCxo0ddA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhrKdlrg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GIEy+VJZJzx/ONkHPdoO+Bbz3cxhQk5L8nK0AQ6I1Lk=; b=dCxo0ddAzz7vH+FcVAoPjIiPBp
	ofgcXYtvMuruog69BHP7TPF30/akRDfa4sS5Z05Q/S0wOk5lF1YYH9DHUZ1tN14hJ5HQuzwowHt53
	m3z9zrprCqE/WaHUhS2cOBENVfLKdiLXtlBdINc7l4XyEP/Hbo7CUvOSkDZFVR8iAys9yVPd8rMe1
	+F+B4l3+u69ovObaZTUAtcODFo+7GfbFxVSfHlhvR93+Mg2U4RHlXStQkVwBWgUxXWTMFuPsOEKNr
	OyHN4kDxhwTvmSTldAguKY8+oS1Sx9vRSbZYLvfIHCk3lvE9DCi1+b8w8suyNd2GZJnHqr0nx32aq
	Xf+QWXuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE9E-0000000BQKc-0R3Q;
	Wed, 09 Dec 2026 09:39:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE90-0000000BQH5-0nhw;
	Wed, 09 Dec 2026 09:39:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 835966214F;
	Wed,  9 Dec 2026 09:39:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703031F00A04;
	Wed,  9 Dec 2026 09:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809165;
	bh=ioLf6vtk5AKS+krGhK0ebb4GmtLh8KK4RFmjn8mW+tc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XhrKdlrgtbkH0tcxUKWWeEUrvWZdVgXO7jLWeXufcYddWTdcalMXFtF1o0XJOcp5+
	 Jb10UfSYMimHw1uPdgHQrKDk22bS3LtgCrEREzjOGEc3g1KMHwBpp0Et6JuYNbNWzP
	 MBiWMxIzRgusMmoS3t1CUUmQp0i7h/jRVxwn4ZwObcA+DH6ppVZzyPjKwtKz2Njkum
	 voskNPF98v3rKOcv7JlH81XIM1DiKGqhNZej3PxLAY1dupI9hmW77S+6DQKLQxHHP+
	 oMttLLaPIOyUu7vnzD1AtwEih093R++mtCeJzHF3nhmjO8YsRQbp0EHK869TTT6Xsd
	 4+3XkUUPHl5UQ==
Date: Wed, 9 Dec 2026 10:39:21 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Cc: Sandy Huang <hjc@rock-chips.com>, 
	Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Yuanpai Zhang <ssp97@sakurapi.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: display: rockchip-vop: Add RK3308
 support
Message-ID: <20261209-dark-nippy-ara-3f867c@quoll>
References: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
 <20261208-b4-rk3308-vop-v2-1-7697e1ae05c0@sakurapi.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208-b4-rk3308-vop-v2-1-7697e1ae05c0@sakurapi.org>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:55:32AM +0800, Chiyuki Akatsuki wrote:
> Add the compatible string for the Rockchip RK3308 Video Output
> Processor (VOP).
> 
> Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
