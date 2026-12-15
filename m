Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D726606A321
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 15:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PPWvpL/k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=nmjtNGWg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pisNGCYIID2Ooxjh2FXipfLzLv66OXkRo3b5xoDcdgQ=; b=PPWvpL/kKoCVq0KJaOOPkD4CrU
	glKxes94pw23rkbTxGjg/7OkjM3jisI0Ar8nvaqhPoXFs8C5ypknsS4uHM/Y3snT2nB1i5ilHwt1n
	LHPkNgKmYs7YWKLNZDL9miMxXXcsOz15kGNSD3LtrSWNMcI0/vOx0ckCEbB1lCyERdcZNYTZzcOue
	l0wLgPHXE0jeig5vYxtLhPIjEGbdaZhmiqN4OUBWb/1aVZn7maxQcn3uYK17wmUwope+A3MgLxU11
	10OTyKgrLBu7GDvcuNe9Kd09/iaQxuWTaBpHrKAjv2xEUXfforEEX0CIn5dyspTdGWF87krdNIJoo
	P2zZcRRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUgI-0000000B2bc-45xi;
	Tue, 15 Dec 2026 15:43:10 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUgE-0000000B2aL-1fwg
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 15:43:07 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-386ab9ab619so1422974eec.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 07:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1797349385; x=1797954185; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEE1NXJM8PQJDrXm1Qob1/n3/kPfMaOdWEz7rbYL+iI=;
        b=nmjtNGWgnq5znC7tVnZChCxlPZfKPZH+wie8oWyMutzI6bcBlxzoz9nKjnhP9YXfhJ
         k4QrUq1q8yDtuRI2PUI9VdbIK81iaOYkNN51NMCKQhjIzTqZD8QSdJdoPyneb/P3USjj
         LX7VN7IbT+P7pODW/944eJwiEu7DPs5c+OdhI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349385; x=1797954185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEE1NXJM8PQJDrXm1Qob1/n3/kPfMaOdWEz7rbYL+iI=;
        b=U6rxYOEJVPK3VC3XJRo+wSjVjRjIUrvu8knVKom6ZrZcDvvV4tzL3YyA9jg6GYa4bA
         Q9ZZBQADntKOROXBp8O7kmeNhWNAWFtu9Fg6TZnxJoGEo6qCjNf9qxZ1G8iGrln1ek3H
         VahP12Y9ifwx9qtJcMQamWsNv5TigXKvK7U7L+uGqhFMqlY4MKUUYE+OnJKjp/Bc0HZO
         EMmtSyT9mKdY/3dbBjO32GJi2ROrYaYMZBJh7TiqCGe/3USziB6JHV0sycwhZBI8XUgy
         DyltBBVL9H1HDLHQjff7KoI4XmbriAckJe6DmbzHTQXpCN46/X+T3gldns3XdfK28o7o
         WWvg==
X-Forwarded-Encrypted: i=1; AL+hErEyJVid8/RXOrBYSMF8nzSYlgma2OdwmhOItBa2IdyXLi+48uYNzhUsrCtLjNA7LSSDFGciXvLMVCQ8c1HK4w==@lists.infradead.org
X-Gm-Message-State: AB4q+uH8dpEBcByx56UHfiLa317pVznKtsX9NVgvtRlFCLFV+ZYd+j21
	vMMMfg2v/3XSx5xvFIAuuJF2pvfPxUmvMLW02L0ZM182menOVd8RBSNXJPPiFnm+SYw=
X-Gm-Gg: AZFdTZfhMjxYK4yeDSJcBYvj3VAuogqaSHUHVGndMdP6UfE+8lTpFy+fr44foE25ydO
	OHnJNuYsolhspuqSGue8rzpWF1jyUXmsGhf+TCyJunjKn3s31AT4UIeMIYR6C8NyoQNnxvc0TTT
	A2eyu5fHWN2JPf3zyiCKKnfZD2Ho5i4hFCxTiCztl+moRcusUL+cH7FrecL1zvHJVPIHtZ7h9mQ
	d5WQc+1+bkWffAzucGm/3hEdeM3qqCMaf+cZ85OUmqb4yFaoLBBb97WyxKzTGm1NfsI0C09XEAG
	7J6ST60Q0T52frHJwbzMnVlL0BcETKBGZR2MPJiRp3YmuZkFNPtbo7ftxZO28S3miK4cRD03rkL
	riANkfvMnSz3V8fWra3JldtnIbMKWWyXxWUFrP9/pTP4g/mGRgFdg18Xx6RPgff7HwXDpnWgLwp
	Cw+EuiJUfzTTKalyo78WopuYFhyb4/lRqgRg4+0YzXwsdS202xJZEBOqApO5IcfI3rsIdvx4wrf
	uIBIwRGg8uGKeZudL4tva+rIT4J7Lj2Yq8V9Olpmd5K3rqFu76jP8MDIPl241QXTxvbCQ7QsOTU
	XarbbuyWoyud6YW4F1pUJnBBpnMP8KwR0WVlxrvgTTbmKU6eLu5nw0WmnslEFDXMB1Y417f0FL8
	WtALFomfssODTqnhht9K4qd6/rmjgR7sc7g==
X-Received: by 2002:a05:693c:2295:b0:386:548e:e533 with SMTP id 5a478bee46e88-38a40ac4d36mr3456793eec.18.1797349385190;
        Tue, 15 Dec 2026 07:43:05 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm5136988eec.3.2026.12.15.07.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:43:04 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] accel/rocket: Fix BO creation and prep_bo handling
Date: Wed, 16 Dec 2026 00:42:17 +0900
Message-ID: <20261215154218.1035635-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215113615.2018174-1-weihong.guan@gmail.com>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai> <20261215113615.2018174-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_074306_457247_299D6B8B 
X-CRM114-Status: UNSURE (   8.37  )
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:36:12AM +0000, Weihong Guan wrote:
> Hi Sidong,
>
> Tested on an RK3588 laptop on v7.4-rc6, where the series applies as is,
> stock rocket.ko and this series swapped with rmmod/insmod in one boot,
> Mesa 26.3.1 Teflon.

[...]

> Tested-by: Weihong Guan <weihong.guan@gmail.com>

Thanks for testing!

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
