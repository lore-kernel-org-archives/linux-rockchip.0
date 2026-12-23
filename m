Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503D8606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 05:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ajvC016d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlwtZsHF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Omeq+CgZZQ8AFkQl2HyhxP9oxCVxg91nYMXEi3VFBxk=; b=ajvC016dDdx9IMMsGoESEDUmqX
	DBmmhofFiq67vUpjFJhXGx92wzuI9gQ/4cGdkqy+V5H8NAtKlh1M3Ey4oKPL7ivSZ1O45rqrpVXJo
	WVsai8mvnFljV7hkGW4Pr95Ov+9dcv/rc51XuljllqUw6mAi+l43nuRwMfi71d/bQNCDZbYAD9Hpx
	yEUA7ZlMJLzIyxm33lY5t9bRU9b2pBtAh9WuYGmbgWhGOQ7x3isGHrXOWgtkVu7lCF/XkVs2Vl8gQ
	W9oX6dGyj2tSK3ph0f5HdZNZisr/xt9yPXakOBtF4tX6wFPRtRslS0gJmvrOcpdTSAKB5DMO68Ssl
	/5hgdEWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4T-0000000CTKu-2VbS;
	Wed, 23 Dec 2026 05:39:29 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4R-0000000CTKE-2cTH
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 05:39:28 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so750712a91.1
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 21:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004366; x=1798609166; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CpZAATHXsoQ24pF/MdL3kO2dQiV2EwQRuhLpoRLQWjg=;
        b=ZlwtZsHFrJGaqkWLdlWfsv5TKzYMPltpeLOPYNO8zUMpmyiGvs0iZopQcRr2M9sjcO
         6/0frnr87KG6/3Nmrb5/Va6S/kSIdf+fSnNjQ//goD0x5/iCWO1KqmXiCwociiNS0B3H
         YeZMM3Tr7C025fUww102yL7anGCRDv77mV1QkIFeUA4CoWu/3U19Y193vD2UF5Q+zyzJ
         CulOKhTgVw/VMnUh51v4l72/4Iw5LnL1bLoOqXfi/lUcjxotosfvrkRhwa5r/3YocfEX
         OYeWReZGWvyI2BnUmQuDNuEPDhgwA5caZqJEcheNl9xdFyI0E3paMNBb0IIyuMa2Nv4p
         rOyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004366; x=1798609166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CpZAATHXsoQ24pF/MdL3kO2dQiV2EwQRuhLpoRLQWjg=;
        b=Jd0AoGm93L3mMffQqDTe60LNawotoZ57yeK7SDMd4lTRyNVTPFWdqFdwcJvgE9segz
         4toODsWuhF+WEmcSZCU3h9MqKquJd9uNNqSeSVhgDWJMda+1AyV8TFCBvKTcvb34jpM/
         trL916B+rqJrtffaAi1GjjR/apWP6qHbJCMzaW4X+yyaQhfLLlUAG29umamw6u2oaSso
         /P6R04BBCR6Nue4bdNkDynXIO3kW4bRBy5xPA7uQiRWyUNvulQPaywyaQzxkBdaPY7qR
         CMxfTK51pb7OI4GeY+fvdBkxuC45pMKR6Xi9Q43m9IfaZymw5e2ALWS2L9cETbu9zk0v
         wsnQ==
X-Forwarded-Encrypted: i=1; AL+hErEkBmDi1kmkNksvRqrJ95tzdGAAkr7t0yTD5E6ee2g9gSOBuSATm9v3CiUeJkB/B/2UrRk+kDrbkknrspYNhw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEWzmpsM3wwlUzMD7SIQnIrKdRc7ePlqzkhmdi3PGywFQrfnVxm
	d4mtFiBDaJFpwfdQP6DZySvCUS8Op1q0uGdL/YxiHpugzlXP8KsJRdXJ
X-Gm-Gg: AZFdTZcMZnzMyX7XJKzPxHvd42lHHFK0/681iRL0v7ccILcMdzPrpbZgV61puGhqrYo
	yRNJX4WCnaNpWpBp4t58iEChZzocIJgWzlPba849lbk9o4ZXgZTm6KsxwDhRqeusJI6w5MfzZkz
	P6EiddO1yNmARtJv9y1ItQthAv33QwIg8PMWk0N1GrQB03kfPbKpmIxlwnvgX74JxvHHYNht7q3
	ssSfT5JxD2iVzrugEm818Z4PhNppcDi+p9zVqDEVSIoljv6k64baaFyYDK8zB0u7Esi9x3QpkdZ
	gNn0kySxaJ2Fzgp4FyhEyBmJnQnT+Gv/2jC2UocXC9Jj1mQ+wWJY1XI54iX5DUacMcT+3Bkj6p4
	h8tG+k7sK3yyqMwJ6icQsjA6LxVEZXzMftKUprht60YNdDF778s2uIs/KM+WRABwH11RkLsl7tZ
	3T/2W0y+SU+trwEibnPRsM3gb3oFroIkxw/7E9v7mSzS1aE4/ZYvK6UEP6JYfixYh4lIHC8GDKe
	ibDoz37FSrJYBUWBRZs+OB1+NzxzEuEV+3HwglQ71nfRQsLWJuoVlZI8O8bsbrypAYpxQhwM5IX
	xbFvNA29d7yVb2P61s+gRrZ8JElhnYVv/k39r43PNjSCbyng2l1te9yp7TSENnvOkKMErszmsOf
	+1nKYHVsJvu9SWmDvLG8MgQY0fokPPZXfb9BHXbpil0Ji2FrAE3vapcSOE+CYxlL63Q==
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr2639372a91.23.1798004366058;
        Tue, 22 Dec 2026 21:39:26 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:25 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM clock management
Date: Wed, 23 Dec 2026 12:39:02 +0700
Message-ID: <20261223053905.184995-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213927_656974_687A69FE 
X-CRM114-Status: UNSURE (   7.30  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series moves hclk management to runtime PM so it can be disabled
while the device is suspended, reducing power consumption. It also
fixes a few issues in the error paths.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe
    failure
  ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

 sound/soc/rockchip/rockchip_i2s.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
