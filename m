Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BD2606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mPdYfHbd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=klDNEdbL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlVuKXyq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RxA7ogfSvKFjdwPiJrIsDCcaUYiJjn4c5GENcGKl9Lo=; b=mPdYfHbdF6sSjdo5d7lvec7sgo
	11ods7mg3F4rgL+Jx0tvMQ8wOPaNbuhWj0TZLMvAFSAtXW2TzhsO9tlPXPUqr2AQUpgHzOLkrd7xK
	MFv8NEqzJVImF6qJtGrMMHNXVBeLPnb81oYggjBok0ZMwYKl5RacqYaSokX4vxY61B54v8NmWgSKk
	81IVjczcN3r+HwtXvXoFMOwAtMieT1wbup0OSfAxyKl1onEdoCP7U0NDg1se9ykT9XPQakKkyrc6S
	5nN4yfHA+BRKOhB4EGMJWSlosoaisTAphoaDUpTszoZomu5YsHGFRMwBc83ryLKgomc6hu5L7Garo
	bJw9fBhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpQ-0000000DNf0-19Dv;
	Wed, 23 Dec 2026 12:52:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpH-0000000DNZN-3qjP
	for linux-rockchip@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:52:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=pGbtpo2lFfUfNPkKgHVhs38UDL+zLJMVHKam8yBkoug=; b=klDNEdbL1hRWPM0W7ltzbEjXXa
	Rc0YJu+sGM5B+6nCup91PgafXx67B3f46Y9+lJh5MUXYNMVrlrbSXP5ic85PnfIJdsksWwD03x59d
	m6slGCibIq6fM/IY3TZS3jNQVSQzthB+iT2yMnL3vXpr3ieDDAn0WDne5xjteKgix4WpVWdt5jlOV
	n+C2d8gC8LKCQuhbWzzbDdXSH+VV8X6jMXsCaX6pVwnXucSAWvNLDz7Bw0HEECdjIYC3SVPVwQ6s1
	FdjHcaIwaFvGuywEVuP6CHhMb3D0nuq4ZgIWwlx3Y0rFp2FYHAf5TlT/we1eko0jo5N6tYWHtKX/C
	9jm09UhA==;
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpE-0000000CEwt-0T9Q
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 12:52:14 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso671584a12.3
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 04:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030330; x=1798635130; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGbtpo2lFfUfNPkKgHVhs38UDL+zLJMVHKam8yBkoug=;
        b=qlVuKXyqWtchnk9TFKX+upaosXzMSb2YvVCAsVONBg6udqbnJEIlhSH78w4lsHtgdX
         5YCLBHGL4LngdDmZaGxcXHd2FEJrTJCgUL3ebNO1/tWGZ9tOXUQYEnYkUbNQsF2uJiL7
         eRMiElmQ20DEiegV0KZO36uxwxowM1gFg0JX6CEPrhYwHO47/fG2wRClw4QFJQKUbH5W
         O5v9uB14nXJ/Kq+oFpEzeTwO1OiNyL0WmARy0JyBu1tIETAVvGyhRU0wxGeIGS/1oOjK
         Q1iWWMoyF8oHpecu7nl2kXPd/LvnsU6pSSqyxJGEXR3fd6xfB4Ag39e20xLjdT9suK63
         rS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030330; x=1798635130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGbtpo2lFfUfNPkKgHVhs38UDL+zLJMVHKam8yBkoug=;
        b=jeBKqhtPTUybK6cUkEzLpGzLGJZRbwkYdupYelVqyyxRztDonME4GINJshDmPpqoUE
         QtWB6HZfYgS7MUsCIz1Sz6I9RBXfdnbjYNBo7aPbivzSRsSpu0ZnMVRQznc42WYAPPvu
         1En+LGG46tLwvvZ26UJkq32YLHm2q78ciClarNtfANAa4fuPnz7jwAO1QC6r1R+Qd4nC
         TnL6BWLa5NXXSeRNHCm/EqzoUTikgRFmJz1Zgpc8687XPkrYYQRKsboEzarbos2OsNOY
         EpolK129vEc1MQezD2UhkpuJ85OcXQSAk7G1vrITYOrWSLTvpB12ZKdIfQGYFwjz/shn
         fT4w==
X-Forwarded-Encrypted: i=1; AL+hErFjeQYNhbsfc68VkmzwPJHqdvh6AlEalZR9uTTK/3qUJ0Jp23Zc212bzfKhWBo0wgzghOKd3sx8N9sH33yg2w==@lists.infradead.org
X-Gm-Message-State: AB4q+uGQkmI3TwwCOMUSNR0wvI7pGl422n5K+gO/wJbQg7ty9Jlzq8CN
	gpnvo64Ps86xB92QIMiY4asanMbtqexSHsATfyChkp8wSjCNHMwRgxGc
X-Gm-Gg: AZFdTZerehYdRAMDrQ0OtPAEsH+Byqlq8sBbXg9lvjNDySzCqHfnyvmv8ITpSJkOGnP
	q0YY/hbj4H3a5Il96N78cavgsOKmLqzaKuSZe2xeNFXe/phdbJva7TAlHSZTdJg9AYH9dl7hkDk
	NVr0IlVtJfVJ8cGoY7iQGAMxsL3SPrE0+yc/r1oqttc43fdiM8iDM+Ym7Ma6WMI3bB2P1sH9nE3
	yWxKRmf9NIfh5gpktN/5ufO+KvwFF7jCzgD7ZFDHpxXOPutlfLD6g9xc/W+NP0xp2z8b3wzV7uu
	iCKzC7UdqA9CvnC46vPrRfNumb90IOetvl8td2rH+1LDae1s4CQYYS2r4eCdq1ErALUDED5jZez
	A9thGlfY0IxmfA05Hm9YGYNNyRVQwk6qsYanyohBKFNjsvywRGx1X1APF8m02GDRCWjqFC7IlpT
	N42GKBc34KIbvwT1fvSX3ELaDUVtLqLGeSXmauwkcEnbUNCGhNcp1b5+etQAwmCOSBCxHfXppgp
	nK6etQWqBlX9DbdxUegwLfFntDBNPlw1FILpgM/nHJo8RKqvTDABauVZoAfpyIrnrcbBTRq7Tpp
	gZfaHJlSxC1wxxw+a/tHQImdc5FWSHyDogHYvTZvVKqDFZxyQxBOlchpn36R6ff24aNQzGB/cx9
	POL1i3uDn0ENmCaQSMwi1eDt47ALqlLLk2UcWlrP2kYpYm0Ahwog3ciqqG4mL69/OXY658DuM2P
	zRm9oi7SNut3Qn+2QJ4sE4X84SPg==
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3bbbb4a1550mr4105885a91.13.1798030329788;
        Wed, 23 Dec 2026 04:52:09 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm18758346a91.17.2026.12.23.04.52.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:52:09 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: rockchip: i2s-tdm: Manage hclk with runtime PM
Date: Wed, 23 Dec 2026 19:51:59 +0700
Message-Id: <20261223125201.4888-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_125213_041931_6D00E005 
X-CRM114-Status: UNSURE (   6.10  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series fixes regcache handling on resume failure and improves
runtime PM handling during probe by replacing manual clock management
with runtime PM.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: rockchip: i2s-tdm: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: i2s-tdm: Let runtime PM manage clocks

 sound/soc/rockchip/rockchip_i2s_tdm.c | 72 ++++++++++++---------------
 1 file changed, 33 insertions(+), 39 deletions(-)

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
