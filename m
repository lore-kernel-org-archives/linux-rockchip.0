Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027FD606A69F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 17:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ac0aQ6nM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmCca2m3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JMOITxiqJ63A2STauscg4lcOyzn57BjfpO4LlR9Nl4k=; b=Ac0aQ6nMIh+a8NSCRzrNk4xQud
	kTovjp8lEKxpZH6hEkm3ChrP88AmjpLFbvosLSTnifrmEv0wY8dR2SjTkFm7ml862VPYQDW/dxDUT
	xPIiWh0eO4UZ6moqsq2WhcpyNTtu71+78LB/JgBxjeDayJe78bClOecpiBaoRkJiDFR3FL1E+IOy4
	UPpYylYYK2ojziod5alPCSkju5WQHsdLGQcxH4dk1NzPoxw43jZdmWYbY64J+8BU1FZ5VD9xsokmo
	lPZ/yTCuGtpPeJkL1s+iZfOSrugdG/n3ODLFHqNqofGJsbKql10spcHbzaPtvXkCBZTCLKEqB11v0
	jGQBvlbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJy9-00000000LqS-3q7E;
	Thu, 31 Dec 2026 17:29:41 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJy6-00000000Lp7-3gVY
	for linux-rockchip@lists.infradead.org;
	Thu, 31 Dec 2026 17:29:40 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4eff4679153so7084374f8f.2
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 09:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738177; x=1799342977; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CubyyJbfRewuND8Qh/UdIbWeFsR9fKjBfJTKJOGQV4M=;
        b=lmCca2m3RrFsJIF/mDiwgc/IZTPixZ2axjamwtdd6GK1cIi6RzWBtli4F4OJR0YhSY
         dPQq8fIJ76PBoJdjlbUFyBx7YD0nRGaZs/vVmQhOFXkxt/643dmB28ZU6RYwe86fOoPu
         CUtDpzZjuFelOpPrGwQuwLWd8LfTCUfhnVcXtGQ5EOIdQ+o/H6vgPNFfPEZ9V22tbwMI
         uK+SUkajY5LZg6wM9iBAoKb2BwJ319t1h7QeltWKE0ClyEvEt9WGB+jBek6RZj3KhV6I
         X7HhVE2ur+MZMHiG69WsuyMyvBVOO+m2ug7MXtrCNrN3hLOpywFuvI2zIRPFIetdkISM
         ofpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738177; x=1799342977;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CubyyJbfRewuND8Qh/UdIbWeFsR9fKjBfJTKJOGQV4M=;
        b=nPPKWqRWmq7crMAIaCHreD2ep8ghQUHbcVHpWoJ4zIB13XeO8OqI7qMp9PsyhAR/fO
         FLwnRHPQLThbt6AtXFL6g4L+0O/y5hna477vhivwX21i/Cs7EXRolZcPiKXrh6UN4iMX
         H4Q/AcYkKkAEujdiwAAPkWVX7GGv2HaHN3Hy66j6O+c6MCT1iDv8B77wu4JIH4VANen9
         lA2TAwaX6n/CwGJeYUTM10yIxmqarHQwD73cTFN9zr4yg0/xrtbycqQNroX15pl2nLFP
         VfiBsh1bjLvXoe29HabAFjNq3LP7xAlUuVdDM5rZREp/JzFaLIpdJGw1CY8wgJ/Ngk2k
         NywA==
X-Forwarded-Encrypted: i=1; AL+hErEkrV/pjbKofB9MJtdIYSMy4HrgN6z1uW/gTnmJ6Sy+RslvgfrBjFqT9+lOS/kPWe4MWy0wOA3P9+AL+TNh3g==@lists.infradead.org
X-Gm-Message-State: AB4q+uE8JBlbXSbKO6HEhymcipKtxJu7QgaPBTFiJC/3hHmHAtifYUUa
	7xpvC2RVbowIQCEQeCKTrNJZIeRbyw0BcxWBKnXDrFRJuBXdudjPfQU=
X-Gm-Gg: AZFdTZcaWXsxzRAFTrWCCdCm8ejkz0p5zGPcvT1ZCGTyBtLasA7fxqdv6mythopdGY5
	RcAj3lJqwahAWXd2HENKyTcFhzYxF7rP5iNMeOhCkpGVJQHJbn5DMuK5Gxnm+uiDjX04mkzGwCE
	DrWdkh6yoTBc4Esh5e4J2QYJKPoHRjm7xTUnFyLKDpBBG3gUTWvIXXlxIolCgL8x26YpX8P/Bs1
	2mbMoy9GLkHh/U1EPxiECYVcmsN6gb6Fcl1XRdYiSgPvIkzR6lnzaQSZnf8FqfoWI6YMOHw67Lr
	5LLIBQ0fyiFW50umCN64FhkSW41ZKTJHDTcj17vSfPMObrN00GsDDzKHuqGuNVPcUaOmChsghZs
	xZtFbNHkz6ty4J+ikQlCcmfrtwnHkXoHkza/6GKlcLr2veZoOHgSmLA9kxFFA9xTjk2IWPjQI0q
	1UGUtoT4Vt+XTrQITnwcQDDJkJZbIjW7X6aQjEqiaWWWhN+mS89Jpcjpar6vB0e4zuh0yNmSgOS
	+ttpOj6U4uTVMbcS8ixGe0YSTyP2yMGZkytmwT2AcPpGdqsuZ0+OlVwHQ0li26ak0+5MtEVvoXc
	oxcMDgFNQVPHwMhdmlHjMzdMDbjXyraNbgsohgmfcbINhN7pVUEMoUMumuZcR1zcXAdTvisImLD
	NbeNDsbo8Bg8h7HbgUBkCVL1HZizU5STSa08jCX0rTeOCBcTqvFPd
X-Received: by 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdcf8bd5f0mr492345205e9.7.1798738176890;
        Thu, 31 Dec 2026 09:29:36 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm60620856f8f.33.2026.12.31.09.29.34
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:29:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1
 FRL mode validation
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
Date: Thu, 31 Dec 2026 18:29:24 +0100
Cc: Helge Deller <deller@gmx.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>,
 kernel@collabora.com,
 linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Message-Id: <286C38F7-281F-4A74-99E5-ADC93542B73C@gmail.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
 <20261226080445.59967-1-pavone.lawyer@gmail.com>
 <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_092938_942105_8A6791CB 
X-CRM114-Status: GOOD (  21.57  )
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

You're right, I missed that path. If the committed state has scrambling or FRL, the reconnect already does the modeset, so my hunk isn't needed for the case I described.
The only gap I still see is a mode that runs on TMDS at 340 MHz or less, without scrambling. drm_connector_hdmi_sync_scdc() returns early there. If the new sink supports FRL and its max TMDS clock is below that rate, the next commit with the same mode switches the config to FRL without a modeset. This is again from reading the code, and I don't know of a display like that, so it probably belongs with your theoretical cases.
I can test the next version on my ROCK 5B+ with an LG C1.

Happy new year!

Sav

> Il giorno 31 dic 2026, alle ore 17:50, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> ha scritto:
> 
> Hi Francesco,
> 
> On 12/26/26 10:04 AM, Francesco Saverio Pavone wrote:
>> Hi Cristian,
>> 
>> On 2026-12-23, Cristian Ciocaltea wrote:
>>> + return hdmi_frl_config_from_bandwidth(frl_gbps,
>>> +       &conn_state->hdmi.frl_rate_per_lane,
>>> +       &conn_state->hdmi.frl_lanes);
>> 
>> These two can change while the mode, the bpc and the format stay the
>> same, for example when a new EDID moves a mode from TMDS to FRL.
>> drm_atomic_helper_connector_hdmi_check() doesn't compare them, so there
>> is no modeset and the link keeps its old setup. sashiko reported this as
>> well [1][2].
>> 
>> I carry this on top of your branch. Feel free to fold it in:
>> 
>> @@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector *connector,
>> if (old_conn_state->hdmi.broadcast_rgb != new_conn_state->hdmi.broadcast_rgb ||
>>     old_conn_state->hdmi.output_bpc != new_conn_state->hdmi.output_bpc ||
>> -     old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format) {
>> +     old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format ||
>> +     old_conn_state->hdmi.frl_rate_per_lane != new_conn_state->hdmi.frl_rate_per_lane ||
>> +     old_conn_state->hdmi.frl_lanes != new_conn_state->hdmi.frl_lanes) {
>> 
>> This comes from reading the code. I run with the change, but I haven't
>> tested that EDID switch by itself.
> 
> The FRL config in the connector state is only the initial target for link
> training, while the trained rate is tracked separately.  A sink swap resets its
> SCDC FRL_Rate/Scrambling_Enable, which drm_connector_hdmi_sync_scdc() detects on
> reconnect and forces a full modeset via drm_atomic_helper_reset_crtc(),
> recomputing the FRL config from the new EDID.  
> 
> Hence, the scenario above should already be covered for any mode that requires
> scrambling or FRL.  However, there are additional (mostly theoretical) use cases
> which are not properly handled.  I've yet to dig into all the Sashiko findings,
> so we might eventually need to extend the atomic check, among other things.
> 
> Cristian



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
