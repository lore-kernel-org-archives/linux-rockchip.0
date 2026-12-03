Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD9E606A322
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 17:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3C24hKMo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omev7rfi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uBUinkYYojI2I5Fx2R7j1iNtA4wTbJ4WKbMidDvkpXM=; b=3C24hKMoukurRCR8JoU/nu+12V
	aNRZnTKOOmxFkreTizozdB9lgRpBFPUPDoB7zxQ5Czxejve4wXGP6AzezxwSGkp9BWjF3QdGZmL1Q
	UhO8sQw+n0T/jODWOJPz2D4731+PS5rU+qbxb90I7I83ZR0G8hYA6tFfmRcqNhODlk7QigUkbnFOI
	Qt4JlLJFGLQSickh3rapIYfBD3bv2FxdTCvACwmaIxk9ZFC5gbLHY0Xgtj4estIHCAp2w5BEeu3fy
	nNNdLVhspmQYyHlo2gqaaWuvg8krIBlbxCIocLqKMl9UKgzgQOda5bTg55VCC11X0W6Ss+/BcAtsu
	xjCXrJpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAd0-0000000FSGL-3nSa;
	Thu, 03 Dec 2026 17:29:54 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAcu-0000000FSEw-0ats
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 17:29:53 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f07a960666so1161275ad.1
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 09:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318984; x=1796923784; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NpTaSepXGDe6PW8eVUP0hIUnGK0mdwjSTjlfTuXDxEI=;
        b=omev7rfi2wgb3ZzRq9NgeWsTl3FQagTeV+vVc/orOBXKv0TlQ/ckXBihmVdSOunrdn
         NrFE5SiLrzGzrUF4J5CYFMC9YlvG6MNLmfFEbfi2G6kxqdmFsBDNhTuMUnzmpKz8I64m
         qxIVJYFyB4btMFNOO4of/OFsIiCADcrVo12Umss77U3TW515FREmx9oJ8ASQOnXuqQ/I
         aplmQwwoFSpVfNbt0zBznCBjIs3ynXh3YBlRbzB1yEH1eND+ZKF4OlkETsnvAulvV77l
         b1sQl4lrT2KztLtoDZYtYBruaKmUHwmdVoV4hVFkcIEhtsSzF+0Sc2wytu0pnN5OsLZr
         T0iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318984; x=1796923784;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NpTaSepXGDe6PW8eVUP0hIUnGK0mdwjSTjlfTuXDxEI=;
        b=bYcdhq32XbzvEI761x6mQ5YgpqXNRHAQZWpSEYzAL0XuE+pjhVcV6S4QE1uf9mStr8
         Gx+yU7+vwLdG3kmIovWtSvfTEMhZT4zvXp4SLHsmsNTWsPDiUG14ra/yWkaEgDYQqzMG
         J2a0oHyqksppI7LaoElFbADFyMdasZgC+ajsIocxFI85J+C40izN1OE+uGJjDolYNt/b
         1o9JjCuPb36JJL17/P7Qc4aIboKODDqMKYNzC6KwLySzitUie4vyO1Viu5wJURhxTYgO
         1bvGCeRgdAOepkTWoOX5Og/E5ZZKRPLUV7163hN1piqcpAoBMYf/7j462aFhcAbl8xy5
         Fv1Q==
X-Forwarded-Encrypted: i=1; AL+hErE1LJkAgwCiJuLkywNXS+jmcwMfOAP8LGAZY1UD9XrV8/9rV0KTkC3axWXbXYHSJ76iPysyt31l6rzrz0Deqg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9aHfJYUiPYjZ4eeL/+l9Q2tMyxqoxLyTN2PH6Z9+ZpAxKAHmPw
	CeMNil/GpsL70UswDBG5YGHN4+7dPRcB+9RgUA7xTvTg5IY5MahmLbk=
X-Gm-Gg: AZFdTZdh+lStN0L5B5dPpeSdG4oHP3ry9EhCkO+sVy/8jdysenn1G+mwPg/xuFetBu/
	7YXVcSCWEZAbzEsx+zECZ1W3ALP5H2bbwzlL5KTWTssQnXX0LZye/30qu1Ff4eosv8b0NyGWDOb
	Ap9xt4w1CAUkJmB/Owq/J76RdE7biOb4aKpaH1oXYbyzIrt7wEtwf7kKF2CJpkOdHqLaOEBw+qG
	iM+dVIq6K1VyBqh/TsIL/piauugGL3w1Hy3XgEXLTGrfdTiafHD3tFQOEOZ03tyls4nPYHeRbK7
	11XQL1KAl+93kPTZArGqQieOlt+FtOpsWCDuFo7kkIbTtt8gQ6SL0AC6PQUc39FnJP0SRIBGwAO
	UuhbGsIpqa7bAn3kxq1Lb0s2Uu3idPZsjNLzcBDeF9/Z0g5BnmnBxqbdiUfNTBuqol1Qm3wI/2f
	xbp/WoL54ODHt5B/do4xPB/ov48eKyMEQE1h8wIh5Fa7RDeATVhhQ9ZXghUrujR9i43b3b4ahbU
	iphCivUBgW7jvpGcyJlyTCG9z1JCF0lD3/iI/+EN/k/HfQbWxvgcFp21wzNM4x5bBclBKJun5Q7
	A+zSRgbi4LbwZ3A5msG4n/QLS1JIVfBtZz/FWbi3IA==
X-Received: by 2002:a17:903:32c3:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f065762a04mr508391665ad.19.1796318983870;
        Thu, 03 Dec 2026 09:29:43 -0800 (PST)
Received: from CONGTHANH ([2405:4802:703:8c30:8dda:609b:7346:d02d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f42sm225040105ad.25.2026.12.03.09.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:29:42 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev
Cc: Heiko Stuebner <heiko@sntech.de>,
	Peter Geis <pgwipeout@gmail.com>,
	Quentin Schulz <quentin.schulz@cherry.de>,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] mfd: rk8xx-core: Leave a warm restart to the next handler
Date: Fri,  4 Dec 2026 00:29:34 +0700
Message-ID: <20261203172934.130136-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_092948_903870_B1B18AC9 
X-CRM114-Status: GOOD (  24.10  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RK809 and RK817 the restart handler sets DEV_RST, which restarts the
PMIC. It is registered at SYS_OFF_PRIO_HIGH, ahead of the PSCI handler
(priority 129), and it runs whatever the reboot mode is.

On an RK3566 board with an RK809 this loses the log of a panic. After a
restart through this handler, by reboot or by SysRq b, /sys/fs/pstore
was empty, while the vendor kernel of the board, which restarts through
the firmware, kept its console log in the same ramoops region. Asking
for a warm restart after a panic with reboot=panic_warm does not change
that, as the handler does not look at the reboot mode.

Return NOTIFY_DONE for REBOOT_WARM, so that the next handler restarts
the system. The default mode, cold, and the other modes still restart
the PMIC.

The PMIC restart came with commit 56f216d8efbc ("mfd: rk808: Add reboot
support to rk808.c"), whose submission noted that psci-reset was not
reliable on RK356x at the time. This change keeps the PMIC as the
default and only leaves it when a warm restart is asked for.

Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
I used Claude to investigate the issue and draft the patch and commit
message, and Codex to review the patch.

RFC: Peter, Lee, should the driver leave a warm restart to the next
handler, given that on some boards the PMIC may be the only reliable
way to restart? The v3 notes of 56f216d8efbc said psci-reset on rk356x
was not reliable until the rk356x TF-A source was released. I have not
yet tried a warm restart on mainline TF-A: v2.16 implements SYSTEM_RESET
on rk3568 (CRU global soft reset) but not SYSTEM_RESET2, so a warm
request ends up as SYSTEM_RESET there.

REBOOT_SOFT, which the PSCI handler also turns into a warm reset when
SYSTEM_RESET2 is there, still goes through the PMIC here: only the mode
I tested changes.

Tested on v6.18.48 on an RK3566 board with an RK809, vendor BL31 v1.44,
PSCI 1.1, with an earlier version of this patch that also left
REBOOT_SOFT to the next handler (the cold and warm paths are the same
as here):

- reboot=panic_warm panic=10, panic with SysRq c, 18 times: the board
  came back 18/18. In the second run of 8, the next boot had the panic
  record (dmesg-ramoops-0) and console-ramoops-0 in pstore, 8/8. In the
  first run of 10, a bug in our userspace copy script lost the copies,
  so that run counts only for coming back.
- plain reboot (mode cold), 3 times: the board came back 3/3 and pstore
  was empty, as before.

Not measured: rail voltages, including the levels the regulators keep
across a warm restart, and which PSCI call the firmware received.
This exact version is build-tested only (arm64, W=1). It differs from
the version tested above only in no longer leaving REBOOT_SOFT to the
next handler and in the comment, so the warm and cold paths are the
ones tested.

 drivers/mfd/rk8xx-core.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed6..c070d3337 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -716,6 +716,16 @@ static int rk808_restart(struct sys_off_data *data)
 	unsigned int reg, bit;
 	int ret;
 
+	/*
+	 * Restarting the PMIC is not a warm restart. A warm restart is asked
+	 * for to keep the memory content, for example the log of a panic in
+	 * a ramoops region with reboot=panic_warm, so leave it to the next
+	 * handler, such as the firmware's system reset. Every other mode
+	 * still restarts the PMIC.
+	 */
+	if (data->mode == REBOOT_WARM)
+		return NOTIFY_DONE;
+
 	switch (rk808->variant) {
 	case RK809_ID:
 	case RK817_ID:

base-commit: 93360adf279353f5518e4afdc79a67c256dd352a
-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
