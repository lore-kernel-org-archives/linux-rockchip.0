Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED86606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 11:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aOrYqrUn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzlNmmVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IGAwBrH9xKm/S3GL7nMZB/BVHyTJeI/e4ygDsQHHmqU=; b=aOrYqrUns2W7RJWxHLTzJ90/Ph
	wx8PHqICzRxYkcbvE2YVOcM2C8eGdwdt8tXMndwG7QREqM+/4TfLH9FGK7eI6sYuJA+nu//2v1lTo
	hSZ9GU5sn+Jz2pVyRPzqBKm4gh8t9FtnrCe803SjgBIDS+1Z5HrTseAPiG/rYp1zdGMRH23SrNHaE
	N4L1tI27etAF95gYhDPloAUyTHoO7RfuDmYjA6FtSs5rXHukSyd/j07RD944LsymSAvkyVsNyJMNq
	ydBaSdeAyuAyQqdEIjthpljAfZd2UmRqupAMnegah80am1OGXADTID7axxjSBm7UDGPMp1RGFnRgs
	tmzRBRxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gj-000000025PM-2gXO;
	Mon, 28 Dec 2026 11:14:49 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gg-000000025Nu-0lyV
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 11:14:49 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso1311779a91.3
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 03:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456485; x=1799061285; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p1ci/0lIgmBmsiCJCwyz6PnmgkyYtlUQkwE5aJ4McDE=;
        b=JzlNmmVrT6Qx9d9+KmCfvgjOEbYqk1fErtWicZRS2ZfXe7x3tQr4hSWn4b2c0MuPUt
         FJAaouhJeQMbTTpLIZbqUPrLBCjadQuZfs4aaWoh0kwTspty8hLQNYzq1XM9lY7XloDP
         LaeeG2CaduCZW6nyppUcyjN3iPplOj1MjKvrgAveKv8pkcQWFb+QVp1XOR+42qBCqWvq
         1lZ4I0CKbqjb3EI14qMij+tX2v2qvLJVZ2XgeeCL7Kyzwj404l/ilnRw7APTrcK2j2fs
         NkBbeoHyIH5hGNlJrLHyRAWern2xS/69UqZcRkPqgNkbnzB7hEUFkFW3qjmcoi56UoK3
         BNhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456485; x=1799061285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p1ci/0lIgmBmsiCJCwyz6PnmgkyYtlUQkwE5aJ4McDE=;
        b=gb97EeXn7lumvlp+GnOaMs7WVxPO6gdMe0YXN9a1vat7J9SFUG1dGck1QBBprPJ2Pw
         eWWA7JS/5W5cNEA9FznPz0u1kA3THOhT48w2cS7QgyeVKzVpWTrMVhW7rZ1DGHwbDEN5
         xfEkObPqQGnWf38HdX3uhzohl6oU0E2hLoaDP00lx7bhfqzxrG/xB96kovPDe6sF01am
         Z6DSLWElA9ZsdxTFn8xRHzuz9jkb6d3/6Eb54GGEuTApwqyOmzdbJ75FJ3UENt+Cilkh
         l0H6FU7QWwr8lo+00MLayi+KMftDLqA0b/tMbQsH553X4syekSakP8cUdHzdzWWvRtFh
         mIzg==
X-Forwarded-Encrypted: i=1; AL+hErGmBXpNQiM7L7A9rIU2nBLvVcJ0djz+/OB4ihJ3nf4WhMDuysCCy4KPRXULsHS7RBfledLxtE6puyjHCtk+1Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uHeUx1ulcJXExW3wouuedwrcXCOH7fK2SggJICc90BC+V6fW3gv
	6UYARElT+CQh/Px6qIGWvgDwiDTDDpeKcZxW74t1CDniJqBDSsdvzl38
X-Gm-Gg: AZFdTZcdhHB9Z9tnKoTIG6QaGUu2vvu/Rsie3rRBBgJ91AEv+qVjAC52SFpzFliIQYd
	V86/ojth3I1KG/E7qIGUrq67U/Rp8JTGYj04zEPweK9uFRcoeeyc7GUMwB9DrsE6GaywNgjLfxU
	TZaP6oKh6jcfJvOmRrI3W8S5sIsREmTmCaQuuqFhHdO4g4zUvOwo9WEoREx/cBKmaQ7KWUsmKVB
	Uij45qxJTPdGNiJY6RtGZ8m6iLclPoa80d5KLA2L1rO/6YRzYSlInzSzwuOhkWrIUEKTZBHAE+s
	n0BEzCwT+0/UKPOHdMnGTla0lxipYi+Qhu2s+tc2MQt6pw1MkCnoShaedXEYSvh2DIsvs48PMTJ
	kq+unlyN+P3v6YJJw8ttQk9CsySTNIwOXrpqjqAUp7wGagGnuipq9WS1g2BemUdtjXnQCEsyem4
	tcLetjQDbP7J6w6Rn3kE7oSkdZeVKbPfHpaH7/po4xw51PuTftSf79gCnAUQmbhlNW+Bip3Gxy1
	qfj+M8BdUZrmWPHditHtGbgTVYSNRJPwp7ncezwRMQxSxJKtBveWWkMBniniAlwk4TUdXr5Q7Iu
	5IIxrkDhaoLMorJLg3IKfP/RbY1BYX3jEKXmYqlyz0wObke6W2nHLv1qJqAH2ocsa9wEKBCJ8iq
	2o5xucyyQH6jmmXanT64jYHLl2uz+yayd8N4D8/WnQ/9QakLXU2OuREIzqW481NnARw==
X-Received: by 2002:a17:90b:4a47:b0:3bb:fd09:9f0b with SMTP id 98e67ed59e1d1-3bbfd09a268mr10750178a91.57.1798456484857;
        Mon, 28 Dec 2026 03:14:44 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:44 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM clock management
Date: Mon, 28 Dec 2026 18:14:23 +0700
Message-ID: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031446_225817_A58CDD44 
X-CRM114-Status: UNSURE (   7.24  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series moves hclk management to runtime PM so it can be disabled
while the device is suspended, reducing power consumption. It also
fixes a few issues in the error paths.

Compile-tested only.

Link v1: 
https://lore.kernel.org/all/20261223053905.184995-1-phucduc.bui@gmail.com/
Changes since v1: 
 - Set the regmap to cache-only mode in probe()

Link v2: 
https://lore.kernel.org/all/20261223125105.4862-1-phucduc.bui@gmail.com/
Changes since v2: 
 - Add Heiko Stuebner's Reviewed-by tag.
 - Add a blank line between the two clk_prepare_enable() calls.

Best regards,
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe
    failure
  ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

 sound/soc/rockchip/rockchip_i2s.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
