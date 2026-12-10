Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50AD606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 13:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RJXSqgfk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vV410Czf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vZK/5/C5d/OzJQcomw6K+usnikwU1K2k9Y7e9d3g6Is=; b=RJXSqgfk+qs4RvSjCwVSQnGdA+
	kEt57Vre7tcZxfZmrLoJXcEtuvIUUwfo+ihXggpia7y7FZ2sxpltSdvGaSUL4pZ984ij9p/prHhXU
	N+jstf5KZk5yAxufG5B+NmlFftozfex+f8euQKjz3ihtHlQLapXhjTpvssOkAkoO//ZVRdDzf6o0c
	d07jSPA42FL3awKTcdvrNJ7mdj0PJpsorp99qWCKT4JNq6fMTQI7C6kBogtR3sU4yoiKyZYI1b6NF
	JYh82R7dMgLu+X0xxB4Z5zVnpacKP7sRW5ghKDjoBJnW8d4hpi689WvXQymxi/habbQ74AEOHxIjk
	eIkRUwXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsF-0000000FAZm-2jWF;
	Thu, 10 Dec 2026 13:07:51 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsB-0000000FAWt-3xIk
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 13:07:49 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1748455f8f.0
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 05:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908066; x=1797512866; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=;
        b=vV410CzfjiOhPxkGdT/aSTZuvhO+BilGdMJwUH36otKKc6nWECxbODc1yr8g7d6GaG
         vloD9srBxw2B436xrihumb/gP0/YzOjL3PCZCC9YEA+3aN8TnNSkFBZFOBsfokXfJnVz
         bAOoN+IxPdffr7BYw5abi9wXTpH9Q9LloY+8vtV4aMiywwb+6wYonOExNDG9j4hC4JbT
         E1dBQnZce2b0JEMOxM4aqSKIpFJk1+vMRDJcD2SVHCYlLtCQfmBakRfxTpnEDe8WNcLq
         gomozt+3i8QFNBkXrcYPGBXpNI8OAM78DWgT85TN0D6FnoLA0iRJLCFGm7C0MjnjuF4l
         SkAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908066; x=1797512866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=;
        b=oFgrcHJdibRKpzxlo6AS6f+xhaJy41uDPiJDk+TvLLZo6vHOihEFzTUp34t2ltvFLD
         c/gnqN43m8o5cZtkhaYRXxCZyf9cIvMcihfDSc3aiJAzx/AlgyX6kicvRtOO/Q/KQCow
         Y4b/FkK3Vn4u5xmPxRLgSWwiH04M0E16uF+xirqxIn8AsgiIkBhHuj0gksIHeMCTW9QM
         4PtKxgP3RSBMwrLJIN2O02Flmqhyecqwawmr3hwQurnzoh95InE+Afa6GCd4eAbwMZJR
         Pp0jKV9qgbBdZ1jzJ4PIaVEcF+mhVCImoRxyff4FQ9HOSWaFeeSEKx7/lp1UoysTXdHN
         DSTw==
X-Forwarded-Encrypted: i=1; AL+hErExeMHnA1/g/VoOeQHlhtdmiQEKKeYWNL1AePSlc1qZwMOGkTiGrtRPKsPXSWlGh7tUBC0fghJDSADDk5iRTA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGJz474nBuNZYa71zbM8DvsBRYPzizZDuol3KRVnMJcKJB3sC1l
	vnig+ooTL39Ojuxoj/pJ5iKNeX+vem3xjrytdBVhkziWNKteeo//KHDw
X-Gm-Gg: AZFdTZdtxgw+H+mJ0BpEX/Y98ama+W7XvRE6upBEb1O6J3XCw2W8uDd+XobxZcg0ClZ
	mVrWy1FuFpqWAYVDEtoNBDK/INWUooCp6JGA+R3wmgxmfW1j1zAijjAJuAgn6dybrxVPOYKmq7P
	/b9XgdiEnltnR3S8uhAYr/zS+k+1c0Gdoa144eB/seUZHXaCxr09V5y7gVyZSslTvzEss7ipcbd
	crVnE6rkOTTZlJS6fZiS/z4jQJn7ZcG6+/GWG5INiv7RgAZDSV2o6tQ+a645dz61NgSxoM032pF
	ZB2Ew06sJLlmyBJCK8uuKICtckEjbq7W2jvmEuBdYkbYs+EfVyhZa1x/xUKj2EssGxSSSCAiC84
	zKAr5lgm3SFQlS6IFcm4xRn96aL4/6N44VgrSH56qW4Xgjj3JTrb8MQ19VONFNWMw8vLmo6fzrQ
	yoymlqskgfy3+OM0DYmEU1/1Xi7SEK/n+8UR9J6CKD7BBNs4JHsBMuPngsQKiaYvYjgpsZsEvi/
	o88wuXCMwLKN4zly5Lj7iJAPo+bR85NT+cYeoNvUN+DgMKQ7CokOl1BcJZd/5hq/r/Z4blniydb
	iKZa1ia+QgV8gPZC57RSCYUUnpt/NO0wSCg/DB4HaXb8S2oSSd8=
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr10126759f8f.48.1796908066001;
        Thu, 10 Dec 2026 05:07:46 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13035840f8f.43.2026.12.10.05.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:45 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Thu, 10 Dec 2026 14:07:42 +0100
Message-ID: <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165948.1280063-5-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-5-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050747_996882_84C5CC2B 
X-CRM114-Status: GOOD (  12.71  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 16:59, Weihong Guan wrote:
> +			partition@a40000 {
> +				label = "ubi";
> +				reg = <0x00a40000 0x075c0000>;
> +			};

This partition runs to the end of the flash, and that breaks the
second flashing with the Rockchip USB loader (rkdeveloptool in maskrom
mode). The loader reports a flash of 261120 sectors (rkdeveloptool
rfi), that is 0x7f80000 bytes, so it erases and writes the NAND only up
to there and never touches the last four blocks. Linux UBI uses them,
so after the first boot they hold the EC headers of that image. When a
new image is flashed with the loader, the old headers stay there and
UBI refuses to attach:

  ubi0 error: scan_peb: bad image sequence number 2147434259 in PEB 940, expected 1819784919
  ubi0 error: ubi_attach_mtd_dev: failed to attach mtd4, error -22

rkdeveloptool can't read or write those blocks, because the loader
stops at 261120 sectors. Only its block erase reaches them, and every
flashing tool goes through the same loader, so the partition has to
stop before them.

I end it 1 MiB before the end of the flash, which also keeps the two
blocks that are marked bad on my board out of it:

	reg = <0x00a40000 0x074c0000>;

With that layout (on the kernel command line) the board boots from the
SPI NAND with the root on UBIFS, read and write, over several
reflashes. With that change:

Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
