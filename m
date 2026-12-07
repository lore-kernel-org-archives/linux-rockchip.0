Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830B0606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 04:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0o2mjO8b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG3MLD0A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+dRO4v8SDsWlB+S4JgcSXCEq0mWHgFGLVlLf5ZM6ya0=; b=0o2mjO8bRKawd4BwHzuRfO8JWf
	APbIE8f1v3EnYaEifcPat6VgRsLOab816NNcKLDQz8sindn2Wf19/+GzXuLwoT62O4/X8FcVnR2u/
	hVlbNIem2d0gs0ZZlPiNENcWPklg5th32D3AcbmJO94AIM5lD8TPQt6+/onm2bjYMaZ6nKzgvmqAu
	qn8zYbSidGbv+c2jWyVtu4W7drZaMSjl8Uh+0gwmuFe/HwaNbmjsLd2M6lfehKNUV/eLCrqG6ABUd
	Niqc2mmtwcsw61rxGtWMQ7glAA8dagwpDmhxCSELC3OArqQlEIdtyJ/5cWJBv0IPWImV4tKM1xRfP
	/s6PR/Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQEF-00000004a5l-1Uhg;
	Mon, 07 Dec 2026 04:21:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQEE-00000004a56-0FgL;
	Mon, 07 Dec 2026 04:21:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 267CA6060B;
	Mon,  7 Dec 2026 04:21:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18741F0093B;
	Mon,  7 Dec 2026 04:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617288;
	bh=OR1NBEYY6cNC1UZDT9Y9Dt/mUcscXQRnqn+vb6cqyfs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=dG3MLD0A777JyNQ0J8YY5D68/4YIisIXMVUNYu9mLnkp+occfGjkZs4+uaff1yW7X
	 fhK8tUWvygGiWeSDsTRORhThI9JMwcgZXswLIqNOoj/j2pvlLMGa3SuoyOs98MZ0KT
	 YmCOvuM/s1O6BSnLSH3ISh5ryxIL51BdZensuvAbVjPjl7Wy/LHWM9IWQ5q1UAZKwb
	 BzpmtbnHqHXKJ6T+F2avWNmxuM/wldRBpUNaavKHiJFXhHuk0WTnM8w3GfzdmGa0+U
	 Dko2s0esvQ8pIbzrj29/jPKcdNZHYZBekDrztEzhbUIHtzuG8PITQv09l4FCFUN4v3
	 EMoWI0glLed8Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add Mekotronics
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261205-rk3588-mekotronics-r58x-pro-v3-1-1cef1cdf1e13@pardini.net>
References: <20261205-rk3588-mekotronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net>
 <20261205-rk3588-mekotronics-r58x-pro-v3-1-1cef1cdf1e13@pardini.net>
Date: Mon, 07 Dec 2026 05:21:25 +0100
Message-Id: <179661728526.531324.2417971137323626573.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-05 19:47 +0100, Ricardo Pardini wrote:
> Mekotronics is a Chinese manufacturer of industrial mini PCs and
> single board computers based on Rockchip SoCs.
> 
> Link: https://www.mekotronics.com
> Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
