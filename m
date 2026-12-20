Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C09606A335
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 15:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EqHpiCeP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CY1qx030
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=s5X5Qi8WrgS3NzwMK1YKv+66IU368nQiRYINf59iGsU=; b=EqHpiCePZnUvHi1CC2/1iaqPYK
	AKue64C/Fo04pk2zox3jIcKR3nzwYXrZuziE3wovj73TpcXiAX7gbEH0Hp64QPVxu43rsFoMiFcNx
	Ujbh5wOKNuuHqcvgx/EWSqQicXas1LweKxWR19euviDMJP/aZtVtX9kuLyH47obL2ylGQ/02oulkt
	VPvkZxPcRH2RVzwoq8NaBkdkSMQrkdTgm4z/fd+loLZafzEcDW+0WASQg3vQIbf04lyHE2Hlrj51H
	u7OKUs6vHK9AtaCInyM3rNkKvihb4q3pD90Yk6g0qAgB4kMlRdXCx4tnzDQZFLKns93/26i1Hvs5s
	7NJJEtYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2E-00000006Tff-1w40;
	Sun, 20 Dec 2026 15:41:18 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2B-00000006TdL-0juu
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 15:41:16 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-3869f03af6aso2559256eec.1
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 07:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781274; x=1798386074; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=;
        b=CY1qx0305rjRgLZiTE1ogBpdNEEecA2sJ1RKYd1u9oyFBrYxajO3rTHUQKT/3TwNf7
         msrub0WHkXqYrwID+aQcKgC2zOBIaT5tZjffgz+3/strlPjh+UmQeeeXMpNuFLHHaEep
         aNJJmk3ggFInuD4yrr4F4mZNy+gu3yerfERlavVvgVDCvtltFrzwn0yArxvngL3P4Xdp
         hbQm0BYKbwlDAEhWbqPXWKRq8BixN2HuDcYtabEBSITkFDsPnkRDzNrMJRgcI26rlY7M
         edRsjNZ3yWPYAXxo82dwEYJ7UluH3rHXyY8/dkQwrC0q3jUhXe9mNuMoik2ep5TJSk1u
         +RYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781274; x=1798386074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=;
        b=x9a/6+gU3idZx0A1wYTKPKBjtIXJVVKQgCpmbgIId5BzoR7ljxGWMSEuL9M/QPSZle
         1/2ifuPqTeMjUikFw0GIziBNLML94OB8UfsVFMukweIoPO76Ic9H2Q09Z2NF/AMzTw32
         ku4HMm0SroLEyuyXBdUxb8T1k4WmrcyeUs0HV2PHfqBy0fpl/qe7rBJFlXzH/8piQ9DP
         yZGyflkzwjsNdmUiDpXezgVxM4AohPR6IrExDr3B4bbyB3A84OZW1GDEtc7BDbSAB+ej
         eKlqzTAHKWsbW/5eA7S3Relb5vnKVWE1kvBdmy70ByDJzWdqW4raoFwrC4rzhTeIJ+oH
         fJjg==
X-Forwarded-Encrypted: i=1; AL+hErHr8tB1vnldYtlS/epEmNpLGnax8uXODve6A+LEv1H1IexpoZZzNjrBkggHUXlqsMtNv7fBMT+0+z7AKXj1+w==@lists.infradead.org
X-Gm-Message-State: AB4q+uFGQoPl+T1YIIdzxc6uNToVrLAOccdNgzH7yVSvRyxc4ZYu2EC4
	vZ1Z1YYbaBKXQYn2f8U3LCdAnALIyJeTDzlFPL61Mb6UhfM7oflC8k1M
X-Gm-Gg: AZFdTZff7+i6ENixh23Co3H4pgQTbBmSs/h1BC0VVDGdrTyy6xldNzj+vYLc/tI1JlN
	Xz68XIr+nDMXY+eygKVvKnlmlboLySW60ty5x11NxTDL6NZY16p24X4WWbXM9X/YRrlTXfFrDS+
	ZR62WMNE0UqbtqLq0944QHk/i2nN9N2rxjLpd+fr5BbEaLk4aAncZLhvcP8A45O4mBHArpSMp92
	JH/2xjwWnO3uj8e3ZWzZDBhlIMMUYUcer38t/0CpQVbAnvc5oVF20yaSsTvbMYYF6wosJ9egOyL
	uHGXw8A6pDFNt/pMAXKPUdln3qnoAZ6Y/yj85rNYyassutEY1FrGeLGqOfnyFuAuFVsfnnqNLUI
	fJXSE95HLsFTiC3mvK12c3+9Gk57Iz6s569PwDNIs3tw950ZLMwI+xZm+NJxwW9t3rvUrUdjoc3
	FDx1uDZ3PQtSKrUqGwQFyi5Z2o9EFZGIL1Og8vBZdQXknKAb33whWOz1BN1Myb7a+IQGhmtPOQi
	9xf/hYFxLITXRcA7rWhLa9qGVORFles297ZtPVuOPx8YGig4CSeMg2Wq/9XcEU1vxsv+bVp7cIb
	tziGvALMnPlhveCbDAoUCGJuaOee/t+2WGqXNFv72GT/EWtRNIlDQsiAKq37kNjUYmH+X1bDMSO
	ECOGQ6RGfc+WWgcrZ1pnh
X-Received: by 2002:a05:7300:6c9f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a9a07c7bbmr8095879eec.4.1797781274115;
        Sun, 20 Dec 2026 07:41:14 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:13 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/4] Add support for the Rockchip RV1106 and RV1103
Date: Sun, 20 Dec 2026 15:40:51 +0000
Message-ID: <20261220154055.2545623-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_074115_216562_43D401A2 
X-CRM114-Status: GOOD (  15.06  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the devicetree support for the Rockchip RV1106, a
Cortex-A7 SoC aimed at IP cameras, its RV1103 package variant, and the
Luckfox Pico Mini B, a small RV1103 board. It carries on Simon Glass's
series, with his authorship.

Changes in v5, rebased on v7.4-rc7:
- Patch 1: drop Vladislav's Tested-by, which was not given for this
  patch (Krzysztof)
- Patch 2: map 0x200 bytes for the SARADC, as the vendor dtsi does:
  its registers reach 0x127 (Sashiko)
- Patch 4: end the ubi partition at 0x7f00000, 1 MiB before the end
  of the flash. Rockchip's USB loader reaches only the first 261120
  sectors (0x7f80000), so a reflash through it never rewrote the last
  blocks, and UBI refused the stale headers left there (Angelo [2]).
  Through the same loader a Luckfox Pico Plus also reports 261120
  sectors, and reads past them return 0xff (writes not tried)
- Angelo's Tested-by, both given on v4 with v7.4-rc6 and his U-Boot
  RFC: on patch 2 [3] (a Mini B from its SPI NAND with the root on
  UBIFS, and the same board as a Pico Mini A from a microSD card with
  ext4; the Mini B leaves the SARADC disabled), and on patch 4 [2]
  with this partition layout, passed as mtdparts on the kernel
  command line, over several reflashes

Tested here, on v7.4-rc6: patch 2's SARADC node on a Luckfox Pico
Ultra W (RV1106G3; its board dts is not in this series). The driver
probes with the 0x200 mapping, both channels read (channel 0 at 1023
with the board's key released), and adc-keys registers on it. Nothing
else changed in content since v4, whose tests on the Mini B [1] stand.
dt_binding_check (grf, arm/rockchip) and dtbs_check with W=1 are
clean on v7.4-rc7.

I used an AI coding assistant (Claude) for the review follow-up, the
checks and these mails; I reviewed the result. The Ultra W test is
mine, the partition test Angelo's.

Angelo's Pico Mini A binding and dts [4] go on top of this series.

[1] https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com
[2] https://lore.kernel.org/r/20261210130742.2028484-2-angelo.compagnucci@gmail.com
[3] https://lore.kernel.org/r/20261210130742.2028484-1-angelo.compagnucci@gmail.com
[4] https://lore.kernel.org/r/20261210130821.2029783-1-angelo.compagnucci@gmail.com

Simon Glass (4):
  dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
  ARM: dts: rockchip: Add support for RV1106 and RV1103
  dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
  ARM: dts: rockchip: Add Luckfox Pico Mini B

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../devicetree/bindings/soc/rockchip/grf.yaml |    6 +
 arch/arm/boot/dts/rockchip/Makefile           |    1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   |   89 ++
 arch/arm/boot/dts/rockchip/rv1103.dtsi        |   16 +
 .../arm/boot/dts/rockchip/rv1106-pinctrl.dtsi | 1398 +++++++++++++++++
 arch/arm/boot/dts/rockchip/rv1106.dtsi        |  339 ++++
 7 files changed, 1854 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106-pinctrl.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106.dtsi


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
