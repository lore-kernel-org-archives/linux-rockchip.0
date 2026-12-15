Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A91C606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 18:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DDRSBqUE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFvHLsAo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iyhnraBLOh7ZIMBaJT3iswXFIe2ZSAavTyLbkkN9acc=; b=DDRSBqUE8IeRoB/t662RPD+dbk
	aKwlaiPGFDBRfiIheq2Sf8E18RnZk/9ji53PIJhL73Bszh0SbGx3fFsjvypyCYooUDHsPyfXfoHVd
	/oFaKDlSsqiGz1stuqaFE7kciUNcLWGuphCo384yzzERSjNjV6AWtYygvmUIQqCsW3GbdHIF6A7cE
	tkw856InTGoVR60RzXV41O2yjH+j2ywpbCsJOCvTTIZvFtVrVbJKEUJiQ4PBJGf5HXqDoaIhhB1Mv
	jrS0WchrOupsm6mTxQjz8Z3w10WAckLt2BCI7KclwB7NdQ4inZ6hLKPo8kLUPudiktFCcay5zA0A0
	kxB7Qy5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWrB-0000000BLXl-1gvp;
	Tue, 15 Dec 2026 18:02:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWr9-0000000BLXV-1j4r;
	Tue, 15 Dec 2026 18:02:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AA96440854;
	Tue, 15 Dec 2026 18:02:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477311F00936;
	Tue, 15 Dec 2026 18:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357750;
	bh=qKKVVq1eEntvawW8tFOkb2HPTQAEO1VuHh14aJraDAw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GFvHLsAopkHasA2pHmFj7/0gvdeuPy/DP+tbR6owyVaLMhnVG7VNz1mebpjvdH1rg
	 +hRQEErzaRReMEvXvP6cip7NkPqTktZOOo3CbNZeNxP4bx3Cvwb7sVSHoSdO+/CHJm
	 XfImYrkYE5gwUXkPxIQA2DtfJengAswyui5CDim8bjd9uHRgoTi6PTeZesDfVv2Vms
	 Uf4hag/eP7xTzgPIUVuo9YIAWd6GxSh2XK84dxl85E6YwMARoRr8Ka08ddJi0dCFjt
	 KJpKgI2GAQhW7J8RG0E9JkgW5pkv+vtJ2qH4y1vWY8NodbkZBqxh11hJ5mtemerTq1
	 J8scVEPSWXSsA==
Date: Tue, 15 Dec 2026 12:02:29 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH 2/4] dt-bindings: usb: vialab,vl817: Add VL815
Message-ID: <179735774846.10044.15930048850183103285.robh@kernel.org>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
 <20261203-h64-usb-fault-leds-v1-2-8d2ff6b6c742@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203-h64-usb-fault-leds-v1-2-8d2ff6b6c742@iav.lv>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Cc: devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, Dennis Gilmore <dgilmore@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Dec 2026 20:51:00 +0000, Igor Velkov wrote:
> VL815 is a 4-port 5 Gbit/s USB hub, used on the Kobol Helios64. Like
> VL817, it shows up as two hubs: a USB 2.0 hub with ID 2109:2815 and a
> SuperSpeed hub with ID 2109:0815.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
