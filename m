Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA23606A31F
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 07:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HwUR6QeE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx6alRk8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GWCg0F+nxDHMKGVSuW2+Sr7vbPwC1BPbIETnGP3zT7Q=; b=HwUR6QeEH0B6Pi9mC13yKTqzJk
	77zDbUPVb4w8xHL41eI62MsFf/1zzXL8JBgpbMNg5KivFkrDKyC+4WT+5wa9IHAMMAZNsYLqAoIAQ
	xWl85Kr1T0X5yqKigy5SZH7+CzrRqpqu9ZQxLj1pG6ppbXfVeTHfYLvSmZlnthydXQxj7bAhgtsxs
	ZyqDJNIdzwJyJ7zeb/r46JZrqejs/PoyFCoqhQXjcadq79Z6S+EWL5NbZkMT51slVOqkleu66Ixu5
	QJQxXlgfSIwQqEecOovUGRFrcykuc7k2eMzJg2EXyk7B9Owh4zy4U9UifGQKKDdwo12Be+10sJd3+
	UdxYpAiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjX6p-00000000wu7-2sQY;
	Fri, 01 Jan 2027 07:31:31 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjX6n-00000000wtS-1sCH
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 07:31:30 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so4783109a12.1
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 23:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788688; x=1799393488; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AzYc1cb7DgYITMxZ0b+m+fXwgzHzwF/gxwohgPrrC6U=;
        b=hx6alRk89K7TxlayqgFvd9b4ca34Yi9mBYNUllQPDG1LBSA+VruzvKUPx8KG3/GzSk
         VZA5JWRtVT9FAqXQzT6jhZJAlQmimQnoEW1jlawVjChlgjyIVWjmgNiReo5CElk3IA9u
         SV28qVgxijhAExhMP28UZAu6XgU5h1kWD6AibRIsBobY5Jso5XQQtRoyz0LgjLGwZ0M6
         xRUVtrcTPpmUkjpXkKKHiFcddfPMSDw01eF7aAOGubeitfh6OAPHjpQtVf9pvmMADLYa
         xub7OQIZLG+IdMVZz3PpYUu6QBS1+vZ32W3jwW464avTEhSIQGg3p6kXiatjdnnMjvy0
         SiKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788688; x=1799393488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzYc1cb7DgYITMxZ0b+m+fXwgzHzwF/gxwohgPrrC6U=;
        b=WliOtJ3IfsfObKMNgmnu3TwU9It8+9jrKNqhNwHq3LFA76/FGMoPggBNPO7H/8whIo
         8DPlKUD6r5/MugXaTVOGd80fdv2cpEgoKb39QM9JCdFEnBfqHz56lF3fvEeOAmpuYHjw
         yRtTCI93ovYKEWKEGl+76wPnYlX9pb13EhT+8TUkons8lZJryxdcF3aLtwT4DiQSmsTj
         9NbvQNBdxuL829fRtrdx41YyM1maH9/NDfSm8oXKi1dLSzCOWldrxgmGBUDz6hvbYwEW
         Qc3/QKmZlYjYpLzLge8yoQ5xAR2p2SeldkkJ30oUWwz503CQ9G+B45zNqmbasR8QmycN
         hYXA==
X-Forwarded-Encrypted: i=1; AL+hErE64qosqDN4wRX1woqchb2TYs4OEtdNQDZFekL5W0yopehyHjJ8l6V4VjJifnKlPV7pPZVKLeLHvYGybu7+hA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHR7Qb/+bG/7fk222T2JQf04MLQ+i8k9wFSuFDAMYSWWJEWH0VC
	Nee1UmYgIkUBFOr9WsdvN5tmn6TEYOg/3UxI8N/XLIa8pF8wTVyvO8yj
X-Gm-Gg: AZFdTZc6+hzj9xIFP1MoJjBD2NIsG2C5FEjWMBZ5y6pU787wHyRM+fqqIJuBKazORVF
	/MUsdloBOhCRGiksiCxlGSds6Zc+GHld1+fkofuV0BNKWwF9L2uy1B3JuPT5TPsb4RMONfkkSqs
	5T7JIL49TSsbnTY/dtTN4ELKvmRfcWpgxMcZ3fOMc3W4axOyr3n/PSCE7B3wb1IHomA1REH8TbK
	cUN+QzLiqrEcvI8AahvHAUMDXujyt34v8HhUntmpWvLBlU7PJF1JSDXi5EfkJQ5HCz120cfNsxu
	/ePJIvDZ+KZW/Py/SCi9q3vLp12MMojwF/sTbxPLn6mdH1L5Iu6FBXUzjKzgiB555nVilG4gp1S
	nW+AaBFoPlOtHTDyCNwufer+SMDQoaLe/iJbMteMokQDeetVQLy03w/jWdjsFFePPDGptn6yGoG
	3JzIR+DwskPMF6MumId1vE+rq1F9G6c4UozZHNoyZ4ACtx615j1om1Iqr3gGs1m1R9V87D+7eOd
	sFN1dRFi5RG2sAYW5efR/4qrw9CZ+DbYvzXiLa+frBDeg2BJT4r4+gqd14V3yPjWaHdsBp1mJcE
	+gtylWZ5FjwSz84pOahjnon0WIvGvagjMOQdrjaEmzpMDYuJodifTG4I96YoUknolYnUFgoeOjP
	npHWQeg==
X-Received: by 2002:a05:6a20:7343:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-430dce390f0mr27448609637.30.1798788688137;
        Thu, 31 Dec 2026 23:31:28 -0800 (PST)
Received: from DESKTOP-IMM9V9V.tail754a39.ts.net ([183.234.199.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm13244522a12.26.2026.12.31.23.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:31:27 -0800 (PST)
From: Yutao Zheng <its.ithaix@gmail.com>
X-Google-Original-From: Yutao Zheng <its.IthaiX@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	John Clark <inindev@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Yutao Zheng <its.IthaiX@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: Fix SD supplies on NanoPi M5
Date: Fri,  1 Jan 2027 15:31:14 +0800
Message-ID: <20270101073114.362096-1-its.IthaiX@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_233129_477252_120C128E 
X-CRM114-Status: GOOD (  11.72  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The microSD card slot is powered by the GPIO-controlled vcc3v3_sd_s0 rail
(MICROSD1 pin 4, VDD, switched via Q5620 from vcc_3v3_s3), while the
SoC's VCCIO1 domain for SDMMC0 (pin 2A8, VCCIO1_VCC) is supplied by
RK806S-5 PLDO5 (vccio_sd_s0, pin 65), which can switch between 1.8 V
and 3.3 V.

The controller node currently uses the unswitched vcc_3v3_s3 as vmmc
and the fixed 3.3 V card rail as vqmmc. This prevents the MMC core from
switching signalling voltage for UHS-I cards: on a NanoPi M5 with an
SDR104 card, the kernel logs "Skipping voltage switch" and falls back
to high-speed mode at 50 MHz (3.30 V).

Connect vmmc-supply to vcc3v3_sd_s0 and vqmmc-supply to vccio_sd_s0 as
wired in the NanoPi M5 LP4X 2411 schematic (pages 8, 14 and 16). With
this change, the card trains in UHS-I SDR104 mode at 198 MHz (1.80 V).

Fixes: 96cbdfdd3ac2 ("arm64: dts: rockchip: Add FriendlyElec NanoPi M5 support")
Assisted-by: Codex:GPT-6
Signed-off-by: Yutao Zheng <its.IthaiX@gmail.com>
---
Tested on NanoPi M5 via temporary kexec using the same pure-mainline
7.4.0+ Image built from 84298131257d (parent 4282ca8931bb), changing
only these two supply properties in the DTB.

Before (4282ca8931bb DTB):
  dmesg:
    [    6.496954] mmc0: Skipping voltage switch
    [    6.960394] mmc_host mmc0: Bus speed = 50000000Hz (req 50000000Hz, actual 50000000HZ div = 0)
    [    6.960578] mmc0: new high speed SDXC card at address aaaa
  /sys/kernel/debug/mmc0/ios:
    actual clock:   50000000 Hz
    timing spec:    2 (sd high-speed)
    signal voltage: 0 (3.30 V)
  /sys/kernel/debug/regulator/regulator_summary:
    vcc_3v3_s3 -> 2a310000.mmc-vmmc (3300mV)
    vcc3v3_sd_s0 -> 2a310000.mmc-vqmmc (3300mV)
    vccio_sd_s0: 3000mV (0 consumers)

After (84298131257d DTB):
  dmesg:
    [    2.394210] mmc_host mmc0: Bus speed = 198000000Hz (req 200000000Hz, actual 198000000HZ div = 0)
    [    2.434864] dwmmc_rockchip 2a310000.mmc: Successfully tuned phase to 78
    [    2.434874] mmc0: new UHS-I speed SDR104 SDXC card at address aaaa
  /sys/kernel/debug/mmc0/ios:
    actual clock:   198000000 Hz
    timing spec:    6 (sd uhs SDR104)
    signal voltage: 1 (1.80 V)
  /sys/kernel/debug/regulator/regulator_summary:
    vcc3v3_sd_s0 -> 2a310000.mmc-vmmc (3300mV)
    vccio_sd_s0 -> 2a310000.mmc-vqmmc (1800mV)

Three 16 MiB write/fsync/reread SHA256 checks passed on /dev/mmcblk0p9
in both boots (tainted=0). Signal voltages are from kernel debugfs, not
an external meter. W=1 build of rk3576-nanopi-m5.dtb had no warnings.

 arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts b/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts
index c6474b5b955a..9496c9bc19d4 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts
@@ -964,8 +964,8 @@ &sdmmc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sdmmc0_clk>, <&sdmmc0_cmd>, <&sdmmc0_det>, <&sdmmc0_bus4>;
 	sd-uhs-sdr104;
-	vmmc-supply = <&vcc_3v3_s3>;
-	vqmmc-supply = <&vcc3v3_sd_s0>;
+	vmmc-supply = <&vcc3v3_sd_s0>;
+	vqmmc-supply = <&vccio_sd_s0>;
 	status = "okay";
 };
 
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
