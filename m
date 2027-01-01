Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4C4606A31F
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 15:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tYM/yAB0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1H9hhR+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9XZcPQQLdMq8KRw2GyiP/vJpM8ybWXD4lhRwn3a2b+Q=; b=tYM/yAB0sKGuhbj4NTEyYXtK5g
	XsqHhqlbJPxOXma5Uhx3/K/Dscm+FVVJb/0vnyySqrr3Cyf+eRrRmBHWicSgb8ahdOet5ZOCnbJWo
	lCPDCaRtvF3FlKE21vJ5cHfuD5YyiVX+WuOK1BvlycL7S3mWz6IUGGL+fgT41mEUIADb9A8LEs61/
	ntEFiJ2h5bB/q2Bfcq1h4A+MndL+laK/tsmzxFIFP027laMc0OWkHcqtiG5rZEHskEzBigFvCpNrZ
	ExBfsk8zwt7ZDWRaknCO1XTd2Z1nvOFV0Ky0Y74Qo0KkDwemgTqpqTGzq6sshLqBwxBkS7V76UF9f
	lWBvvg2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWu-00000001bh7-1dZC;
	Fri, 01 Jan 2027 15:26:56 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWs-00000001bfA-1FOP
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 15:26:55 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38af265f23cso19588305eec.1
        for <linux-rockchip@lists.infradead.org>; Fri, 01 Jan 2027 07:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817213; x=1799422013; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nnX/ZGed1JS4Rq6yb+f81RrZ26ZkkFvZbj+g5wxHCEE=;
        b=U1H9hhR+tC2tfZva7d1WnC8YHON296k9RmA6qZk1ugKgtnF9lzMSU7JvN4bWenTihJ
         dpV+Xp2PsgjPO0V5oMNMlZ6/3elBvbrha7R2MavH6LZ84TV93Uc0S5ajZf1oPr44EPfz
         O2+JH0XK/dxVhR2yUYiByn/1nz5VOCFOpIRanORGWZv3zsmGNiLOpovltkviDdvKmZHv
         4oOEYRGfAzmNYM71PM4Hk4JKy/r979Zmq442IrB2Vfnu/J1s6fsT9lsxxcXr8sTp1lGi
         vgDNzVfr/UDfeZj58o1SNsT2VBeZr3o+v3Qzgv409TDv/MXUGJOhQ12GNQngBzJ1tHi2
         qIaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817213; x=1799422013;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnX/ZGed1JS4Rq6yb+f81RrZ26ZkkFvZbj+g5wxHCEE=;
        b=VaDCeYXwPlgffe8204DD9mMzvCPCQNcHJkQ2pBZdIkhyo91KywdSkB9OxivfWZ2X9v
         NDXlmQbzfJ20iZN/234wktwwUS/iasPa/Kps+ZCRhTdYJoDyFPMNMqjNJXpeu0OTNLtv
         c8/QFl9N9VHaHGA1clK66iR8FrN6mr1IKyFk8l79NBbOXDvQtnBcH+qRcMCXoYnAgm/U
         zUP16MPeKMj4xUwRhwl8v65G6flNakJ6351AUigwIgnr54DONSgLAqyDLzZb/darUf8G
         kUmjLO0bjDMiCQJyvUFElWxK6gByspZGxRwqGD/m6zK6URp/HUX/d+CRarQYRSkFeZcs
         mEQg==
X-Forwarded-Encrypted: i=1; AL+hErGnpoG0frybKD5cNrbAyWO+m046dpPEqfv4hV49+st8xiRPeNiNBcenJbarsmK1WthEdvV5PyDZ11qnAAryBA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHfPdO+X3yRgGx7XSbdawTd/k5s25qoj7a/6T0qhODLRsYQsWV2
	jvvt2q/WDQVb2xaYaDBXqcAW94tgPGPxU4cPfo+rl5iUED+LyyaAFyxn
X-Gm-Gg: AZFdTZesLtC+yq8+S9TF9sGVI+CVFulWNAnrwqJhpLCe71W4Kw9c9n/wQUSbQ/loM8F
	/j55rFHJq2RRsxEj2tcdtRfyaGAxkGPZ3JvU/M1SlUvRL4zyjvkxr5diwWIfbxm2OUV3sWm009X
	9pcihW7cmWETFQrPaiNdTat2R0yxwW/PEPx/YkOnng49eJU8X/Jiqk6JntsF8rYourPhxR/7P2E
	xpHMFWKRsOdhiBbG1RvYnsoi7cvQ5lfO92DX7vzuYWLCDBpsc5oicpZHztJmtjt5P8jODcsb7WY
	vDZCgNQGhRLIGH5M8M77qpfJx/eMZYrkRJZN0zyZwaTwfXe/PMeTtOsm0/nF522lGKIooVTbmqh
	VMOEhGowSpH0t2DLye7hpdZIDxEZTC83zG8kwG+8HFhiPCRZfzPqPl6i6TXmFgicPU7Cz1pmEIi
	BQLF6Jj39TJj7M48WlOA8n/Vbh15fhEvzIqRkqYkbzSUZMFlFtbNkezdHSVa6Ot7bE8lZAHq1Mk
	avtb88ywuvP8GeP60uTvr2f+rv3T+Bwm/GxqKa6DuraKoPU7SNTvgfEL7jOOd1YWayYrlO3Bnyl
	Ru2MR/7a6CYjH1T+/YkydSXxXQ+XN8HfcRe/sk5HdPpTlEpZ1oW3QBOaC/6j50nxQPNAK1tiQXH
	yTuZ5qCj9Wvj9rJ66ugRN/2ohoS2Lz+pP2cUnKw==
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr36787760eec.23.1798817213322;
        Fri, 01 Jan 2027 07:26:53 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm100863253eec.1.2027.01.01.07.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:52 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Igor Paunovic <royalnet026@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Tear the device down after the devres of the last core
Date: Fri,  1 Jan 2027 20:56:45 +0530
Message-ID: <20270101152618.a614ac682bdf78c4@lapis-mainline>
In-Reply-To: <20261231140309.521956-1-sidong.yang@furiosa.ai>
References: <20261230104711.12a127184be9-utsavbalar1231@gmail.com> <20261231140309.521956-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_072654_333670_7779788A 
X-CRM114-Status: GOOD (  12.35  )
X-Spam-Score: -1.9 (-)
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

Hi Sidong,

Thanks for looking.

On Thu, Dec 31, 2026 at 11:03:09PM +0900, Sidong Yang wrote:
> On top of it, this function has to take
> rocket_cores_lock as well. rocket_probe() already holds that lock, so
> devm_add_action_or_reset() would then deadlock if it fails and calls the
> action directly.

Right. v2 has no devres action. Each core's devres go into a group that
rocket_probe() releases on error and rocket_remove() releases, both
under the lock, so nothing takes it a second time. The lock follows
Arun's and is now patch 1, because Sashiko also found that two cores
unbinding at once can tear the device down twice.

> My "Count a core only after it is initialized" [2] conflicts here too.

With v2 that is one hunk in the error path of rocket_probe(): your lines
stay, plus the devres_release_group() call before the num_cores check. I
will rebase if yours goes in first.

Thanks,
Utsav

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
