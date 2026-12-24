Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B339606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=umByH65d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxrELNOD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HFuhI5Z9loxBckgevbsgklAdmq85VD7qTXfFt017R74=; b=umByH65dtc7EJpK21TE44YusX+
	+KzOiCujLc64s0IVrg+vRw4+nbKmRH6XFw6+bHv9FTZ/G6uaHUcbfusp6E/GPAojjq0nZoBwLhNB4
	sH/UYO7Qo666g+cPUKtMphOPZKWKtMOuKb5y804GBH1AFipxdvbnqqHj27hwnxmamJxGzo/97WpeN
	xMSupuU49NIVXSN0S7dnx2k35mJEqrUX0OJ9h/K7kpKPBCHvO+Zh5HXL6z+m4b9LL5unhDGbXfdPl
	8n+R5rV82+iIUr52i9Tj6ExVC7/F3RKAfawTyPRPZLY9EazajPkcUh5cqLFEd2kAYS3bUDQSZCE3b
	E5EDFjIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgr-0000000EHq9-3GdD;
	Thu, 24 Dec 2026 01:32:22 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgA-0000000EHI6-0KcU
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:40 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-8654b652497so1500373a34.0
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075897; x=1798680697; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=HxrELNODsAWpTzXCVxHMo31aCUuRLWsMOCMEyPOoAvWl6Cf4xqqO/bg3iidYh+ts3Y
         /er1oYWZNhMp7KqKZmbrgnPibb5ku161FhPZi3WE+0CxQrdWQOQHPpjfQsJqwwxpmU6D
         5mht2OlRXE1uEzSXk5MuEkqep5gIwNkeG4nCZCjEYbO2BFvJECZLLCjBrSCf1KfLFI7r
         rXw8xae8UVrGlg930yT6KzyebeMK9sGPD9BZu+bi68jeXZUCEoTK2kyN+s97M0YeMIGd
         NkedYid0Qma/GoXgu+sfrYHSQtXkKQZE+BPzDXlFqSnYC9Q1DlF81uwQwxENao5dcLsz
         qEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075897; x=1798680697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=Pu0Tr6aDkWpCv4KX2uS8o+b/1n3SqpVqqK+j1185I5ygFcT7V91UI6NfHdUGn16Nfe
         Qvy4f7v5mM9txpSE9NjeSg30H4674qOTXSgwbL6w2QeZ76OesVs3+pCULFu7ZrXOfAf4
         LudhWzd6R2dSPYwUA/ns42h3EREkZ0ZN/+4N/zWDJmhAdyihDTXd5YTy3WQhAMAgZYLI
         7pnMgrAfjIqS3X+UC8ReodcPnjcHDS9wbUJoJeLL5RSpgdKtR/RxAiMxylj6SdwWtooU
         SreCXFXyvuUyMIxgkKyeGpWsQy1p4Dz6g8PcWiJxRR7seISCXE9YEttxVCcFvWbL5FgH
         7Jww==
X-Forwarded-Encrypted: i=1; AL+hErGO9DXPpasPZhD190ZhiWOUVSjfIhi4D1lDIOHzA6B9RGenqqFQSaSkWEdZRrihkvdai2L4GAI3C/aS9EhDwA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEEjBY+JFEvLDmljaz/Xj+5mtZAlL8rYAGMEKOZb1Rgd/wqQNI+
	VIXWVZcAtcszra4DuOY4+IYVNg1vwzp04h1OA04MimQRSO/fqWEdRmyt
X-Gm-Gg: AZFdTZeWTwiUi3jVO27xxOQBJNfZuhTdDbC2BA8voM3S/7LnbS29CHQU3vNZKZV9jDB
	jGcbIPrjGAjjbXQw3+ZHfq/hcreufQpbN+RmS3ZLmynKIWrnuRn79h/IKml/B1tUlEP+AqiEXPe
	BLCyerNisLnZM081JBQqr41NkwSUkJETIT7rQwJsqW4LII573YT4Tya2BPwCotDJJmZtKtrPtBV
	m9b6QBJ9bhiTyCh54b0acaOrEHU65pTI/qMsqfqeF6kct+3veyOtrYLQi+euf+z5S3G8PAe4MNw
	dy5mv4J7pUEsWUXIYEJjy4/RbeoXr6xqGJWjCudR2AJagVuYbEXrzaa6P1zKRZiK1b57AmUHLic
	QTwUFdufhnUOWgZztD8TCJgWzQorApgyD7NsZ6mijVnp+pOV8GvXTDqSIkb5jEESBpChacvRTdh
	I/kyl70AAgvL5O0cWGn/GocCwhhv23+1ZNT7+iepzBDbT3b/W/8Prdi/UXDQOHHmxJgFRRqvzAC
	3zby9xjzE64EJS4xdmMYA0GwQLcfLqaxvbAQ4sJE20/1LLMpXrJMKwOgiXxxsTLkm/eEr+6L6D7
	UWZW79yP7+GL3HeOZZRjdlqFj3pm41qUf0o92tFHOODdGZArqqrdH4gziWUVugn0216f+g3OiM9
	ssul7GoC9qNrjajYLnJFj/ezhCsy7gN7+uxhkfzaRBhQXZsJ633yWL8zgG2VSp3hJAJXm5FRaNX
	PRmn/YHelcctDl
X-Received: by 2002:a05:6830:a19b:10b0:866:74b8:d47e with SMTP id 46e09a7af769-86684081264mr4592492a34.30.1798075897304;
        Wed, 23 Dec 2026 17:31:37 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:36 -0800 (PST)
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
Subject: [PATCH 11/12] clocksource/drivers/arc_timer: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:27 +0000
Message-ID: <20261224013057.3518964-25-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173138_331613_2DC16E7D 
X-CRM114-Status: UNSURE (   9.18  )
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

arc_get_timer_clk() gets the clock of the timer and returns without
putting it when it cannot be enabled.

Put it on this path.

Fixes: 77c8d0d6b3f4 ("ARC: clockevent: DT based probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arc_timer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/arc_timer.c b/drivers/clocksource/arc_timer.c
index cb18524cc13d..1f0e359f948a 100644
--- a/drivers/clocksource/arc_timer.c
+++ b/drivers/clocksource/arc_timer.c
@@ -43,6 +43,7 @@ static int noinline arc_get_timer_clk(struct device_node *node)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Couldn't enable parent clk\n");
+		clk_put(clk);
 		return ret;
 	}
 
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
