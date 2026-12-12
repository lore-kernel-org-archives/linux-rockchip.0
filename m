Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD57E606A329
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 08:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cjA/qxFz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBVyxD6c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vjN2mmcBIfPKss2nTa39AGqgKi0DXupIU2NO5n+Qjco=; b=cjA/qxFzkwOD+ZYXkWjV1ekK5L
	FL4U3ba7mOKLlIm6UWT7J4J6odAkmur0FHZdUENsHq7Dq0quCpgYNlxmZ9WfcbclZ9sH9wEDX5FQh
	PLEdyQV7F/lvHGrnY4At4r8w8bXdQ2Y9CoJ78FoF1QRmpHO1+3VnQWuLE9JvCcvfsmY2ySMqgAlQm
	WLmoeb6BiEIJcAKO5gJ7337bastlJyl5rVmhYVaMSclfJSkO1h1bpDfss9SBzsaFuVakkn5K1BKj1
	FgQffusgvnG/W+7TaWdXfAnfyQwms8jCgELQhv8ZCy77XvwQuKCxGXjSEH0fn+TzWyohUOC/gKLMr
	BWqgWKHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRF-00000002gsB-2xAE;
	Sat, 12 Dec 2026 08:26:41 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRC-00000002grT-1Ld5
	for linux-rockchip@lists.infradead.org;
	Sat, 12 Dec 2026 08:26:39 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so750678a91.0
        for <linux-rockchip@lists.infradead.org>; Sat, 12 Dec 2026 00:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797063997; x=1797668797; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=;
        b=GBVyxD6cqy0dX/Xqo937eHDujrtQmEciSEdnfH9VGdPsuFw4KlmHfBBbKuneqUIFwP
         O7zK+9eg2EKgqIkNgw6ncrwCdj57WQNEtgkGVbuTWfDcxsKSsC/K00faGhK+VaPcGqIM
         R1rmUw9esL2Jjd/cl7d2aWzi3HCXXzILSeSmdxWpY1vH2znwS7ChfPtGuzxhfwrbkorc
         NK/w0p5m/t5KUL4gIGXTfNnV+u2NCV5EKM29VJMZFky4upsOhScS43JSdwfCNDPs+zf9
         7YDltPBeXuxxIdOI5o8THxlvG6UyExlFy3g64Z3xo4p3Q4aTmsY4t7CU77dBBNWbFfcy
         lcBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797063997; x=1797668797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=;
        b=y2A4C1sVySFTHzPQ4F8aTXe0bXAHY90QHqveKK0qKuhfnX5YOX6RAU7wFaMYzl5uHA
         06Dw/XBGDVZnUq95dkSOeqE6DAW7GlmIjueA+C/crBMIk2P8rhCnLdE9CsNN+6HPNYFY
         rQL1xuQ51xHHYNo3BOZff43YS32XTUfKTzSYmjBqCblp/0sl4MG68+liLUzvW/ObQmMC
         gxHI1zC0AYVlFGpObWeKvyWBuOR+NTRCrC3jJCdoFQ81Vsg7ha7I9GDa9vV/a6T/+ek1
         Pj+AduqGz/jNMWFeKjr9IfImCHQ61LAYmepM/0OTniN1/iamNIXtsdBJEz4u5CJwtmDn
         43Mw==
X-Forwarded-Encrypted: i=1; AL+hErFf1vo1l0Z7QyAAidO/0XsA22asgR0MCg9ObY6BVp1jPh0GQIo4+wq7N/Ei65M9ND62OcJMgivkBos8GeP6VA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHxFFaWK5XOypMR04Z1DTU/KmU6vFHgsGVQq9sGdqEsqBwIAgU5
	86BSK0a11vpv6ElouulL+C3z1Z+bRUyPa0zr/e7vimPJk+XeNsnl+OmW
X-Gm-Gg: AZFdTZcK1zdVX+W/WI8mNoa1N6oCz9lvEL/04cGfnGtrTX2ThUPXHgbEGhzoKh0b1zQ
	3kK5n2WcARvojcY36DacqOEyPdks8a4YYilA6mgXvgFUde/h3qqhBnxwOJN1H89hr8az8KX0AIC
	vj1fsXFo1yhf3R3YweFQoePDN4Dvb3wWy5WNFBfddnTx7EZFYJ/ocQYg5pCPdBxkKSBVmrGM0DV
	ot5nj4EgDrSWchw6fyjta8+AotZX2YwW6ojmSIq7s4lw84UlsRD2IeZe5wyOWDyv5qSVmaGU5og
	h2vbU3W8iVBMR6QPXxe+C9Ii7NEyQmynPzoBYn7msrYWDS1hNkOzL3+EJ/NkGFl6SOzU9bpKsjv
	ZTEfDTEdO2iFFmzqkVyLRdXzhJF25+VaNdqSAYCQh1JfM46oAeqqRFG5TrhUpZ5GAAzOcrHirdd
	8TJeu05CTNYn+Zan26uqH1egLmKzKCCVEyykjWwTufWvH8aLmFtLwBzKBKGc6w7DIcTh8vIfpKB
	6NsvTWvdllRioGPoISiXpRvpPBr09AmG3z3864YOeQ8XtsF97gRLcFN2lbB7JvrUu1cqq5dFZ08
	oxmxd77LMyGFaYgdef9nKb9dztHluQauszC7FrKbeF1Jui4vHqOFthXapyZjo4E2GwGOMU2sP0s
	Dfic6wcVwXOfXt21M9YK8f2loo9iWelM3nI7EgCkz
X-Received: by 2002:a17:90a:e7cc:b0:39d:f08e:e6e7 with SMTP id 98e67ed59e1d1-3b8e03f782emr789401a91.9.1797063996926;
        Sat, 12 Dec 2026 00:26:36 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:36 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v5 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sat, 12 Dec 2026 16:26:26 +0800
Message-ID: <20261212082629.81478-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_002638_541000_886A2A2F 
X-CRM114-Status: GOOD (  11.84  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Changes in v5:
- Drop the snps,aal and snps,pbl properties from gmac2io.
Link to v4: https://lore.kernel.org/linux-rockchip/20261209142015.722249-1-jerrysteve1101@gmail.com/

Changes in v4:
- Fix the Acked-by tag of the vendor-prefix patch.
Link to v3: https://lore.kernel.org/linux-rockchip/20261207124838.434594-1-jerrysteve1101@gmail.com/

Changes in v3:
- Use generic node names for the vdd_arm and vdd_logic regulators.
Link to v2: https://lore.kernel.org/linux-rockchip/20261206034545.183825-1-jerrysteve1101@gmail.com/

Changes in v2:
- Add the new DTB to the Rockchip Makefile.
- Add the ethernet0 alias and drop the redundant serial2 alias.
- Use generic node names for the fixed clock and fixed regulators.
- Add vin-supply for vccio_1v8 and vccio_3v3.
- Drop regulator-ramp-delay from vdd_arm and vdd_logic, their settling
  times are already described by regulator-settling-time-up-us.
- Add compatible = "ethernet-phy-id001c.c916" to the PHY node.
Link to v1: https://lore.kernel.org/linux-rockchip/20261205121507.52434-1-jerrysteve1101@gmail.com/

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 256 ++++++++++++++++++
 4 files changed, 264 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
