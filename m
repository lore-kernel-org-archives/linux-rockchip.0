Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775B2606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Iyt2quO8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=pwR2tuQD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lU6sSl5u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3QAmlgjS0DBF7L5LBqn7gI7LBlERBz8JDyZLqPjtg8Q=; b=Iyt2quO8QyzVYJnyv1T98B31Ck
	iJpM/GVKoM5CRQmBZimIWFd/ySagpBbgHv/aM5seVu9k2aWBLdWpAxVWWWrhE/PHRyAvIbDYb2gpf
	eGRZxdZ1seONAc3JxeKmBr/HFd4nM/OgEJXE1C9hCGyoXWHmn5VjG4KCw4JB0+mW3hveRhdvVN90D
	CHVhWWIC3Ut+Ztg0rgXEJMwPOEQ58vNOxtD5TVhMFfYXPxzZgA6cQZpXB4abPviQgUX1ZiRU8w733
	lBqFu4dUicHNz+e/Q63mM1v8Wsx3e662AzAC6pkfclp2lcjgVBfNAROXvdSYoxUYepA9wzOXOlf9S
	1eJLaPAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLov-0000000DNEL-1ImR;
	Wed, 23 Dec 2026 12:51:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLol-0000000DNAO-3tfy
	for linux-rockchip@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:51:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=3K4gIBklSZdHn75gB/cTJ3VrG5K0oW5jE9O7P7ztNxg=; b=pwR2tuQDHtFD7I/itOGhzPqoY/
	Nbq5dDLmt9ptu5Vd7dTFIdFhXNRrjtp+qdp/V+9mRpuSXKDCuoUoxX4f2yNX5cgSs/Mvi6+WBVibV
	HZB5eFgf6UMl+H9BmA2CpOjdMUwWHNn/2iSxk1SQLDaJmuqgcW7SAmbNcmg5VdIg+wauNWi6Ceuwy
	F5pswXxkMS1L6e5GvrupVQbDHnKYmrxMsbM0fd14CUxfb+AHtEHzQqWpbIjLwkaBwj05Oq0n5vJl0
	1W3BeQq70ClY1hAVXYZ6yeytYIOu5s+64Y4yrHtTaF07NaLWg2JhhjElBh6Wg3+2QlFdiuqaPV34C
	URfugG1g==;
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLof-0000000CEsd-1Oqj
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 12:51:42 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1a2761c69fbso3212690c88.0
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 04:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030276; x=1798635076; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K4gIBklSZdHn75gB/cTJ3VrG5K0oW5jE9O7P7ztNxg=;
        b=lU6sSl5uFAQzX2uYProMCMEjMCrOLEh0sN20aprsNgwEYxEKKMwMRbX4CfEdWoPsl3
         FJx0mN0DSljtGKEwTHolwxQM/076mGSSr7S+cZ5tp8Rb3Lqu/yYOf2reBgvmRQ2gkwsk
         iGAoZKlanE/7n8l7dDOQo3iP5o4jPRfg1tOWJbID/jOPubV04eo1mzJPzKX0UNQLUieN
         VgvLGQgqZmUzNJIBfb1z/FsTPzxGo/4vKAaMBpQ8WJjL491T9ZHtat29ApCUyKW25utM
         VDmqQpcCPlzVrGhNjCpOxK0MHFGVbiej3C7hlOPuauj6CRXtp28m8ir/g6XvmRtWbOKn
         BK3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030276; x=1798635076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K4gIBklSZdHn75gB/cTJ3VrG5K0oW5jE9O7P7ztNxg=;
        b=WNIWDtyDskXJdo0yDGLfAC8WFmOTXmG7q00k6pRCqfRQ3IinrPMANR8iwSaV8a+0qL
         9/nn3uqHhopRaYPgmTPuYxR+aUKfoyeRSrh4oI9sEDS0skpmdarlEbBXDfo/oSKGnFxn
         LF8YoiDvF2HTv9TfhvJ7AlyLHj+B8yLRtP6KRERi1B5cD05qrM8ULaYHpGK8y5oTl7WY
         NVbJoNH9P/D0DgQu1TcgjiRHNXLkMrc/C77/aXyWj9dg2Tbe0LqEQ+YL//+WVXL942pe
         8fBflojItq0jTiGMDM6YhNBWkhOAq5MYQa53s1OrvkbIkMaU5ZZ5OXWJYcAVtKhMQj04
         eFfQ==
X-Forwarded-Encrypted: i=1; AL+hErEbH8WF57BAgpVjxxVMwsl7ynhxYUGl7hiyaHiD6kv0h5J+dZHodWEkIHgzFpBuiiOLxtdYmwXBuKUkqHloIA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEGDLolO/EPrMaqqu251U6lnoQXvaU+J4vvATzmdAm0j3Cfwm6O
	uzfe9GbQHjjhOxP1iJzDAGIfZ/9XGmwqIN1dZsD2ge7aMkwzfk9dabJh
X-Gm-Gg: AZFdTZeeUiD6iIIFpuxayeCAI+7taCWyqi8aO7I75+3N6E8GOauP/9qR3WM8LUcmDfI
	fyLKTnq1SIyS6NReLZWLFM4V9uA9F7BG0jnQ5S4zY8qmzvMDURtxJ4aHV2MAuBVKAZY/EG560ml
	ndufmAT2aatvfCU6TRZjg4WxEAtoJ7J4CNqqsUWMWwW+et9pGf20d4sfPeHyvmDs8DQYxcvFGau
	yYqkOKJ16FC7tXFFFopsj6wAX0iONoFuY1VA9Jf8Dq4eYlsaEeu//ZpkfmG08doTy/j+NK9pQDQ
	xeOxoiPARDAINPGArma1gdIu30Gl3qRVbdTeZTGOS3frW498T6gLhyndnhQknAqBkuOABQxRMbf
	0joPQg0SuwAm9c3ke70A6BSZDfsQh4xHNgmudGJDKBtb4YwRxt4bOz+HLV7OzZpjeyXd4Ue//Ky
	R23EbYi4/X8qUCr67xENMtOkPiBvqVlY84XKj9tRglAinjvLNz1SFtS2tOyNgwSpBN2HXwWBx0x
	zA9VYajjR/g6YLI7qxI/xtPigIs9X0fIyFTMcxQSopS8nam5fTmKJst48S4s2SRQcFntSf0Ko2g
	TFKpe3ttcY5CYnOVM5UYn0rVAaaao/tWvYd+jUZuL9/JEE9RP1Rm/PHMtc8J1QepPuMBq8vxbNi
	3UnfQ1jak6NwPFfED+xLRfrbQ100gFMU8MSr2iP4y5yAvjZ2yeP1rjMLbDDmIjEn3bp09l4VJ/6
	WTY0IoUKHQAxSYYFwU70JzmS3Ic+4QIxlDHOp/nvzKUSnVPwM=
X-Received: by 2002:a05:701a:cc05:10b0:1c7:826c:a7b0 with SMTP id a92af1059eb24-1c9b6883cb3mr5296957c88.9.1798030275826;
        Wed, 23 Dec 2026 04:51:15 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:15 -0800 (PST)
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
Subject: [PATCH v2 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM clock management
Date: Wed, 23 Dec 2026 19:51:02 +0700
Message-Id: <20261223125105.4862-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_125140_657662_941FA4AE 
X-CRM114-Status: UNSURE (   8.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

Link v1: 
https://lore.kernel.org/all/20261223053905.184995-1-phucduc.bui@gmail.com/

Changes since v1: 
 - Set the regmap to cache-only mode in probe()

Best regards,
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe
    failure
  ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

 sound/soc/rockchip/rockchip_i2s.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
