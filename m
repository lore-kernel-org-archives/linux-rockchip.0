Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327E2606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 22:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HMJYHIa4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8Dx03x+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r+oNdcy7RyNNMvCbe6wtH+K7t8VsbYEe5sYPr/NH908=; b=HMJYHIa4Es8KfkjpF3t9wU4il8
	KhgrlV9WwbON4DYDaIbmPrNMUeuySMVgMChcMf0c58naArIeeF47HoUJO4c6jR3KXr9YGAOsG6E4f
	sXQs3fz3f3sBMkSZse9d2L/Ma3uyQtTqWje7MpeKHNQiUV0qptjCng0wsJspBeIzpLwtdbghFnqWD
	Zb8bUu3rlZnYPbG9dUC9xHhX70Yf6Y7OfggS7a7YnY6axUif6CKvZujqWkxtx/Qe7u3IlCs47P0Hs
	LqS3Dx+6Vm64XVrB5UJvXMHGfAP1t/il2iMYCx6QKP2bW+HdX7Y+UlqOUOgji+XiI4W9ZANR+PaPI
	XxplkEVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc911-000000024cW-35B8;
	Fri, 11 Dec 2026 22:22:59 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc90z-000000024bp-0EHn
	for linux-rockchip@lists.infradead.org;
	Fri, 11 Dec 2026 22:22:58 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so599455a12.1
        for <linux-rockchip@lists.infradead.org>; Fri, 11 Dec 2026 14:22:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797027776; cv=none;
        d=google.com; s=arc-20260327;
        b=f1jfD8MYB5Tm4gr4GTTi9xg1bgvmSobTSXuMwPce4emkXybDA+W7VQ/IVf09MURXUv
         1SlapiSwyK5jSi00sn7oGOCoUXgT5dhKqjFJFe7VJzUpI3wkJEXQy06+5cKWk8uh+m6c
         7friSLaGxgzng+PcDRQK8yBDlgXFBYgL9KXtkp1odNKBqmbwUImmloBoI+EFf2RmY6KY
         TCR4v2rRLuwsl0vI8sBC9LLX71potfXQDY82ziKqYSXr4cDyrBqeUj9/sH0FqPtzmD+H
         0ixRm4uN+MJfEjsha8D4DADnM7kaI0vf1xYV5HOkoKg/bjbxqAosJF3/0rNbfUDtsTnj
         RmMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=;
        fh=V7ONIGCFGBO6csWMDhHxO8zTkal4Eu2++m/5l4td7jo=;
        b=rruJ/aqRnZ8SAdk66WJXuVq6bhOEmf4RoG9p+rasfediyLLAu5Ism5aVPUNryB0xm1
         VeJX1dppr3cr0O03gNyx+5rxIPzlJ4fB/ijUQNWLi7uX4QH3ZzCgLg5uBYySUZ7UHU1h
         66+XTYXkI3ylEDgAlrWNCcb9Ldac9HdRdp245FsrGmolc9qAA+kMvxzcoxFi+7VV4OM7
         ySkvoBNy7tLtPbIpIBsRa8qaw+yMmu9aJnGXjxf/dBEGOtkR2XuGeqr0EVlP6+JHUHZ0
         HwgwoGwZa2+eirX1nmWkyBFVpKHdiwp2zBDSWfPyNwmgSNR6pf+s6e7HwYVaysCD5paW
         fKiQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027776; x=1797632576; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=;
        b=o8Dx03x+dftWIwnWkhDFtaKF2t7W8O4zPfD/0EtIR11XijlzUxPT/S4KjTnRUULfSd
         F/34FYVddBN/EPQrVC2Inus6+asHYiq2o8L5O+l5S3WI2srLXS60dmOohAO/i5SHlx9r
         J6i51KP0ABzcgbQ6Eezux+4IoICAlEj+fjHtWk1jfB1dzoraZvNBGxLXEsnqhaE1ef58
         OFvVtSw85Rl0F/rtCfeFyJgSnEtf7TElO6z/h5MvK6Iiqoswmgsnj0RnJWvLaGTyTphy
         tAxkJ1TZ4KrRBkAAJO25qBdyW7xvKU3AkvqNwm6AI47SS3wAczH/nFZ1oIUBzwopwdP7
         SyQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027776; x=1797632576;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=;
        b=HRFjdUL2lUsbUHcg5ynNxIUMLnaWoAlMb1jZ24D9v/e7TFNG8faM55EAwtcHvbHWl7
         KjmtBiwToxcKh2Er5gvlbdzGSQn/GkOd7H2UNdMP7uGW1N7QF6KwP1Ekgtqd9UgsHCvk
         uzvyBBwuTthoziuoa071qeo9h40vxQQGZkcWkTVaHL1g2LnL/K6/G2cfZppeK6EQETy/
         h9RFnntPYBqTVxupRbnCWjF8Wz8E73TjSqMJJuqOFykBI+FDGRBVHOg4rSqxDwrdFayK
         lzaiPeeF7K/I9KRCcgHMYi8RcA447W9Zq1BMBTcYG2dEnZL9wTg8l0oNOCV2hks+2noe
         voYA==
X-Forwarded-Encrypted: i=1; AL+hErGzCa/+71l7gdGyWgW5ZG5mNURLmViQnDE/3mvlUJcsA3hKI2zaWxzUJ73K/4D4nxRAoeeRmqyR1D6WBLD/yw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHZxJwPsEgZh+13BngZ/eaepbUiNrsyblhOwxp8snIL7nTnDzTh
	vZDj4iSnAA/B/8/Y4nPnqbQ4g3rtesj/L4gWztwFPawWJSrC55b7+KJp0AKYXKiH4FXm0fU6qko
	sP8fjZzTbCQNyVWVJueJwvw9Sr88jOCs=
X-Gm-Gg: AZFdTZcyldSHVZiibTNiOwfcDS6TFHZo9gL+bLhK7+2do6oyJG0BO0cKBI6PLn6xQCo
	fbP19Po3qLokbSAyNt5euRg4dOT516YHWOHwIxQJdnCS9kJUuJV9KImtynnBP9+RIU/Ji9KmcL2
	2mvdi8n7gAyeE4Zjb4wGsFTNFNb1zTUI+fncXOgYuKiGmm37TbEgYjk0V5UR5DDfUCa4b+alk3r
	eGYUvXDYnALsmUOIcDpuFpFqiSAJEDCwcTEtrI+IsD/5KyDUfGsoWn/4YB61/xERKfqST5+Pt8M
	+4hvxSdsqDNAP7btjNfFT5uoRzl4tu5896D22rLBR6+rRZJowMbsHaq3WS3U5u1pYt9qTs2czi+
	g3lxZKQPXElPmvmvhP+VMDVQWI/LTI4hvKJIjtGQqxhhV09XkB7ERM7FB5iqj+MMTBN8pIg02Nb
	YdlrvLC57txsCpc2kvmWe23FNjQemEQTAaatejlHqBP0kkLhWhhptb7LdkVe5CRGJBK5POmvAa1
	ygdfw==
X-Received: by 2002:a17:90b:3f4c:b0:3ad:7f4d:2839 with SMTP id
 98e67ed59e1d1-3b8dd73a424mr164626a91.14.1797027775806; Fri, 11 Dec 2026
 14:22:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com> <b58743ea-b48e-455b-9768-9d6b2cd883e3@slotpi18m62>
In-Reply-To: <b58743ea-b48e-455b-9768-9d6b2cd883e3@slotpi18m62>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Fri, 11 Dec 2026 23:22:44 +0100
X-Gm-Features: Aa3M54rgomeliz9KN1OJAOwHd4Li5mDQxfXmqd9ICoNlbyGfBeQOG5_v4PgtR28
Message-ID: <CAPSPb=u4nsfMSKJPg6MFRotQ_nbye50iw5b9K4LeAfHRmufx4w@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] arm64: dts: rockchip: fix hdmi on rk3588-h96-max-v58
To: Viktor Oreshkin <imselfish@stek29.rocks>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexey Charkov <alchark@gmail.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_142257_088843_2081A453 
X-CRM114-Status: UNSURE (   9.92  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Viktor,

On Fri, 11 Dec 2026 at 11:52, Viktor Oreshkin <imselfish@stek29.rocks> wrote:
>
> Tested v4 on my H96 Max V58, on top of v7.3.8 (Armbian edge), in
> place of my pull-up change.
>
> So SCL had only your pull_none override, and SDA stays at the SoC default.
> Removing the Schmitt trigger on SCL alone was enough for my board.
>
> On my 4K monitor, EDID reads reliably, including across hotplug, and
> both 3840x2160@60 and 2560x1440@144 work. HDMI audio (patch 2) still
> works fine in both modes.

Excellent

> So, for both patches:
>
> Tested-by: Viktor Oreshkin <imselfish@stek29.rocks>

Thanks a lot for testing.

best regards,
Joachim Eastwood

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
