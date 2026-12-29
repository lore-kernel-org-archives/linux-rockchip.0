Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96DC606A31F
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 05:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2VpWiECE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbCYQFzm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3j007xPvEShFkAIIGmEV/QY3bG4c9j9KJT/7HJuPZ5k=; b=2VpWiECE/qJydClNGAsS5X/cPM
	IZrfSKbM8jbYaxyiJX3hYD62llzA/+zBFuUvYBHhc37qLWxOflFA5CdUDlXTwVdledorlTcRdwxQP
	vCc9x/RgVHgl2Mondr/WfHweREuNI41ADFsW88f4T1ifQNW3e+1yxBwylT4StnoGwGgkWStIkxHGH
	haBL4yRbYYqXOf0gOqwJ3lFAALa9nQQOycnCAlQHfTID/pXJCL6HXkj1BF29ueptDvY5rh7aWJbCv
	ZBFDYLr/LP1odsWJkdkYOGpfYu50hTBCxWmz+6GRKawnDhLrv6TCjQxTM186LIYRP6k48LJ1Y8ppf
	c4FyPdAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPeM-00000003Qfr-1duV;
	Tue, 29 Dec 2026 05:21:30 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPeJ-00000003Qf9-0AWt
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 05:21:29 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f5a104417eso47599395ad.0
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 21:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798521686; cv=none;
        d=google.com; s=arc-20260327;
        b=DDnu5BqZcoyqYZdC23wSts05LORgs74dUWelM0tnzAu0pOqhAAGIihqSK1V7wbulFy
         TRYYVo5tSKEX+uGMaFVGBnJy7h6z5bBcck7qlbh3Iscz83/fzx78yB/+PPQestN4cQ14
         UlvB2cnYGQYY2XKRxmt/1JcqCt9DposhbYvMZqbjelc23eh36r4XNMDS0gYZbIzrEr9l
         XHXqn5QvZ3Z5qq1+IT0x0gRNVmOmlgDMXVYSBiVW5WvD0ytrPxBUT4jon/EKqXChtOtO
         m/kmwbJkqxAKgsf0PzV+MXLm1JSOlt9XaRbXtpcuIn2ZwOorJaSEr3WSodtirOpmjAHJ
         c4ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=;
        fh=yfZuuUgYCxS5RN9ceMxPP6qEBZ1ufDRr9Bqf6FFYeiw=;
        b=jkFHeRHIR26Wma2mrUlW4Gi5HAGVYiqZVYwQ3Gt/3T4Lm1/5LL6qed1xk3aQZGAIkH
         JNygBJ2TtuwsBaQeGSlIOVfdX9ZQYxvYVpp/z+cifSJGN6qbOvK19mn+DKwejPD/RAmQ
         LfabIO3cWd0AzZrefaKFZs7YcOLz+srtWa8MdWn64ancQXC4l+MLsAzJs5hZMYfKSyfz
         MXAYye65Apc0HjKbaxh+fFxOvblcbIe3kL4ah1kEeKSRHPs0glLq4znmSHxFSdZmHxSp
         zCkKSmqKISLTiD2btg+o7RMvbEVBKummpruAnon50tXDXxYWBhw4UVr2SZyo9E3grnev
         XPTw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521686; x=1799126486; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=;
        b=RbCYQFzm6UdtEw2HBtHiy3Yh4fVNkDscyHziWBzaFnKo2U0og+3dAyxE/0KetxviTj
         vVbLvumLl6TszvFatVVXYeEuf8M7QWeTRWtY+66WC5pbL3ju61XFObOhX2KkgmKYcwZy
         jipgVQ7Jg85AZTa4CPrrDrP6RdHxgnX6xabds5+ZTehiA/s0UiT4ZxI22kC2SgRQelik
         zbwVKBnUU3EkN3swtAoEdEBgJG23C979SxzeTegtrffAECdDzx9JXX6fN5minUKEBf+L
         Epo4VqJkcg/50zsJYSIMqneapRpwkie28oB6bpVOaw6/bx12I11sBNOi1LDFa4sJb2HA
         KC+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521686; x=1799126486;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=;
        b=1nrZ4rbQpaDi20GzAcmveKYOeLqhDHNBnC8sHy5RigB7i5//f5CWPfdhKdQa1JbS5T
         rr4VX0bg4Reot6FYKtqqrzbabPdu0IZ3RKmvQmN+AIxTlL0C+aV1o7kA7sASAkCYVKBG
         Vyvb9CATPbRWc7So6ppSXMDcfI8SZIgu5B2Fz4lqlpbZx3OfS1QwGCJ5Vg7fsQMlsSzK
         OHxrSGAKgoq9I1h87H4sdpcfzs7qf5EHnNJ6RoxUDJQ2H1fCtOKWaXkM0vKESQeBAUUq
         BcfmBd3QfHfJSbzXgLCac6LfaOrggumNges6NF0sQqmz6mEE2TRQEWYiBKpcuk3DtzRN
         fsdQ==
X-Forwarded-Encrypted: i=1; AL+hErHTpfJlygcuPiaL4r9HfbA4JhHG0FfSo5IY6uBmiU0gDUQ+ZiUNFpZ+/lRKZasppnavo7HBBnENzvn1u3WbYQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFQMELWl13f5hz+yBkJnKxotW/6Pp1oQe3MYRU1Reb231s+wZ9G
	CO9N8PhiIgaTu71EAZHb+3q7YniT/IZ5Lp/cEnXUr7atvlnl9trHG6ncsRp7qeC6fPMOUdhWskO
	/xJEyf6WtBoDb5DoUIUZ3LJpyaRH/zBA=
X-Gm-Gg: AZFdTZeez/Ll2E/3htNZlE4X35VfMcabEaXQfYIkEkBxVTkA5WdNPzDVIRqz6xk7SFO
	Y0Xd///saEN1Wos9P9u5xjCNn1VYf3CjxgMyPjeBlwejb/KptjIhcv5xRud4dpt9YD1WIkt8p3K
	LNLRXohG99+/b9VsTusPQu5mcIHeL6YKJrwVvMXh+AFS1Bd6NcIBhQGA/jhoYmBndrVS5rDEgI0
	JfmIeTF4hrJg5cNsWPtBaJ/ZxVKA1Ftj9G6rbAnTGSs4l1IgIOJceGWYF/JJBBplim8YCd5UYtg
	LC725V01qM6DMg0KZUQ+TwFmw77I+qfzyZTZKrFLGik37FNY2JjMSeQFhHLTa2ntGMI1E3B3JGM
	3FwnlJ1IcKdewB+71HzWuuTti9ZIxpFfQQS2sNWiWyozdp5EhX0qemSC8IsHKvZng8BtAC5egHV
	HwJ5i9ItaG0KgW9c2jYn6BA4ml5oSxxKq4L8uD/LTLgdP2LN2vAZALpwrr00SptL2lP2RbSQ==
X-Received: by 2002:a17:903:2447:b0:2f7:27b3:2c16 with SMTP id
 d9443c01a7336-2f772152393mr146471225ad.21.1798521685750; Mon, 28 Dec 2026
 21:21:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228111426.153806-1-phucduc.bui@gmail.com> <acfe5914-e330-4ec5-92cf-f594edc72a1b@sirena.org.uk>
In-Reply-To: <acfe5914-e330-4ec5-92cf-f594edc72a1b@sirena.org.uk>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 29 Dec 2026 12:21:14 +0700
X-Gm-Features: Aa3M54rWIu5U5DOt9X6tn2no3sCUBjnGmvN5YB6_u3wIa042G8t5uxrhhtmkC_8
Message-ID: <CAABR9nHuw9QLLt0ZpsUadKCSGZ2m_t39LiLdf-1nVxrH=AydDg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM
 clock management
To: Mark Brown <broonie@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Sugar Zhang <sugar.zhang@rock-chips.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, cassiogabrielcontato@gmail.com, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_212127_261460_FF38F11B 
X-CRM114-Status: UNSURE (   6.50  )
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

>
> I already have v2 in my CI queue, please send an incremental change for
> the blank line.

OK, I'll send an incremental patch for the blank line. Thanks!

Best regards,
Phuc

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
