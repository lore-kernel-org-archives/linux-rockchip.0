Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12753606A32F
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 23:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=38+evBCb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=H+ZJ5E8G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kEeQvUdp+ySQZKqoTIS3I2jMiRr1IjpmzdUXFZQWAsw=; b=38+evBCbmka0nrfmNEBxVD6gry
	kjtSl4D1rlWxYb9fseNHhyeLLZ40cpLXs62UxDVmlxHspPchXW6FWZQbcV0kt8yN3XW6eR7B20Xe/
	UBnQUn6ot/OW1LlssZqEcFEN8rLiZkTHcEdMH9qJsMxniVocIK1sec+WOfnxqFWAVldxwyvxRXg26
	7uJO1YAKv7lGLt0MqGn+HlpkCqUB+h6RlTREJvVxmlIGi468/TqvmJVHTe6ImZ661PJQjwPtTd6hq
	Jya2JXOwl/CXPGJTgTEHkaZS1x5RtTAu4+cG8uZSUtpWfFq3Z0lt6p4wVyZGwu1/6w+836V3k1TzY
	EIcBUl7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLK-00000007koU-1Dwq;
	Mon, 07 Dec 2026 23:42:02 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLA-00000007kdC-2dks;
	Mon, 07 Dec 2026 23:41:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=n9HCJPZP4xHMhboib0Lgi3rgSyE0PAuuOfnH+LIPtvI=; b=H+ZJ5E8G/ZC29vBypduz32DbUU
	MCD4AFw4xQ2a2DPgGh5bwVC7Sa+NXA5CMFecESz16DplXxPFPrstPqrX0hFnp1FF5/tSWypF5Xp9g
	55RnsCPcNF6tjRMuqlM3l3nC3N6rTPo+1edFshOryqS1AWfUvZbnsWbztDGn3r6YXLBW3eEUER+i2
	O26ajhFlMgqsPv/d0IFfquUmMHQsKetZoTpTRJ4QHKFho9orc/Xt3wvJkaxn9HZh4jllHbBBD5hrC
	quPfLIdpHStIL6fwX+vi8/d8iz8xD5y9NJuVf8UABg8bjXxeIIacGloTt3+h/OcpEICIFGf4IydBH
	NZopQhuw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bob Hui <bg9oxa@163.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Andrew Lunn <andrew@lunn.ch>,
	linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v16 0/2] arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2
Date: Tue,  8 Dec 2026 00:41:18 +0100
Message-ID: <179668688579.2247511.10794867138219025450.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com>
References: <20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154152_671336_785FAB81 
X-CRM114-Status: GOOD (  12.01  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 05 Nov 2026 21:03:29 +0800, Bob Hui wrote:
> This series adds support for the ALIENTEK QuarkPi-CA2, an RK3588S based
> single board computer. The binding patch documents the board, the DTS
> patch describes the hardware.
> 
> The DTS was rebuilt from scratch against the vendor 5.10 BSP device tree
> and then translated to current mainline bindings, so that every node and
> property has a vendor-side or schematic origin instead of being carried
> over from the earlier revisions.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: rockchip: Add ALIENTEK QuarkPi-CA2
      commit: dea40b643f5e2be8f35c5a19acfe21ee6401ca8a
[2/2] arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2
      commit: 98d5b6654b38897ffc6afa475d60b1850dfd8980

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
