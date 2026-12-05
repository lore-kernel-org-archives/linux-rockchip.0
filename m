Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17512606A333
	for <linux-rockchip@archiver.kernel.org>; Sat,  5 Dec 2026 08:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OfBpxeIc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF7u61hp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KxPn98M1kjpbmt00PJyGnXMoQq0xWkJpA0J8qqMZF5c=; b=OfBpxeIckJ8RDKRdvw5+zeVgH4
	ySYMwWQ2RnOwttuMzM6Wo6pze9+3B8XcHi6iXYD0dCvlMa9ZU0C0l5fIrDxDqIFxPkMYjIFkWRa0q
	aQB8cXU+yxBui675Q6LfXCDas/YllKfZYiWxcj1wuiJz5BeD/Q37WHeDcHTXWpJkeS//S0Hi0BXyr
	oc+eaXTkeC2fF5cTsSADsfrdmDWtwBvmM1uXIipt9/hoJ7EuqLa7s4lTqwPhpbWefJYvKZ90Vr8P5
	fu+nkhfd2733lZeQyVkRuJwMlkE+Nd4ap8Pl4JBxz4bW3Wf4kuVU3PTnJV8b9Ftu05CYLrjyBtA2b
	paYKtREQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZl19-0000000293w-1uM2;
	Sat, 05 Dec 2026 08:21:15 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZl16-0000000291z-0Qfm
	for linux-rockchip@lists.infradead.org;
	Sat, 05 Dec 2026 08:21:13 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-385d8a00598so2398100eec.1
        for <linux-rockchip@lists.infradead.org>; Sat, 05 Dec 2026 00:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458870; x=1797063670; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
        b=DF7u61hpjJDguT24WXdiGoH3ObSRfEbEw12F4D+btGssMZDUKuIki/JrNmzB48Mcjv
         5CfhivROUFok5tY0g4GIIJEGfbCz7FYWycIMnu0VrqR6m5Y0s/ETc7i3yb2gnScmvnUX
         mqSrk3lNOsrNQqQik58ZfPFR3GwlFrtzBU4xEosmmcS+rdbQIW8EG5i26TF+OPWWIyqR
         Uf/kDEo3amac1yM4Rv7iN/LS+WiEUZyk5PlGZNFbTRAuqLzWUMFcET6M8ZIRpZrsrl/H
         4wLahoca/pmoUWufg1LiWocv8jNH/s+uNTtlriZ3VLvosK3aE3LQh4nOvy/RVf7cyLnB
         H//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458870; x=1797063670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
        b=JLtn0IAq7YIax+rFlOfijrU3dhPgGJcoZ5V+sMj95RU43J7G6JWsq2Foxx5uyYJWJf
         UbPt1quFBSNQN6ZxcX6VRUJM2wGBlOaxUxYAUJxdP+aTLS+7FGIV/rSNpn/IKXxQwWFv
         RfW64PxvARDcmscJoDU9bWgmkL4YyuE7aJrOIFQD6JjTcAG8sfl9/1nZy+5fjRZ9QVty
         KJtzwXsGCNL7z4wnAhREuR30jyhV7VXxkdf67Zb7PWWeB8J4Lix8vMYg1f0Dvsm0tZfe
         Gu4A/MQZ+SEASrAv/J+TNdbQyjHEq89X0Yvie37oJXjG3T3PeV5YtZjw9TrVgoVLmwPH
         c1+Q==
X-Forwarded-Encrypted: i=1; AL+hErGDM3s265mFjEfgNBL0Kw1RHaxUAdJyzPo88eDCeK8JzEMBO2Yw2IebFoqxaQEdorBSJpFsWY9GNAxJlVHGAA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEtf53tMYos02oW4tDeNjIzEUjLysXOOaXhRS6QgQW/085Sb1ri
	zX6zhO1HsGyjVqBjQM5eML+/TqSvwwEeOTkC6MQTVxBx9m7TVpZmgbr3
X-Gm-Gg: AZFdTZeRbBM5zsdNXWEEyC31umdRh/E8zEiduK1b6g0RJWaXflgI6Sk/gMMYiFHMdFo
	UveKb/yzKLr6V+Xd7O5P5xZ+LIvVUZe78xfKY0AzskMC249ig/DQwFziHv5NSaaqudDQxMzlPR7
	Q7dUv9duTBwPlhXaUzsr1h62vpdAaAN7R4WiqwqeKPX0GWirCMJxbaKQQVmCUGZNLP1f9XKrEoT
	EBGFjBnhCIrjqDewKO/5zaV25latHdTmt3/+uLsv69pWZdlN+P9p74I79/rye/QakzPt9+ILo61
	e51fzo0Guo6xaIuyh1SM+IG8rugcUSyfp+OyXZMVVBuJU6b/ZeDNz1LYDkFj1Ws30Z4ikwHQ+Y5
	B/fKMjT6gZAkFSIexPQuHCOxA/HevkStMlVOdjKODJpVebbAsolh/6cNJewur6DbglAVuaqV+A+
	engggo3dGVW4GDNRgH99xbGrk7V2ZLlXESFRIzJhPF9yEzeu6nY7n3d3NvRA7iOqfjQuIBrv8pv
	VBU/n7abs+n/uaKFmSd2BNhFjuu3m6WMlwEHLF62/H22bSBomx1xzF7AKSXpjXD4lwrOsVbd/2e
	dX5vGYa7esi8o+1s8vOt2xm+kkO1+uw/lgkuev5gBjeb9J4CFusd8Ad6kejOkSOvXO4=
X-Received: by 2002:a05:7301:5f8a:b0:387:4e3b:1f69 with SMTP id 5a478bee46e88-38752139c13mr5683608eec.14.1796458869570;
        Sat, 05 Dec 2026 00:21:09 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm22511426eec.7.2026.12.05.00.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:09 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: rockchip: Skip PLL lock wait when GRF regmap is unavailable
Date: Sat,  5 Dec 2026 00:21:07 -0800
Message-Id: <20261205082107.2597142-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251172@kernel.org>
References: <20261205064016.2525825-1-praneethb2002@gmail.com> <sashiko-outbox-251172@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_002112_138142_5683664C 
X-CRM114-Status: UNSURE (   8.52  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 06:58:51 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can returning 0 immediately here let downstream consumers run on an
> unlocked PLL?

Yes. Please do not apply this version. Without the GRF there is no way
to see the lock bit, so v2 does not let Linux gate these PLLs at all.
It adds rk3066 PLL ops with only .recalc_rate and .is_enabled and uses
them when the GRF is missing. The PLL then stays as the bootloader left
it. I did not use a fixed delay, since I could not find a lock time to
base it on.

v2 also fixes the comment above rockchip_pll_wait_lock(), cites
9be83448951a in Fixes, names rockchip_rk3066_pll_enable() and says that
rockchip,grf is optional in the bindings.

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
