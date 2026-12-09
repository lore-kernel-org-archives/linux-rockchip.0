Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0229606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 01:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ujEMLXRk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qZ4Opxy5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-ID:MIME-Version:References:
	In-Reply-To:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SirfAQhRQEwuEyO1M4WHQarrod37zYNk8mlHkF6vwbI=; b=ujEMLXRkbzwfuqQ/aYzXcr+Hz6
	4iUeWe+SsTj0PQJSHHSDR81hEhvSRM8qcZyQajgKzeDmxdQMdozJec0dPcDPmM1gSysXtn2DS/q4k
	CR45xGvWVkeQRbFbw3I5/p1v+DSLSOhN4mOYy+QSRSXIxoUN61aPFof9ovQDYPJ4CXyiabsq71vck
	kOoxDOCBzRc4eY19eCwKT+gb3K6biIxgkSgpGrf3nsfIbNg+uV3GRndZhY/BjoZ46mZ1A9IJQyvJf
	6+nyH58q92qEUyy0bDTsgY4oJPGRi/d7a9zWzkLsA1g8bCs1hVZp3yMFdc7u55NIfWnv52erafe54
	WoYb+1HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6nX-0000000Ah5U-3PLa;
	Wed, 09 Dec 2026 01:48:47 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6nV-0000000Ah4l-0pPe;
	Wed, 09 Dec 2026 01:48:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=NmbQnOqmUkC/Td4dkbLaD1wEz+hQEKNzXCwHZdS5Eh0=; b=q
	Z4Opxy557Dwkdr96Mr+JcdOMx/+G0NfGUDbH0DZcAysC0zvxNW062KJPf3GUtbMH
	KU7FII2C9Uvj7Dv5v+FhK1XmPGfvvHKWEcC4zBDZtxe1bhLpUd+Jz/mj47ocTkmq
	wqFlXAQO7QBdiqgrs6LhgiOwd/DXVafFX9/w9sB6vY=
Date: Wed, 9 Dec 2026 09:48:06 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: heiko@sntech.de, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
	david.wu@rock-chips.com, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH net-next v2] net: stmmac: rk: Fix clock reference leak
 on probe failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <93e351e3-5a91-4725-bfa8-1bd0920964e6@bootlin.com>
References: <20261203024525.586218-1-fuwh1120@163.com>
 <93e351e3-5a91-4725-bfa8-1bd0920964e6@bootlin.com>
X-NTES-SC: AL_Qu2SBPuTv0Aj4CSaZ+kfmUwSj+s8WsO0vf4i245fO5B+jDzp+Q4CR25vF2f41PifAQqulSmzfSNz8sN1UolFRrkuWewEhJr8op6ATryieBN42Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <38f52a66.159e.1a2587c899e.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: cygvCgD3t8NWsxhrA_Z+AA--.1664W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hbigmsYs1awAgAA38
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_174845_655512_95E1160E 
X-CRM114-Status: UNSURE (   2.63  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Maxime,

At 2026-12-09 01:12:01, "Maxime Chevallier" <maxime.chevallier@bootlin.com> wrote:
>
>Sashiko noted there are other leaks like that, let's deal with those separately.
>

Thanks! I will make a patch for that. 

Best Regards,
Wanhui
_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
