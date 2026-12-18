Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7ACB606A32F
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 19:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S2UFT8ND;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=N4dvMSuk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RzD8NhbS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K65zIIx7zxm4EW4PRY3Z5DLcF4wXxCDl3Hb+UcHbYMg=; b=S2UFT8ND+dW6q5iEV9/oPtCAdo
	gcDOzV5mFzbwoUV/dr24jCBubSGszEKyz6i85vSI70YAYdbdZruot0/qhStxjBzLo3S9tm8wOEkOp
	a8LSw5sTbkdt0XDlk5ggtcbhx1MY1FOm+9ukQRuiEDwKN0CiXEFjIWKwG+Wk80n61dBrLh/9b/Jx9
	hm1XtaYc3/APZSIS4HKONY90Q4BVGkDTrnOQ0KWRIFOy84tyNuTBtPI/4NcZEiAzPey1zwm3a27jF
	8Jqk4ngZJNeURsoVymHxLlTVbBmF41z0Qsbt82c/ZR/LaAaENklamcYeko/oDcZMsx/jrxe1vyOXa
	aG4/gZlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedI3-00000003UGM-1L7b;
	Fri, 18 Dec 2026 19:06:51 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGr-00000003TJI-1lqn
	for linux-rockchip@bombadil.infradead.org;
	Fri, 18 Dec 2026 19:05:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=; b=N4dvMSukEJhYAc1o7VSYzlGDgu
	zIeLNRmKjSG0dXRyrzWgxhnGeGMJwoZs9vxEfPDhgJfjQcn65Il9yty7Kf3t7La0S7qPaZzkibSJv
	E6IdP6/a+IiP8nBsaFkXH3KdNR++WefSTDUp02/0CuNFNiaserltyjMFadkTMoZDbDL8WDvCLm6CL
	rtvE9V2JWbGdr1+78fS/Z2LMkk90Gceuih5AAbN2kvj55m/EBCYD+832bvBtjjv9aUXdVueErSHjg
	AdwspaKLdlMmAPs48v7+VZ6zPas4AUmGqzOjl9wdt/UwB3G5VSybudM/TAGz/ZWRcVvB6qper7fmv
	ePJ9JS8Q==;
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGn-00000008wID-11du
	for linux-rockchip@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:36 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1846686f8f.2
        for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 11:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620732; x=1798225532; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=;
        b=RzD8NhbS/ZMerjrvlHp2E21otaUd1/Zxa1nz7MeUFX0wqp0xvmHFGEblVZAk/+k8JJ
         mx2wTyBSl/11hNbzqq3UXr0a+9IiGOprs7r0IDcZZGHlWvbv6EmuDWsln0iBcXhV3Dvh
         /ccZTJNu0jqcLOsyt4oc3tx7wO0cSczFbJV001kbMCc8eBHnzg2cDJLpfSmsB2h7TMHg
         KFhnebEsVAnLd8+SBk4UNzdNrlDz4n7pHq8icDN/ThRWsZzzRD+c8RovzyKEAwaxDpDd
         aDJRr5zLQDyMOIhqqr0l1EB1fQvxDhgOr7rdhrePuxFxxZ9t7WFUvLfyFU1OgR0So/kK
         ENMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620732; x=1798225532;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=;
        b=Winpmh9GLcJ+fVrX18X2FbkPZ/TvekN+IihdLmYe2d4pfQ9FR8ro9WwCbaTEMLBHNY
         oG7dzm/x8DhwUfiz6c2IzacJ1WCMQHjKyRhgK6rxqSSPcW4gSCU55CYhuK/hzYRfmWto
         QhGCyYSBmKKgrpqclZI2V6GzmNS0C1xYEKHXKXlgBXaFlUIGRM6vhG7PQ6t9xLXW1cCF
         QvwS7/Ieq6cOkvTNfE814xgsQj5TtHGn3BfczXAKQDa5Mk73IuJKdPMH4zh7shnT3lIt
         ZcnTkJUPyZOCqt24TUnRaz5HoElt42XDAdoLiWusn1fvDj4xEhPb+V6lxuDZIpjyZuud
         RHxQ==
X-Forwarded-Encrypted: i=1; AL+hErFnPeSeJLbxJaTia998U0DTvn62j3ZOmc/N28QgBzKqRbZNLAssoHMzCEC1BNaw2PFjjkkc9ymvOGRfzrJcCQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHHTMZ3vGRhlEhOi1klAEpOeIFVRnFvRz/ygK3Qlvob7D2tVx1d
	1QYXoLCFXII9igtMyRi5f0xh5wZkM8wu3708TEP8GkS30j03MI7LaY+ccGE/DPuCWnc=
X-Gm-Gg: AZFdTZduZ+v1ZTymBryNPDT+jMG47IacI1IP2Lmn/r2A2xB4ZQgW7JMGuoW843FdzOC
	G9kZ7WjxgNrU5UrobKZTCKuTAmtCuFYFzobRl3h6wMZbwBdWTcgIWIhB31X0KsbvD/sx2FcfBJ+
	v76R86ryDWzgC7sZJKipAh//TcLdXMD6WqhV7Fp6aBO+2jxVs2CpWBIDY4d6qAP/7qcEjj2kEr2
	h5EQRPhp+cCZIEmA9WReg1Gbd7G2vOAllJ6LxhW238JMaWdSndNuiHSppapDs5p/7X9Oo43l6op
	Ft40URzOOLudc/NZGA5bIJJcjcREeM8xQsr+dLZOgIno05xxrSZ8M4hqxYUm3ZfeLgiOIT2Ztza
	BIq9PgkGdr42DmEPNKsfuG/zwNrQQtahCXUwgOQdW+ZHH6Wc9aGE1DmxTRzLWvou2HcCKy2iRCx
	Vf9EBzmLhVul78JvOw0XZ82CZl8EyhhUxsbsJF9W6I7AFVaThzg03DgHbl94e2qQ3EKklq8dDMd
	+zElLRD/Zf/xMfCIOmCFM/BBMMZXVAVtc9VoEpFXHi1x8SiLTgNjdq9pP2CT0PUGTbtkIUDnIk3
	42sfQ1Adai/aZGhD/nfugC8Yw2BPeMs60fPElBa6l1Sh7mcNSFXM//aOArCZ4XSNN7as02lEml9
	DpaJdC5+0/1pN6O4=
X-Received: by 2002:a05:6000:4545:b0:48e:412:3813 with SMTP id ffacd0b85a97d-4ec1df53f8fmr8627355f8f.20.1797620731845;
        Fri, 18 Dec 2026 11:05:31 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm23469479f8f.39.2026.12.18.11.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:31 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:15 +0100
Subject: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2326; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=yBVJujqMS0npfA6ycbE4Jyb9JSZLdp4C16ddfSKQdgI=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza9Xir1ffqlytszZnqaLy8tPlBpIBdeEqi1dnPv75
 Ptk7aptHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhIgQcjw5IsvUpJ+YlWhusL
 bHW+MZ+oDqqWKDMvu9NpzcS0yLPWiuG/O0NZRPHCJs3Pn9gT2KflLN+Sk/akKOzIinnBzDo7vr3
 gAwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190533_241483_054078AB 
X-CRM114-Status: GOOD (  12.95  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The framework handles a clock that has CLK_SET_RATE_PARENT and no
determine_rate() as a pass-through clock: it sends rate requests to the
parent without change. This is correct only if the clock runs at the
rate of its parent. A clock with recalc_rate() does not guarantee this.

Give a warning when such a clock is registered, and add the rule to the
documentation. The framework still registers the clock for now.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 Documentation/driver-api/clk.rst | 7 +++++++
 drivers/clk/clk.c                | 5 +++++
 2 files changed, 12 insertions(+)

diff --git a/Documentation/driver-api/clk.rst b/Documentation/driver-api/clk.rst
index 294ead519bbf..f7d21b1296da 100644
--- a/Documentation/driver-api/clk.rst
+++ b/Documentation/driver-api/clk.rst
@@ -199,6 +199,13 @@ optional or must be evaluated on a case-by-case basis.
    |.init           |      |             |               |             |      |
    +----------------+------+-------------+---------------+-------------+------+
 
+A clock without ``.recalc_rate`` runs at the rate of its parent, and a
+rate request made to it is passed unchanged to the parent if the clock
+has ``CLK_SET_RATE_PARENT``.  A clock that implements ``.recalc_rate``
+may run at another rate, so it must also implement ``.determine_rate``
+to use ``CLK_SET_RATE_PARENT``: only that callback can tell which parent
+rate gives the rate asked for.
+
 Finally, register your clock at run-time with a hardware-specific
 registration function.  This function simply populates struct clk_foo's
 data and then passes the common struct clk parameters to the framework
diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index e33f99c29f9b..e21057e036d2 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4094,6 +4094,11 @@ static int __clk_core_init(struct clk_core *core)
 		goto out;
 	}
 
+	if (core->ops->recalc_rate && !core->ops->determine_rate &&
+	    (core->flags & CLK_SET_RATE_PARENT))
+		pr_warn("%s: %s must implement .determine_rate to use CLK_SET_RATE_PARENT with .recalc_rate\n",
+			__func__, core->name);
+
 	if (core->ops->set_parent && !core->ops->get_parent) {
 		pr_err("%s: %s must implement .get_parent & .set_parent\n",
 		       __func__, core->name);

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
