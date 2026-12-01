Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9316B606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 02:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F9icjCwV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=ArFsMnQm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qsQQS1MjeOa1E4k50Ep7OTKaN8SyXEdlOYKgSbG8PNw=; b=F9icjCwV0vin1Vau39K8tA3/JM
	1s7gn4S0bwaeh2FuTJu8OG6IPC1SJ5TGLsszusKfC4+V1YCQL2odDDowsWyDoE6fPSN1jTSk0PqP3
	uwhQH2xFApEQEHPs33I5knH9nEd6bWjKW02AqYUx/FPZv5+SXACkJwtpt8gfp9qyXAMhwK4MlDPQf
	vqAN6k3hInPNVxGNt/LtgxzFMSS92lFnyqH+8rABaT0A7zK+AWU5F/qXokjJ/Fp4I7Q2UaH9ME58a
	mGXAuAx11cm9I8gfyF1s7u5DToPjkh66eKWE+P8fOUZlSI1jk2VeT+QMEPXl1vckEnqs7vZiYs2C3
	z1W6FWIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDZm-00000006JYn-0Mlx;
	Tue, 01 Dec 2026 02:26:38 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDZZ-00000006JUY-1fXM;
	Tue, 01 Dec 2026 02:26:26 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796091982; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=R930mC1tQwMQl/uoGgTDNKZ48Yh6B/lqaK2R2yyPlGXC/mnJJXTvxiJZBeAoxqEmf/F7T0PP0MT5Qv5vG62gl5WFm8w/0mfO1uHHYO87HmrRptdjZRyK8pf+TY1EqAqD4FqaoeZEFwhaWeJ2S2p4W4LEvhN17f1DB1okexNjr08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796091982; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4fijb5sCu2h01Jr9zDrx8eAApAX9ifHzyp2ovdhco/E=; 
	b=jfY+s7ZKC+WX5PewQNYpVkIXZOc2beVwXYD51LmR7BsyxbANSF73OLiwEiLHq32op6q8aNUuP9WzteF9ZRJMz2YsDY/qAMrE1bFRT73RjPmAQZzdjJuv7q3LTpdB4107gbleOnPHRQd0eVv/tPkIDWT2yWYuEJuk8Az9ZXZRXb4=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=ArFsMnQmw0ObHcTys8VO94HCZwS8HKDLtxqF0CeuRGFZO/VHoSkOC83/52agK07jOFio4BIQLqfDgJXTV0myqpfc2GfiiF6qh4JRU4HUQd3YVjM4Ghkv6fM5qthnOHJqkrPdnhbraee6sV/+ELicbXI36Q2SCOFpEWlJ/Nq8AA0=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=4fijb5sCu2h01Jr9zDrx8eAApAX9ifHzyp2ovdhco/E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796091980976131.1647353512634;
	Tue, 1 Dec 2026 03:26:20 +0100 (CET)
Date: Tue, 01 Dec 2026 02:26:20 +0000
From: Igor Velkov <iav@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Artem Shimko <a.shimko.dev@gmail.com>, Guenter Roeck <linux@roeck-us.net>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Add the watchdog reset to RK3399
Message-ID: <20261201-ping-rk3399-wdt-reset-1@iav.lv>
In-Reply-To: <edacd4f1-1124-4439-9eda-633c7a4a6f8c@rock-chips.com>
References: <20261027-rk3399-wdt-reset-v1-1-de9615abb0ec@iav.lv> <edacd4f1-1124-4439-9eda-633c7a4a6f8c@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_182625_702670_103FD8F1 
X-CRM114-Status: UNSURE (   5.66  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

Gentle ping on this one.

Thanks,
Igor

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
