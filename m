Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA83606A336
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 09:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XrimzcpZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqkyNJ91
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mB8NMy2O67JwY+fbcg8JqdmxG27uyucT9Po01f501Fc=; b=XrimzcpZ/+l/DoHP9Sy1AQRvDl
	nahbbFbUuuDe9j1PbNdvt/6jty6w5pL2ZruwnDrZSnFcNEotYJlOtFTY3JYnIyG69/sQxA/SO3kUm
	mGnC27JNQe/VtDqnZZfEOCpIJnIA5oxyz5BNfu7RfasaAyVk61yrjSuEnlZWIbgRFvXjBlvTGpMn6
	662KtvRwVYcoRy7r80iVzJX7kKoRR+4CCsrkJTLJ+o7HKm/wJj8aKXGRWRYevwAbYcnahW5Z5Q77b
	+gd02qX6Zsvl3LTZHPEPLB+gZ68x4HiUxbiPc7+cMP2SsCjFIVRj+M48XlT5seMpUI/FfpzdN31tY
	3ejzvBgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfbf-0000000EqFs-1Gju;
	Thu, 24 Dec 2026 09:59:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfbe-0000000EqFR-0kWV;
	Thu, 24 Dec 2026 09:59:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 583D76118A;
	Thu, 24 Dec 2026 09:59:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4AC1F000DB;
	Thu, 24 Dec 2026 09:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106369;
	bh=c/nTh1Emxta15nBfLag+eKHwNqWQ6a27Hajw5C37r/s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nqkyNJ91zcS9UwMGG8YhpvddwAPnB0PSUjqao+uiyyfIhCOLfSwHUcksWP8M6Zvnz
	 K9tofUF46zfWdr5EDA7owczAEsI/qgY1v5PN8sCN8afbGYE+BUd+0p6CuvixLpteAW
	 aWh1ZPey9fl8WH1r+5Pr/m9BwMd9hbnoonwm9kuzZYrMeeuUhWkYuI+w3i6ouZ35uj
	 5vpeyEqd0wDw4mJdxK9fyhXnH0ug9gcKiC1eyU5ygWq4riJ/5Bg424uR1qnfmqRT8f
	 9ozwHr3cxEn2RQVCbrUkP+/G3uduYws3hd5qgC9G6JwKeFQmCJ0OOpgBE5ybx1S781
	 WcV9fFwlHsIiw==
Date: Thu, 24 Dec 2026 10:59:25 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: conor+dt@kernel.org, andrew@lunn.ch, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	krzk+dt@kernel.org, heiko@sntech.de, devicetree@vger.kernel.org, 
	shawn.lin@rock-chips.com, robh@kernel.org
Subject: Re: [PATCH v4 2/3] dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
Message-ID: <20261224-chubby-galago-of-foundation-d44de2@quoll>
References: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
 <010001a2a64f5e48-bb5cc635-f63d-4f02-805d-a47402fd5e82-000000@email.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <010001a2a64f5e48-bb5cc635-f63d-4f02-805d-a47402fd5e82-000000@email.amazonses.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 24 Dec 2026 04:29:09 +0000, Arthur Saylor wrote:
> Document the compatible for the NLnet XiGuaPi V3, a board based on
> the Rockchip RK3568.
> 
> Signed-off-by: Arthur Saylor <me@asailor.org>
> ---

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
