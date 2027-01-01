Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE8F606A69A
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 00:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vcflIGmn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFSgf3Hr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j43TwOC6ExIOUDFO0jJroFagkOzD8HeEjtqVmLMUrcQ=; b=vcflIGmn35Bq1vvGExvMp3f80M
	c9bpDqM5Swfk82syvRTHTdDibRLWcy2ydd+kocD4au4dgaf9ptfKDKGMC5/1R4GvsdPqIzSKj6dja
	DgWVjIjGAB9kYnvVH9QgEZk55nbUZikWK6dqgGG9/JCx3H1Nhk+n5yas3K20Ny3f15CWT/w6l2bEk
	AIkJsN5Cxjtp/2ca3OODpv+pF+e7iXBD7NAES3dfH3Vg81+pS/Nj6fgvIfBzQbdL+Gd3SjBlrM49M
	KytJW4NyRjifWQNpYGcWENPwpQ97PNjx0vXEemCRD0GgMo9Knf5386e07B7JVwU51quR8Ur3XIY06
	fjUphh1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNO-00000000jbG-2W4h;
	Fri, 01 Jan 2027 00:20:10 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNL-00000000jZc-3dwX
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 00:20:09 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so17587955e9.1
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 16:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762806; x=1799367606; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vL1ToazIkcw6UtCgnv2svmRKyTSXveM2wVcD6Y4rEEE=;
        b=GFSgf3Hr295BSu0bHYXWWsge0DKr61eSdty+xQURRjg1hxPamhWjWVBSEwif8E9qkT
         svgU5R+WgHX103uChFSekq0gRlFe6udJSYhWDbSfdhqAijFOQ7R196cGTLqBaIVNjAmG
         6YEcN9FPM0zw9N6o/yPmRbLoyadl3wzjDNwk56KBQolW3Bv7UHIdegHnlrNHStCdhxfl
         JT7qSS8S9maWctE//73zuoeyrYg0xVQTYkXSfn9wHPD7EpU2Cw64n5F57IB860WMLunu
         8zgUQUPUhvxkmS48vZLtVBG/0uTZziSlXSJZLhaPi9wHivHjk7fooDWoJMx8Sb4LOgbR
         pWig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762806; x=1799367606;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vL1ToazIkcw6UtCgnv2svmRKyTSXveM2wVcD6Y4rEEE=;
        b=G5tU7nxHoVkEbtc2GOgrHFiG8Ypam+UTglHHVzx6BjPMavw9B+iF8ORuCqMVI3xtxd
         z9BFb/clk5Ldzo0dg1w3xOntNdu5KhYTlGgUrgMLJVTFT8Qh5jH5WaubulpHdHa64FPH
         Idj6FlZBUXlPVO9jTbIIxAhNqcjrURFIICPDC0NZjLwHN/hCN24Ra6AWBvcdlJYXdEWf
         VAtIscHatFuef4reGhuWXdVpSTjkPiKknWKPBSFK15G1n189PoaOF9JoMLIuTko8AWBn
         Zq4x0r89s3m3SWFcgdjdt/p9Gf6Gj+fBYQAKEFwn8JCr/VPWoqN8oOjTMKywgbqztcTW
         2heA==
X-Forwarded-Encrypted: i=1; AL+hErGxhEP3Kk6t5St1yAujW8KYnJ3HRlnyvNUFw4IywWI0BiAQbZ/219z3Iws8TQaVBIiF8AO8S6AZRK08rCuymQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGK+19ZyLD0n8vqfn7s9H1IfWHcFMR2a+OvGsXfiD0vCkM2JbA6
	2Ey81Jb9vrfLb6cU/hx6MzQmUSxBoWeUCLUUcPqxLlyMn/pg0K7yroI6
X-Gm-Gg: AZFdTZeCF7kvpzipx/+jTW4q6Jq53MEVWap7Nzu8pMK+V87S0VkKyjmP7F4GZXSaD2Q
	xXnmXQnUM2lSiy/S0ltv/F7ESJEFMK+rRPeVpuE7TiRyXNkqtggN1YCyBpxnjPp/uV97R8IxVhS
	9S2faogBDludAn8CJ6vx+QTZXsangRUtllPoTHYNHl5yB3Ol5kmKatx5GECmLf5Z+A4IEs9r71F
	VSVyyGFxXrjA/0P3sYVjA+DZ6uFWrw4B6cdMdcNiuebmCn4at3V+oXVjSkt4+rofQaNa9FTtBki
	05EuCgPESNQO4kzJ+X6pPmjLonIFQuiMkQegOABJbw9dE9O1SB5gcppqogvbiH+NpqXdh47RHAw
	ZsC8U8IeS0KrNfJY5yj8mQcpCAD/Op/CPfGrBvjbhq1k5i7dWJpgrcLF3GyErYO35qImi6CNQor
	ytUhk1cwjcioktthwoIFhd0omrjK69WtTxuwjOLdXhCETdPjN7G5wh/si0QdCjOm7kA/EPvznSP
	ZU1WyQRjtioyX0rVKklnEkf0XIlyI7U5bulT0puAkDxoM6u6YHgud25tck2FN6TcoCppRHzGFeI
	JIfjxWm50WX44j2SNpXePXQXzWuu0QbGalFFd6AaZ/S20ICKoEmpY4i//A==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a92 with SMTP id 5b1f17b1804b1-4bf39370bc8mr209304885e9.9.1798762806079;
        Thu, 31 Dec 2026 16:20:06 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:05 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:58 +0300
Subject: [PATCH 1/4] media: verisilicon: hevc: Reallocate the tile buffers
 when they are too small
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-1-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=4695;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=O57WCxmgh0MGOBDeOvxTYqcqJmkjF2tUovX5yHuSFEU=;
 b=zr+Xy3T8V+1ItBXvBOJq+eEam3RBwrUjh1huSa7HKa7BZfHpD2EupLmY8xgO8C8woz7b3078F
 cy5ZIf5vRl7DDx8fA1rH+47hvdQsHKQICllMiuhqCgeKeKA82GFULgE
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_162007_943954_F418782E 
X-CRM114-Status: GOOD (  17.49  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dGlsZV9idWZmZXJfcmVhbGxvY2F0ZSgpIGtlZXBzIHRoZSB0aWxlIGZpbHRlciwgU0FPIGFuZCBC
U0QgYnVmZmVycyBhcwpsb25nIGFzIHRoZSBudW1iZXIgb2YgdGlsZSBjb2x1bW5zIGRvZXNuJ3Qg
Z3Jvdy4gVGhlaXIgc2l6ZXMgYWxzbyBzY2FsZQp3aXRoIHRoZSBmcmFtZSBoZWlnaHQgYW5kIHRo
ZSBiaXQgZGVwdGgsIHRob3VnaCwgYW5kIHRoZSBoYXJkd2FyZSBpcwpwcm9ncmFtbWVkIHdpdGgg
dGhlIGJ1ZmZlcnMgYXMgdGhleSBhcmUuCgpXaGVuIHRoZSBDQVBUVVJFIGZvcm1hdCBpcyBub3Qg
TlYxMl80TDQsIGhhbnRyb19oZXZjX3ZhbGlkYXRlX3NwcygpCmRvZXNuJ3QgdGllIHRoZSBTUFMg
c2l6ZSB0byB0aGUgZm9ybWF0LCBzbyB0aGUgaGVpZ2h0IGNhbiBjaGFuZ2UgZnJvbQpvbmUgcmVx
dWVzdCB0byB0aGUgbmV4dC4gQSBmaXJzdCBmcmFtZSA2NCBsaW5lcyBoaWdoIHdpdGggdHdvIHRp
bGUKY29sdW1ucyBhbGxvY2F0ZXMgYSAzMDcyIGJ5dGUgU0FPIGJ1ZmZlcjsgYSBmb2xsb3dpbmcg
MjE2MCBsaW5lIGZyYW1lCndpdGggdGhlIHNhbWUgdHdvIGNvbHVtbnMgbmVlZHMgMTA0NDQ4IGJ5
dGVzLCBidXQgdGhlIG9sZCBidWZmZXIgaXMKcmV1c2VkIGFuZCB0aGUgZGVjb2RlciB3cml0ZXMg
cGFzdCBpdC4KCkNvbXB1dGUgdGhlIHRocmVlIHNpemVzIGZpcnN0IGFuZCBvbmx5IHJldXNlIHRo
ZSBidWZmZXJzIGlmIGVhY2ggb2YgdGhlbQppcyBiaWcgZW5vdWdoLCBhcyB3YXMgZG9uZSBmb3Ig
dGhlIFZQVTk4MSBBVjEgdGlsZSBidWZmZXJzLiBUaGUKbnVtX3RpbGVfY29sc19hbGxvY2F0ZWQg
ZmllbGQgaXMgbm8gbG9uZ2VyIHVzZWQsIHNvIHJlbW92ZSBpdC4KCkZpeGVzOiBjYjVkZDVhMGZh
NTEgKCJtZWRpYTogaGFudHJvOiBJbnRyb2R1Y2UgRzIvSEVWQyBkZWNvZGVyIikKQ2M6IHN0YWJs
ZUB2Z2VyLmtlcm5lbC5vcmcKQXNzaXN0ZWQtYnk6IENsYXVkZTpjbGF1ZGUtb3B1cy01LTUKU2ln
bmVkLW9mZi1ieTogT3JrdW4gRW1pbiBTYXLEsSA8c2FyaW9ya3VuZW1pbkBnbWFpbC5jb20+Ci0t
LQogZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNvbi9oYW50cm9faGV2Yy5jIHwgMzEg
KysrKysrKysrKysrKysrLS0tLS0tLS0tCiBkcml2ZXJzL21lZGlhL3BsYXRmb3JtL3ZlcmlzaWxp
Y29uL2hhbnRyb19ody5oICAgfCAgMiAtLQogMiBmaWxlcyBjaGFuZ2VkLCAyMCBpbnNlcnRpb25z
KCspLCAxMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL21lZGlhL3BsYXRmb3Jt
L3ZlcmlzaWxpY29uL2hhbnRyb19oZXZjLmMgYi9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3Zlcmlz
aWxpY29uL2hhbnRyb19oZXZjLmMKaW5kZXggOTUxZWNjMjdjYS4uODNhZWNlNDI2ZCAxMDA2NDQK
LS0tIGEvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNvbi9oYW50cm9faGV2Yy5jCisr
KyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vdmVyaXNpbGljb24vaGFudHJvX2hldmMuYwpAQCAt
ODAsMTEgKzgwLDI1IEBAIHN0YXRpYyBpbnQgdGlsZV9idWZmZXJfcmVhbGxvY2F0ZShzdHJ1Y3Qg
aGFudHJvX2N0eCAqY3R4KQogCWNvbnN0IHN0cnVjdCB2NGwyX2N0cmxfaGV2Y19zcHMgKnNwcyA9
IGN0cmxzLT5zcHM7CiAJdW5zaWduZWQgaW50IG51bV90aWxlX2NvbHMgPSBwcHMtPm51bV90aWxl
X2NvbHVtbnNfbWludXMxICsgMTsKIAl1bnNpZ25lZCBpbnQgaGVpZ2h0NjQgPSAoc3BzLT5waWNf
aGVpZ2h0X2luX2x1bWFfc2FtcGxlcyArIDYzKSAmIH42MzsKLQl1bnNpZ25lZCBpbnQgc2l6ZTsK
Kwl1bnNpZ25lZCBpbnQgZmlsdGVyX3NpemUsIHNhb19zaXplLCBic2Rfc2l6ZTsKIAlpbnQgcmV0
OwogCi0JaWYgKG51bV90aWxlX2NvbHMgPD0gMSB8fAotCSAgICBudW1fdGlsZV9jb2xzIDw9IGhl
dmNfZGVjLT5udW1fdGlsZV9jb2xzX2FsbG9jYXRlZCkKKwlpZiAobnVtX3RpbGVfY29scyA8PSAx
KQorCQlyZXR1cm4gMDsKKworCWZpbHRlcl9zaXplID0gKFZFUlRfRklMVEVSX1JBTV9TSVpFICog
aGVpZ2h0NjQgKiAobnVtX3RpbGVfY29scyAtIDEpICoKKwkJICAgICAgIGN0eC0+Yml0X2RlcHRo
KSAvIDg7CisJc2FvX3NpemUgPSAoVkVSVF9TQU9fUkFNX1NJWkUgKiBoZWlnaHQ2NCAqIChudW1f
dGlsZV9jb2xzIC0gMSkgKgorCQkgICAgY3R4LT5iaXRfZGVwdGgpIC8gODsKKwlic2Rfc2l6ZSA9
IEJTRF9DVFJMX1JBTV9TSVpFICogaGVpZ2h0NjQgKiAobnVtX3RpbGVfY29scyAtIDEpOworCisJ
LyoKKwkgKiBUaGUgc2l6ZXMgZGVwZW5kIG9uIHRoZSBmcmFtZSBoZWlnaHQgYW5kIHRoZSBiaXQg
ZGVwdGggYXMgd2VsbCBhcworCSAqIG9uIHRoZSBudW1iZXIgb2YgdGlsZSBjb2x1bW5zLCBzbyBj
aGVjayB0aGUgc2l6ZXMgdGhlbXNlbHZlcy4KKwkgKi8KKwlpZiAoaGV2Y19kZWMtPnRpbGVfZmls
dGVyLnNpemUgPj0gZmlsdGVyX3NpemUgJiYKKwkgICAgaGV2Y19kZWMtPnRpbGVfc2FvLnNpemUg
Pj0gc2FvX3NpemUgJiYKKwkgICAgaGV2Y19kZWMtPnRpbGVfYnNkLnNpemUgPj0gYnNkX3NpemUp
CiAJCXJldHVybiAwOwogCiAJLyogTmVlZCB0byByZWFsbG9jYXRlIGR1ZSB0byB0aWxlcyBwYXNz
ZWQgdmlhIFBQUyAqLwpAQCAtOTIsMjYgKzEwNiwyMSBAQCBzdGF0aWMgaW50IHRpbGVfYnVmZmVy
X3JlYWxsb2NhdGUoc3RydWN0IGhhbnRyb19jdHggKmN0eCkKIAloYW50cm9fZnJlZV9hdXhfYnVm
KGN0eCwgJmhldmNfZGVjLT50aWxlX3Nhbyk7CiAJaGFudHJvX2ZyZWVfYXV4X2J1ZihjdHgsICZo
ZXZjX2RlYy0+dGlsZV9ic2QpOwogCi0Jc2l6ZSA9IChWRVJUX0ZJTFRFUl9SQU1fU0laRSAqIGhl
aWdodDY0ICogKG51bV90aWxlX2NvbHMgLSAxKSAqIGN0eC0+Yml0X2RlcHRoKSAvIDg7CiAJaGV2
Y19kZWMtPnRpbGVfZmlsdGVyLmF0dHJzID0gRE1BX0FUVFJfTk9fS0VSTkVMX01BUFBJTkc7Ci0J
cmV0ID0gaGFudHJvX2FsbG9jYXRlX2F1eF9idWYoY3R4LCAmaGV2Y19kZWMtPnRpbGVfZmlsdGVy
LCBzaXplKTsKKwlyZXQgPSBoYW50cm9fYWxsb2NhdGVfYXV4X2J1ZihjdHgsICZoZXZjX2RlYy0+
dGlsZV9maWx0ZXIsIGZpbHRlcl9zaXplKTsKIAlpZiAocmV0KQogCQlnb3RvIGVycm9yOwogCi0J
c2l6ZSA9IChWRVJUX1NBT19SQU1fU0laRSAqIGhlaWdodDY0ICogKG51bV90aWxlX2NvbHMgLSAx
KSAqIGN0eC0+Yml0X2RlcHRoKSAvIDg7CiAJaGV2Y19kZWMtPnRpbGVfc2FvLmF0dHJzID0gRE1B
X0FUVFJfTk9fS0VSTkVMX01BUFBJTkc7Ci0JcmV0ID0gaGFudHJvX2FsbG9jYXRlX2F1eF9idWYo
Y3R4LCAmaGV2Y19kZWMtPnRpbGVfc2FvLCBzaXplKTsKKwlyZXQgPSBoYW50cm9fYWxsb2NhdGVf
YXV4X2J1ZihjdHgsICZoZXZjX2RlYy0+dGlsZV9zYW8sIHNhb19zaXplKTsKIAlpZiAocmV0KQog
CQlnb3RvIGVycm9yOwogCi0Jc2l6ZSA9IEJTRF9DVFJMX1JBTV9TSVpFICogaGVpZ2h0NjQgKiAo
bnVtX3RpbGVfY29scyAtIDEpOwogCWhldmNfZGVjLT50aWxlX2JzZC5hdHRycyA9IERNQV9BVFRS
X05PX0tFUk5FTF9NQVBQSU5HOwotCXJldCA9IGhhbnRyb19hbGxvY2F0ZV9hdXhfYnVmKGN0eCwg
JmhldmNfZGVjLT50aWxlX2JzZCwgc2l6ZSk7CisJcmV0ID0gaGFudHJvX2FsbG9jYXRlX2F1eF9i
dWYoY3R4LCAmaGV2Y19kZWMtPnRpbGVfYnNkLCBic2Rfc2l6ZSk7CiAJaWYgKHJldCkKIAkJZ290
byBlcnJvcjsKIAotCWhldmNfZGVjLT5udW1fdGlsZV9jb2xzX2FsbG9jYXRlZCA9IG51bV90aWxl
X2NvbHM7Ci0KIAlyZXR1cm4gMDsKIAogZXJyb3I6CmRpZmYgLS1naXQgYS9kcml2ZXJzL21lZGlh
L3BsYXRmb3JtL3ZlcmlzaWxpY29uL2hhbnRyb19ody5oIGIvZHJpdmVycy9tZWRpYS9wbGF0Zm9y
bS92ZXJpc2lsaWNvbi9oYW50cm9faHcuaAppbmRleCAyZDEyZTYwNWNiLi5jNWY2ODE4MmQxIDEw
MDY0NAotLS0gYS9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3ZlcmlzaWxpY29uL2hhbnRyb19ody5o
CisrKyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vdmVyaXNpbGljb24vaGFudHJvX2h3LmgKQEAg
LTE1MCw3ICsxNTAsNiBAQCBzdHJ1Y3QgaGFudHJvX2hldmNfZGVjX2N0cmxzIHsKICAqIEByZWZf
YnVmc19wb2M6CUludGVybmFsIHJlZmVyZW5jZSBidWZmZXJzIHBpY3R1cmUgb3JkZXIgY291bnQK
ICAqIEByZWZfYnVmc191c2VkOglCaXRmaWVsZCBvZiB1c2VkIHJlZmVyZW5jZSBidWZmZXJzCiAg
KiBAY3RybHM6CQlWNEwyIGNvbnRyb2xzIGF0dGFjaGVkIHRvIGEgcnVuCi0gKiBAbnVtX3RpbGVf
Y29sc19hbGxvY2F0ZWQ6IG51bWJlciBvZiBhbGxvY2F0ZWQgdGlsZXMKICAqIEB1c2VfY29tcHJl
c3Npb246CXVzZSByZWZlcmVuY2UgYnVmZmVyIGNvbXByZXNzaW9uCiAgKi8KIHN0cnVjdCBoYW50
cm9faGV2Y19kZWNfaHdfY3R4IHsKQEAgLTE2Myw3ICsxNjIsNiBAQCBzdHJ1Y3QgaGFudHJvX2hl
dmNfZGVjX2h3X2N0eCB7CiAJczMyIHJlZl9idWZzX3BvY1tOVU1fUkVGX1BJQ1RVUkVTXTsKIAl1
MzIgcmVmX2J1ZnNfdXNlZDsKIAlzdHJ1Y3QgaGFudHJvX2hldmNfZGVjX2N0cmxzIGN0cmxzOwot
CXVuc2lnbmVkIGludCBudW1fdGlsZV9jb2xzX2FsbG9jYXRlZDsKIAlib29sIHVzZV9jb21wcmVz
c2lvbjsKIH07CiAKCi0tIAoyLjk4LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2No
aXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
