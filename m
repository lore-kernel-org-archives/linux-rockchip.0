Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9051E606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 09:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pc7dvI1S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=lapLT1H6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4BnQ+Wuqmf11Gl4MfLTwsboBtFHalWiMtrQdLuYlN3k=; b=pc7dvI1Scg/dsg/0YaINvizqPg
	kZ2JPhI/MbggyZALQm5537SJ3VSZ4F0zk7AUHc3ctwUXNpe0W4avsOontb+sfIJTqao6M3+qyCO6Y
	aYGup7quqPcs0317ZDk0ixVsETHP3GMMtcgczOHzfPPdqIRvZCX96tesar94fTfGbc9XhcNRoiaGD
	pzwj2nKUyPLZc9h+2vnI/4bbps9DcPYCsiubNbt1fUyrWeGCVhhPr8dJPr2Y4AGxfmLecLYbpaQOA
	BCen6aD522+Zhg9AyxtAuZ35b7GdAQL8dS3LLilJEN8zIFlVmcWWp70HuQ8QgTWY0T2FC9rdUKfTY
	1ReGWGVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEDN-0000000BRNd-3dIa;
	Wed, 09 Dec 2026 09:43:57 +0000
Received: from carlos101.mail.rambler.ru ([81.19.78.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbECz-0000000BRK7-2JSb
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 09:43:56 +0000
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos101.mail.rambler.ru (Postfix) with ESMTPA id 0C424120794F;
	Wed,  9 Dec 2026 12:43:29 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1796809409; bh=Hc/7oOJMH8erhctQ9YBNqUxm8Mqz21nk5UHTixhZ+e0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lapLT1H6GqX4dVAU8Q4UHfzrFlfTRF6iQlWSX70enc9UiBpxk/JiC9T2kvTQSmG8N
	 tiasN9eVJN3rLgg26lW+2Uid5ZjcY8pUvYaYIUhiLiiKHIOypQjbzRF0/5qg5fvg7q
	 3yPc6JHte2rZHFNPxoWLuzcZ+DHIQYqLU+lJxMJU=
Message-ID: <72ed4979-2f8a-41f6-846d-496a6f577ed2@rambler.ru>
Date: Wed, 9 Dec 2026 12:43:27 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] media: rockchip: rkcif: remove unused subdev state
 lock in rkcif_mipi_stop_streaming()
To: Michael Riesch <michael.riesch@collabora.com>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261209075211.77450-1-minimumlaw@rambler.ru>
 <20261209075211.77450-2-minimumlaw@rambler.ru>
 <840b5ec3-e4f3-48fe-9bd6-12e9d3a00bc7@collabora.com>
Content-Language: en-US
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
In-Reply-To: <840b5ec3-e4f3-48fe-9bd6-12e9d3a00bc7@collabora.com>
X-Spam: yes
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_014354_555378_4A1BA22D 
X-CRM114-Status: UNSURE (   5.15  )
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
X-Spam-Status: No, score=-2.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

Thank you for pointing me to Daniel's series and for looking into the
YUV422 issue as well!

I hit both issues while testing MIPI CSI-2 capture on an RK3568 board
running stable 7.3.8 (where Daniel's spinlock fix has not landed yet).
Guarding the shared interrupt registers with a per-interface spinlock in
Daniel's patch [0] is indeed the proper solution, and it resolves the
deadlock on my hardware as well (so please drop my patch 1/2).

Regarding patch 2/2, I will gladly test your YUV422 fix on my RK3568
board and report back as soon as you post it.

Best regards,
Alex

[0] 
https://lore.kernel.org/linux-media/744eeec346f96d580a9215c657951f5a737e734e.1793702189.git.daniel@makrotopia.org/



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
