Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F022D606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oSNR8kMp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bnc3WoYJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fwt+zqD3wJvZHU82+jOcu8Uvr+ZgSMDo3k/fKCLBlLU=; b=oSNR8kMpz04TyU41CG2iU/rikP
	sL2/BYowOGr05r0HCQuX0r+JwUMwmdhkZxthpW4BIbITLP4SHyldz8/Ujm/en763BbjbL225bRgUo
	K6W0WlEngbXDRyZkfR+OjyReUja6ShD8pwYDnZR7mO7aYuO+JPJU5wuQSm5HYVWDw5jZsEh/gHGmN
	qIHShhKaSGuTfjkle3DwxpLGLTBME1W5bBYDQa4N4hSXodW1BUO4L0eqA8M3VyjVwws903XEEAAb7
	XeF0kKXQv+p0mLmDdWEGBIa+ZUhVlyFgxvdjaOUyGXkdTasuXKeitpJYFNgGgEme/iAi6npTqwt1A
	WKTCCXjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ80-00000006tls-41AI;
	Sun, 20 Dec 2026 23:15:44 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ6D-00000006slU-240g
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:55 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso36403735e9.3
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 15:13:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808431; x=1798413231; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WS6i4r80lHunVMt3NQnZFfx/+a8gfncXQpln5tPgd6E=;
        b=Bnc3WoYJp3fYLt6cOXYsoVDoM2NPy23ky9bTyaq0xJGofgpd4Iz+oq7xazASGRAcNr
         XU9nUk3y2nFm0AJd0abWUBrptrdaOf3wxlwCxMUB2fXTsUUcKWhv6dq+NCY7c75RtGPS
         uwWq7PP5CFrYZmVzWw+8orrX/Jr4jEEoe3Rr9lSd7AiJfAuVHcZ6sAFIgNdd/XxO0vCU
         JG3/dRvUx6tQDGB+ARemgsG3ytNz0tG9DSxfPMOSXKTaNs0BBpW5SJeuHPAo1kWjZfJI
         gDgu8AD42WTdNYDJTsAZCO+B+alwaaAKJ8gxHtCkFHgx5tzt/V2ceODs7njRevfnqEKx
         mUSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808431; x=1798413231;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS6i4r80lHunVMt3NQnZFfx/+a8gfncXQpln5tPgd6E=;
        b=cY2TUDeqCXb8TOofGPwvvEAnLNygrzpt25jXgxWxiqqLQu45o/uj61MxyoZrT7nGYp
         BCrF+cuXfWUhCRy7BQXh3Xx3NUAvv7iq9r0hoxKRLxptIBbfkhU4+/1KMhkZ6e6Xty1B
         +fgUo52ITl+RPI9nVjO12FS7BL8JQfLPP2okzsiHXD2tU3Gp12JAoRAJOg8KHPSLY3BS
         ZKQSn5yjwRx5raKWjuY7PlrebU3879oRQnOh3xD1bSEYdtn1AhN1ji2e4n9M4j0TXpG3
         S0e8FpJbpYPZSGeUyugjU3hTNf8l73Wt0Zrcr/16NsBfEdpl2y41kbuYrxm5xwtYABGQ
         VWng==
X-Forwarded-Encrypted: i=1; AL+hErGGPtlBq1wgAqXEcw89RTDGqsPz6P9nuhyH/GWfLlpETtamaOX0dXyC31IwHrXYZL9VFZFq6apV05ODLWwMuw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH7R0l5VXOqi9qU1qpXNKR+L0U2naPgcRb48CDiUlOHl9f/KKho
	nvufkhGQmDFWEu0DsMr2yzz5Yu180kbyTM9DBM9rpse3qK5TSKL7zB3l
X-Gm-Gg: AZFdTZdU37tLW0EbdUuEyr8HZukAZNiI/UwHYYAWU4WlBBlnKI51hXNVkgmKuHl5vJf
	Bo20Xv3HBwGVOSHGyx9YG/W/fZ7iqiR9oEEltbR4dOQNc68i1Sxd4bd9aNGuetY6gCCgBPwREoW
	ffSjzlW4U0SSSJQvYP8NFhP4Ig3w9c9/AaCewHiC+zCp+7qGfNIWIO98MUWBxEYOsZgiizMVWwq
	f9e+jZ6f5Y18P4JehD3FG3wRINgdIOq5E3nFhKu9NwLAas0BrDEMJaFJa4zvxsTG1SKj5ViqMor
	rhrhzNaZiChgg0k2HhyYFkqEGhIrplDr5Q1qXtpwl4XV2l/WtcUeuuO0CL8V4flgrBrDk1lclTv
	rX7iXse4I8aEWbZqUG0L7PGjDEfNu0wzVYne9NSKAVafi0p+C+2chEmCwNdIJb6XN9vnVWIBrHB
	KfQbjAsvTY9uu2y3S5LE6jtulx+PgTady0Wez2OX7vMHwiJI+Qn4USaNib5dCTFsNM9s0A6vewJ
	1xweoT/SbdOJHgtGGCOlFp+e5JQCFY6Oa7VH2nMHuOUN5UcWIOeiI9N5k0RvMv3rWzc73/N9KAd
	js5Rli7UsxVkWSfLa+sa9D+0lFtluahdWBW+gN+oS0TYhmfHBBL/YHYTl74dSiPWilLszhk41Fe
	92cFDjIPPzg1Vf14FKiVuZNGg
X-Received: by 2002:a05:600c:e553:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bdb24eef57mr71712665e9.4.1797808431507;
        Sun, 20 Dec 2026 15:13:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e033bsm12779919f8f.36.2026.12.20.15.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v8 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 00:13:50 +0100
Message-Id: <20261220231350.41244-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217.reply-v8-12-sob-2@gahingwoo.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151353_616652_193FCC03 
X-CRM114-Status: UNSURE (   6.22  )
X-CRM114-Notice: Please train this message.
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

SGkgSmlheGluZywKCnNvcnJ5IGZvciB0aGUgbm9pc2Ugb24gdGhlIGVhcmxpZXIgcmV2aXNpb25z
ICh0aGUgdW50aHJlYWRlZCB2NyBhbmQgdGhlIGVhcmx5IHY4IHNlbmQpCuKAlCB2OSBpcyBwcm9w
ZXJseSB0aHJlYWRlZCBhbmQgdmVyc2lvbmVkLgoKVGhhbmtzIGZvciB0aGUgcmV2aWV3IOKAlCB2
OSAoanVzdCBzZW50KSByZXZlcnRzIDEyLzEzIHRvIHlvdXIgb3JpZ2luYWwgcGF0Y2g6CmF1dGhv
cnNoaXAgaXMgYmFjayBvbiB5b3UsIHlvdXIgU2lnbmVkLW9mZi1ieSBpcyBrZXB0LCBhbmQgdGhl
IGNvbW1pdCBtZXNzYWdlCm5vdyBjb3JyZWN0bHkgbm90ZXMgdGhhdCBkcm1fZ2VtX2xvY2tfcmVz
ZXJ2YXRpb25zKCkgY2FuIHJldHVybiAtRVJFU1RBUlRTWVMKYW5kIHRoYXQgdGhlIHN5c2NhbGwg
bGF5ZXIgd291bGQgdGhlbiByZXBsYXkgdGhlIGFscmVhZHktcXVldWVkIGpvYnMgb2YgYQpwYXJ0
aWFsIGJhdGNoLiBGdWxseSBhdm9pZGluZyB0aGF0IG5lZWRzIHRoZSB0d28tcGhhc2Ugc3VibWl0
IChwcmVwYXJlIGFuZApsb2NrIHRoZSB3aG9sZSBiYXRjaCBiZWZvcmUgcHVzaGluZyBhbnkgam9i
LCBwYW50aG9yLXN0eWxlKSwgd2hpY2ggSSBsZWZ0CmFzIGEgZm9sbG93LXVwLgoKKFRoZSB2OCAt
RUFHQUlOIHJlbWFwIHdhcyBkZWFkIGNvZGUgYW55d2F5IOKAlCBkcm1fZ2VtX2xvY2tfcmVzZXJ2
YXRpb25zKCkKcmV0dXJucyAtRUlOVFIgdmlhIHd3X211dGV4X2xvY2tfaW50ZXJydXB0aWJsZSgp
IOKAlCBzbyBub3RoaW5nIGlzIGxvc3QuKQoKMTMvMTM6IG5vdGVkLCB0aGFua3MuCgpLaW5kIHJl
Z2FyZHMsCk1pZGd5CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXJvY2tjaGlwCg==
