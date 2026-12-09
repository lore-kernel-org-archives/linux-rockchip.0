Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F02606A6A8
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 15:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3fQ0f0y1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1jP8CYzskufgGOG+c5n4SOoX4b+JaSGMFkh0hrUACHQ=; b=3fQ0f0y1N+MUcIfmK/sjEKZRQm
	g7R+q4VmHnJxFR4WoO6L5KLgaM3BFwEpvawOXtUlerzDojdA4GOXzL7HCGk1+t3oz9XwIWkzV1qY3
	zX8ATovvpihnPigVHyJ6wu0ej83EWd/+0N72pg82+OaMk+hodAGvhWVmfw9BdqTZPz58ITvJ/Ln4v
	n0Iwcd9QROr0/kC2tqIoE4HdTOTd8f3L5SzZqa9Wa8wv47nhI76lj0ZwFKqxd16g6od6kr+1VH1DL
	jjjQjI25nWlziiF4jWdzas33y6I6UXc+o0HqyXtfWQML4/0VVe3PhFphrZSue8qzgk8yPSos15MVQ
	4RaMK55Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJXf-0000000CQoV-2xIJ;
	Wed, 09 Dec 2026 15:25:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJXW-0000000CQkX-0kVZ;
	Wed, 09 Dec 2026 15:25:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F204B40613;
	Wed,  9 Dec 2026 15:25:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BED821F0092B;
	Wed,  9 Dec 2026 15:25:00 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH] PCI: rockchip-host: Support hibernation with endpoints
 in D0
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Igor Velkov <iav@iav.lv>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
 Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Rob Herring <robh@kernel.org>
In-Reply-To: <20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv>
References: <20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv>
Date: Wed, 09 Dec 2026 20:54:56 +0530
Message-Id: <179682989692.82809.2778435780763816617.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2408;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=HZJR0zXJ0YP5OxUcNGLlt2qS7057rDFB2Cueq1FJrfg=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGXLL3sInnTMaI8jOW9sE9eIYJqWXL6epmyk2j
 yfBaJs1SpSJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxlyywAKCRBVnxHm/pHO
 9U/DB/9ZG2dgicZzEiCEKkdhFjdyKM64mGfI7d0jjc0HUQnYOAskCKBklnFEQJeDamez9TAfuEp
 5dD301RiXoUtd+SCv72IaodfsYZ8Ctif2/79dJ09vEN1zlOGSPupO4l0RT5CX7Vt7r9nsLCC3cw
 mw2P3wHhjs2hMogpDugOcpsR45tL5lkW3GhK3bUUbMLCtOCfJv8YGNRpJfa614AfmUqPM0GGZSa
 lQz6XN3b6kVo6xH88Dj86vaMMupYXjDgj9ZufR54crO1aJkgPANLnF0+tOB3/gZQ8NU4OieBvSF
 jbIymMMq2QqFb7eltyS0DEfnAcr6xXq2qqWV+BdiUwnQgAiz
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-19 01:12 +0000, Igor Velkov wrote:

Shouldn't the subject say 'Fix hibernation'?

> The driver runs its suspend callback on every system sleep transition,
> including hibernation freeze and the quiesce step of the kernel that
> loads the image. The PCI core leaves the endpoints in D0 there, the
> link does not enter L2 after PME_Turn_Off, and hibernation aborts:
> 
>   rockchip-pcie f8000000.pcie: PCIe link enter L2 timeout!
>   rockchip-pcie f8000000.pcie: PM: failed to freeze noirq: error -110
> 

The driver should use pci_host_common_d3cold_possible() to check if D3Cold is
allowed for the hierarchy and then only broadcast PME_Turn_Off in
suspend_noirq(). This will avoid the freeze failure.

> Keep the link up across freeze and thaw. On restore, power the port
> down and bring it up as on resume, because the kernel that loaded the
> image may have left it in any state. The port may already be down if
> poweroff_noirq ran, so track that state.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>

Fixes tag?

> ---
> Tested on v7.4-rc3 with this patch, ROCK Pi 4A with a WD SN770 NVMe:
> 5 of 5 hibernation cycles restored, the NVMe readable after each.
> ---
>  drivers/pci/controller/pcie-rockchip-host.c | 33 +++++++++++++++++++++++++++--
>  drivers/pci/controller/pcie-rockchip.h      |  1 +
>  2 files changed, 32 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/controller/pcie-rockchip-host.c b/drivers/pci/controller/pcie-rockchip-host.c
> index 1e1556e436b8..df4b9b3ec031 100644
> --- a/drivers/pci/controller/pcie-rockchip-host.c
> +++ b/drivers/pci/controller/pcie-rockchip-host.c

[...]

> +/*
> + * Freeze leaves the endpoints in D0 and the link does not reach L2 then,
> + * so keep the link up across freeze and thaw; restore re-inits the port.
> + */

This can be dropped.

>  static const struct dev_pm_ops rockchip_pcie_pm_ops = {
> -	NOIRQ_SYSTEM_SLEEP_PM_OPS(rockchip_pcie_suspend_noirq,
> -				  rockchip_pcie_resume_noirq)
> +	.suspend_noirq = pm_sleep_ptr(rockchip_pcie_suspend_noirq),
> +	.resume_noirq = pm_sleep_ptr(rockchip_pcie_resume_noirq),
> +	.poweroff_noirq = pm_sleep_ptr(rockchip_pcie_suspend_noirq),
> +	.restore_noirq = pm_sleep_ptr(rockchip_pcie_restore_noirq),

With the above mentioned check, you can keep NOIRQ_SYSTEM_SLEEP_PM_OPS() and
just override .restore_noirq().

- Mani



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
