Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F8E0606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 12:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NiFS4M0C;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=gCHgTQ+i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Mime-Version:To:
	From:Subject:Cc:Message-Id:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mWlTY2Uk4F5VTmXmW32S3CdtJztw2BXm+SHYdX3hBcc=; b=NiFS4M0C3CmpUIY4sd06TjZNzB
	r2JxIWB+gNeQoBsWQUtzqc+sviVIO+VZwIpppdhi5iAk/J5JlhQIIkps77d5rPYR6TVGv37xhj3w1
	5GzoL9Ewe5KmXkNA6a8iG31QM6wWhiRi8dNAlSg9yn1np/vIvt1BFYbl2P3Wwcwcx5fUeHPNTS+/U
	5bVhaRDiUM+9K9tEGS+4eANmNUsurV921lN1NSbE8vEg0mIHWW0l3qp5s3MHhag14YPzqJcxY1k4l
	L3bxNNvLO52YLvbyz9kJdNvjPK8B+uc0lUaCdlos+nU87GkCSM9hwQmZqMUPeJ4uQGD3r+yxFMkFm
	oxJQ4iJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcfs-000000080SV-3m9r;
	Mon, 21 Dec 2026 12:39:32 +0000
Received: from out-124.mta0.migadu.com ([2001:41d0:1004:224b::7c] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcfp-000000080RW-3Hj5
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 12:39:32 +0000
X-Envelope-To: linux-rockchip@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=cq4iAQDrHhJIV7Q8Y7lzxWZV+4CBy488Eq+6oHZK6yM=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797856765; v=1; x=1798461565;
 b=gCHgTQ+iIs7zdjQsuoSetu99/Gv/T0EjupRk1hTVos6banv+DYRC+MiGDUcG3tuaF8qbVETR
 yd+a2DTXNTb247RkSvtyjW/9BS+URZiA7mQv9kvokphDsu5aFeEFIjizmWmJXaNezPzmGYoLU7p
 A5WcI7rOmbBV/I4mdOKmIDWW2xljtIoon+Ls+0oGBBxu0K0fZqQBpaHI9KHW15GYUKA+Vvol2Up
 ViAvUhQIFeBTd+9+e23abTeoYhzp5Dqe2h3hBH+uuby6Qr8ZltpxW+7ZM2t+6KxXB5CJyC3x//A
 GnJAXGAHLwQQvIOAKw6aIz6UZv5aBGrw7Pstt3+s535jg==
X-Envelope-To: linux-rockchip@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 079f320808a4a6e7;
	Mon, 21 Dec 2026 12:39:25 +0000
X-Mizu-Trace-ID: 079f320808a4a6e7
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 13:39:23 +0100
Message-Id: <DNQF1713AMH4.2E6D97ZJDBGXY@cknow-tech.com>
Cc: <linux-rockchip@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH] arm64: dts: rockchip: rk3568: specify PCIe3 PHY
 firmware
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Shawn Lin" <shawn.lin@rock-chips.com>, "Heiko Stuebner"
 <heiko@sntech.de>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261219064835.907584-1-shawn.lin@rock-chips.com>
In-Reply-To: <20261219064835.907584-1-shawn.lin@rock-chips.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_043930_469631_E5CB5FA3 
X-CRM114-Status: GOOD (  15.81  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 19, 2026 at 7:48 AM CET, Shawn Lin wrote:
> The RK3568 PCIe3 PHY can load an updated firmware into its internal
> SRAM during initialization.  Without it the PHY may come up with a stale
> microcode and fail to establish a stable link.
>
> The firmware file is available in the linux-firmware repository as
> rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw. 

Available in Debian in the ``firmware-misc-nonfree`` package since
version 20261019-1.

> Set firmware-name so the PHY driver loads it during init.

I booted a kernel with this patch and the 2 related PHY patches and with
the above mentioned firmware package installed on my NanoPi-R5S (RK3568).
I 'still' got this warning:

[    5.771034] rockchip-snps-pcie3-phy fe8c0000.phy: Direct firmware load for rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw failed with error -2

``lsinitramfs /boot/initrd.img-<version> | grep "firmware/rockchip"``
showed me the firmware file was NOT included in initramfs.

So I created ``/etc/initramfs-tools/hooks/include-pcie3-fw.sh`` with the
'Header' as described in ``man 7 initramfs-tools`` and then added:
``add_firmware 'rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw'``
to it and made the file executable.

When I then ran ``update-initramfs -u -k 7.4-rc7+unreleased-arm64-cknow``,
``lsinitramfs`` showed it was then included.

When I then rebooted, I no longer saw the kernel warning mentioned above.

Adding ``dyndbg="func fw_log_firmware_info +p"`` to cmdline resulted in:

[    5.555212] rockchip-snps-pcie3-phy fe8c0000.phy: Loaded FW: rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw, sha256: fe7b716cd30a9cd30012614a5df704916e25e4c6615b9705d861c891c1c3ecff

So feel free to include

Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPi-R5S

Cheers,
  Diederik

> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> ---
>
>  arch/arm64/boot/dts/rockchip/rk3568.dtsi | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> index c8f846e5ad9b..7a526c83d6f1 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -151,6 +151,7 @@ pcie30phy: phy@fe8c0000 {
>  		clocks = <&pmucru CLK_PCIE30PHY_REF_M>, <&pmucru CLK_PCIE30PHY_REF_N>,
>  			 <&cru PCLK_PCIE30PHY>;
>  		clock-names = "refclk_m", "refclk_n", "pclk";
> +		firmware-name = "rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw";
>  		resets = <&cru SRST_PCIE30PHY>;
>  		reset-names = "phy";
>  		rockchip,phy-grf = <&pcie30_phy_grf>;



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
