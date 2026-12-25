Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00366606A31F
	for <linux-rockchip@archiver.kernel.org>; Fri, 25 Dec 2026 10:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i6VOe/F0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfwM3mul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yeYxKscuSnpglAcKebdTIqPHw/03OFokk7KiRlcQ6ug=; b=i6VOe/F0f3mbXQl1RWYLgaQMiw
	uRA+oysM/sJrHp6swDgiaoip/X00DRJTAvEZ1gmZcnCAZNVs9aKRR2VP714Avy4jsY6IKRzaiJ1e0
	DM1Lxuun/bT/vVESmmktXljx76ysPIZKSX5ACOHttG4v6cRdWyfv/1g9Yh4VXDOhhLwvo9GW+HocF
	Ym1S6dQHTM36e9D6W13fK31uiefC9TZ5RdC3bz0PHErcVoK87y05e2smHE8FjfFoNh1PdOsKLGsH3
	RzlWwjb89Ps2rxcSvA1aNi6GyEVPEjy6dg5HskARXwfcxk4RBnxNhnktYk5M/sJ9lZBDXMIUP1Mix
	4BkACu8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2Ux-0000000GDs6-1Kxk;
	Fri, 25 Dec 2026 10:26:07 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2Uu-0000000GDrC-08yE
	for linux-rockchip@lists.infradead.org;
	Fri, 25 Dec 2026 10:26:05 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-387362aa672so930895eec.0
        for <linux-rockchip@lists.infradead.org>; Fri, 25 Dec 2026 02:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798194363; x=1798799163; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cn8sS0fukTGfUhDxZ2jq+HB0bR1urtaOV8VHPLJkbBw=;
        b=QfwM3mulGe1Elt4p3Vr3mOgOx0PeiXuVnEtkRmbqGpnsKVmPXuQxZq+j5yIYB2BCCs
         qEzZsUydRj9ERlf462668w5lpwlLtHjLJwvywaIwL4JPb9gJEzSTsvR0Yk6tQmRckje3
         J4sf/dStg74kd1dfFNZG4Pd6xdnpHTXI0Brdco965Xv1OrlDn5Uud9WvOJqwpi0pPRBc
         luUJd4/t1GsMXrrKLW8HntkYw52bbAn9oEIFxdQ+0+xrdP774fhmhYFNTMcbLmV/ZB8Y
         S/E8ZcF4a/cIL/SOBB6e6YddnmJyQ4NIJa4S3WGhfGVnDFnBzuM1WbzTgFL72zKY8W+K
         Kf4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194363; x=1798799163;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cn8sS0fukTGfUhDxZ2jq+HB0bR1urtaOV8VHPLJkbBw=;
        b=2xFcuBcGfVgS/2I9GGdmH14+7vjlu0NsWaaWFNuFJy041gQTY89A6UG+C8JzXnS5a4
         2FNMcRJiaHQR8PCvpVYwKd58nL/i6CjUJsluYRA/rEBrNUpR2kb8yDoIBzdb6R2TFcRR
         MoCm1pFcSLmyQHKi7hFxJ+bd8n02s9suTsDREqHrbRsvhRQuEsqLeySCVbUH1w2otTBl
         OLGIJ7iPug6MBSE22sXFSpScFcAAUpRsy4gsNPJjUNMVALSYr7kOwq3oivu3+q3Ovfre
         m0Jvn0jssT87p1qsVOjXdIEc+fi9c3YZ4hJ2VAeVjd1yPs6VvjieQcYjmqs8YNvDu3JF
         IxzQ==
X-Forwarded-Encrypted: i=1; AL+hErEW1VNJpsxyxxz9UCc9RrhtYhK8ooqBgmG7CVAZNDrIjj17U1FGoIEnFaDpUKaI7lwEAhInc1rWv6moogQDVQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH8w4NtcitR4SAGDRQtdwPS+/xopjVMSxkQChF8KQDbScxCtzKd
	fUS5F03rdiErUD8u+Ub2fpdQOadTo2ZIV0jLWDCm6p3OVuOSSKC3GEbT
X-Gm-Gg: AZFdTZcT8ghOQoWaZk95gpUTdzjtDewAf1SR0lk/0aGTfKmICIFdSKIOQfHv6qPdzFm
	2+bSlOcREUp88Rmyk59BUINA3zoIOaDH2bs5TO74PxfNxJDEC5cda/5RI7C2QAgQgJyXmkgSy3L
	lq07vMJF8AcuBkQznqSE0Tm+uRPiaYfC09jMYMoz9hsswOW51AEyZzRnvWz6VrVbP1w1hAJt7N7
	Nq8qROWR7yKny5csiAQstO6BO9BPAcZ4nC5bj7YonFMgfhQFMn3sV1DPMwZA4Oiau+3XXE/jfNx
	S/wMfvttkuGZ5ekCXC+esnlg04lG+437di8p7QeEVItAsDI9zZeWN7BHw1R8f8akLKbeUm3DqUY
	8bMF8gf8k+boRVHdFid/y22LO0weIXduTcbLLEI5dtUjgcPmCI+cd6EaG/rU53qOgzklRqXdYfJ
	ZcRd9AzXcbZrs5c1WN1rtZvZfQ8vyLBMpRe1TgAJUjOBDzAd8cwqCl3DoykLYOu4eWXb59AnCc8
	nadTh5NdGaVfGz1B40UOYWFsn10MI4wSy02t86hC1PcB7A7vJBPMpjTQI1xdxiRVWLDyhRO3ZLZ
	E8Rza9f9+3qVlFZJjQ/zRq7WI4Flvx1p0nijUUUa7K4zEQ==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr11708330eec.22.1798194362844;
        Fri, 25 Dec 2026 02:26:02 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm63051579eec.6.2026.12.25.02.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:26:02 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Wolfram Sang <wsa@kernel.org>,
	Max Schwarz <max.schwarz@online.de>,
	linux-i2c@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] i2c: rk3x: Only combine messages to the same address
Date: Fri, 25 Dec 2026 18:25:56 +0800
Message-ID: <20261225102556.1689374-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_022604_082481_3652F664 
X-CRM114-Status: GOOD (  10.65  )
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

rk3x_i2c_setup() combines a write of up to three bytes and a read
into a register read. This mode uses the address in MRXADDR for
both messages.

On RK3588, writing a register number to an RTC at 0x68 and reading
from the unused address 0x69 returned RTC data without error.

Only combine messages with matching addresses. Otherwise process
them one at a time so the read uses its own address.

Fixes: c41aa3ce938b ("i2c: rk3x: add driver for Rockchip RK3xxx SoC I2C adapter")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on RK3588 (TL3588-EVM).

 drivers/i2c/busses/i2c-rk3x.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 773cbab8c85e..6eeab2aa2fb8 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -982,6 +982,7 @@ static int rk3x_i2c_setup(struct rk3x_i2c *i2c, struct i2c_msg *msgs, int num)
 	 */
 
 	if (num >= 2 && msgs[0].len < 4 &&
+	    msgs[0].addr == msgs[1].addr &&
 	    !(msgs[0].flags & I2C_M_RD) && (msgs[1].flags & I2C_M_RD)) {
 		u32 reg_addr = 0;
 		int i;
-- 
2.43.0

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
