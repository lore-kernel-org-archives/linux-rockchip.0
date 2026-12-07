Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB58606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 17:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R4URix69;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndtka7+g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xbvd0iOtjXNR02zCQKNm1fDcIn2TZ427e5U8JeDoGXQ=; b=R4URix69PQNIZLxV+U0BW2RUke
	5d0bW7V9IcftLlBB7IG0uOTjdPpODdMG/fFtCC9DqEi8/Y+lJLZ+5Wr25XWUmhEVB4i41zRw0DES6
	5Kj6UjlNysNnrb2DjngVoHTEv2v3raGnQ/33RAglupr8E9oUXtN6CSAHh6T9XMnwPa4iILj8CV0uo
	UES+AHfsqTTDD5MClFR2kkBKm7Tbj7M3cFfZMeD9cIvfPqGCSA1Awzxfbik+Un6+rX01d9Z+LTDXX
	FRw9FcT2O4EwzsPIntrAfah9zABrGLPdLs9azB4uivT1dgOY4vPgQisz45l/D4r7REh3hO4bRMpIb
	rUZbaOvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacsm-00000006m74-4AYl;
	Mon, 07 Dec 2026 17:52:12 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacsj-00000006m4S-2KFq
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 17:52:11 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-71af0656bedso2022072eaf.0
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 09:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665926; x=1797270726; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fH7sQWJOSu9tOC/OkFPmjVHDbmuNHhim/ut1/uPW0Fw=;
        b=ndtka7+gg1ROhzsF89kXZVfDXGaSlRm18/b4wNxUJY2IOMDYZrOyrJnub5VvrStSrE
         NeLHBJ2tZQm88eKZX6Ix6tqLpbVizjYNyX/KQf8u1UkBgufHRYsregzMjN2Qz3FAXWKo
         MBoNT1UO71CkcOMvrjxfxthLWYCbVuds+Ksz8dSNCPEolfigvn2aZxcR9u2PewqyZqWF
         ci0UsQrlgo2OZAI5TDZsRI868qhgAFnunUwYVMgE+QN0dNPySCEupfCUkE57bujFVjBV
         5LA0UkSn9BPUZErz9AkVT3M6eUEpe0fllZjir6iCMOXeLaIbMFGTqIBXUOWGNTuxDNAX
         C8gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665926; x=1797270726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fH7sQWJOSu9tOC/OkFPmjVHDbmuNHhim/ut1/uPW0Fw=;
        b=wKI8q6tC+E6wDg/IQpDbXG4E47a+73VrzHWYglG8GJnFBpTqkklNMDAV8wSdu3vFa3
         3vIGqm38dxnIHMMb3ejtxfLY0qFMxpgjlG5VYCcMCwDs8EVmL0YR89HLWTWMSbDhDC+T
         lOKOJGL7R2X1rE8ldkkrLeUQj8vOFDmydYBn5O6ZeZjk8VoLh6e1J/jO+KoRPr0Wg5LW
         fT2FnulmUg/zXsqKx5LJJQhPHETS6XT3sJh7CRGGErxpt+CKNW5XVzGRhgshWUXR0Usa
         kjrxrCXapKRJiqo2TXdzLb86vmE3UBhIfyWY3o2TbzD3awvX8KPbk+5JYEiU2KQhJ8l+
         qnVw==
X-Gm-Message-State: APuU4Z8zcri6euF4skmbjwaeod6dKkmR0o/tLF4+DJWjM8f+gLXoq5ML
	YHmPf4Z1xs4RHS9WI2TrU6PNehx7T0T5p6O6jYVEDLFMN17xh6N+UnXn+WwSMQ==
X-Gm-Gg: AZFdTZdlvk3IHdZO4fpWxlQOLTFyJ8a7lrINpmBEVP+LAmCENsopFANydRFAIuJMopz
	NnwQn8ysfJduPz36YZfZh/F8lKjjphRMJOrs9GTr994hMImOj+GlYxA65/PYI7ZHxGrjPNriFYa
	rPxlWVMLl5gmSWxJGGxO7OwyIPHAe8FNQuJWdAmN5SKdbFt3c7azSZBEDgwA1czVtpTOBdJ28XH
	mQeamAtogSxb72kUF92tcnal8rjE1nsc7CXbzz6l6PmWW0/G8QnIKQz5Qp65KMSwLt8FYdOO6yt
	WoekN3xPj+lI7aqHqQv3EKIggyDxiY1NuY8tmbaEsWRIQ7A8LNr8zL+DVOVDVVZT6GLtzqDpAAu
	zwGNkljULAlD/8Y5YIEpMroC3HXfDczojyCNDVN0XdLohEl4dc+vaE6BKfZ2Jb9tDahDd9SB0Hw
	hS9vM3KYOHEG/QrqQ5WyHqPCTnQ4sy0168+DO9jPAkHHPqf5b1Q0qb1A8pAXCL4Jgv5Wj+cQ/aB
	+ltTK1mn8KM4QGe/J0f6sYSGK5CoqmPFAWTjfoFPPLzt9+r7whs3it++rmrI4QVKNXUnjYmbIPQ
	Pw3B4x5L+jdtVLnx5ADmoLNGpCCbEg==
X-Received: by 2002:a05:6820:f001:b0:71a:ecfc:4434 with SMTP id 006d021491bc7-71bf207e470mr8507831eaf.61.1796665925666;
        Mon, 07 Dec 2026 09:52:05 -0800 (PST)
Received: from neuromancer ([75.28.21.198])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11215911a34.18.2026.12.07.09.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:05 -0800 (PST)
From: Chris Morgan <macroalpha82@gmail.com>
To: linux-rockchip@lists.infradead.org
Cc: devicetree@vger.kernel.org,
	shawn.lin@rock-chips.com,
	linux-pm@vger.kernel.org,
	heiko@sntech.de,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	sre@kernel.org,
	t.schramm@manjaro.org,
	xsf@rock-chips.com,
	Chris Morgan <macromorgan@hotmail.com>
Subject: [PATCH V6 0/3] Add Cellwise CW2217
Date: Mon,  7 Dec 2026 11:51:59 -0600
Message-ID: <20261207175202.3423121-1-macroalpha82@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095210_095081_3B256404 
X-CRM114-Status: GOOD (  17.98  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Morgan <macromorgan@hotmail.com>

Add the Cellwise CW2217 battery gauge driver. This driver is based on
the sources used for Rockchip's Board Support package [1] but has
been updated to use the regmap API and devm helpers.

[1] https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/power/supply/cw221x_battery.c

Changes Since V5:
 - Added myself underneath the original author in the header.
 - Removed cw2217_get_chip_id() since it only really contains
   one specific function.
 - Corrected M to m for the abbreviation because we're dealing with
   milliohms not megaohms.
 - Replaced i2c_set_clientdata() and i2c_get_clientdata() with dev_set
   versions.

Changes Since V4:
 - Updated bindings to set 64 as the minItems and 80 as the maxItems
   for all battery profiles. 64 remains the min and max for the cw2015
   series and 80 remains the min and max for the others.
 - Renived the status okay line from the vita-pro device tree for the
   battery monitor since it is implied.

Changes Since V3:
 - Two more small fixes requested by Sashiko, one trivial fix for the
   to not always write CW2217_CONFIG_RESTART for the cw2217_active
   method and a small fix for the regmap writeable/volatile ranges.

Changes Since V2:
 - Fixed more bugs pointed out by Sashiko.
 - Corrected an integer overflow condition when measuring current.
 - Corrected logic for when we don't have a user specified battery
   profile.
 - Added power supply changed logic in the worker.
 - Updated the Kconfig text to note support for the cw2215 and cw2218.
 - Added a check to ensure polling interval cannot be below 250ms.

Changes Since V1:
 - Added a default value for the shunt resistor in the binding
   documentation, and updated the commit description to note that the
   min and max for the battery profile is now per-compatible string.
 - Fixed bugs pointed out by Sashiko bot, and corrected units for
   temp and shunt resistor values.
 - Corrected include pointed out by kernel test robot.
 - Noted in the commit message the patch is based on original work by
   Xu Shengfei at Rockchip. I did not list him as co-developed or
   signed-off since I did not have his permission (yet) to do so,
   but I have his authorship included in the file itself.

Chris Morgan (3):
  dt-bindings: power: cw2015: add cw2215, cw2217, and cw2218
  power: supply: cw2217: Add support for Cellwise cw2217
  arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro

 .../bindings/power/supply/cw2015_battery.yaml |  41 +-
 .../rockchip/rk3576-anbernic-rg-vita-pro.dts  |  20 +-
 drivers/power/supply/Kconfig                  |  11 +
 drivers/power/supply/Makefile                 |   1 +
 drivers/power/supply/cw2217_battery.c         | 863 ++++++++++++++++++
 5 files changed, 930 insertions(+), 6 deletions(-)
 create mode 100644 drivers/power/supply/cw2217_battery.c

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
