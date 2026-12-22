Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D9A606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 16:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yq+MOMr7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=xH39wNg/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:To:From
	:Date:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rODleB2Uwd/bAHANeO8F8sv6tEWaoaZ61juK37mKzq8=; b=yq+MOMr77jYWU0SuDpGGeAnl70
	ojBOVrf3yTsMSWa+t5ofU0+/i+WVEIrw62qmwn4Q9GBWWLBvIRCA+Ej1G5s3bxup85ce5E3z1Zphk
	H0KlrBO0571NbpF/2Gx47L2auip+2cFzh/Y1vPCTlOpDPNyxZvMLpeDLondJgnvpw936fLEWtmYak
	omfljJUTJnp6j+0nD/tasallQ+eJGGexCgnbkT+J1jlflndwKTJErNb5re/1IoNxbJZPKWKCiijPq
	+WZp7pZYgFljZJ2pPowlHlNk3cUxtZSpXo1VRDZn3Iyr/zn+LfAPVk45ZfQuOyYqkJpPIVigL3kMc
	XsTPoGKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2nT-0000000B4on-2n5h;
	Tue, 22 Dec 2026 16:33:07 +0000
Received: from mx1.wiredblade.com ([162.216.242.36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2nR-0000000B4ni-0rhT
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 16:33:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=psihoexpert.ro; s=dynu;
	c=relaxed/relaxed; q=dns/txt; h=From:Subject:Date:Message-ID:To:MIME-Version:Content-Type;
	bh=FziKpBW7K6Ljrd829hiDrP7RW7BrjJ6SgZ1ZONbuxXQ=;
	b=xH39wNg/iwzl//kWOHjCJ5is4vSJ14GQY+SJoAYOSSKMfhoDaJCgk36Y3C4pRIM1GUhkTmU/4nBWJYZRHuyGiV0867erAPslIsP1MjQGK/cHSfb5ntkf/eyJc3NnGI3T0Ei2E4ASIUmPF+j2JTfpudc8GjaxIDiMA6ai6hH543fBKnmTtWsJoJhQyM41lwqvoKViCYnWHEMuBmGoxIou3xzigqoGbcMQrNUr/aYqs35A2jQ0GA4GGME5Om
	IH9sReVYORZQQ5hx5pVK/uuesAD2LrtXca59PmnodheWDNkGYAnOM1dwOz1975tamMSx/JM4LPsMB+bQyMZ5xFnirLAw==
ARC-Seal: i=1; a=rsa-sha256; cv=none;
	d=dynu.com; s=mail;
	b=UKRknoiCfGSfrnWX7DfEWHgucXfCs8n8ARGhFaI0sOK9mmL0IyV9iSQw10Xbfu0GZARBVBUhO8fLT3pN2FC+8pkRdeUKIcRaKnz/PvUVEiKrn0u5LZ2FxNPuP9IIMaYCd+7TNuNEoA6M27AT3a7D0q2ArH+WHn13P6xkuNTMV3okgy/8TwEbJO0Qe5oyU1TeZDUJVcZ6TyiQWoB4LYukNttR1IXs7UblM8BKbm9Bp2qYgAUB2hqqdQKB8D
	lQC4kC1x2+wyXxa9guS5vQ3p61sCVdrW4aoEAQ14mcW+zuhqgTBpZOI0RKRCUgR7j8IGylcxLbIQIh+THHjJTkOxBejQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
	d=dynu.com; s=mail;
	h=From:Subject:Date:Message-ID:To:MIME-Version:Content-Type;
	bh=FziKpBW7K6Ljrd829hiDrP7RW7BrjJ6SgZ1ZONbuxXQ=;
	b=LoEAja7kosxHJ4j0lbf902/nT6QbsZQqxpk8yQCcfJ9qMZH4tL6k1QtDeCO8G7kDvHdr4hUmFwEas4khvS2rIAJymG4ipL8Z2RZ30a/FUuVcja+GHK8XtsiJZ/4P28OV97yNNvi+dV4ErTzvp0JR8GGms0VhFqjOXt0LFbSKr4dAGsppdOiwf8IRTl1evcrRnDXm8ZXrG9W6NvyLhQ9lmIJRg0xXemrO5sqvYzmljPOOxvNxo7AEe3/WyU
	FT1Uvh0YcrvlTw6waXqhiZGQaWX/3v6efLGb28SUJk5f1TSSa0K7EJNvOdJHTh7Mw+6zY2AXvoQNZRigW/2UQet0j+JQ==
ARC-Authentication-Results: i=1; mx.dynu.com;
	dkim=none;
	dmarc=fail
Received: from GRAPHRT (188-24-193-1.rdsnet.ro [188.24.193.1])
	by mx1.wiredblade.com with ESMTPSA
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256)
	; Tue, 22 Dec 2026 16:32:59 +0000
Date: Tue, 22 Dec 2026 18:32:58 +0200
From: Marius Dinu <marius@psihoexpert.ro>
To: linux-rockchip@lists.infradead.org
Subject: rk3288: the new unremovable xpcs driver breaks video
Message-ID: <ayqmOrAOREbtzgdZ@GRAPHRT>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Authentication-Results: mx.dynu.com;
	dkim=none;
	dmarc=fail
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_083305_296614_10754C0E 
X-CRM114-Status: UNSURE (   6.83  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

 Hi.

Commit b9e7cb89aac8c073f29d897dbf5bda078237ca5e adds Rockchip XPCS driver
(drivers/net/pcs/pcs-xpcs-rk.c). When that driver is selected on an old
RK3288 system, several other drivers stop working: panfrost gpu, rga, vop,
rkvdec, hdmi, iommu.

Kernel log:
[    2.290539] [   T69] rockchip-rga ff920000.rga: ignoring dependency for device, assuming no driver
[    2.290678] [   T69] rkvdec ff9c0000.video-codec: ignoring dependency for device, assuming no driver
[    2.290740] [   T69] rkvdec ff9c0000.video-codec: ignoring dependency for device, assuming no driver
[    2.290868] [   T69] hantro-vpu ff9a0000.video-codec: ignoring dependency for device, assuming no driver
[    2.290886] [   T69] hantro-vpu ff9a0000.video-codec: ignoring dependency for device, assuming no driver
[    2.291127] [   T69] rk_iommu ff930300.iommu: ignoring dependency for device, assuming no driver
[    2.291241] [   T69] rk_iommu ff940300.iommu: ignoring dependency for device, assuming no driver
[    2.291353] [   T69] rk_iommu ff9a0800.iommu: ignoring dependency for device, assuming no driver
[    2.291465] [   T69] rk_iommu ff9c0440.iommu: ignoring dependency for device, assuming no driver
[    2.291582] [   T69] rockchip-vop ff930000.vop: ignoring dependency for device, assuming no driver
[    2.291600] [   T69] rockchip-vop ff930000.vop: ignoring dependency for device, assuming no driver
[    2.291737] [   T69] rockchip-vop ff940000.vop: ignoring dependency for device, assuming no driver
[    2.291754] [   T69] rockchip-vop ff940000.vop: ignoring dependency for device, assuming no driver
[    2.291963] [   T69] dwhdmi-rockchip ff980000.hdmi: ignoring dependency for device, assuming no driver
[    2.292138] [   T69] panfrost ffa30000.gpu: ignoring dependency for device, assuming no driver

I don't see any other related errors in the log.

Two commits later, in 5cd3229579ef952e5f73cfaefb6f067ad395f1c7,
CONFIG_DWMAC_ROCKCHIP, which is the ethernet driver for RK3288, auto-selects
CONFIG_PCS_XPCS_ROCKCHIP. So this XPCS driver can't be removed anymore.
That means the user can choose having no video or having no network for
kernel 7.4.

Yes, I know, it's weird. There's no relation that I can see between this
network driver and video, but I'm pretty sure this is the culprit. I did a
git bisect twice. Using commit b9e7cb89aac8c073f29d897dbf5bda078237ca5e
where PCS_XPCS_ROCKCHIP can still be disabled, when I deselect the driver,
video works, when I select it, no video.
I didn't try building any of them as a modules.

Marius Dinu


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
