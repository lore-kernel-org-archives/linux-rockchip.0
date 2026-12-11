Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A022606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 19:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fTt6odow;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=OgFfr/Dv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ssveheVXvMJBf9HTvyOxFjtFKga8WrHTRvwfmdlMWmQ=; b=fTt6odowRGmXsW2hhPOVDkCcg4
	7k4asp7fSojvUOCbVm5H2DbOBBZrElopc8wc6LR9upUhJyxv2D8d7UjmE4gjVMYgVBCcuRolCNpvG
	534F4LqksVbEvSk7KG/vv1Z6/1OjOXOEG8UqRuJevF08+k6ic7FX/9wSBuggN0yYRkEnaD18MNkty
	Yw+r8cZfHcqYNsCp4lOrk7fcCdoJ00SW6fEVIvN4RFqwyrGOFoxGnlVTisKcP9325FCKITkcviIG2
	3kS7dgST4XKoQKEIj2pjIjtLg/GQ8UHZ44kpC7a3m4/uh0vEZIEh8eLbkSceF0F3L0ioE8Yxe1yPs
	SdYQT3pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6d2-00000001rEc-0k81;
	Fri, 11 Dec 2026 19:50:04 +0000
Received: from sender6-op-o12.zoho.com ([165.173.180.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6cz-00000001rDW-1svo;
	Fri, 11 Dec 2026 19:50:03 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797018588; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=anWscsSawJtruuYCChuHw2mG7Z/jESzakPl2m8foF+ZyY05qZG2C98jIaE0a9/B5LMa+gs3esZfZuix4/QsPrvYJqP4aQYaF3SdUp5wWB90xamco4Zi1h6P/CXbArQB1p1NDjVrp1yLv5UKi8bX1j4cvJNrax8aQ+qGVHwoasbc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797018588; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XaMhsJAUTN4om7OZsNr9hOH2mL5VytcPkKBpn5X4Mkk=; 
	b=Z+bxzbICke1ec5gxGYupRKezWXYAIt9U8/Kh4QY/IHihtS21hKc8QowH0Fb9oi+wVt4sJOC8JX3/1ydFQacCQwmBAuajwVCB0CxfaeIGCx+SblkazCiANzll502BPmxFwWa5QSFqfjIw2XyngOzsvdI61QXrt7AoSvbzzHhuxac=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=OgFfr/DvVoJW52nziGRH1BhNCfMuLOFnJ1oGq9u6734jk62GUK83nchrh2pdm7W0vrhhCDNaFkk0SC7yeNRllHdlR5o+OVcX3Nmy46/rl88ojx34LnrMi7QOtstTwKeQhRUnCodKajROBhzC05WWN07vfstMJcuBrfJEavOOO7k=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=XaMhsJAUTN4om7OZsNr9hOH2mL5VytcPkKBpn5X4Mkk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797018585569206.49772011545213;
	Fri, 11 Dec 2026 11:49:45 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Bui Duc Phuc <phucduc.bui@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Heiko Stuebner <heiko@sntech.de>, Pei Xiao <xiaopei01@kylinos.cn>,
 Sugar Zhang <sugar.zhang@rock-chips.com>, arina.kharlamova@mbzuai.ac.ae,
 linux-rockchip@lists.infradead.org, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM handling in
 probe
Date: Fri, 11 Dec 2026 20:49:40 +0100
Message-ID: <y6UYhxmQSrO71uD87sbBfg@collabora.com>
In-Reply-To: <CAABR9nFzOmWEd=S5Gks_NgRFMETNsC1bBSckUYnbCBwSohyq2w@mail.gmail.com>
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
 <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
 <CAABR9nFzOmWEd=S5Gks_NgRFMETNsC1bBSckUYnbCBwSohyq2w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_115001_570024_766B6BFE 
X-CRM114-Status: GOOD (  14.13  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, 11 December 2026 13:46:56 Central European Standard Time Bui Duc Phuc wrote:
> Hi all,
> 
> >
> > As this is untested and changes more behaviour than Arina's patch,
> > I'd suggest taking hers as the fix for stable. Once the board arrives,
> > I'll test her patch first and then send this as a proper patch on top.
> >
> 
> I received the ArmSoM Sige5 board two days ago. After setting up the
> testing environment,
> I tested the patch on the board running Linux 7.4-rc6.
> 
> [... snip ...]

Thanks for the extensive testing!

> One limitation is that I could not build the kernel with CONFIG_PM=n,
> so I was unable to test this configuration.

What's blocking the CONFIG_PM=n build? If it's something common to all
of Rockchip, then I can at least stop worrying about CONFIG_PM=n even
needing to be considered in drivers. :) I've wondered before whether
anyone actually uses CONFIG_PM=n on real hardware.

Kind regards,
Nicolas Frattaroli

> 
> Tested-by: bui duc phuc <phucduc.bui@gmail.com>
> 
> Best regards,
> Phuc
> 





_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
