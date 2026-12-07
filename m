Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A5E606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 17:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tJKhlw7H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjgrs3GZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/GH3l2pZbli/S8FTp4EKeq5G9YQHY+cp+v8qqrynCdQ=; b=tJKhlw7Hbgszit+ztSsoGbKJXD
	EB/8KbZA3jWJ4aSpE1YtgE/gpao6FKM8LQpcLrl4cm9Bw9M61oT1Ky3SIsY7yzOVAwtGbD+SrNSpT
	Jj6mE9Z9E+K8SInpQTxI5vY2NOKaDisHuLIaWasHp+l4lqFs+porUJ/iYBj5WupWUPw1D8Lf35iSp
	+KWPO27IQgXC22kQ6ZsesOx4PlnsSNepiXqZhZwsa6YO3G4PZ3fWRVmKiTQL6Z6J2xDvmXhAnYCAg
	sefFdeFgfO0jVhSKap8gNhXMy6du4TBYK07n8eit7opwtGAoYWTo0PdZ+YnXN0gei0RJlBEON8bFQ
	Lnfrj0CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacsm-00000006m6p-3Khx;
	Mon, 07 Dec 2026 17:52:12 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacsj-00000006m4V-2Klq
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 17:52:11 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-843cf077f10so5250860a34.1
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 09:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665928; x=1797270728; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmMbAru76i3/EAV08D1zHQqIy9AdABlMufjy77cw/JQ=;
        b=Jjgrs3GZxxnQWLzXONUHtqkYFN4Ulaha7/KWRAbl1BCvkrBK+bxp1tMGDGfByat/eF
         201FHHMfOTUodN016ad6+mKjuoch8zAZLj6ziTYUhSZWKLwtRT3U3DI+mitevwP0qBOq
         KO7/dTsjDFOfgnru0l0ag7OJ9qJF23ihPcoSDy8b9WgvysT8vyWtKIS6CNiorT/EzEQ4
         t23LUjViS3c9VMr6xWtq9XqTbQt2CqPKNBWAJiJGoKOafJZYuqtsVrA42/eL+QuSGreJ
         zsQZiEkEJ5MLlT8ne5Dc4jVdgGJJqYooz6tPBsdP9EPLFz6U6f3TZ5hWWP0Yo0E2YToz
         FDXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665928; x=1797270728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmMbAru76i3/EAV08D1zHQqIy9AdABlMufjy77cw/JQ=;
        b=EMnvHiAdqA0PFYo/r/ap6pLpoEgI4UIWbgpYmEjHqGDgFS0pQzguKZuHIEFDhLl05W
         QbG4HZwlTPxzwqkAYWAMvcO0sX0fYiUg0HlSl+THg1hOKvLiAi9kXlFfRwA98+3tm1dm
         VqqLFUPGlk55sHIf990pZu5xCYpb17FXGUzf5RvIcJjJgQwDBS6eu587SYhjgJ74UbVk
         6bcIicWla1dmmMoHCctSL42V3z2djrCdWq4qrtE97W5f+MUJvd2vcBeZSRx5oqHSZFG7
         RGDUYNQUdc+wxTamA77UOe0PaaAYipgqWeAvUc2rjv69pJUpxpA7uhgPea2Xk18aD3nf
         hEfw==
X-Gm-Message-State: APuU4Z/Csv9Hpf3Sa0a6tPQkVhmxafIBVwZuoOlFFkt4I5kqqErtNemB
	1tLdaeQsGSf3uXtsWEo5BocUGBX39eSxcuzmA3/TzAB5weohmDn/Ocvq4qEB7g==
X-Gm-Gg: AZFdTZconIINo5jp91Z1oPPAFaOFFbaJr6W8V1V81JCP6wg+2kbY6ieF8QyE5JZVs//
	abM/sxbc24EqnYg17n0cSjb3x2ZK8JQVMuAZtAuGjuNx7rjRiQvmFaGjyzGlwUztSnosXFmqsNC
	K+6zjPCXOro91GQOCGsZcsu1JnfjPpOHADimn0HevCirDIuovka7gwhStjidZmsxbCT9M3X/Jd3
	kuAzSi0jZ1vTOyfKERlQEWSpKqJlcBkpgdFfMyCrcsYzWFL+XxRMRzYI6KOupN4gdH5vgzIrjvs
	/aWLlOHxQjlYlc7qGgXA8ttVjh+UWqb/LQgJjtI9MTenI7rqx60VnjvMbqnjcfQF+S3U8Pgt2o6
	FkOOYBqsA4kaWCpCxaKP/ahn3jMS/Mywa9pE7oFPKfQxxFNl+X6cZMo9DvAhzHOMhdBKqimyFdU
	7p+/lhcfH/LNRGOA8yFXWHbPODSBdmOdUrNTYXlL9HxFljk/ByAN88e+YYpV99bpR8R3SiaQceQ
	h5EbrWkt8R1Sh916OlGT3xbjLnLTpzPqOdvKFuNHEWmoWV/8UcNWj7aXIIDgWRztRzRNq1p659+
	OCrVcUzUuW0eJ6jjCEFMe+06hmoLog==
X-Received: by 2002:a05:6830:44ab:b0:862:c9e8:576e with SMTP id 46e09a7af769-863f89dda0bmr10968796a34.21.1796665928087;
        Mon, 07 Dec 2026 09:52:08 -0800 (PST)
Received: from neuromancer ([75.28.21.198])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11215911a34.18.2026.12.07.09.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:07 -0800 (PST)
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
Subject: [PATCH V6 3/3] arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro
Date: Mon,  7 Dec 2026 11:52:02 -0600
Message-ID: <20261207175202.3423121-4-macroalpha82@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175202.3423121-1-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095210_086197_4560AF1E 
X-CRM114-Status: UNSURE (   9.41  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Morgan <macromorgan@hotmail.com>

Add support for the Cellwise cw2217 battery gauge to the Anbernic
Vita-Pro.

Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
---
 .../rockchip/rk3576-anbernic-rg-vita-pro.dts  | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts b/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts
index e66803b5399c..d4abd497f355 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts
@@ -954,7 +954,25 @@ hym8563: rtc@51 {
 		wakeup-source;
 	};
 
-	/* cellwise,cw221X battery manager at 0x64 */
+	cw2217: fuel-gauge@64 {
+		compatible = "cellwise,cw2217";
+		reg = <0x64>;
+		cellwise,battery-profile = /bits/ 8 <
+			0x5a 0x00 0x00 0x00 0x00 0x00 0x00 0x00
+			0xab 0xb5 0xae 0xc0 0xa9 0xa4 0xcf 0xaf
+			0x96 0xff 0xff 0xd7 0x9a 0x83 0x70 0x69
+			0x65 0x65 0x65 0xb8 0x81 0xd9 0xaf 0xd9
+			0xd2 0xce 0xcd 0xcb 0xca 0xc7 0xc8 0xc5
+			0xc2 0xba 0xa8 0x96 0x8a 0x85 0x7d 0x7a
+			0x7f 0x88 0x92 0x93 0x94 0xd3 0xff 0x5f
+			0x20 0x00 0xab 0x10 0x00 0x91 0x68 0x00
+			0x00 0x00 0x64 0x3c 0xa0 0x89 0x00 0x00
+			0x00 0x00 0x00 0x00 0x00 0x00 0x00 0xb2
+		>;
+		monitored-battery = <&battery>;
+		power-supplies = <&sgm41542>;
+		shunt-resistor-micro-ohms = <2000>;
+	};
 };
 
 &mipidcphy {
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
