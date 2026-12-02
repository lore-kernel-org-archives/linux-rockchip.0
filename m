Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83B1606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 02:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2jinzbXD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Tv1RtG0z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=e8v/mTTU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rCPbr6vZi629rfSnv3+K6dDlpp6N5AZ/L07iP/2sJdY=; b=2jinzbXD4U/HeXxPtytP5+hPPu
	qCETehdGa0/u097Lv5W+h3HdOxTfyCVC0TNOg4jk7gl6TIh4096PMfPvzXZVd+hTOFRwFZijWdGdi
	m14vnsheBbNNiLY8ruKsIxMlnxqUB0lwzHkYOakjkGXpqwuoNZWUU6QpXyhFzT+houETJ5JtFTM8d
	KIGqjEtKz3C2Zxt78eFecEN3IH5xmUCDUQEm3G7ocbjtZrFLM5tMMnmlM+cyPpEgZeecMczPtYtD9
	/Qz+DmGs7Q5z3uqE8KLMZLrgTp+6tb+/EVCRqCPzrLWcytHsNIqGk669HqjEHJ8sfGWJzpLgKjwxm
	f7M1Sg9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZhh-00000009vgH-0Bgz;
	Wed, 02 Dec 2026 02:04:17 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZhf-00000009vg7-0yDH
	for linux-rockchip@bombadil.infradead.org;
	Wed, 02 Dec 2026 02:04:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Transfer-Encoding
	:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=wurjpQ024diW9ZVkXg2t3/fKskQ7IR++7STmwHpwCzg=; b=Tv1RtG0zD4CSPJxjq1G3uPas2C
	VTRxRT1I+mwePf0oqp/e4swodHxfLgXtJiPDuDLjxFtZLtPgPjGun5bjAjzPKluaiG8yF/vbLw0sw
	ZofoyYdhCOAfw5qUbWgiZLFiAbQ0/+jbOBvknk2h3Ob56YbySSDlc7zuWGCl6+4mg5fEUZAD/IRHt
	9BeaKd8deMSTyR8xhBGEDiiZoEBnKeESGWnTA/6dKRlody6EFiVbHunOR6yGUjfQGIbIsFIdfXs81
	iua1dc67CTUPcBqrcXthGOr1+f3N8wPLBTmR2ni52cL51BPmEhCc2NbcImZWFBE15OwLApha1tDxE
	izP8dERw==;
Received: from rtits2.realtek.com ([211.75.126.72] helo=rtits2.realtek.com.tw)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZhU-0000000BhA6-26JA
	for linux-rockchip@lists.infradead.org;
	Wed, 02 Dec 2026 02:04:13 +0000
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B222U4z8581563, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796176950; bh=wurjpQ024diW9ZVkXg2t3/fKskQ7IR++7STmwHpwCzg=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=e8v/mTTUENccdAmA5iR11Ato4hdetErlhvx35h/qbsEvLbX9FwwxdYGQtMrtUoHEa
	 N6cVRLr38Vu2i8nyWNsOtckjMbidGlLAxGmb8cV/To8iTcQhYA70irN5Ek5EZ1XeCt
	 VxnombkemDyrl7nNoJ9iVYla55lAAfV4jR+mDYjH8PTu55rqrvBdV1zdR6UqbE6wEy
	 2Gf4IqDCIN1vPmh1CHdz7aOwp5UgXqSfuozbN/4B7rHlkDTBXLwu7CdY/OpGIylzbX
	 YS5g8RF/mnmGYAIvputZ+mcXTIg/n+s6Tr0vPhn40Dime5zouxCENYE5PYNRm6SH9e
	 6rrGGDMx+8Cow==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B222U4z8581563
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 10:02:30 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:02:26 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 10:02:26 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Leonard Lausen <leonard@lausen.nl>
CC: Luka Gejak <luka.gejak@linux.dev>, =?iso-8859-1?Q?David_H=E4rdeman?=
	<david@hardeman.nu>, Shawn Lin <shawn.lin@rock-chips.com>, Heiko Stuebner
	<heiko@sntech.de>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-rockchip@lists.infradead.org"
	<linux-rockchip@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH rtw-next v5 1/2] wifi: rtw88: 8822c: filter
 hardware-handled control frames on SDIO
Thread-Topic: [PATCH rtw-next v5 1/2] wifi: rtw88: 8822c: filter
 hardware-handled control frames on SDIO
Thread-Index: AQHdfdlw1ILBDQo5406c+H3w22ZgY7dJBU6A
Date: Wed, 2 Dec 2026 02:02:26 +0000
Message-ID: <11cec312a95045d8a5494150fa39258a@realtek.com>
References: <20261126190734.1151883-1-leonard@lausen.nl>
 <20261126190734.1151883-2-leonard@lausen.nl>
In-Reply-To: <20261126190734.1151883-2-leonard@lausen.nl>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020405_134805_672D1B04 
X-CRM114-Status: GOOD (  18.72  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Leonard Lausen <leonard@lausen.nl> wrote:
> RTL8822C forwards every control-frame subtype to the host by default.
> ACK, Block Ack, RTS and CTS frames are handled by hardware, but forwarding
> them also adds small SDIO transfers to the data path.
> 
> Clear these four subtypes from the normal SDIO RX filter, retaining BAR,
> PS-Poll and the remaining subtypes. Cache the current FIF_CONTROL request
> separately from that default, using the full requested flags even when
> changed_flags does not contain FIF_CONTROL.
> 
> Use a shared writer in filter configuration, every chip initializer and
> both beamforming paths. This keeps the monitor override across IPS wake,
> MAC reinitialization and beamforming, while removing the request restores
> the current normal filter.
> 
> Limit the reduced default to SDIO, where profiling identified this
> overhead. PCIe and USB receive paths have not been tested with it.
> FriendlyElec's RTL8822CS driver also filters control frames at startup;
> this change retains additional subtypes for mac80211.
> 
> Link:
> https://github.com/friendlyarm/rtl8822cs/blob/c8b944a34bba2116fcdb060362bde40242bb87e5/hal/rtl8822
> c/rtl8822c_halinit.c

I don't think this should be a formal Link. 

Just [1] + "the http link" followed by a blank line. 

[...]

> diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822c.c
> b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
> index 09315d23e2c40..8c4046cf65652 100644
> --- a/drivers/net/wireless/realtek/rtw88/rtw8822c.c
> +++ b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
> @@ -2096,7 +2096,17 @@ static int rtw8822c_mac_init(struct rtw_dev *rtwdev)
>         rtw_write8(rtwdev, REG_WMAC_TRXPTCL_CTL_H  + 2, WLAN_BAR_ACK_TYPE);
>         rtw_write16(rtwdev, REG_RXFLTMAP0, WLAN_RX_FILTER0);
>         rtwdev->hal.rxfltmap1 = WLAN_RX_FILTER1;
> -       rtw_write16(rtwdev, REG_RXFLTMAP1, rtwdev->hal.rxfltmap1);
> +       if (rtw_hci_type(rtwdev) == RTW_HCI_TYPE_SDIO) {

Recently, I saw many people are interested in monitor mode (plus injection).
Will it be a problem to miss receive somethings? 

> +               /*
> +                * Do not forward these control frames to mac80211; retain BAR
> +                * and PS-Poll. The common writer preserves FIF_CONTROL requests.
> +                */
> +               rtwdev->hal.rxfltmap1 &= ~(BIT_RXFLTMAP1_ACK |
> +                                          BIT_RXFLTMAP1_CTS |
> +                                          BIT_RXFLTMAP1_RTS |
> +                                          BIT_RXFLTMAP1_BACK);
> +       }
> +       rtw_update_rx_filter(rtwdev);
>         rtw_write16(rtwdev, REG_RXFLTMAP2, WLAN_RX_FILTER2);
>         rtw_write32(rtwdev, REG_RCR, WLAN_RCR_CFG);
>         rtw_write8(rtwdev, REG_RX_PKT_LIMIT, WLAN_RXPKT_MAX_SZ_512);



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
