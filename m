Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EB6606A32C
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 14:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bSv8nom5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=dUHWqOBw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l3UzqiLRmhbzSvSPfnkgZpYqNiSmEgQOyruaGRFTjS4=; b=bSv8nom50mKCPNUiURq3fxbaCI
	shFYwWw1BKDZYBTJmdcFFiO/moRjNVhXjBlkyblQ9apacWxulBvN/96tmx5xfPhy+r784yoxPdAYI
	CHpNPpK7rm72ZqGDmW99G+AN46L3Il5R3jq8g4T9q485IgNgwIkOQagKNzsCmoyI4yTa6aq8sJxBD
	BPvoN11os7chVM7VPkQRJpXOUz4oLN4HxxVprxh8578zcIw9Onl+khkTZnu+f3hPpBaYjT+4bFdqm
	5Z9/8QrANBpcM00jfXOFLf6r7NOVqWXoZt5SI3Qxk3jBeX0LLfrmiXd/Hsbe1sZ+EOzXWeb9JgJqV
	NjPvT5Gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOZr-00000008MW6-0Ao3;
	Tue, 01 Dec 2026 14:11:27 +0000
Received: from mail-m1060.netease.com ([154.81.10.60])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOZl-00000008MVf-1gsZ;
	Tue, 01 Dec 2026 14:11:25 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b10d1bf;
	Tue, 1 Dec 2026 22:11:17 +0800 (GMT+08:00)
Message-ID: <8e4cd322-a3f3-40ac-8c4e-3531f0851251@rock-chips.com>
Date: Tue, 1 Dec 2026 22:11:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Zhangqun Ming <north_sea@qq.com>
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: Add Seeed Studio reComputer
 RK3576 Dev Kit
To: ricardo@pardini.net, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
References: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
 <20261201-rk3576-recomputer-devkit-v1-2-afd8fb9d7d4d@pardini.net>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261201-rk3576-recomputer-devkit-v1-2-afd8fb9d7d4d@pardini.net>
X-HM-Tid: 0aa231f2101d03a4kunmeb71051f26321
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHx4dVh0ZSktOH09IGU5NTFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=dUHWqOBw12EcmLuQMIL7/ACQO/q0Q6eKsxcORRDISS8uDCUPzWkwch32cEDHSLoV+xuDQlwVdKbRkhxcCislQGfc0P1oIottFLvvXa6uhpmjJI+RmxqcP8Eefzr5WBIXPaQ9X05kbEgzqmWP+qX9FK1WQ8iE2vpaFRJwV2X3r1s=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=GdfjsdYTDv1XSoGNjtKBks02dvKZQcRhJyccKrWwc2E=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_061123_739481_46508EAA 
X-CRM114-Status: UNSURE (   5.28  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +
> +&sdmmc {
> +	bus-width = <4>;
> +	cap-sd-highspeed;
> +	disable-wp;
> +	max-frequency = <200000000>;
> +	no-mmc;
> +	no-sdio;
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&sdmmc0_clk &sdmmc0_cmd &sdmmc0_det &sdmmc0_bus4>;
> +	sd-uhs-sdr104;
> +	vmmc-supply = <&vcc3v3_sd_s0>;
> +	vqmmc-supply = <&vccio_sd_s0>;
> +	status = "okay";
> +};

Please change to use cd-gpios method for hot-plug support.

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
