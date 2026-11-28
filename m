Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BCB606A321
	for <linux-rockchip@archiver.kernel.org>; Sat, 28 Nov 2026 20:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4b0YaMB5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUUd6Lw/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RE3z9eHgNWyjZy82KWHeDB5FNkQ2Q86CHm3gjocEUmQ=; b=4b0YaMB5+KEpqVt1UMY9KVVVR6
	88LhKhYGjf8PKDzuIf25YsW+MeJgZMe08xONIS3iBWVFhib3GsdFXsM+byhFKwOekVDNbXVwnT8Zp
	itewieV5ym1RQM5VzHgjWbMK+m/u5R6qrnQdaUODsxVbmcB5krMxSXpsGyf02fJ54Lz7UjzaExsQo
	JDeNFeLqkyS3Oe8Qq4g9xOL2ChMdYwzi6hcpV2GegDt2R68k4SA5N9WFFUtG+pXtuPeq+ULIUJG/+
	/iJqe1DPI2dIOEnnA4RVmxQBxJ8X3S71ThUq+hjCgV6+rEh/vLx/hnlH60sdJUM/aGKtc8RX8Xvkp
	4U+J70bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPLX-00000001BQP-1B0O;
	Sat, 28 Nov 2026 20:48:35 +0000
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPLN-00000001BM1-27D7
	for linux-rockchip@lists.infradead.org;
	Sat, 28 Nov 2026 20:48:26 +0000
Received: by mail-qk1-x729.google.com with SMTP id af79cd13be357-94961d90b79so934306885a.3
        for <linux-rockchip@lists.infradead.org>; Sat, 28 Nov 2026 12:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898904; x=1796503704; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=;
        b=zUUd6Lw/L7uwpb/sZyrCBn6gyFADPks774GjFIMsvIkW3g0FSqL07KXhGkdula5NkY
         /nqCQiihNH7J+mE1lVf7jAtnBycPtskucycDyBvvJRnNF2GhPo2KyY4dn/ceAewl0CUy
         s4kKAj/ISAkHibAouWsx2/2WTBR2LKzBJTiFIXkeZ6qiuK7zyQG87/cGis+01Z1ZaN4F
         9mtcAi1fD8lPFM5F2JL0i46+tViYDZQeemx2evkOPTrTesjE7T8z4c9KYl3u5MnrhR0Q
         z0c4CRvXevaqU3XiMZQXFWNgluRKiJKXLSenfLFmtwfL3WU1XyRNvTFRGcD7eP7K1jXT
         aG/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898904; x=1796503704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=;
        b=hkacMqLhrQexaaUVRVYifE5vwhGAA/7C1CbQs+7D+s4l1iW6ybnEPJRGRIwqevhEpc
         /KWZDg2rPPSoK1Jrnmzq2jfHvqrWeLxHNQISpRevXQOF+5Y4i5hpw5zmpvf1TYYucCaU
         sGvwJEu2w69XIJLG4V8cOR3fmuxdciVe1GtG4pQXIWXR6QJzybRyZ7jn0o6Y55mQI05H
         J4xy0v2bWDyLk5fYZ0zVcnPWWfbid0DR0qu88JY3gPyFiJtc7VJyMXFinwG8CrpzHn9A
         IeqKdwu2My38XxMrhF3AEIlVEMGbFJkWivoQN9noT6RrYjxDXPhNXiAXMwrTx/tucy0O
         qA0A==
X-Forwarded-Encrypted: i=1; AL+hErFjJii5OhuNxG+FAcksjxe7qmPnnVY2ronLRsBsopKkivzJp1+RlPfCkqfCUbGYdnrx9bmQUJDhaCNgb645kg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9CrX2qdz4702cWEGaKnJweAEBAV2jt7cJi1L1xAmMa9sNmnQIE
	EYC/Bovo4RcQvpHLb6N8W/OVaCTEqqg3QJhU+VKX8FpNdz6+mYiy4o84
X-Gm-Gg: AZFdTZfZQ0s22VRa3gdVksXpW2/M99metmlDSKJFuVkujJgQxBQjIY3yKaQCgpejoiN
	kYsSoYI03kRyHHmdNwa4zIcBKpl6hGYTK3ckJ2ktLZ7ei1dSEphi/+H5sc4cKOqbb2aQ65zNfyr
	nG2hOsIetLNcF6MY+spApAG3YbaK7fLKMCZbOTCBqWtV/mu7xsIuP9VmoUVkUMdNuquoSnNV3B0
	VZlwD+I9OfD2/RR/Ml9fPybVBfCs90x/h4jVtllzDxx4O5egFgKx+K7G3shfNBrYA3NZvJ4YYOe
	RXR+IrsUjAOnEprFP834R2Sjan19yd7GishHv5kUb+aICnp7Y/kjAMYJ+iaDz+N1f6Ui7nwtlyS
	GNRdY1zKncTL8ZqdhbHCKMAX8p1fRReEYCm0ACDZ1sKNYN1Ce6wuubHpuwv51qWZT7IkqsmtuXX
	/NFb+vnytKvTGCdPpiv5PesYakb2OpUcVeAowdPGSk2LOffp0FdS5NKmdqGVLbb4HSxJbv3qitG
	ur4HwdfFNcgxwB4+z3DbjnNOCYyiQ4ZYxfbJ4cAByRSfgWb1rLlhmXadBgJ1LfNp0bENaiOkXBr
	CCpKaO1DDVFjrWHETPIQz3z+4KziOkNOTlCNif6nXXeQHgv793+rzciRqMfgvnjRAB7v01fszou
	Kg23cDkPGk52nLMI76K7HyZ/Zmcq5XmkFAclO
X-Received: by 2002:a05:620a:1724:b0:949:71fa:5b0f with SMTP id af79cd13be357-949baa053dbmr5182999485a.61.1795898904079;
        Sat, 28 Nov 2026 12:48:24 -0800 (PST)
Received: from BOOST-MACHINE.localdomain ([163.252.152.153])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb349db3sm2129739885a.7.2026.11.28.12.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:48:23 -0800 (PST)
From: Timur Kussainov <kusainov.timur@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Corentin Labbe <clabbe@baylibre.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Timur Kussainov <kusainov.timur@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] crypto: rockchip - fix inverted hash completion poll
Date: Sat, 28 Nov 2026 15:47:44 -0500
Message-ID: <20261128204745.1044083-2-kusainov.timur@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128204745.1044083-1-kusainov.timur@gmail.com>
References: <20261128204745.1044083-1-kusainov.timur@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_124825_552069_9305B1AD 
X-CRM114-Status: GOOD (  12.48  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before commit 37bc22159c45 ("crypto: rockchip - use read_poll_timeout"),
rk_hash_run() waited for the hash engine with

	while (!CRYPTO_READ(tctx->dev, RK_CRYPTO_HASH_STS))
		udelay(10);

i.e. it spun until RK_CRYPTO_HASH_STS became non-zero (HASH_DONE set).
The conversion to readl_poll_timeout() inverted the condition to
"v == 0", so the poll now waits for the opposite state. The return value
was ignored at the time, so the bug went unnoticed: the digest was read
after the 1 ms timeout and happened to be correct.

Now that the timeout is reported as an error, every hash request fails
with "HASH idle timeout" and the rk-sha1/rk-sha256/rk-md5 self-tests
fail.

Poll for the HASH_DONE bit, as the original code did.

Tested on an ASUS Tinker Board (RK3288): the md5/sha1/sha256 self-tests
pass, and 300 digests of random buffers (4 bytes to 1 MiB) computed via
AF_ALG match the generic implementation.

Fixes: 37bc22159c45 ("crypto: rockchip - use read_poll_timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Timur Kussainov <kusainov.timur@gmail.com>
---
 drivers/crypto/rockchip/rk3288_crypto_ahash.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/rockchip/rk3288_crypto_ahash.c b/drivers/crypto/rockchip/rk3288_crypto_ahash.c
index d3482619a..922980b66 100644
--- a/drivers/crypto/rockchip/rk3288_crypto_ahash.c
+++ b/drivers/crypto/rockchip/rk3288_crypto_ahash.c
@@ -325,7 +325,7 @@ static int rk_hash_run(struct crypto_engine *engine, void *breq)
 	 * complete.
 	 */
 	err = readl_poll_timeout(rkc->reg + RK_CRYPTO_HASH_STS, v,
-				 v == 0, 10, 1000);
+				 v & RK_CRYPTO_HASH_DONE, 10, 1000);
 	if (err) {
 		dev_err(rkc->dev, "HASH idle timeout\n");
 		goto theend;
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
