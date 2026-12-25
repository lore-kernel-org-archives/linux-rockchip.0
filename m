Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB8E606A320
	for <linux-rockchip@archiver.kernel.org>; Fri, 25 Dec 2026 14:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1KlC5NRK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVt5KsnS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N/YXvcula+/sEnKeTarKmHf7xvAaP3/F/RMEyhMhets=; b=1KlC5NRK1Xh9Yk0QCTMTGkWwZb
	ePwpM5mt7sgqssBwd6YKwePRwBzZephG7IpPnzlpHG9CsKqPBInL4W59lspApd6aJeDgKBu3405IN
	eL1xMcT2lxeECCGZpH381sLyYGfWSuVATuVy7GdKXyjeQyHD2Gd79orSdb7SoVHtPKMm+Pe2ipHLA
	2UXZCZnqjUyYUBUfF2Q3COFdavBnPAkd6kmU+wxfIMlyWF8foVce8D1qw4/bKzMzrcZcn+/hZc06b
	1B6REKvH/i5xUHT4HkFn2byH+VT4fUq8tij85hrYbpXeUKOCgmUqwTDyNWvIx8GZUtJojmLYAXqOt
	hPG4/UgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh6jD-0000000GSYG-3Zgu;
	Fri, 25 Dec 2026 14:57:07 +0000
Received: from mail-dy2-x0b.google.com ([2607:f8b0:4864:36::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh6jB-0000000GSXc-1AFg
	for linux-rockchip@lists.infradead.org;
	Fri, 25 Dec 2026 14:57:06 +0000
Received: by mail-dy2-x0b.google.com with SMTP id 5a478bee46e88-33e48934fa8so1274519eec.0
        for <linux-rockchip@lists.infradead.org>; Fri, 25 Dec 2026 06:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210624; x=1798815424; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=;
        b=EVt5KsnSQYekvHCqtSgwoZVoluRyweMJBHhzsXewOeVOmLvXxdl2bSieaxaKCmS1Dq
         2e60ODXE0XhHDSRrMfFPTYzGzuYVHat7iOYW6EA7lQvjJjaoAIcfcF7/VLylHT+MMiBY
         9MbtYgmrMW2BRWrX/hiR7YsUbfZUD/wVEJfi4XPiEiyeeai/RCg/h9vv84W6ukdshG+w
         3f6DvJWkY1TXXSeUipmiTUPK4UpzmVQVAIb3dZfgE2jcmSupWUK5nNcktmkp1lepw+Yy
         fLi+5BEG1kh8TAOssFPBQBuD3kHpvN/RJH8rha/yw7RI4pNFTbZ+UY//LriOxnpTbwSy
         CmRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210624; x=1798815424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=;
        b=asv+gaIhP9nkpI5UVgbUk4hajaiKuPyvRadeYZUZ+pJCyZT1y0HMdCZXzkBMDrOh6n
         Don1nJOkuumkA1rqZI7ClAShIXuXqs2BTe88Wx8/5HcBcG3xoLfYcVhPggbVuZWbxcMn
         MFQx3APgZz313jTw8iAIy6QJc4RxVr+QMbhTuRChI1LXS/mYCSj4mEQg+E1L97f8Uwkf
         w8DMQKevCRbT4CSz40d9uQKQAkYcnE+e0d1FH1HOYP0FMbH5iZeV0u8WSHjQIck4O9+u
         Riljo/AOIYKr27pn4pjycppVTqDRnPKGN29ckAIlq8I3quDIaTL7+w19g0pj21XCcdUp
         pvvQ==
X-Forwarded-Encrypted: i=1; AL+hErF2sF1xMV+qBUIOGBO17KeQRLK3+c7RE7JvtadyxiN90qntgF8TrkjmrHXYMTjqJt5DyiuWN2djH+Kn8+tinw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEx5iYSqQcWkzuLi2cI/EM+srVSCMVNsMF6w7VbGBzoGoH5Dt92
	gSWIh2ZBlxS6geXKRFUocMVJ7PNJrFyazRM5U7VBEXky3hHZF+Mn0ILs
X-Gm-Gg: AZFdTZdGZscqHtY8zuwV+Y2+KHMbzPKkvzq0GURixmWYzh0LPwf3gvJlIUP3IPG1Lcb
	66F2TxIGdQWNeeZ8ekq+maQPWMboBFwikYQ0nmjoVnmhtqGERY1Np9PIc7vsodvFA4nMBLMhwfU
	n/17hpuSnULrXvPi7nJ/RUrQz4XCLKWvnMasREH0WXOdguUiJai2AfW1ylHK8b0IVt80eMMAx0z
	2dZ+CimqfKWXijJYudfz88cXosr5FgJBdaWz757aJPmGmvpNtMkkC0Ov/IF8S4tR9PpWYGz0jwG
	76gsnIK9KumHflLbONCjMSvVuu2uPBgTRrOdaFsG1J+u5a3L1KlIXlP0PQkfZH2LfGEcbRG4mK7
	Aq09tr/KzNqr5CYyDMV1jDiSdKADeVVeaME116YlsO+UDlPYC8/zJ6gFLg6NuTgdn4WE2TZ0p3X
	Lo9irNTP4I9kk0ROalM5hiJrlOD87RQ28e7PwquC+JVCmDwSCt7RZXtJdJFf3MBkvPdQps5WiJS
	24RmlSU8Y+kpeQvUgqdUjlRwwyAHYOw+n9DmZGdGjZSOmoLlrReoWHqY+jagsdUcXp1bMq+sgua
	KR386x1fhusWp/nAhkuFdFew4hhezFNg79xOgCJ9BY1vOzB/OUM/RMmloBeKvRbzoeCjNsPmyVL
	c
X-Received: by 2002:a05:7300:434b:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38b27831528mr16352472eec.18.1798210623678;
        Fri, 25 Dec 2026 06:57:03 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm58724035eec.4.2026.12.25.06.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:57:03 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: andrew@lunn.ch,
	bigfoot@classfun.cn,
	coiaprant@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	frank-w@public-files.de,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	pgwipeout@gmail.com,
	robh@kernel.org
Subject: Re: (subset) [PATCH v3 0/6] arm64: dts: rockchip: fix GMAC clocks and USB OTG power on RK3568 boards
Date: Fri, 25 Dec 2026 22:56:50 +0800
Message-ID: <20261225145649.3883587-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179538782477.3150822.9311810146574826911.b4-ty@b4>
References: <179538782477.3150822.9311810146574826911.b4-ty@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_065705_319594_81C3BDA1 
X-CRM114-Status: UNSURE (   7.02  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

Thanks for applying the series.

I noticed that patch 5 ("arm64: dts: rockchip: fix USB OTG power on Photonicat in battery mode") was not included in the applied subset.

Could you share your thoughts on that patch? If there are any concerns or changes you'd like to see, I'd be happy to update it accordingly.

Thanks!

Best regards,
Coia Prant

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
