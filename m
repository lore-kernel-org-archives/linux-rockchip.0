Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31FA606A325
	for <linux-rockchip@archiver.kernel.org>; Sat, 28 Nov 2026 20:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LkUFRMwg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I49sPc8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mSK/Fm+GorwyKYeRURkiq8L55WJ0TDt9chmKIr5etSo=; b=LkUFRMwgVzfne4lHjD2fi+DQq6
	ldKvn1hcXch1/uipYm++M6MXSTzEUcJaOg4tGKHUwp6CB17VqYjVgoFmcgyx9ywUzdLOo5lx7l2qh
	/byPHBhGbO54PL78+eQexuqHoV5a2QrkIVcPBZVHFE8AKHiSEst4nB6QPb1XFFOF6P201hQkPetPQ
	lLrafcAZyd1GKtjF0yD2Kc9CWxn/9cVyWC9KedN/jSMfBzL8IFuwEO/uzjfwXvUePJPZoEWccxVp+
	phq/dcr9hywYQHEx5DgBEEk8LsgUSjP4WxbsdmWro9GhAjpIbjJfy/tXhcRypP0WG4jVuZTV8NizN
	gCz35Xbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPLL-00000001BLt-3ud9;
	Sat, 28 Nov 2026 20:48:23 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPLJ-00000001BLH-32Ag
	for linux-rockchip@lists.infradead.org;
	Sat, 28 Nov 2026 20:48:23 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-9496317b730so1060043685a.1
        for <linux-rockchip@lists.infradead.org>; Sat, 28 Nov 2026 12:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898900; x=1796503700; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q47aRM2QNGqkFqQBA85EIO0RPyTAnys38T1MItbpufI=;
        b=I49sPc8kHqFPzVR+fRz7QFmgboChkzQpet/HRUvFI5DOse37HyJnsHS6UvY+RbUiMw
         et8Y6efUDcVcsjjbZXPBFb20DqgVn101EyzkIyJCgGqzwa6Yp6XT3esRcjlHP0LBE9b2
         zJpBhWsXCveKrxmir64BvT7u7u2+c9tDvMKfLEebVQmUxlY+SwbCpEfAWma3Nhtprx4V
         ze7mGHWRLDDT5dQ4oJ2yGf79XB+6Z2TQVyDsNDHbvrkx3LctqOG0+qgTpq1iVBhKASzQ
         1r8A5t4q4L60awayv3f9gkNhy+jwuXHTRldmdwngQ0wSHTjGz6h5nY2CY81sHfHTgIw2
         YdIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898900; x=1796503700;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q47aRM2QNGqkFqQBA85EIO0RPyTAnys38T1MItbpufI=;
        b=XQnx/Lnu1NNfDmPCpOZcDrPgkUzFSbU/AjDDLKMOj/vcHMuKJa6G/86DzzNf6c5QJL
         ayTySYdUlT+x+USPAf9KIp6pOqgpcgXnVO2VvRSTCONwTpfQtEc+wFE4Esxe+9CtLSf+
         D5ZOarT4ZbA1qbMhBHYuKT+ItcH1tPjv0IYjV4ijuQh1B2/b95+OsFWzSMSPUQknGZz6
         q/RWOsuvF9nIVuIrerY98lqquWRr+RUPQIndnjtnoiouC2kdAXyTmvwmQ5mU/8Hs1X7S
         Ub7Pa0mYVGG8ORS3ticYSuPpUcvlkQfWpsPCnnkjRxcixbUHk4itSS0oVY7pDQJkJYAB
         sk5g==
X-Forwarded-Encrypted: i=1; AL+hErHQTJolk2KiBXakWmYeXgNMH2pshEFuLxz7X4M5+DRmzSblhYvYItwU1JQaWlz9JDi96CJ3iX0wT/kA+1dWCw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9lzMz6lTmaf7Oj93sMOyiHhK7/vOZjr8PhpVM6CZ3FGSd0GNIs
	ojBU4C2wKtb5o9S3AmF9cinF4bkBRazKXtB3qpovUBHbhvSE1cH5hS3o
X-Gm-Gg: AZFdTZfcQBq6unaBVq13i0O91aggVg1XvOqytGEL2dXzNFv1ihp2zzhDkpPCDK8IgIm
	gqIeIIxfe7gdWrWDMrr6ZsT9iAMiSJjR+mFl/hBfMU2kuDXjDb5iTiK+bOfzr+h6UGJ4PjEBVVQ
	n+gV45hOV9SG03eKXvfhc43RJNcU7DW1Bz3dmW7Ouz6gLjWLc7GG4XFhxpDWk2GoZ+bZjwLRJGX
	j8kAqAxkdY+TtAnhVRzmMwOg80mA2hRG6YMV6HuLh8uQLfBcHudnSAGAZToPCBewOclLZqaMRS3
	EV1knMHvEHAf4PvnWKlbZM7DSdGsM3vlms/rVATU1DhOy3tFRqSrYHFmHB5fVJk4rvfEfE1A7Ci
	n9a4Z/Q9qNnuuE8KcOt0WuP81Xu01on2lMZe7b1UlJOhB7XCOGm+vPCbesP7okf6KolBP4wmqNw
	rkRE1gtmB8Ox7S6eBR03JYa8SYASlrXhPEOXcxtvMgEIMUsJwQdq+wvJVrxnaRtHFI06axxQNU5
	OXDnOGvFcgJRzuyxr4RuORYV8dJ0Qo6cUDXKXsntdpT/oYHdfMrwbzeu7pgfd5cCPXT1KHvjFOX
	0O/ROxq0qJqZa+P8t4NthIyNRP68h2VZwdbp/cv/BSknEkc+pc3g96kjo1EOJbtMunq0UCt7Y0M
	TL16vXAHOFnlP6Twx+aYO+0NRdPMP1ccACA23
X-Received: by 2002:a05:620a:5411:20b0:94a:a39:6fb7 with SMTP id af79cd13be357-94a0a397806mr1734117685a.46.1795898899958;
        Sat, 28 Nov 2026 12:48:19 -0800 (PST)
Received: from BOOST-MACHINE.localdomain ([163.252.152.153])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb349db3sm2129739885a.7.2026.11.28.12.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:48:19 -0800 (PST)
From: Timur Kussainov <kusainov.timur@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Corentin Labbe <clabbe@baylibre.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Timur Kussainov <kusainov.timur@gmail.com>
Subject: [PATCH 0/2] crypto: rockchip - fix hash timeouts and debugfs leak
Date: Sat, 28 Nov 2026 15:47:43 -0500
Message-ID: <20261128204745.1044083-1-kusainov.timur@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_124821_770609_9D533B22 
X-CRM114-Status: UNSURE (   8.25  )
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RK3288 (tested on an ASUS Tinker Board) all hardware hashes of the
rockchip crypto driver currently fail with "HASH idle timeout" and the
rk-md5/rk-sha1/rk-sha256 self-tests fail. Patch 1 fixes the inverted
completion poll that causes this.

Patch 2 fixes a debugfs directory leak with
CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG=n, which leads to an oops when the
stale stats file is read after the module is removed (found while
testing patch 1 by reloading the module).

Timur Kussainov (2):
  crypto: rockchip - fix inverted hash completion poll
  crypto: rockchip - fix debugfs leak when stats are disabled

 drivers/crypto/rockchip/rk3288_crypto.c       | 19 +++++++------------
 drivers/crypto/rockchip/rk3288_crypto_ahash.c |  2 +-
 2 files changed, 8 insertions(+), 13 deletions(-)

-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
