Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBAA606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 19:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VVB6zUqn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=ClSn5ARr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Message-ID:Subject:Cc:To:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=CkaqPD2F0M274S4F6OodRyScSiqE0HlSiMfMQ9Y9KD4=; b=VVB6zUqnhaSMM2W1ECpHIhEj0E
	B0DPTu5EenitBS3iZrl3oInKP1jU1qD39n81p0lRnrsNRVr+g5/wWnzmHnHyWxu0xDn+pBbNnLA9y
	Y7HfUmhA0k43i09jV7wnjdWUtr3fLpI2BAVsuwE7TzsS4eQ0JVXEO7I5W817Qv1k91QtgxEgpZO5m
	nh8ay3X3dQRQJJDb0VajGZxAZ3PEKrzL4yP/ePnflBJeL+qTRwqjTjzpSSNcFdMWCkUnQVaZGqP8x
	vt8W562DUGckNMPw+q2T55YAlvL9o+KP8/Bje3G2MsHEEpI5J7691HNphb0u1JauW/xugr7xVwv4p
	2TE6515A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZQc-00000001NGX-3Nr8;
	Fri, 04 Dec 2026 19:58:46 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZQW-00000001NFx-1YiY;
	Fri, 04 Dec 2026 19:58:42 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796414314; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=KujFyiTcZxmLwgetc8x0Gche26BnuUHQG9altcG/1SbCFAMfCV/un3fZFlJAc2jllSZkYdRlK+20ZVukQ40vP1/qcHjOwo49DgDIxFBHUkUaIpjeoZUNP9cqppHF7d6Tm7xgqqf/8XbG2nWRQYewOevj7TQ6FQqjjtfkABC/2+0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796414314; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1B/s23WTM+Egck/Yfpy168INakWl6HiASFaLxAeWoRk=; 
	b=I93X1lXPVI8LJ4ragKrf6wm7fQlb6xSpYB5wM3BH7R3qKXQsKrZ+AZlUgPxHJiJ/00PBP0FQNntmUi3O7/+p/mP+USIcpJgWG8vEhLw6mW36CSERbWCbAWMmmmEJR04lu2EdDlc0D5r0TNi35h+UguNWGUZ5LhPTirg/hjcuj+g=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=ClSn5ARrH+7BwyC9rPN1omr8PrOiIa/QSbw2Uv+QifaV41JUaW1gn8uZILyPMQCZj5YzYG5pZC5aFeW7agjC9YBO/NB1sRykZ8Z4js1x/Cj5FmJDGLDCU0ULCZuOGBTZuszF9CfN1/n2mhATvNXW/m8yiRnA23iiVdD9hsqLXeQ=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=1B/s23WTM+Egck/Yfpy168INakWl6HiASFaLxAeWoRk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796414312058499.330285277331;
	Fri, 4 Dec 2026 20:58:32 +0100 (CET)
From: Igor Velkov <iav@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>
Cc: iav@iav.lv, Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Jianqun Xu <jay.xu@rock-chips.com>, linux-gpio@vger.kernel.org, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] gpio: rockchip: restore the bank registers after hibernation
Message-ID: <20261204-re-v2-gpio-rockchip-hib-gmac-boot-kernel@iav.lv>
In-Reply-To: <20261108-re-v2-gpio-rockchip-hib-dbclk@iav.lv>
References: <20261108-b4-gpio-rockchip-hib-v2-1-27d3d510cb73@iav.lv> <20261108-re-v2-gpio-rockchip-hib-dbclk@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 19:37:05 +0000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_115840_686034_B9A4110A 
X-CRM114-Status: UNSURE (   7.51  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

A correction on the gmac part: the boot kernel closes those gates, not
the power cut. WoL is set by NetworkManager in the image only, so the
boot kernel's rk_gmac_suspend() powers the gmac down, and the image,
which kept the clocks on, cannot know. On ODROID-M1, with power/wakeup
enabled in the boot kernel, the gates stay open and the link comes up.

So after restore the gates are whatever the boot kernel left. For v3 of
the GPIO patch I see two ways: clk-rockchip writes its gates back after
restore, as at91, tegra210 and ti do with clk_restore_context(), and v3
leaves the clocks alone; or v3 re-enables the debounce clock itself, and
dwmac-rk and other drivers each need the same. Which do you prefer?

I can send a patch for rk3568 and rk3399 that saves and restores the
gate registers like rk3288_clk_resume() does, tested on ODROID-M1 and
Helios64.

Igor

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
