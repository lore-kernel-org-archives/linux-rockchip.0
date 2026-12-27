Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28921606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun, 27 Dec 2026 07:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2LHsKEq7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUMcWX54
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yxAR5Jzc9n0+Bgv8BcXJUe0cPY2AvNUOu9dGHqSmM8g=; b=2LHsKEq7uxePoQCoJuOzdAsOHz
	AV8stsGotSHMzkxGEK+wxPrxatIUAz8wwvKygnyQ1iV0iZHauHAvnfpjHUB86b/+5tvgVKMsWEctF
	bbeicjcN7A6BjEDLtZkwYtNQcan1CUE0OcajjWe3aKEMqRBNgKY3BaiBVtrj75Ln/YAshM1HQqerq
	m9P9Ehb8KknImCXKxVSOY2EW2oOa+l7FlMHHZm57JT8D2IELw3RT+ExIlTtvwiKYtBN0rAFK7NHI0
	8MMWmUHA+4kQPl7z6lDsNwlfUNN9qT/IcNF2dpLdJWfM8pC2Df4IEQZx04jIJtJNXJLVp0Eefzd2t
	VL+jFGxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhics-00000000Wif-1gRm;
	Sun, 27 Dec 2026 07:25:06 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhicp-00000000Why-1Wy7
	for linux-rockchip@lists.infradead.org;
	Sun, 27 Dec 2026 07:25:04 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so41224825e9.0
        for <linux-rockchip@lists.infradead.org>; Sat, 26 Dec 2026 23:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798356301; x=1798961101; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZ/xfMpAfSf2KwPqh/OpyPP7AM8Y1ESrO2hOmxdp9NE=;
        b=OUMcWX544N3YRpe19wR6qJgIbgRgKcCwn4g1Mk9eQMgwUv27kfi42bAiFTLcA+Db5x
         QB0Dg0V0cBoR74Vt/Jlyw/vyHOtwOJ8i7NSE98LQw++vVnSgSXy+HOwYDW6xC810Leja
         IxDStVEhIIvuVDs+cyiK7Sn09ghk+e877b94PRQcQWWnPIlNT9Y3/Rj3/xjm1Hnp/JDq
         t0/skelhrN6gP/DhVZmbRwbm0fC9wy6Lsd4S66nI9cXtfAgGu8OsO3sbWhDcbDkWDp/j
         8KtlIOpo2LhOLcSLEj2x4iZHu5g4TNw0TBWSQ0wfr2+MkeyEXTkriY1TX0tBlHcCwsKo
         9BMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798356301; x=1798961101;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZ/xfMpAfSf2KwPqh/OpyPP7AM8Y1ESrO2hOmxdp9NE=;
        b=vGZ34ezDFZYRoBHSVmcnl1ymrHVjis89Vw5y4+Pt+HjoALNbXF/pgJFFOzTfbyOvuE
         GbRKQMovMUBrzzG1gxRxlrCRqaUdfivs0jQQnb+DIjAjenmpHs8vr75hMpd0zFizh2tN
         hCdOxQIhEOM5sbX3VHluS3jajfdy3dp5W3BFpz8ad1A+PQnW9mdv40nATKoxdjtOqTY3
         S/OnWeBUpzMWBC8ZNH4ifvS0yg21kMdTJjwKZy+qEYim4PaV5qYLggSmWFqw2xCtqUV9
         qqcNnHZpqnoy1mjGNyGE6YixhxMnpZfm2V+I2RHFJT/PguYOI4gfKdxrrpT5oEy3wPPa
         HRyQ==
X-Forwarded-Encrypted: i=1; AL+hErFIAbsfZ42/M5i6xQZh5HzXmRlY+eLAbhqQlwnR9zk39ZnOQgBO+fy6LoQuZJFWwQtLt15dH0Zo9Z54aBvIQA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHxjWScGFmyOefmmKF1YE8btfg6DPpb2hdwPFxPUtusHSXMA9Kk
	XadqgaWtWxElwrYMiBCWXZ+/n9rxTlxENYxYOoQOyRDi+j1IasSzT12x
X-Gm-Gg: AZFdTZcHZq1Blyz2MqzQqUC+c0Kje4lNm2qL/yTlopFnxcr0FA0OAXaFK/ePlsmywG3
	0YDjszpBPSsLdreXxd6oYWgvR2aX9JczsZnvkqAqpJZjTjkwLXSg/Svew0X2ocsSvdap3ZMeLxJ
	+/zJCkS9iaI4AncVnTy5aGmDZUWKeE4XNdXBN4mBoqwXrP7B/Zw+eLeS3KLcl0Fr8H1gjXL93tZ
	qFI+S2tdDQsMBztwncICaQ9gYUSOajyyKDpHImBQdMyLb7TJt4gXs9I14JRcExScMiDhhSLaogW
	QWzC5+q0vK0oDM4GSuM5gPa7x9eNtQ27aK/lZ+wwSutWrD+L0806T5MeybaHV38wIPGB1sq6hBW
	j6LOsL3Lc4Vg7F55H/fYTEhDhTYyv+jTKyX0TagMb7fFDBpUYun4MQWtA7bUVSXEOEEAMUaHEh9
	10H4Bmeawil0v+l30D8dJhnMLfl/YQGRejjTI07jPG/Q81X6cTNsS8PDW/8piahyWbkimbfKY5A
	0KBz3SfL9aXyCMRsHg6hsNRXv6XgKLHShjbqdPwOOAUfv9pgJKqH/USUDg9kZG38dVW/K2/llgU
	gnZxqdVlezYLU5xEVtY/jIW7cQ8GfIS/3FxmP8u6a74/1sywlyRFkk0nJkoTY1ahxIgYS3K8+zE
	NODqZwe/oDqxz0VxTXSUbrVeVNq2RtjGuK5zn2Ore+LEG4zKwMcSOtdCe+tHyLYVTmJY=
X-Received: by 2002:a05:600c:a00e:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bdcf8b5779mr273835075e9.20.1798356301141;
        Sat, 26 Dec 2026 23:25:01 -0800 (PST)
Received: from DESKTOP-MARC ([2a00:1d36:9c45:b400:6b:8c9d:91de:5d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52855318f8f.9.2026.12.26.23.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:25:00 -0800 (PST)
From: =?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?= <ymiracuzumculer@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH] drm/rockchip: Only expose dirtyfb when self refresh is used
Date: Sun, 27 Dec 2026 10:24:56 +0300
Message-ID: <20261227072456.1858-1-ymiracuzumculer@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
References: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_232503_407113_C9EB4E31 
X-CRM114-Status: UNSURE (   5.87  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpJIGhhdmUgbm93IHJlcGVhdGVkIHRoZSBtZWFzdXJlbWVudCB3aXRoIHRoaXMgZXhhY3Qg
cGF0Y2gsIG9uIHRoZSBzYW1lCk9yYW5nZSBQaSA1IChSSzM1ODhTKSB3aXRoIDYuMTguNTYsIGRy
YWdnaW5nIGEgd2luZG93IGZvciAyMCBzOgoKICB0aW1lIGluIEQgc3RhdGUgKHdhaXRfZm9yX3Zi
bGFua3MpICAwICUgICAoMCBvZiAxOTE2IHNhbXBsZXMpCiAgbG9uZ2VzdCB1bmludGVycnVwdGVk
IHdhaXQgICAgICAgICAgMCBtcwogIHdhaXRzIGxvbmdlciB0aGFuIDMwIG1zICAgICAgICAgICAg
IDAKClhvcmcgbG9ncyAiRGlzYWJsaW5nIGtlcm5lbCBkaXJ0eSB1cGRhdGVzLCBub3QgcmVxdWly
ZWQuIiBhcyBleHBlY3RlZC4KVGhpcyByZXBsYWNlcyB0aGUgZmlyc3Qgbm90ZSBiZWxvdyB0aGUg
LS0tIGxpbmUgb2YgdGhlIHBhdGNoLgoKUmVnYXJkcywKWXVzdWYgTWlyYcOnIMOcesO8bWPDvGxl
cgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgt
cm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hp
cAo=
