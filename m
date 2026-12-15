Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F0D606A32F
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 19:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sf/SwVun;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiFkmr5T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dXnn3vLvzP/a2ghBJe4oaRU9SJhzcgPAQegD/+qbpHs=; b=Sf/SwVunGd4C9hQ9MDwYGt6dQW
	n5wyf4HUtGFCLZI4vPYqvoJffF8Lj/78Fy1pNa690KD2mpkNi1e3+Poe1iXuTamcNXwcRtmSOuPfr
	Yx9ysvJBl7Vx/MWLRloOq0VI4xm41zPtGnlu9wCeubDFEUCkXSpg5RVE7F0M/keXjDPmE0D5i+VDw
	3vZnVEVCgHteSyBQ0acidlWNQB0AiUF5Jdded8/9PV6sBJYP7BC7KKSULQju9fQAAkejgxQPVeCJS
	0FCadAn7T9L6TOBK8eVqmeVsxL5t5YXEycKEN+gaHOhxHhr6EpXMpvDazVTus6KzrWQZxvYEnTetN
	ogm9816A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYRf-0000000BV75-1EHP;
	Tue, 15 Dec 2026 19:44:19 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYRc-0000000BV6W-1rf8
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 19:44:17 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso10557965e9.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 11:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363854; x=1797968654; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N0u2wH7+3OHQYcMccbVpn93Enh8+WPeBzbKGoEjxRFc=;
        b=FiFkmr5Tw9tn04KV5AikiITYSlN0UCJuhhrxGU+ekCMonyNztBXHx8OgHLkjC+fscC
         hpSRmHoCU8q0NUcAsMvDirhFBe+IxC5Z2rfW6ySoUaeUZteQyFOFYYH8MRuXroW9x9eY
         NqX/xvRgYd89xxgkzKLws//vPZAduO31pxpCJ8ayYCF9AAHXllW12HwdYWatab9FNVeR
         dYPm58hpas2vBO6jRfUoqX91fnE7+SRR6ATm9BO5gBWqDMkcvd+N9OGxrszQk2sdDPsW
         uMCe8ML8LvUBxKfdkZMpf0xfF7+rN9jfJb95z2MDSW0cgl4r1PBOM0J0eTzpleGRaUOx
         rWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363854; x=1797968654;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0u2wH7+3OHQYcMccbVpn93Enh8+WPeBzbKGoEjxRFc=;
        b=Re5Z0vKp22qYKUVmrlUmwArKjgoV1tmtB8aIEMvJIKf2TBsvGkRJoZzEnkDPDDvOSy
         bv6qjXJO3TmCyVrkfAr2X+yJ6JegkFt/EFroVvIfnPDtMkIPj4LOrFnbHxO/RIpt5r1j
         PcdFmHFzoWiB+QBClnkHWL22s5jTiZggOgiRBULRwvRwtZLAbwFZlAW0JIkelnoIMJu1
         E+qtSDtjrLpKs+wXbsJEZh2umBmcQ9oug8BdlwgFIpkUM3US5hzZGThyp27xpCWBq92Z
         o2glrZBN8ARDtGzak9l+SinTfZ2nBfaMkRn2iiG1ULwEIEDYYilNVTpCTotDAj9fFjtD
         YdoA==
X-Forwarded-Encrypted: i=1; AL+hErGNbPB4WXOX4QNHG3SmoDyNRBRk2u6uFWcAD5+rToyZw2Fyk5PsOs22XlNwcUzo+cWFOsKvb+9CfhA3janAjg==@lists.infradead.org
X-Gm-Message-State: AB4q+uE5k6xK9LJzxx9i7X/7uaUCWX6cu38M709ByTowMWzkUsg9XKAj
	LYhK7j3Y2Cud1H/F5G0H/O+J6VlydOswjizn0Po6mBuLLUYzAD2IcyayF0Ez
X-Gm-Gg: AZFdTZcJOTetGvaTeviLaxG6xFu3HZY3Vkrh+dbgoOHxsPkfXmZhbAWUE4K7dKKSC7f
	QzqN1/7v0rwRDP/MroXDWKOkkSgydXURg0cutwiAr+BrnatwHKKYpqsPgCfxQlyBnEM5JNISkJ3
	XQ/qJCVSyFr/k6gJS0/WqA9fzW5RpCNL3BFasbdr2+DqcBX0VPv9GL/Crd4F5WzUK1jQiS6yVLw
	hLDWOtaHqU69lJPBdmnZxQ+9XmrzoGJKzOmOpT2767sC3KPwnH95PvnQtCTd+ja2Q5ENAkrWrJ2
	owG0ANQ6ybweq4S8hhZsNg5NS/nr1XG9wBJOeBKs1Tf94jQHfGffVTs/VBRM00ASnPYZ1aRxfYz
	KPQo3JiWEl/Q0W5yqsZaJN8o8pDRMAldhWFWc+9SloDTF1pWyOgg/APz/ygn8Itd9/2TWqLlxV3
	5eTpLN3pnxFigmKu7xBoY3R5L7Rf4is6qDEPkNRBUUFIwrWjsrh5ro2+W6u+4R8qoInplSkaeSm
	s7bG881KcV/O3yowwYg4cqGHezfN8m7kLzCGWPkaMVlwdsfxcMmZk3y21CGtrIFZ9zeCf/RQGLc
	xSD6qqYcf6sfQFMzLqGZqn889dgJ8TqHMS0GzKMo+JniZmwP3cntakwNfn8m+YnASwkMhza5gJV
	tMDn0hqFbE88tW620ftmMcJzdiAnijfA=
X-Received: by 2002:a05:600c:64c8:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bd92d241d8mr4288915e9.19.1797363853813;
        Tue, 15 Dec 2026 11:44:13 -0800 (PST)
Received: from smtpclient.apple ([151.57.74.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm102336315e9.7.2026.12.15.11.44.12
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:44:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: rockchip-devel 7.4-rc4: no HDMI signal on an LG TV, fbdev client
 involved
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <11ef0bb2-f12b-438a-b612-f8198267f795@collabora.com>
Date: Tue, 15 Dec 2026 20:44:01 +0100
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-rockchip@lists.infradead.org
Message-Id: <937AECDD-2DC3-4A20-8693-798325CC400D@gmail.com>
References: <5029d8bc-1ed6-47e8-9f1c-45c33ea2e93e@collabora.com>
 <20261204163221.20977-1-pavone.lawyer@gmail.com>
 <94a6ec0c-8f5c-487e-b03c-c24ccb45c2c2@collabora.com>
 <20261208085508.56715-1-pavone.lawyer@gmail.com>
 <11ef0bb2-f12b-438a-b612-f8198267f795@collabora.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_114416_509214_935630D0 
X-CRM114-Status: GOOD (  19.45  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

That fits. I build with GCC 16.1.1, and your branch is based on
v7.4-rc2, so it does not have d00ba321499c yet (it went into v7.4-rc3).
I will pick it on top the next time I test the branch, and report if
the Oops is still there.
Thanks for tracking it down.
Bye

> Il giorno 11 dic 2026, alle ore 22:17, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> ha scritto:
> 
> Hi Francesco,
> 
> On 12/8/26 10:55 AM, Francesco Saverio Pavone wrote:
>> Hi Cristian,
>> 
>> On 2026-12-04 23:58, Cristian Ciocaltea wrote:
>>> Regardless, I made several improvements to the code and it's worth giving a
>>> new test run to the updated branch.
>> 
>> Done on f462b36a0418 (7.4.0-rc2), set up like run 2 of last time:
>> fbdev client on, sway started by greetd, drm.debug=0x4 on the command
>> line, cable not touched. The desktop is on the screen. This is one
>> boot; the old branch failed three boots out of three this way.
>> 
>>    0.385  fbdev client, FRL 10x4, 10 bpc
>>    0.390  LTS:1, then LTS:2 "set rate=10x4 maxffe=3"
>>    0.480  "FRL LTS:P training succeeded"
>>   15.465  drm_mode_addfb2, "Trying RGB output format with 8 bpc",
>>           rk_hdptx_phy_configure TMDS rate=497750000 bpc=8
>>   15.467  "Disabling FRL"
>>   15.493  "FRL LTS:P link disabled"
>>   15.501  TMDS 497750000, 8 bpc
>>   15.510  scrambler enabled, "PHY lane locked"
>> 
>> None of the -22 lines and no runtime PM underflow. The old log also
>> had "Resetting CRTC to restore SCDC status" at 10.90 and 15.28; this
>> one has none, so no training is running when sway's first commit
>> arrives. From one boot I cannot say whether the race is closed or just
>> not hit any more here.
> 
> That's good news.
> 
>> 
>> I have not redone the replug steps from a multi-user.target boot.
>> 
>>> I also picked a few audio-related fixes from the ML, though the symptoms
>>> they were meant to address are not quite similar.
>> 
>> The Oops is still there, at 7.80 s, NULL pointer at 0x60:
>> 
>>  pc : mutex_lock+0xc/0x60
>>  lr : snd_soc_dapm_add_routes+0x2c/0x8c
>>  Call trace:
>>   mutex_lock+0xc/0x60 (P)
>>   hdmi_dai_probe+0xa8/0x1d8
>>   snd_soc_pcm_dai_probe+0x68/0xe4
>>   snd_soc_bind_card+0x4b0/0x86c
>>   call_soc_bind_card+0x68/0xe0
>>   snd_soc_register_card+0xd0/0x100
>>   devm_snd_soc_register_card+0x18/0x24
>>   simple_parse_of.constprop.0+0x308/0x408 [snd_soc_simple_card]
>>   simple_probe+0x60/0x78 [snd_soc_simple_card]
> 
> I'm still unable to reproduce, but I investigated further and found no
> indication that it might be DRM or hdmi-codec related.
> 
> This seems indeed to be related to commit d00ba321499c ("ASoC: soc-core: reset
> rtd->num_components after allocation"), which fixes a recent ASoC regression
> that is compiler dependent, i.e. it affects kernels built with gcc 15+ or clang
> 19+.
> 
> I've been using gcc 14, which would explain why I'm not seeing this.
> 
> Cristian



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
