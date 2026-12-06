Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5ED3606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 06:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lT4JVWqM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1YYN0CN4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g49vxkl2p/A2n3guDtUr0s7tfqU9B36uZ2WR2I8O9R0=; b=lT4JVWqMiAzxPkPT67R9Dss+F6
	Su6tokWxmYaNcFtEqbIsTTHJGOsdT9n3Iu4fhPbBbAz4Oe9/KvUjnK7zUoldGSaEUYcwKgnX6gr8O
	V1zvxoDZbNRpZ1FEakgcCabOjO4iJFp/u+84ANf3iGmpZPBbCsgsHIHvKiHJ2QDnXksnAYBHIouxt
	IDKa86Oe4zIX8YmKXv8hg2kFvxwGmJ67BcDld+EGiu7XawAI4ClZ3cu4vZouuwtvn1C1OU8+6WT4K
	PLXvULs99VYUCtnBFRDCVBQ5UAlQfFTh+dJ68HZbsUqf9VLDuYSV02juYDYGp0oeVpS188ibZPum+
	zFBmh9QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5wq-00000003KlX-0Mgw;
	Sun, 06 Dec 2026 06:42:12 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5wl-00000003Kkt-3LDy;
	Sun, 06 Dec 2026 06:42:10 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 88A314E418D6;
	Sun,  6 Dec 2026 06:42:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3E9E8604C0;
	Sun,  6 Dec 2026 06:42:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 54F1311EA179C;
	Sun, 06 Dec 2026 07:41:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796539322; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=i1/fTnBX7C8lZ6Vfjw9UwBq/LdiHyqlxXKMVCjAvNxk=;
	b=1YYN0CN4iZ+vrZXfvBQR5CwZRi5CBVPALZUZF50TObCKPkYDrWN2+2TEcsMPXbJndquno1
	xObyBdnE4OEFAnhZ0/Swhfm6FusZ1lrZT4A/ME6yaBW8sKZig7s5nY/dhkdteJn4zFmKC3
	Q2Ky6VY9DRr75jnJ9WRc5UOXYKaOhAyX8wd40+/698R8bfaMWqqIJG4Ul3ZWtjJnz23o6G
	XvHC6RoCN5gHm/64OeAAhKbQudLzB/Whnr5Wl4YGgq0to7vTt6fEkc5Xpy+hsLe75pVNQ5
	xvnexgn9YKX/jIxgG9Z8fASnwjuYXHXJb6s+1uk4n9C31n9icis2txRuaIhfxA==
Message-ID: <5262a37b-57b2-47b7-9ef5-83227b84a17f@bootlin.com>
Date: Sun, 6 Dec 2026 07:41:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v10 0/5] net: phy: postpone PHY interrupts during
 sleep with MAC-managed PM
To: iav@iav.lv, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org,
 Lukas Wunner <lukas@wunner.de>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Wei Fang
 <wei.fang@nxp.com>, =?UTF-8?Q?Niklas_S=C3=B6derlund?=
 <niklas.soderlund@ragnatech.se>, Paul Barker <paul@pbarker.dev>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Doug Berger <opendmb@gmail.com>,
 Thangaraj Samynathan <Thangaraj.S@microchip.com>,
 Shenwei Wang <shenwei.wang@nxp.com>,
 Haoning Cheng <Haoning.CHENG@cn.bosch.com>,
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_224207_985333_AAC6DA74 
X-CRM114-Status: UNSURE (   5.89  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On 12/2/26 21:16, Igor Velkov via B4 Relay wrote:
> When the MAC driver manages PHY PM, phylib never sets irq_suspended, and
> a PHY interrupt during the sleep transition runs the PHY driver's
> handler while the MDIO bus may be powered down. On Helios64 (dwmac-rk)
> this hangs the board on suspend as well as on resume.

Few notes on the series in general. Being a 5-patch series with quite a lot
of cleanup coming from sashiko, this is net-next material now, especially
this late in the cycle.

Also, can you work a bit on the commit logs ? They are quite verbose,
not easy to review :(

Thanks,

Maxime


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
