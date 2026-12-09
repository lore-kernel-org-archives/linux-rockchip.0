Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123A4606A32D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 10:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g6yY/54q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CEC4vxbhClHpXRtqLH1XpNhDyukY6ZSzzAGBcP048f8=; b=g6yY/54q7EwLxK/t/aSCxw1Uxd
	6VPd/l4TKUOIzEYLsAGMwGYcMmB4iwUHmYvSZkBSMEQpEyEic25UfXa2LtLmzFipNkulwQxfELmqT
	uiv3Ve50jqTKlrxpdmqiMqRnyH72zWTiNI5vzGdjWP3sxjH44a+J2TErGeGLctCY8dtVgQXyZFMt2
	V9VsLO2t9Y5OPUGDsT63fTjL0Vz4GB95WgycZuT/FLVpxKBdlUIfIXk+hv0QiELxmYOIpjNLjtgbE
	kQLGe3LKuH6if5CNVtrQqvhQUihm+pN2mYzgouLMZZf/ngZjTbhedqJB/Re1XgoqZ+gLu5hC10BVd
	5bA5TIrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEgD-0000000BWfJ-2kvr;
	Wed, 09 Dec 2026 10:13:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEfz-0000000BWeH-1Deb
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 10:13:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A6AFA6123B;
	Wed,  9 Dec 2026 10:13:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E8821F00936;
	Wed,  9 Dec 2026 10:13:24 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 1/5] schemas: pci: bridge: Document the REFCLK supplied
 to the Link
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Niklas Cassel <cassel@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Damien Le Moal <dlemoal@kernel.org>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Koichiro Den <den@valinux.co.jp>, Shawn Lin <shawn.lin@rock-chips.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org
In-Reply-To: <20261206222606.2922399-8-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
 <20261206222606.2922399-8-cassel@kernel.org>
Date: Wed, 09 Dec 2026 15:43:20 +0530
Message-Id: <179681120034.82809.7855405933888523639.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=835;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=S5sppBG4FytfeW85PkuOsE3ONtRw2vD4ESDlA49vX/Y=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGSnE8G0rcmX3nPFIDRjQbZ6aSgVQooosZfEnB
 9yzzxYeoS2JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxkpxAAKCRBVnxHm/pHO
 9TDAB/4yKrGwSgf2cRsLLWWsDG0xJDnLWhxTViqrXh3IQTz1xuxSntYMBwEJx58LlHYWwH1sD+l
 zFZXVlJkWpL/OQQkY6/jWLu7D+Xk0885rd0FcnpycmHUtb507tFxjAHV8QEin66jPlQnJzZ+8P3
 xQgF5m/49Fqd2Y78GNXLHsnA7zApnTNxUFsRbu1WdsOdJxZ7gCOLpNgdwmEFgqqvCHhi8BeVnVB
 +nlGprrCPTspfv+biI72mSloykaqFXiZcV0xx6RbX+s5gkytzpZ+rHhPz0mZsEnU8jXzV8EFNql
 kaaPZDnR6WnLLeRs+Yj7WeR5LPVOM+RpJmRYb+Pcf7o0/7tG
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

On 2026-12-06 23:26 +0100, Niklas Cassel wrote:
> Several boards describe the reference clock (REFCLK) that the platform
> supplies to a slot, or to a device soldered down on the board, using a
> clocks property in the Root Port node, e.g. the R-Car Sparrow Hawk,
> Salvator-X(S), ULCB-KF and Geist boards. The Linux PCI slot power
> control driver enables this clock when powering on the slot.
> 
> Document the property in the PCI-PCI bridge schema, since the REFCLK is
> supplied to the Link of a Downstream Port, not to the host bridge. The
> spread spectrum clocking (SSC) configuration of the REFCLK can then be
> described using the standard assigned-clock-sscs property.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
