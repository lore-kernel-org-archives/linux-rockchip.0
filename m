Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E52606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mpEuBo50;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEigOoFc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ruGJAfrJmDMgg8BpNASBKVGbQpye69H+QsEZNN4PXyE=; b=mpEuBo50NppoxEbRrtgkXTbHU4
	uOFUtDvctPsiWmPGnMO6GO0S7iOZDa6I6BvWCnDPLsgQTqBnVRQ04U0ry3wAtbXVXzQ4livkE+UK+
	Pa8/EltpJxECLasvVDF2MRcbHnn3gpNMNIdNorMw/kOY7ZyFLF/YUFUWGFt+/MaaxFjiqQNa3m2Yn
	7NP0vYn7L6SR83etmAJxg4g9yE9tvb66Xq3foiFYYgA86APkM5+RmQiQy4hzK+0i2J51ZtYW9Rb53
	LUVOtXF9ZzewVx0m7b5y0LQhiyPmnk4C+K4Fi7TgvdK6T41LaVMFoINGXDl3gLokukv0QComeruBs
	VXeM37gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgc-0000000EHap-0vty;
	Thu, 24 Dec 2026 01:32:06 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfx-0000000EH4d-1N1k
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:26 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-86658ca4d68so1580947a34.3
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075884; x=1798680684; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=gEigOoFcg5P7GBhlxkkKsd22Klyolns5SCcVbp/RAktfTZRQMGvvVPzQDKK+qilNw/
         gBm02mzT+VuVGS6gCZSoDo5KAl3sPPOtWNJzozDZi1ZH+GiBHi3Pkg6oE3TWx+klPpuV
         rlsYbrQ+ovfsz7lvZEZdJELuYV9A02qXX16WlZnMgB7neeD6a/GJ7+ZpPOId3hJc3c9m
         tdRAJJPMuyKuCmY4mms97TcQSa5d/UvpC9i+eL0Z3vIMxSjaBUUqxvCQu+mrGo4zHCul
         1wI8QbkvNcYYoju1zRnQPaeWw+QSol8c5oFznXXrEQ0+WFE1l7dCRSYcgp7bGntijakN
         uEIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075884; x=1798680684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=e1jelJI0500CUGeH7TFtGWwUMmv25QPlQnnGW5TBqlD2n+IwWsKGGw35uCRfbZKhXn
         QfSQ/tizX67fZTLMhpw1ABHjuS3hYWIcjn6beYJUnXW8l51hFIeo5yT7kIMCFz18JvVr
         oeMFh14pPVcb84X+cLg63SqBT66lhhSzPw6YvYR/qxDQjwGxTsNEFSP8bF1XvkhXX+ZE
         NN0jaOwgmGKkYcAHxtW5VQvMoKhu4UJbIk2wIx6lzuFkP+EEEepm7PnqQntwDAq0keLK
         DFlx/g5qaj14iwLNIzytE/14/zKkJ6Oev4Slg9aZq66OFrjVnNW4YUhbgMJ1rQyTYD6B
         Axnw==
X-Forwarded-Encrypted: i=1; AL+hErFoQPGptii2KL5uH+ROoRQYkpslSfQFE4uUkJj2fX2l3MiMSZbDjEEiS0zCmhoF0ngkgHDUCxqDh4SRgqK81g==@lists.infradead.org
X-Gm-Message-State: AB4q+uF2mvOctsp0/ztEmQgyBMyW2Gnlgp3tXteJyJWKzmFDkjkm3Rmx
	FXsgumE8PvA6/jysKuziBip4iPq3lIRUmej5gu2EZ/aJMid5gcXMHXRJ
X-Gm-Gg: AZFdTZd3FYfFe/fzNq/Zkj6KCNir4ZkIMfK31i6FtLE0J0SNhxlBlGInfI4YRLaXLLa
	QjKsin1vXytj7vScLEELW+avuUexL5nwQsHOIORctRyv2jk0IY7J4kmiYsjvAR8idcryEKsryLQ
	zTzYKtCcDmzTqr5z5NzxjkF/mRRo20AVhmRvpW/NCi/ljUDOQmqAw/lTcrt0ZXKdZcZqCqgFv/u
	yEz2zyK43Ip0SRT2rY8J62dtUnAxsA3xSZrIiNiWXKkimAYroGUPJy6CWDOaFbX3qjEc+Aovw2z
	0Df/xOEwwJ+cWVCGhhTDVJoqduZgY/VOzicOje7NzcoLw8+vzIFS1NgwcjLk5vUpYl1SN0/+QQR
	qNdUeqBf9RVj65ZXEpcUMGyPFh/r+/OJnwkr9BLG4BwJdQwcx66NC6LR0FGM6IRKEc4drOrBH5P
	gdPuYGJbhUvKBJCCm3SkhDwKNVEBNCYUurwUxpLUkQmF3hwmyYTsEhHI0XmF9TGy2d8TP6lNxvG
	wxaPU9dJzFKwV6deEe6TeYr179u6eYvYFaN1GDd7n0L4mFcUYFLDSl/HW3EKDdbCxCTiMt3x6Ax
	y8Ra8FzziOKAnBMIH+JVLaN4hhhpJF/L+qf8pp3YlmCU9x7MEyd+flsizg8cxh0KnBdHAJEZQQ7
	cW7nzTdTfSOXajjym6vI9AqQZYsz1H5/XIbBnmsQyxcgY+pvUftHkZDgZ/MLz1RcydFUR+LxKFP
	2WXRElLRGQERsF3IPy3Go0wNwpBk2Ps+4Cww==
X-Received: by 2002:a05:6830:719f:b0:864:52e0:cca0 with SMTP id 46e09a7af769-86683ee78c1mr6925871a34.4.1798075884536;
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 05/12] clocksource/drivers/orion: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:21 +0000
Message-ID: <20261224013057.3518964-19-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173125_372210_9E6D96CB 
X-CRM114-Status: GOOD (  11.17  )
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

The error path of orion_timer_init() disables the clock but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1e6cad00aa2 ("clocksource/drivers/orion: Add missing clk_disable_unprepare() on error path")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-orion.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-orion.c b/drivers/clocksource/timer-orion.c
index 61f1e27fc41e..c66968d8f145 100644
--- a/drivers/clocksource/timer-orion.c
+++ b/drivers/clocksource/timer-orion.c
@@ -133,7 +133,7 @@ static int __init orion_timer_init(struct device_node *np)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Failed to prepare clock\n");
-		return ret;
+		goto out_put_clk;
 	}
 
 	/* we are only interested in timer1 irq */
@@ -184,6 +184,8 @@ static int __init orion_timer_init(struct device_node *np)
 
 out_unprep_clk:
 	clk_disable_unprepare(clk);
+out_put_clk:
+	clk_put(clk);
 	return ret;
 }
 TIMER_OF_DECLARE(orion_timer, "marvell,orion-timer", orion_timer_init);
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
