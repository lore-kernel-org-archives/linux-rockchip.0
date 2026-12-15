Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E364C606A321
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VOo0Lvii;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhvO//MY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m94yFlgsEwWkjbHVfAA4TIoSH2HCikRVs0dUUYG7d0E=; b=VOo0LviiJEwXl82ZT8dFny4J1r
	LtbBPFrhq9PLtLTQhKLm/dZ6AiO7Fx28zGLRlrVbApcU6Al3BseUbWel8ZZx9LZXGO8hAzUuScVAo
	6IG+LXSRFbgZNUop21wzdU3yEMJuhXrsVN8PDrd4K0NhxVCzfK2EQTI4We7zsSdD2W0Ovb8G+Shf6
	lz7BbPKDDzgyWnRgT5V4+oDiTiy4oqPmUl3qwv92UTdxU66t4NnYQiptAiqv8ubGHb/O3rwyLNNFN
	pl3qDPiiL5JOuSeqVNx8d7GRhAqgAa6WieDfgl7RX0ikLu5aViConJ+AYri9rTfWQBABETnQGS5SE
	vj1RCflw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4d-0000000BEaP-2Yn0;
	Tue, 15 Dec 2026 17:12:23 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW3R-0000000BENm-3N6o
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:17 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38a456f1491so2319050eec.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 09:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354665; x=1797959465; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=;
        b=KhvO//MYmlO1IXcSj0sI6kmI69seiK6lFkwG3uCLX/sgNfQ99yj9QXX7aICESfv8Ct
         QM2NwfOV+EPSTxN5r5A9V310E7uNoo3YFibXTIWOdLmP67bLfhXRXoXfShwmvlA6OYq9
         08Hj8/AQRni7wO/wbhYHZmG0Hq2Vh41ZUKT8e63r1PuYJmJy4gD1jqM6ha7YHRnPo1o9
         EqH9ypDip7X5sLIEklb86BQAYQZahECW6IIm1dJont/8Lb4GnMPhX58jJTfi16NdFcFR
         bRn0e93dsx5kLXrRHgM9RB2oueA5CTIwrkYhoKkYqfFR0mzGflcOAWkEzJupCgOCSFq1
         7jyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354665; x=1797959465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=;
        b=bYIzHk2mPq+nUI0bvm2u8cliVZWgZgza4MlmwFg9+Mq78IZQ6mB8KFqNXqHGmY6mIz
         3G+pdFKLcIuIUAXIRUDK/NvErH5lwlwWf6CxgiAgBC9+QTice5WqULRzkpVbAZjv/0/U
         tN9DoPLSHO355MfX8IEXjrffdwiZhCI1MRP0gt4KvEfQytyTAgF21xnhYTa0NfZRwlGV
         PlHnljNS0zo/1WP2jOxurGQlbnEbbb5ru9Oo5IAOP4riFBscL4k4r3Tm0a8Sxj1sXj6/
         diyigx3jnq2UDtY71RyqlvtuC0WC2sgfX+4f7DJ96ksqYg17muKWGmCQf/TznUh5Vob7
         m/QQ==
X-Forwarded-Encrypted: i=1; AL+hErGBJaoHymT+Pj6Q5SAhucyG5F5SHK09QEl3Hv/y1S1PQB/SN3SO2URAOp8M3tuZRVIz9wfx4PYRitZA02ZoIw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEuiXvXzKsTukzTPGwPd3ZzQg7tUu7LbhqLgHulgKo2DUZoqG8z
	N153twN/nc/Bwgj/qyt+6VjCyVMa75lXVD+i4mGy0uES1FptF2B8sQGu
X-Gm-Gg: AZFdTZdsRb3x0CCdGhYFljGu05JZjRoqDtn6vwhuME4x+XHo/Ivc8T+jLVZyhjzOnqG
	OwKsUthJgBSZMdLIMRkStjjOIiMcrZW26zYrcA73238auKpXRmpRGpUksjcSH8jdLvjwxVY9Nva
	77PvMylIGgUpSY2nu6kao/Iiw7D83QuBx1DHfqGp3Nwz9CKzFfnxlL88orJDZ5vjmBdHCXpWMsv
	ZSxNz7TK1QUcUjwPYzeXa06PYjP2iT3MzgFR7h0zyF658NbzxviwglWUAp20873tBxx42XIlCao
	B4d3eYx/FhohB+NCHxpdXn1NBDAKfIeosEorJbp9vJJqwFQuSbZDJ4rW+sCECgnSfJsPc+1pHdB
	coy5Ay/J2rOorxsUBBtxxkA3k4v5ibrm34hNiCSUWD+u73163c9EInu+bE7f63N4smnEJEuD74O
	hcCzrF9zKGbsIdEU+gdrj486RmRe/WXnSlTr9FAEESJz1re2sutMKfOcrWqv09HMY00rHKmSOG1
	pvePVN/v73uzQ0HYOJ5jrPrgOibuEHiH8ZvIlpDVjXqP+sCOnt+PWU+Pbmq3QqAWagMHzN7A5Yz
	u3IOn2gO3UqDFYnF7ddC136KAiyNbJ8ZFZlEZjMkDoyHdBAxrrejVPdkQKMOkf76NLJmrER1wrc
	=
X-Received: by 2002:a05:7300:f692:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-38a407cba4emr4331142eec.5.1797354664698;
        Tue, 15 Dec 2026 09:11:04 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:03 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 2/5] media: verisilicon: Keep the encoder coded size in sync with OUTPUT
Date: Tue, 15 Dec 2026 17:10:44 +0000
Message-ID: <20261215171051.2074901-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-2-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-2-07357d84a64b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091203_736391_9703C893 
X-CRM114-Status: UNSURE (   8.40  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 05:00:54PM +0000, Arun Iyengar wrote:
> Setting the OUTPUT format leaves the coded size at the 96x32 default,
> so the JPEG header does not match the encoded frame.

Hi Arun,

Tested on an RK3588 laptop (VEPU121), v7.4-rc6 plus the laptop's own
patches, Sergei Khomenkov's stream-limit v3, then this series (3/5 and
5/5 applied by hand next to Sergei's min_size lines, as your cover says
they need git am -3; your lines unchanged).

With only the OUTPUT format set (NM12 1280x720, YUYV 640x480), G_FMT on
CAPTURE reads the same size, sizeimage 6768 as your cover says.

1/5 (a format change while CAPTURE buffers exist) I didn't provoke, so
no tag there.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
