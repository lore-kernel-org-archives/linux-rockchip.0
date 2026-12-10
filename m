Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABD9606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jRzkqxME;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsuW+SDk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cIwqp97Rzcd7K0+PhuUNaGH5/88i/FcVzx1gCLRwemU=; b=jRzkqxMEREooo/BK8m2jnmtBIo
	HGEyU+Lq+YKn5bJxBSuOfDIeMo5P2z5i8Ubp9XbH0DGIZ3jTVQ2lc3Y1HlmprIydKhDYbiV9F2Dx3
	mwv+o3X2B2IFIv1EuUWudUHwBgw926EwHucrwf0SGDlzo4wrOp+JmVZdWIFgzQ9COFt1zV4G+Zm99
	rvOqSvOGchuCaHQarMlQuQQOZNpEaEd/8LhlQpZs3pQNqcJlwysqsrBUs/I/tZfMfHMnCrdbIK1Rk
	E13lWwrAXR6Pt4asjOCUUJr0sFg9ILKlzimfE6InOS3B/Y42hCm2k+55KWAbZtr5xdsW1U1fazu02
	0sTthdiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdss-0000000FAvA-0YLF;
	Thu, 10 Dec 2026 13:08:30 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsp-0000000FAr9-0QFl
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 13:08:29 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so17458755e9.2
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 05:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908104; x=1797512904; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=;
        b=AsuW+SDkaiTo++oHdnZkJ2smkCRCTJnNgUKpJUxCI/5Q14/1XzWu3Y671+vevTmDdV
         PkWtmqnguoboFtUc2JWS2A6OTXCSY9HfSmHz1c6L8Iiyy1VZ54jzpWw8TlcCEZoHnkSD
         KkDi9OGLbaDXRMQ/Euv+CjzDkRKsPpu/xDOWpirBWidF4vrsb9e7W7r2/5e+NbMGqklN
         HmllztJPf1hUo/KgUIItjpWI8W/ajWIFlTjalJsyb1cl6HO5PFIqgiiqmDjD4/bMYfgl
         Usi/vLyxYZCwOgZozi5ZFHDLgIpc5BYy3ERZqMNgtrZiau0FqZQidGF/6GRx03nO9Q7P
         oJVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908104; x=1797512904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=;
        b=YO4D9oy2fDk94mf2D12gjSa1Vt3F/X8thDV+i+3PpqjvGgH/Ytby8il+2qF+lK2ZnM
         /4DMEHwQLAxgTj7rXfeO3D8RRZva6Vl5RoQysM9bpcOKrrbRSjpGbktvdrTAVj70QJN4
         BzIWfRlCGkS4Du67TKd50H2PlJeRwd+2CpKViyNXPwy8EdyPqss+XC0Jdaf1wbwlxIRm
         a6narzHG2Jzoz9WOEFN97tLePkSUPnmdBdrlDIArxObU6drUEnTiSnBHCz9jvcShSodA
         flJbaO1Rmf9aDlc5TyyS/whvi4djv9SZQb4R9h0Dfz7TGsUT/xlven1AkSotVT1uEx6N
         kUVA==
X-Forwarded-Encrypted: i=1; AL+hErFImB3d4Ju3LseKE3uv5C+IGO4JvJIYp4n4x0xsc3wui70gC4yVviAgMlMI3hWQbtiPZttyZwOrozg4rxj0Pg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/XW8MtYrAKFgH5E7UhnOtVedsr9/WonUOHaEEQI1dbChJYqWei
	sog7brnzPg0MeCTSSs+5xlTkkBDWWqfCN2rQjRY5EFi6IxbDKMuMe2G+
X-Gm-Gg: AZFdTZd5N9xOHcpBfQ3iUfhvhqS2S6eDpIK7jAtgf9m0A5T/x3MtcEGUXacnLEbDH22
	AuamCi22N+KlsQ/2y1tCE6127cDEichpvWPmF0bwcG/7mNloMVwU0RvO38tUEooNhQGiFSpCuxd
	msIOZsmu1JwtimuZqKROWUxcXTNM0ROiVtvKEFMCy+JKcNik+v/jKoP+9m16N4hH4C+jPyXed6Q
	8b647PWcmyUPlEIER5axdxaROqBHUAnZ+EaPhEgiTo2WDWNNc0Uoe0FpggnFDhMbBsFSuUzL3Za
	kYMEXTDTMQkKuRn8lyvYbV5kmEWz2LTI4dgjsbs3QXWR4dAkTCF7JNK2Dk9n0HsqGpTaKtxGVgo
	KWqWtigcf4VHnaw20kLQ0/5engwH2K5HM1vB7+duvbSAbc4kyDDdbRVxjceTDvRcPkY6lzaFIOT
	F3GmhkaYmF9if+XjFw9PUFhsSnSqilBqmVlMOz1GqVQpm6NA+fBtSM692IgM770pXHGx/pw6Lh4
	BeKAK06TGUnFgFBdqkl+CwHzcDF5XBf27CbVoxSrMJRyQA08ZBZnPBbrMg6ohRKto5b4D5v6b68
	bIyzODl0df6mwo86aP4u/oGJ0zJzXmw6O4Wa1YpZaCR+0AAiFd4=
X-Received: by 2002:a05:600c:800e:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc0ed31000mr116421155e9.28.1796908104294;
        Thu, 10 Dec 2026 05:08:24 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:23 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/2] ARM: dts: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:19 +0100
Message-ID: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050827_401538_C8A60206 
X-CRM114-Status: GOOD (  10.48  )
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

This series adds the Luckfox Pico Mini A, the Pico Mini B without the
SPI NAND. It boots from the microSD card.

It applies on top of v4 of the RV1106/RV1103 series from Weihong Guan
[1], which adds the SoC devicetree and the Pico Mini B. The binding
patch turns the Pico Mini B entry of that series into an enum of the
two boards.

Tested on v7.4-rc6 with that series, on a Pico Mini B with an erased SPI
NAND: the board boots from the microSD card with the root filesystem on
ext4, read and write. dt_binding_check and dtbs_check with W=1 are
clean.

[1] https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com

Angelo Compagnucci (2):
  dt-bindings: arm: rockchip: Add Luckfox Pico Mini A
  ARM: dts: rockchip: Add Luckfox Pico Mini A

 .../devicetree/bindings/arm/rockchip.yaml     |  6 ++-
 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-a.dts   | 44 +++++++++++++++++++
 3 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
