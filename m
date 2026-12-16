Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0BD606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 22:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cjJCE0Ka;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKFYlSBC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BVsMovIU6Ncetx9t24kuYFgLzj5sF69mKV9i2xjZhUk=; b=cjJCE0KabCdjKt6N6qLTzfimO9
	lRz9pQ0rEIDmM/vGkpFH/pcaNSkmQsy/9/9cqGNhi4rCgA6d7b0ciuWz0Kmtr+zgxhLAat/iRJRaf
	cK3p+dKPsTcUvU8e8fPQHIa3aQI49UQEGQXY8z8PDvMAimvury0naxKEINokbnjhbBAp5ZmTUtk/n
	vYr3JJNTrXh0mVMKP1q/TJElX0D6dyCmtal9h5otEpRAYNihStdPxt9u/np1zSGvuN6UT1XLMII+u
	91O/1QxZk22tqzMMUdh9DphAnrhlIfSgHnrIzneS9dbi9pQvXgF0IAazpzhm0owwYMyPg86hM+Qou
	G4WDjDMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdx7n-0000000FGgB-3YCk;
	Wed, 16 Dec 2026 22:05:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdx7m-0000000FGg1-1rCz
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 22:05:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 952BF60154;
	Wed, 16 Dec 2026 22:05:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A5841F00936;
	Wed, 16 Dec 2026 22:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458725;
	bh=00g1Gg94t4LYhUN3JAEes16EuUhnZfWCcPFpJbNHfhM=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=TKFYlSBCaYQGupykS7epWB5gmU8ixHQqp2titFWIJ3G0UwxVkOxnPvo98qOucWKv6
	 2CIfqr/JhwF+PL8GLMLlV0sFTCVxzS8/lscNp+P8FZl8UHJtPfuiUv+cv7+KYNEZF1
	 g/gAHgCQOg57gaW0YWLHP4s01IGovPzJ7Vlgmd8EfGkR63ShZP9J+Oe8BQHA2/gCO3
	 awqnviY6MbRxxuL2MarfedFKf5OzMh7rmvPCT5Eq+5oYdMWt7wgqzX8JkiltkphAiQ
	 4bDJAnJhK0DLgn5h5lCbRxz+DS69s2GjnesgjdnJIpBWQFZmwG+3uk5gsbAet4jJyB
	 WWdeYH9RfpP4g==
Date: Wed, 16 Dec 2026 16:05:23 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
	imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
	linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
Message-ID: <20261216220523.GA2712664@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261111041821.2259326-1-shawn.lin@rock-chips.com>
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
> callback but ignores its result, so a platform that fails to send
> PME_Turn_Off still has the link brought down as if the handshake had
> completed.
> 
> Turn the callback into an int returning function and propagate its
> error from dw_pcie_suspend_noirq(), matching how the generic
> dw_pcie_pme_turn_off() path is already handled.
> ...

I think these can be simplified slightly:

> +static int ls_pcie_send_turnoff_msg(struct dw_pcie_rp *pp)
> ...
> -	if (ret)
> +	if (ret) {
>  		dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
> +		return ret;
> +	}
> +
> +	return 0;
>  }

  if (ret)
    dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");

  return ret;

> +static int rockchip_pcie_pme_turn_off(struct dw_pcie_rp *pp)
>  {
> ...
> -	if (ret)
> +	if (ret) {
>  		dev_err(dev, "Failed to get ready to enter L23 message\n");
> +		ret = 0;
> +	}
> +
> +	return ret;
>  }

  if (ret)
    dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");

  return ret;

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
