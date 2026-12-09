Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C55606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 07:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Okp1g9hV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0sN4zR6yH/s7yWYuJaNp/XakWK0NYA83/kgOw8g++uY=; b=Okp1g9hVd225W+0JO5wLamjOhj
	3UTOJFpp8cdwOvsAM2SRLy2PKG5kvO0Tvt8xSQ6P7IJTTQhj172DacBRVtmqzwIaJe18Vu8PR+jGu
	JuZXmTr5OvYFsGG6CbLyQRsrkV8zQqP2fxPsHAilqsVDgZaA0OCv+f+r9pMakDFs2lPziVJIgv5Mz
	8yU7BNlwvmynJJ/JIYGYvOw6MEC+11NCOziDkF5Krb/lZfnPIco8wfgHlOKs6pmAACZAeFhBVT0A8
	/jW40AgR6DH0YCSWSp9DQWDDEAsjZnDAmnH/W7+995idVf54h7ekU6OTVqEwNjFdOdXhPObHTMkW7
	GzJ8O2GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCHF-0000000B7Hm-3X3N;
	Wed, 09 Dec 2026 07:39:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCGQ-0000000B752-11fC;
	Wed, 09 Dec 2026 07:38:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72D28601E1;
	Wed,  9 Dec 2026 07:38:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 238A81F00936;
	Wed,  9 Dec 2026 07:38:47 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH] PCI: dw-rockchip: Clear stale link down interrupt
 before unmasking it
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Niklas Cassel <cassel@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Heiko Stuebner <heiko@sntech.de>, 
 Wilfred Mallawa <wilfred.mallawa@wdc.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, James Le Cuirot <chewi@gentoo.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org
In-Reply-To: <20261123121217.1107902-2-cassel@kernel.org>
References: <20261123121217.1107902-2-cassel@kernel.org>
Date: Wed, 09 Dec 2026 13:08:39 +0530
Message-Id: <179680191957.82809.8414332996685211269.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1516;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=XkNoeW1ZEkx0xSmLZh+y5zfUVrVkstquVO7Ac4LlNDE=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGQWCPpBG4ju3RRCnp+PTKS+XMGXD/AOEAFaEo
 QpF4r8iFl6JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxkFggAKCRBVnxHm/pHO
 9U/vB/9U95sggmUrkAX60hr6aRKltumgVDKMvFb6M6eSmNA0KdJQdTjE0kY3bhj4grjX7ZplSiW
 e0LAeDxPwcaa9KOPopYb6Vo1IGT+1gz/ZAymI+nHGD9v5CefsI/9a62ncDct+/eP/GKKxxCupbW
 bo2WH1jK1O/Bj5YcpKvYLW96OgwbIpy/rutrH6Qtqb5XT9U/3yd7JDRi8tOPIg2JHglVY7g6aH7
 kG6BtBfPLTZ7GhvuuSd4NczjaDAJe5MVpCmEAeffygqKpDOuCn//zkjsMMsY07BENogFSiEM6+8
 WaAArcwbxDwv89U73P7b4DQlFzxhP8aaCIreqHU8NqJ8dmTE
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-23 13:12 +0100, Niklas Cassel wrote:
> PCIE_LINK_REQ_RST_NOT_INT is set by smlh_req_rst_not, which according to
> the RK3568 TRM "is asserted after power-on reset until first link up".
> The bit is thus already pending when the driver unmasks the interrupt
> after resetting the controller, both in probe and in .reset_root_port(),
> so the interrupt fires as soon as it is unmasked, even though the link
> is up. Since each recovery resets the controller again, this results in
> an endless loop, as seen on a Quartz64 Model B (RK3566):
> 
>   pcieport 0000:00:00.0: Recovering Root Port due to Link Down
>   pcieport 0000:00:00.0: Root Port has been reset
>   pcieport 0000:00:00.0: AER: device recovery successful
>   pcieport 0000:00:00.0: Recovering Root Port due to Link Down
> 
> Clear the bit before unmasking the interrupt, and in .reset_root_port()
> only unmask it once the link is back up, like in probe. Also keep the
> interrupt masked while .reset_root_port() resets the controller, so the
> link down caused by the reset itself is not reported.
> 
> Fixes: b376b3ff9cb0 ("PCI: dw-rockchip: Implement .reset_root_port() and use for link down")
> Reported-by: James Le Cuirot <chewi@gentoo.org>
> Closes: https://lore.kernel.org/linux-pci/08cc96c5171fc969b074371692e6d95d46eba60b.camel@gentoo.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
