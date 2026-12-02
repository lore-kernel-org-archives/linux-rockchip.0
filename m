Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531EE606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 13:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F1t7xGf+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LpUHmzcY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MoSoQjKoSdmMtQh0ToKp2EBCv6IkRX5UA8DHfbMznwU=; b=F1t7xGf+Ptbovkv+R8rMIgGlJt
	qbM31jWJhb8Zak6pzxtpXyuM8ebrBqE7MkXre5fUc7X5yd3a+c5wE7ujdkqxXTIF1SP/tyaklqp9m
	g8Ef3aDvXJNCHzJe9CildBV+LsmSYlphaRZaGapgk0YNk+U0FJUYoiTvWrU63XemAFNDAkxif4yMa
	c2nMTAHkNRu6jVAz6JnKncdjCQe7jK+fDxwE7Jg0QnabTYPaSUElvcNQ+Mi9E/ru+DY+Mnozm9OzC
	UVKIVL4QGg1Ta42a9Oj5j0SjbAd+6GSbviLiRQaOeZq39VhJ3if5IhO0YMvYQNZQfoXG5p+T0lPtx
	kjpfhNZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk4J-0000000BYck-0ZfW;
	Wed, 02 Dec 2026 13:08:19 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk4G-0000000BYc8-1MYs
	for linux-rockchip@lists.infradead.org;
	Wed, 02 Dec 2026 13:08:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796216892;
	bh=NkmmmHYWojbTWR/1Dxs04raowCTK+so7S9gSa2tLXII=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LpUHmzcYI8bVDwS55QuKPxEcAxq5lFyyzM0+tB2ts9as25wfJs38OkaZdZqQJpAh4
	 M+7WyF8x90DC3Q2FTQ1+kqqiQVOwEWGJTkO5GYeL6coonJ5slhMXmdhBbxM7LTvjYW
	 LbXtsJC1Tes2Q+PM1Sx41OAbHWP21BrceL/lQTunVvt8XGZM+7oejjm/ZFeVsDCA/V
	 dI1BUhw/ReT6I8RVe4MTq6sdrPFVRuPbqclAELG9Z8HY9yklbkpMYxa9qhNkoc7LOu
	 UYXtLySd0FVtzxyYSViWX5lhFt4NlEhJZ1bEKRny1u1c1ngLFi38uW6WYyMHJjZCj6
	 iN48+qn2Mq/2g==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C5B5017E03D4;
	Wed, 02 Dec 2026 14:08:11 +0100 (CET)
Message-ID: <3d4d1b07-9a8f-4f7b-aadd-d846b60683ca@collabora.com>
Date: Wed, 2 Dec 2026 15:08:11 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7] drm/bridge: dw-hdmi-qp: serialize HDMI audio callbacks
 with PHY enable/disable
To: Frank Zhang <rmxpzlb@gmail.com>, hjc@rock-chips.com, heiko@sntech.de,
 andyshrk@163.com, andrzej.hajda@intel.com, neil.armstrong@linaro.org,
 rfoss@kernel.org, Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, royalnet026@gmail.com, me@timsurber.de
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261112101155.47777-1-rmxpzlb@gmail.com>
 <93924e13-117a-4ba9-b243-42ae79e86c1d@collabora.com>
 <c15ccd98-78b1-4bf3-a9e9-f8bd00935088@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <c15ccd98-78b1-4bf3-a9e9-f8bd00935088@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050816_619915_2D8879CA 
X-CRM114-Status: GOOD (  11.91  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On 12/2/26 11:56 AM, Frank Zhang wrote:
> Regarding `hdmi->mutex`, this mutex is not only used in atomic enable/disable,
> but also used in dw_hdmi_qp_hpd_notify(). Although the lock scope is very
> small, it still introduces lock condition for audio callbacks, or am I missing
> something?
> 
> To keep the lock scope cleaner, we can use a dedicated mutex (e.g.,
> `hdmi->audio_mutex`) for tmds_char_rate. Does this sound reasonable to you?

I'd still prefer to reuse hdmi->mutex.  In dw_hdmi_qp_hpd_notify() it only
covers taking a reference on curr_conn, both read_hpd() and the hotplug
event handling run outside of it.  Any contention with the audio callbacks
is therefore negligible, and those are slow-path operations anyway.

Moreover, curr_conn and tmds_char_rate describe the same thing, i.e. the
currently active output, and both are published by the atomic enable/disable
hooks, so keeping them under a single lock ensures they're always seen in a
consistent state.  A second mutex adds unnecessary complexity and could
potentially open a window where the two get out of sync.

So please just update the comment above the mutex to mention it also guards
tmds_char_rate.

> This commit(247695b19afc) is on branch: drm-misc-next, right? I will rebase
> onto this branch in the next version.

Yes.

Cristian

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
