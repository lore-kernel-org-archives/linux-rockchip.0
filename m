Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BBB606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 06:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o4AJ06aJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atGI8uuE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gWPXreGqNViT7aqtjUjCkPoq5gZ6AIZ+6lF0dbTF9TE=; b=o4AJ06aJLQbkAhgwmLokNv5Oj0
	E7tYjYl1ArNnwai9izj1yDO2sJcXKMrvHCwd5b78+sTMonyId0S18v6j8xFxcTZYqoH+4fwWgBPts
	hQ9odm7OrfLESrnan0GS26Lt+iPx/yjdlAjIEtqjJ2JK8ULAwt3qzKPO2tel3HCRingpiVNWna0Yx
	zjZFRfpeWsQBkh/1mh7GVKCLyEz/ABHiKN9wHBW7j0yo0cO+hAVXdJbcdLyIn2sh3k+kFzTDpQvJ6
	ornvjU27ZKnGWeJPKmj2QWjel3drCSSDMRXzUmsZFrbh00z9IEFqeq5A1PVCXA/mLPpsh1KBwAhOT
	GEflcKPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMhy-0000000GmcU-3uLu;
	Fri, 04 Dec 2026 06:23:50 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMgy-0000000GmXq-0COn
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 06:23:08 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so2637185e9.1
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 22:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365366; x=1796970166; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pf1B0pCYwg7QThdGYjRPRMUk3KxiMXewQc8ASXOOocA=;
        b=atGI8uuEAjpN9wA4r2x8ZFtPkNAYzkO+mruFO4E0hSe6nD7+w4y6wX7oU9ssw6JNpw
         JGiRgMuWJT2TPloSt4SHQsFqXVFuTRFBz4v8Tsa29D2cl0eax16+l0iLDM/Qt2cTVqkl
         dKPx3YTBZ6DX9B5vPSODDyNaba5hQEJk4NtzEImu5IOcxbyzC/+/Tzb7wF6rYDQ59EAu
         p/+VH0yZkQClGj3G6+mrm2z3tM/YzYJObDq3V9dr/Ev1VIOz7PcfiPcjFVfgCfSNhEPc
         wr4U91psc+FZzP7ZonoeeqqRN9LBBSoNSk/jOBxy9fGn3knEo+KrhFlGkpjZDCK1xw9j
         QTHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365366; x=1796970166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pf1B0pCYwg7QThdGYjRPRMUk3KxiMXewQc8ASXOOocA=;
        b=yzFvGrRhtXnLFm7aOmTIXNChTJaiv1U5JfaJQG6sAXnlV6lVMgMMmQS9XwSz0L1c8W
         drkFE8D+xfI29uL/xsmrPF+ZGYW0+VSfjW2m6d4xxX9qjbnvjSDvE0gZst6HHHOTTDDn
         KIMSyIhb60w51RawUWZUIcTSX492HHqGCzxGBMUZI62P9SGvXyMLQUhZZeblTnMipyEC
         YPr6tSYiHFzTADkHZ9+ORaWDH/BT+OGQ1efc00JILpFuvPDx1uIkkYsQaxeDeetD2cIt
         H0mui43K8i4p0j54EzmF/9zBbcgn8ZP92NLXkxLfNsJegM+5rkBchABQz9xA1oNbXtCK
         +YMA==
X-Forwarded-Encrypted: i=1; AL+hErG2kIDN1wtDkasRApRU5Gg+gJ8JgyQ2Nqw5GA/Q5bD3FML/spGiPXvXquoUCVLK3Ol/YjHt+WL6q1DeM83RjQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9T++I0fJb1KvTVU9sb6qmQXxDW4pqUSvMcimOanoCF7UMlirsP
	fIXIoH+P6RkW/ff0E1CQ0gs28hcmfMu42LUkm5sEjtkhdBalB1/miH45TZjK
X-Gm-Gg: AZFdTZe48iJBNmXCgEU+9LRltRyFRnpz2MXTz442Qnlsw/2yUGnCD1b2cGHd5poomOd
	YenSnSo0hq0p4QQmmRlULQ/TqLNZ4q6kX9AKdbAoNeHtJBkT8tlPWoXRYmBhotcTyr1cYv+QMEv
	q29puDhgvcH1bjL/nN+NmF5o+CD554lqKgrHaHw38Xomi2Shbu4jYHyQf9i9BwiCNE4bxKN4KJt
	FeSR5P8IFMqJSru7uo/KZqnVzprSW8VlgiZ2ffp2OFXo6DGwku6HzSG6PHHexEjJs6u+0B4eAgh
	blWVqEzfEV+xhqsGU4jQ2LipmAXLFIWSeaPKaQe60v+TQQMwg4baVzmFy27Eu5XwNaYy78iXRWJ
	bQn/d1brYokFHKgXwYafIx564vsAsMgU5Ynmab/vinhlwBKtu5Rmwkigk+uT0QLRAazCdAOkDev
	PiSJVhHpkB3e9LON2v+WJokZqHEN6/yKGtKCdnkR3xlxa0S4od8gJThucc5MOKIKr8Sw76MFXfP
	EzzIJBAXi5AiSA1fIbvTVCwjOsfX4sN9/NjMTRa0lWLMSx4JEdLgFEQclZvXr1q24TDmPeIqlPH
	CwFrJvPTVhuuhQirTYf/BGDXjkPZEUrxiq7Wy5t7N4QLnReAjl8cgQJz+uM9J/z9lohFEZMm/ME
	F2tcXh6FN09A=
X-Received: by 2002:a05:600c:3543:b0:4a2:a9:ed5a with SMTP id 5b1f17b1804b1-4bbeb8cf033mr14016455e9.8.1796365366045;
        Thu, 03 Dec 2026 22:22:46 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f8casm31453425e9.9.2026.12.03.22.22.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:22:45 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Jaehoon Chung <jh80.chung@samsung.com>,
	Shawn Lin <shawn.lin@rock-chips.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-mmc@vger.kernel.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] mmc: dw_mmc: Demote the data timeout message to dev_dbg
Date: Fri,  4 Dec 2026 07:22:28 +0100
Message-ID: <20261204062230.10387-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_222258_029405_C0409297 
X-CRM114-Status: GOOD (  15.01  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit ec0db371236e ("mmc: dw_mmc: convert DTO onto the central
watchdog") the driver prints a warning when the data timeout watchdog
fires:

  dwmmc_rockchip fe2c0000.mmc: Data timeout, state 3

On a ROCK 5B+ (RK3588) this shows up once per boot, while the SD card
is being tuned. A tuning command whose data never arrives ends in this
timeout, the request fails with -ETIMEDOUT and the tuning goes on to
the next phase. In 17 boots of v7.4-rc5 the warning was there once in
each, right before "Successfully tuned phase".

State 3 is STATE_DATA_BUSY. The old dw_mci_dto_timer() handled a
timeout in that state without printing anything, and the data errors
reported by the controller itself are already dev_dbg(). Use dev_dbg()
here too.

Fixes: ec0db371236e ("mmc: dw_mmc: convert DTO onto the central watchdog")
Suggested-by: Shawn Lin <shawn.lin@rock-chips.com>
Link: https://lore.kernel.org/all/613ac7d8-4bce-4764-9234-7686351200fb@rock-chips.com/
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
The "Command timeout" message next to it stays a warning: I have not
seen it in these boots and the old code was silent there only in some
states.

One boot of v7.4-rc5 with this patch on the ROCK 5B+: the line is gone
and the card is tuned as before (phase 70). I did not turn the debug
message on to see it.

Claude (Anthropic) wrote the patch and ran the boots on my board. I
checked the logs.

 drivers/mmc/host/dw_mmc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
index ff0b25d287a94..897936252ea08 100644
--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -150,8 +150,7 @@ static enum hrtimer_restart dw_mci_watchdog_fn(struct hrtimer *t)
 	}
 
 	if (host->wd_events == DW_MCI_WD_DATA_EVENTS) {
-		dev_warn(host->dev,
-			 "Data timeout, state %d\n", host->state);
+		dev_dbg(host->dev, "Data timeout, state %d\n", host->state);
 		host->data_status = SDMMC_INT_DRTO;
 		set_bit(EVENT_DATA_ERROR, &host->pending_events);
 		set_bit(EVENT_DATA_COMPLETE, &host->pending_events);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
