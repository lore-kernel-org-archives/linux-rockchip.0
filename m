Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E6A606A682
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 18:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n8VsmIKy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ByXH1I5o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cVUJAH8JQhmLwa3JlJBG2sJ2gQIekwigZ5rLQ2IHNss=; b=n8VsmIKyYlm+A6Ww9MqEqPx9+I
	RVejq/3ApFoC/vYfkOF86+0a12RunUHhmdwYQL6ZV3yjhMVWyVPUdrHpMzNXbwER6vZESSl1CRL2Z
	KeRNvhKpqb24xIPE/kvtEB+4ccWR0rPc8xzaFKXkIIA86uF/P+x2vDVemdDNhYuL1kAw7hke6W4NO
	qzVtsrTxxqkza5GElbggpmVh2T55PJo6WHHJb0ubWJELq6k42g4W91F4ENnjQbKduunuZhVWW8tAD
	01ftz8LhT17N4wGBCauCFOSgmEYqOu2nuprg4gK0R+c+W3Pcanmh2Ymv32aGGBdN1yAphCufBzsfw
	yWWtsovQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6B6-00000005dn3-0gku;
	Mon, 30 Nov 2026 18:32:40 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69d-00000005cpt-2LTM
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 18:31:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063467;
	bh=7/JDfbhCPvonYlSXxYCaszrZC4psz2znUttzXd2GGX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ByXH1I5og7n/+lZm5eyPO66O+9o+mttVYYWLtcj8D7Otgb2fZBKsDnrk61eJdeX3m
	 crbeR8sjt00+sPmNJe47WpLBs2jCZodD3Ko/wM2lhc3uhdqTK4ax0IsYcF3FlkbPtU
	 xPr4911GFg3AkI5zqyAVl/OMXY6HtnoS5ehIo1ilq02M6tPd8ngaep0vmkT3UCkiCv
	 1UG8h/xTBCp2kbEDVAOwgw2AXlm5goPYg7kS05Gu+3xPZ1qillNsyaidSxx0VwOxrW
	 eP5TTs0YiMx5EDXaQ7O4QUOyHtvus+SK2ImI5vY6wkHZk//nRptWXaRLUs9H/F5qP9
	 ZHvvTSGLoCyIQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B57C317E154C;
	Mon, 30 Nov 2026 19:31:05 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: benjamin.gaignard@collabora.com,
	p.zabel@pengutronix.de,
	Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	mchehab@kernel.org,
	hverkuil+cisco@kernel.org,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	kees@kernel.org,
	justinstitt@google.com,
	morbo@google.com,
	david.laight.linux@gmail.com
Subject: Re: [PATCH v2] media: verisilicon: Replace strlcat() with scnprintf()
Date: Mon, 30 Nov 2026 13:29:45 -0500
Message-ID: <179606297692.348956.3153925576840326489.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111032446.29803-1-nikitash.mariiaw@gmail.com>
References: <20261105084518.386234-1-nikitash.mariiaw@gmail.com> <20261111032446.29803-1-nikitash.mariiaw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103114_563048_1FB93EC4 
X-CRM114-Status: UNSURE (   6.98  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 10 Nov 2026 19:24:46 -0800, Mariia Nikitash wrote:
> In preparation for removing the deprecated strlcat() API [1], replace the
> strscpy() and strlcat() calls in hantro_add_func() with a single
> scnprintf() call.
> 
> This preserves the resulting string, including NUL termination
> and truncation behavior.
> 
> [...]

Applied, thanks!

[1/1] media: verisilicon: Replace strlcat() with scnprintf()
      commit: b9094b6e6fa85c21220446f43f0f71cde4ba8003

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
