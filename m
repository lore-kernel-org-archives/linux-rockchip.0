Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E268B606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MXfDWPP3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcISEKDN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M0rqy6B+kNsuSZwtGLrvglJn9+sys5NKyq6VlQcKvS0=; b=MXfDWPP3tOtEFewhujMME8IEMr
	q0twY9YE5S6FhsWo2fW79Gh60cacwjqx13wSwSBVma9Q9bZfhRphAD44mpdvTesQq3/1n9TpMN3MB
	hXesR7DL6uIO+36oTJWFkhCTc+EfZo1auULbAxRi3QSo5xGK1DDk4qrkT0jrTQt0VzXZAvgsIaIYF
	fISMhnTPCauoWzs+aybuzDkwS4ctcJWDSIPfYKo/2hqRkwXrBPPibqN8Monin0UOVAAVOI5Cyw6YD
	YZfb3q5fFatovVrlXr2UFIPh+EtKkA9FJ1R0+7ifx5RorGieQgat6xXadRarhvmtcPnhqHFVH9YzB
	z/mWwgUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgq-0000000EHlS-03Rw;
	Thu, 24 Dec 2026 01:32:20 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg6-0000000EHEt-24EF
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:38 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-734e9f2ab98so1527244eaf.3
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075893; x=1798680693; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=LcISEKDNU5cf2Ij13Tk5g/RgNLvcuemcauB8Qxv+2OMjzXxrX1m+67gToF1Bsy9VhL
         XK4JM/jZk7G2UKqA2XHLAkZyqz7r+0PBvCjuBuhvzTUW+sn7P+etOtrisf4FeSQt9SIg
         1YPmW4xriwS71IXE+Fd765CoZyub4cj/v3ttgtlInpRMBYZtcv1dNWsbCJMQeoD3hSVE
         wGjifo6jmTWuig+/kImTa+ATesNvPbutoGzL71OtYNQFfgvQAnefcyK6XBLyUTH3YcVL
         UO7chy3phTUW7tX160VyeWGL/34+kklVOMPZxAqXqfttP9IWaC76MD1ZW3Zm7HZ39zPu
         PbWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075893; x=1798680693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=dJWuD9SU7cJIj3v+/B1AF0XbGLomlLAQS/VbbjZoso6SFYPGDENPe5IxyCvK4hGA9k
         T7sY/0T7rGeGJyrWvrvBqBtNPlAwGfPqo7VKmV3FfsKXGO88FnR5PETM642iqtdrF+tU
         J3yua6hKRLqO4jqUfAsgtnX5Q5Ydp83jiSWCSI5PGszAPWL/Qp1MaA0PJSi7zbza1INL
         oU2Wo0nHWkt5FDufpwRF5HYHy6sHFR0Jm9EG6XAbibkGLPpdXkXd7LXJjKfjFfydHutS
         egIxCDhCfVFkFcBzse/+aADw3R6mehbIb9O+Hu+2vS4Z1qLJlZEmD837Ao0jH+/vpt+W
         /W/Q==
X-Forwarded-Encrypted: i=1; AL+hErEbQ81cBvD9areXgn7FZIewmObYqZsTU6PKBJRJWfNsej2PYKMBQ5IFcjsXxC5ejKvUhkU2YENU3845owUo3Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFDI5WeZ0QPOvSwEx+SCq55T6Y5UBlLYRtomjJZVC4NLi0uK0a/
	q0X35RmCpHmZi1oyTPu5Yy/ySGhdq3UEyCIUpzpJo6sz+cWCflpCNUEA
X-Gm-Gg: AZFdTZfSS7MiTkaiAViBS4ENMxvKuBvw/OLDZ5pNe15MCY947wVUtteWInimkuUNHIA
	ePyP/mq362P9ejJWgge6Mbqr4gszsTfGUSEzF2l8RbTg58/7ywOiumof80+rmg87EdVQIMgDUyw
	7VH+LkLCxfxqPPlNZxoHX9tlPPa1CCsTj/nf2OA7OT8OAMF4+HQzGdTL5OUBE8JPJMUfnycDTUN
	ot2CiHn7WnINIaQz/Z1Yhs7YSjdm/Pg1mWjv24cgPo19947rHNPQuk5Uz8eB2RZxiJU/E5xCCe1
	ZbdpEkYnAhJKX6otMZUCQ2MbLXW5w9wNFLX5os+6G4tTy83iDOewFsuoQGyFDf6TUcEduoiIq56
	n29jA9nBe1R80kMWiqPxdGObZPYj2iQJLSYqQIIUFa/0HYIp6sQafWtClc8h1JiGTh8tyI01SHI
	e6jZN7Lm1OoXjAZ9caWpp4GaeALVNizS3R0HNMJk0SyClnuer8K7mJXjrgltF9ECcaZIw5h/0Bk
	+ZVCDipWa1//oxoWxKvWsJA91/h/WY5n8kCbrpRBSq22Rh4h+pEIlI73iCZ/evCFNooCr5OSki/
	ML1XB29v9G2WEzX1pnUA+PBmMSmbHDSqOkV//il3g/34jvc5KxGbHMPwihErVVqv1W6ufvg1ZNp
	dLFSSGDOaLbYW2ACSEAfIOk1/A0HQusvVlBmWlPTrtO+OleIUQYd5FmzdrwUcSLQDl5kDCVQwv8
	tpE/iVQRW8gPZI
X-Received: by 2002:a05:6820:1502:b0:71d:a81d:7d63 with SMTP id 006d021491bc7-73ab49890d4mr5792205eaf.0.1798075893501;
        Wed, 23 Dec 2026 17:31:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:32 -0800 (PST)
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
Subject: [PATCH 09/12] clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:25 +0000
Message-ID: <20261224013057.3518964-23-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173135_523664_FC640855 
X-CRM114-Status: UNSURE (   9.39  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ti_32k_timer_enable_clock() gets a clock and enables it for good. When
enabling fails, it returns without putting the clock.

Put it on this path.

Fixes: 46b30515f97e ("clocksource/drivers/timer-ti-32k: Add support for initializing directly")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-32k.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-ti-32k.c b/drivers/clocksource/timer-ti-32k.c
index a86529a70737..115e6d27bc45 100644
--- a/drivers/clocksource/timer-ti-32k.c
+++ b/drivers/clocksource/timer-ti-32k.c
@@ -98,6 +98,7 @@ static void __init ti_32k_timer_enable_clock(struct device_node *np,
 	if (error) {
 		pr_warn("%s: could not enable %s: %i\n",
 			__func__, name, error);
+		clk_put(clock);
 		return;
 	}
 }
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
