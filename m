Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA81606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 08:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HTnKYpvu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq56QhzQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oorW8n3gYRxT+ihrGGNNxB43mTe3BHZYw9+YelbjOog=; b=HTnKYpvuXWcRRJvALJi2x2kr0J
	0kaatw3jatS5iwckSwG6dzpjwFFJ9kxXytMfJil+nPzyGOWd5I2jCZ8rO4n3ixJNUI3UlmvEvYWDW
	Qam0YVqdGHJbR09xixkeb6iEF0G7c75++DBqPz9SuWDieb0c6WIePXUkr6O3LtLeFlYM5UWAw6Jdr
	FLeUwTXzNBD/dEdCWeRrNsHl4LwooHj+S6MNPgamde81WqP8SCNSh3+udYjAVj2AaLtQ7tbs3qnAj
	weK1s1Qiv1Ue7/Or1zSJc2creu/XMYxgM6mfEPQn0Y6wcSRwhNIyiYctpkpiT6dEtPpG/MCoFcOzc
	T9LzPZLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMmk-0000000H8VK-3nCI;
	Sat, 26 Dec 2026 08:05:50 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMmG-0000000H8QJ-4C7W
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 08:05:22 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so28233155e9.2
        for <linux-rockchip@lists.infradead.org>; Sat, 26 Dec 2026 00:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272319; x=1798877119; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=;
        b=eq56QhzQytfn/207AYW6TmiptcCuhPkTwh2wqKQs5nmQDFkTix91VIwcTb3nUCmBo1
         ubinNSyxdoSUhTlLjdUqL/PxNWmgTLH1MEj3THGtglHXR10/Fl+4BhKBGE/V42SHJE2C
         /O27q1xGnyiu/Af8rk1CuXxMnOCwTvd0CYnR/zRlLPcNp32u32s1XZqUi5XLZtPCIQ3x
         I2PAdDZrhE5daUhAfwFq8rlHDM7uwFuaNqdXN9FBh8dPvO6UH3Z0JSg9FNxhdkET41rm
         1j70spqdPKM+kMLIQfrFY9yi8SIlfyEsNyzMb59CXIooMzLG82Zo3a92+8dkkJX79QUV
         N+yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272319; x=1798877119;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=;
        b=sP0CChtwG5Ehn54OX/LkV/l4AI0/KNKSJmRS7SIMkNiF0ndDi14ytHZMXChCAsEZZ8
         2P3G+nO3oNr7bPwO5ZR0KDYwEnOjDnlFLHsAddVAJf6L5JiHgRBj1txnL8qCwXQJI7VI
         LsDwL1lG7UioSPy1ZkuBdsBmRYFAenkTKOF9fVFpTnwKIJXADywGn10EDH678oGiL87F
         455LhrAWDSbXqTM8dLwMObolUAtc8LW88PGs4Yu3lWaKI/R5H1PBCOGDlLIFjylyntgd
         7iJv2p3M5r3Leoxh0seZ84IPPvImswuldrSgBiyJ1gt2Ax2vg0klM/kKSEH9Z/sDlJZz
         MOGg==
X-Forwarded-Encrypted: i=1; AL+hErEGpG7qi/B8T9gzAQ6L7GxpzmYBzIkCNRqpriOCrjQ5drzTXZfOgRf0hQ3HvFlk6PcayFoIAO7VcNG6O44qYg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEfrQbn1kHG/9Ld72A9+YSrMWAgl7eB1y8xpgPjzU3wDrTKu4e5
	oghboOWkqDOT+Nz3jxaX95mRZ8cmJG4HG2LFSezpfrn+77w3p3qX6vw=
X-Gm-Gg: AZFdTZegumb9tSlN+0KRcBzFdhttYduzplvd3k//VBKZUJJqIn1OGW4cVtfyoQ0Gby5
	MHGdfvUUrwdPj5/np5+J14m9k7jvNhn5ePxm80lGROibMi1qhggHGxKJl02xcDqvGabn8v7bC7Q
	TqB48KrUVY233CyLFrcfI7x0A/QuV1ym2t32IUD89M45+gqoOnTitV4uNO/XwXcBiToLJ2qP1ku
	HjC8h+sRc/+f9LArSnqDUHz2soRn62z/wCug+MQA6fLjjpvwgWu8A1b/ZQJ5+ShoLi3aC/0Z4ks
	/uVx5gsDdv0wz6gYrsPg/5aDRqDJ0oWXIuZxvxOAaNphsKNKZYVh+s42BNOs5AStx0gxSd4zeoR
	dq4klCq+3pFS90TYGSkLgl7qw0c0uoI5QYmTpH5OWJ0OZXMpNVDiPhzn1Qzu2Zo8Y5NjNubTIgk
	LoLXM7fJl0I7FeKCu95tBM3u9k46ZYxfUCR0qscvlZbnzZ5ZruJn9wCUB4G47HH4aymqOsEysvs
	WJtwtIQ8/xXAqEY4PcBjLkW9RUjETGXiFHmOcrOYr+se6Ogp8zbRj13GcUvMszfyTE/PXH2So9/
	dI+i10Az7Sq5pOsLWCW7ZOcaIaBucQYjIQrRD2yNvvA7IM+uRvj5JTYqzYs16xZxY4YtAtE1uH9
	7wLpFNfaemW1sXmt1SS+rVv1cd86VTQ==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr218045555e9.26.1798272319020;
        Sat, 26 Dec 2026 00:05:19 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm374582695e9.10.2026.12.26.00.05.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:05:17 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: =?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>
Cc: Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@pengutronix.de,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Guangshuo Li <lgs201920130244@gmail.com>
Subject: Re: [PATCH v2 14/17] media: rockchip: rga: move video device to the master
Date: Sat, 26 Dec 2026 09:05:07 +0100
Message-ID: <20261226080509.60007-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260916-spu-rga3multicore-v2-14-23aa2cb74e61@pengutronix.de>
References: <20260916-spu-rga3multicore-v2-0-23aa2cb74e61@pengutronix.de> <20260916-spu-rga3multicore-v2-14-23aa2cb74e61@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000521_151935_35858EAB 
X-CRM114-Status: GOOD (  16.35  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU3ZlbiwKCk9uIDIwMjYtMDktMTYsIFN2ZW4gUMO8c2NoZWwgd3JvdGU6Cj4gKwl2NGwyX20y
bV9yZWxlYXNlKHJnYS0+bTJtX2Rldik7Cj4gKwl2aWRlb191bnJlZ2lzdGVyX2RldmljZShyZ2Et
PnZmZCk7CgpCeSB0aGlzIHBvaW50IHRoZSBjb3JlcyBhcmUgdW5ib3VuZCBhbmQgbTJtX2RldiBp
cyBmcmVlZCwgYnV0IGEgam9iIG1heQpzdGlsbCBiZSBydW5uaW5nIGFuZCBmaWxlcyBtYXkgc3Rp
bGwgYmUgb3Blbi4gcmdhX3JlbW92ZSgpIGluIDcuNCBoYXMKdGhlIHNhbWUga2luZCBvZiBwcm9i
bGVtLCBhbmQgdGhlcmUgSSBjb3VsZCByZXByb2R1Y2UgaXQuCgpPbiBhIFJPQ0sgNUIrIChSSzM1
ODgpLCB1bmJpbmRpbmcgdGhlIGRyaXZlciBkdXJpbmcgYSA0SyBzdHJlYW0KbGVhdmVzIHRoZSBw
cm9ncmFtIGluIEQgc3RhdGUgaW4gdjRsMl9tMm1fY2FuY2VsX2pvYigpLCBiZWNhdXNlIHRoZQpp
bnRlcnJ1cHQgaXMgZnJlZWQgYmVmb3JlIHRoZSBqb2IgZW5kcy4gVGhlIGxvZyBhbHNvIGhhcwoK
ICByb2NrY2hpcC1wbS1kb21haW4gZmQ4ZDgwMDAucG93ZXItbWFuYWdlbWVudDpwb3dlci1jb250
cm9sbGVyOiBmYWlsZWQgdG8gc2V0IGlkbGUgb24gZG9tYWluICd2ZHB1JywgdmFsPTAKCmFuZCBh
IGZldyBtaW51dGVzIGxhdGVyIGRpc2sgd3JpdGVzIHdlcmUgYmxvY2tlZCB0b28uCgpJIGZpcnN0
IHRyaWVkIHRoZSBzbWFsbCBmaXgsIHY0bDJfbTJtX3N1c3BlbmQoKSB1bmRlciByZ2EtPm11dGV4
IGJlZm9yZQpmcmVlaW5nIHRoZSBpbnRlcnJ1cHQuIFRoZSBoYW5nIGlzIGdvbmUsIGJ1dCBpdCBp
c24ndCBlbm91Z2g6IHdpdGgKaW5pdF9vbl9mcmVlPTEgdGhlIGJvYXJkIGZyb3plLiBUaGUgY29u
c29sZSBsb2cgSSBoYXZlIHN0YXJ0cyBsYXRlciBhbmQKb25seSBzaG93cyBSQ1Ugc3RhbGxzLiBP
bmUgQ1BVIHN0b3BwZWQgYW5zd2VyaW5nIGR1cmluZyB0aGUgdGVzdCwgYQpzZWNvbmQgb25lIGFi
b3V0IHR3byBtaW51dGVzIGFmdGVyIGl0LiBJdCBkb2Vzbid0IHNheSB3aGVyZSB0aGV5IHdlcmUK
c3R1Y2suCgpGcm9tIHJlYWRpbmcgdGhlIGNvZGUsIHdoZW4gdGhlIHJ1bm5pbmcgam9iIGVuZHMs
IHRoZSBjb250ZXh0IGlzIHF1ZXVlZAphZ2FpbiBpZiBpdCBoYXMgbW9yZSBidWZmZXJzLiBUaGVu
IG0ybV9kZXYgYW5kIHJnYSBhcmUgZnJlZWQsIGFuZCBjbG9zaW5nCnRoZSBmaWxlIHRha2VzIGpv
Yl9zcGlubG9jayBhbmQgZG9lcyBhIGxpc3RfZGVsKCkgaW4gZnJlZWQgbWVtb3J5LgoKU28gSSB0
aGluayB0aGUgZHJpdmVyIGhhcyB0byB3YWl0IGZvciB0aGUgcnVubmluZyBqb2IsIGFuZCBtMm1f
ZGV2IGFuZApyZ2EgaGF2ZSB0byBzdGF5IGFsbG9jYXRlZCB1bnRpbCB0aGUgbGFzdCBmaWxlIGlz
IGNsb3NlZCwgZm9yIGV4YW1wbGUgYnkKZnJlZWluZyB0aGVtIGluIHY0bDJfZGV2aWNlLnJlbGVh
c2UuCgpJIGhhdmUgb25seSByZWFkIHYyLCBub3QgcnVuIGl0LiBJIGNhbiB0ZXN0IGEgbmV3IHZl
cnNpb24gb24gUkszNTg4LgoKSSB3b3JrZWQgb24gdGhpcyB3aXRoIHRoZSBoZWxwIG9mIGFuIExM
TSAoQ2xhdWRlKSwgd2hpY2ggYWxzbyByYW4gdGhlCnRlc3RzIG9uIG15IGJvYXJkLgoKUmVnYXJk
cywKRnJhbmNlc2NvCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXJvY2tjaGlwCg==
