Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40A0606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4u9ONXWd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1F8GI6S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I809tWqgMZpy6KrwW9Eo/8CKFWyIkH+LMBKn+6OnMhA=; b=4u9ONXWdKGMI8gVg4i+JfFG9jE
	1bTVmpAFSxBDhyI0UEkMoOZBH6WUT+QUbwZyg5xCl5cQzztqgz7mwC5zySCtZBZa4LEwRO55drkm3
	x+Qh/2T9/sNwhi3rYeUNUNJO8TX0WM4S4wMq2+u/cShfKLohyOlt0feekh65CAe5THhnTq7y2iLYQ
	APNsyrmppWkUdeNS/yZzwMO3pfpIuXPmAKOuh+3TnvjBJ62w0rtpHSR5vpNqMTD9HSAg9y+0HljUi
	IKTYeUsIzrkb0jgZM3VL99A0Qo3ybwRT0M+ngdZg1JPIgcWtTSvW0YgQ0qWH5QifoB6Bo/0CC+5uS
	MUXqcI8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4c-0000000BEYJ-1bzx;
	Tue, 15 Dec 2026 17:12:22 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW3R-0000000BENo-3Nmt
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:16 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2248557eec.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 09:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354666; x=1797959466; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=;
        b=y1F8GI6SFRthebYaZxbt/pskp3K4GN8pZ85jNbmWd3J25JOoIqjq3ZO4FoR0dpdnCB
         mrTD9ZX6aG44evzvBLMGDWh7OkWhGaR8aj74uhgSIgZ8duKPrw4BI5NbFoGPBnCcDDFB
         2e3PMj7xkS7H/4uzXLYdYt8M8vJmCs4aeZmafYv3sBqwQPRYXq+m99TWlUEhd/LrWsYO
         rHhKHvawesVFKXSByMixiVtXJ/LW7OkIBAwYzVjMMYU+e4wwcxry7lnPqDUeeD19Vzmg
         8g+c86tjuPRt8nZ6VvrWEUxYUscIaFOWQuABRssZ7N84pjKINdiJIqlPHc34G25Emvw+
         nb7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354666; x=1797959466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=;
        b=u9lD0vloaRumYlzCiIogsiJRYbIOPAB24IWFjY7P3ExCavNaRvKP+hbvw7JDl3kwgO
         2PJDSfw1MJk8Zh6wxs8eeFcY4MSYV7LuAf2oF7LrnrsKTByIGWMT1/2vatESVMCccJ7U
         G8rtjoCrqNpwZ2bNwGFBcbhIx4Y5dz3LfDH0MJhtvTSSGTTuFGvxzlfU+kcg8h5zVIdr
         N8CZx+uvNHSeLTTq6XTrsI3suoqaVUKWQOm3D2ZilsO5Bj0AHraBHTogzuLkZzkrAlnp
         paIJTq8zMnW9QAEE1Pc9rrHpNwdHVH1eN4ad+YlePs3Jwou+uluhgXQzTK3tqb1BckYV
         KZTA==
X-Forwarded-Encrypted: i=1; AL+hErGkrkVKw3JSErXk6pZ992RP+kaQWKydzyqMlSk0g6+bMcNzJwPTEUuUgg08lF3Iwt+q5djYHudwAQ5qm4HfJQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGtik1FWXr2+IuUhHUespS2H8gnRsaQk9UyDWv0sr0LgRAXCcs9
	m58rOx5oC4PxZyP1vCJGB3OAWmqa6csJ7YAMcnVh05puWPqCsrsNffpk
X-Gm-Gg: AZFdTZc1RwNlzSpKpKChoHolJFiPkpmqazVWNX4d/b+o5xn/HZXQgC3OX4MBQjQnMG9
	ygVWoIOG0MZhmdXBprqM99BmzrQ0mA3GqOWcAsXFEpe+sN8EX83Xq+XgXHbRfMsXgfF32Zfqfd6
	XXDLFClOv9Xy8vK1BtCDb4wwyr/Ljjw9qDg4u6FtcsYuWDULrE4hUu0ivy/YboTKkWhmQxJBIVG
	l0EwpP/lLpsOmukQkZdcZCI/Dz3F0sxhlUkvZOKMaZnugAqY1qaFZ7x98uokvDoZx1W6fw1mEwU
	NyJIc79FlZDO5oeQrqU6n5LO/fyx/0GEVggxyAa8xQPF9rSrtjp956zvor1G/gjX/l7n9ASkyV9
	ZHzA4pqMvsZfJqIETvGJknSMx1PQ8fPiOueTmV7M9yLHGDvW254Yr4STk6df7sAm9zFt5vtE/g2
	qkfPfnvKRXiA+8yVxUmklgVyvlMPcpLCV6ItKW5CAny11xToWzXooGtgkGiIhQnbJ7OcqNNq3KI
	slDRqRsqnlUv51zgJ6a4RtoAL+cBar9hJ1aOQpcUkS9Z5g+QyDxIo3VjX5V3WwslCsbcFB6qS5p
	rXV4xO29wrD1S56xdP1EKNAkU0Q7dRMh59nt6WqDqOTd4jE30Svrrflc3uGWcYL+ckmFSSmOl/0
	=
X-Received: by 2002:a05:7300:2d07:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389fc953553mr12811723eec.27.1797354666242;
        Tue, 15 Dec 2026 09:11:06 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:05 -0800 (PST)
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
Subject: Re: [PATCH v3 3/5] media: verisilicon: Report fixed JPEG colorimetry on the encoder
Date: Tue, 15 Dec 2026 17:10:45 +0000
Message-ID: <20261215171051.2074901-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-3-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-3-07357d84a64b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091203_674080_EA3BC101 
X-CRM114-Status: UNSURE (   7.65  )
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

On Thu, Nov 26, 2026 at 05:00:55PM +0000, Arun Iyengar wrote:
>   fail: v4l2-test-formats.cpp(892): fmt_raw.g_colorspace() != V4L2_COLORSPACE_SRGB

Hi Arun,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, Sergei
Khomenkov's stream-limit v3, then this series): the colorspace failure
is gone. v4l2-compliance was 57 of 58 on stock and 49 of 49 with the
series, no warnings (fewer tests ran; I haven't checked why). Both
queues report sRGB, BT.601, full range. The samples pass through: luma
PSNR against the source, compared without range conversion, is 39.5 dB
at quality 50 and 49.2 dB at 90.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
