Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A264D606A331
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 18:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4vcLwL2e;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=SQTSQhxM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JSF2qJAuWYZcPzg70A8hNy1WQWXjlenVwM+2aBjq3/k=; b=4vcLwL2eh4VseEIJd6ewk8mswF
	SBdWe5Q0gCuzReI5Gcsvh+xsJHeMRssPvpD9a8JXYjJCjaC7+9OmCEpqrVuabo6zRYVJK2VhxHdlG
	X16lrM65KES6YMmFLEh9FjlmlQQcyg7Y8kYlxc594Af1SGSL8Ez39HIQOJaiK1mpWWt4cT4AJH9l/
	wJfhLvPPK0vE1Mmq6TAJdG7KzIG68BIs5T9Th/2UdlXUTthXwI3AFZhGxL3AhfKK+IFvw5QMaZ281
	Auo/D72XJCHF0g+xyjMbemjyFE3lchPg7MmZxTdO7oBC3jcpxVa2Ryk/f1vAfciR8lFB4vVcPcT2v
	O3HMUy3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbinD-0000000GHsE-0WiT;
	Thu, 10 Dec 2026 18:22:59 +0000
Received: from out-172.mta1.migadu.com ([2001:41d0:203:375::ac] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbin9-0000000GHqr-250H
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 18:22:57 +0000
X-Envelope-To: linux-rockchip@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Xnc/qzTv0FUIl1Rjj8fR7Cbwjekf7z9Zw6f6XhocXXY=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796926971; v=1; x=1797531771;
 b=SQTSQhxMpg1pmDrR6aLlYL6gjMh/cCSVXav4taRJDaHAykSD5ckoh0YVMCHeZASDuSGXhLOn
 c7w27qq078w641El8K4Vxf81EoXUG76wf1xUZyFP5pvXfLDq4wX+9OKnJhP6FdLRd3n22rasnrU
 A/iRm4I3SL1snw3HO3IaYnYQaA82wL/qiWhUO4Rhn9RqC1GdbT3UJYBU9rVxeF0VTACgvXJpEap
 Ec5yHJ397k5hI3qaxMGEXN3jA7InsR4YhJqAycYobilF8dRCGA1osWJUywaZsph9PNi4Ej/ybds
 ueJLW1wz0ckBnsDh2lMtZFOl2kqqlcY6XFZI2GX/sbmRg==
X-Envelope-To: linux-rockchip@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9c5b81b1aad5b4a1;
	Thu, 10 Dec 2026 18:22:51 +0000
X-Mizu-Trace-ID: 9c5b81b1aad5b4a1
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Thu, 10 Dec 2026 19:22:46 +0100
Message-Id: <DNH9G4DEJ9D5.1N15URF1YZ6XP@cknow-tech.com>
Cc: "Lorenzo Pieralisi" <lpieralisi@kernel.org>,
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Heiko Stuebner" <heiko@sntech.de>,
 "Wilfred Mallawa" <wilfred.mallawa@wdc.com>, "Sebastian Reichel"
 <sebastian.reichel@collabora.com>, "Shawn Lin" <shawn.lin@rock-chips.com>,
 "James Le Cuirot" <chewi@gentoo.org>, <stable@vger.kernel.org>, "Manivannan
 Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>,
 <linux-pci@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>
Subject: Re: [PATCH] PCI: dw-rockchip: Clear stale link down interrupt
 before unmasking it
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Niklas Cassel" <cassel@kernel.org>, "Bjorn Helgaas"
 <helgaas@kernel.org>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261123121217.1107902-2-cassel@kernel.org>
 <20261209172221.GA1661827@bhelgaas> <axq-Bmjwd61Qsbfw@ryzen>
In-Reply-To: <axq-Bmjwd61Qsbfw@ryzen>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_102256_132952_63E797E7 
X-CRM114-Status: GOOD (  11.30  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 3:58 PM CET, Niklas Cassel wrote:
> On Wed, Dec 09, 2026 at 11:22:21AM -0600, Bjorn Helgaas wrote:
>> On Mon, Nov 23, 2026 at 01:12:17PM +0100, Niklas Cassel wrote:
>
> (snip)
>
>> Applied to pci/for-linus for v7.4, thank you!
>> 
>> b376b3ff9cb0 appeared in v7.3-rc1 on August 30.  I guess there's not
>> much testing of this platform.
>
> The problem was reported:
> https://lore.kernel.org/linux-pci/08cc96c5171fc969b074371692e6d95d46eba60b.camel@gentoo.org/
>
> on a Quartz64 Model B, which uses the RK3566 SoC with a PCIe 2.0 x1 PHY.
>
> This is different from e.g. the popular ROCK 5B board which uses the
> RK3588 SoC with a PCIe 3.0 x4 PHY.
>
> For some reason, the problem was only seen on the Quartz64 Model B.

FWIW, I have a NanoPi-R5S which uses a RK3568 SoC and I have not seen
any problems with my NVMe drive. Could be related to RK3566 vs RK3568,
but maybe it's also board related as the Q64-B's PCIe connector is placed,
let's call it 'unusual' (any device would stick outside of the board).

Cheers,
  Diederik

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
