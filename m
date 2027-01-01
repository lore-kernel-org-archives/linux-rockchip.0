Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CAB606A68B
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 00:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bZD0KFlW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U63tNwjy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HN4z2mOxakghUU0z6bY2juKPAf6p5oIxI/165vWOzBo=; b=bZD0KFlWCGkT9Jse4pYvmgwQ10
	WsmcEb43sr0e+t/IgqPtWlQaymyM7TS9Yl4U4kxbXgtotAHsWtqma+VlysypMKKIkkzCF4tnhXE6Z
	n2vMdD6MzA+A12M1iGD2T2MFr+OA05oahcRjD0ea/aeBDkVPzMSthlP31UTMTsb63rofGhKyxeu9t
	ZvY99YQ7He9qY2hARn9UvQeM9eExtbSfRCquZKVmIsrWrZQNECUvGPBcE9pOj3nHKLSddHTLOFdes
	VCSZ4DNIa7W9H8+LZzVe1QKC3aM4HWOr4C5G+yfcjW9q4AHlEFY5OLXyNgN4CvGoWSCJh3DPrdPOQ
	FHrn/q5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNQ-00000000jcq-2rQJ;
	Fri, 01 Jan 2027 00:20:12 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNN-00000000jZq-127s
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 00:20:10 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-49d05d51553so59155275e9.2
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 16:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762807; x=1799367607; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
        b=U63tNwjyBx4FcdfcI1KMoD7dPGWLjviLSWwKtu/8PdFI+dR+/d7Dbtbl15IQS+20CP
         JBXbtflmMbKP/UDSENyteQ4ifr7pAwZtlFP+LRTmXTfMw82a6dsgVSbNtviSnTjv2S0l
         jsqT84hpvb5IFkJzcnY/PkjRclq18JL2Ti+XMtZwlU4KVm4lBplOQo+/jzFeaZeAejyt
         5GhoA37/or36Zy0iEO47C4hUbwDxifjUbeB/AM17Fnnbvd4ndm+GM3+cqtrCekRUNpBV
         Lc0x9yJkMUT4REsc7PDFCUHOBaf7EaT/ptBvXYGZ6m+uXZrS3E9c118I15akGp9FJ+Zt
         p/Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762807; x=1799367607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
        b=zqaiM+hsP35Hz6czcpkbbvbejc+sIHWoFyHEr2MJIRxlXWWZnMuj8k0D0hlxkMLOuU
         SJHc2BQtOGAyCYRN6m/eL0SFSNQAHG62V4hl7M2mlpFtGTcQrKRyRDkYBqn0Ys0dPA1c
         I/SjJabwd5PeiOnq1JHydsPsbXfVBPRQVoJiwAT+qtJ/QT//jVW0BJNorF0wemH9hw9K
         VtnMaoDTPflilonHdKQG0Sb38GtruXTPMiWqUUEj+wk5YzWDOwqz+HLkVu030vO4o6Mw
         hpBOHnMmf9VBv3bb/pvOwATIeaHtox5pLDsETHikCrSjWCtV+N7f6p9BKjSHqbjCcJCa
         86Rw==
X-Forwarded-Encrypted: i=1; AL+hErGkfgrUhOxE4RIPXQBaF9Ny42hNRaUnNPPzB1Xw8LlESRbfbquqgihofT7Fon4ii67xVeCanATrDZraXH4I/w==@lists.infradead.org
X-Gm-Message-State: AB4q+uGbmEq43/AzUCsD04X4XN3e+N/pNZXnH/bakdrkBgrbHFhISS89
	d//oSNTjH98StYisN4A0He8CrWWv3i55TgLKWrZiXZr5o8pUuZdgOVcS
X-Gm-Gg: AZFdTZcVLgTKbkcsXbffHxFChf5RS1+BgxNmKgT4MJJSOWW5uSMsmG3eSMgAVmJp3zh
	ykbfmIq3gaX74RdgRZFjd2rjyzjgEhyssOvjrYdF1HwV5/J5H+EhU7EIwGU9ZTeG+kKGvTVTdoT
	/AfzmqnVwUNUzlGU4XFKZRR1d7faQ123qhoy7kg/bocvbp4SeZw9+iHolu5EiXanFVLRmiSJfMc
	i+p7HI0zrESEtPhCuVLFug0FEfNkKndwq7Ogs7FJZgpAl7Tb8sbceYlHuGBlGW5IiSy4Brbl7gV
	FYjQUSuKsTO+I6pD0UVVX0i4qMf34qltNd5LfaoRf+27vJym14rgiqJLoTYogrKYUeOclgYdBbt
	5KA8hRcltKRcc82atC4dztfarkw8ZpyH9uZPdoP0mCbbS3GQXEScPKbG+77mSRpyUDGEHgvvNT7
	VHhObDp6WnpRnp10rSEVeJ7fYS2v7mIPedC8CEF8qELvDWQdvpormkyElb3pODoJEmHyVEaet82
	Z4QzK/7E0FaY+J5fndJltHlSZk2MDW79TTZ+AjodWs4NhQHAhUILDrvbLgxvFfGRx0MJDMqgg4v
	dXMYeWx43YM/L+pV/9uhN7pZuzCgtkwXWwDlhvTYdwLuY1LJlf0K6ZHi7Q==
X-Received: by 2002:a05:600c:699a:b0:4bf:4898:2f17 with SMTP id 5b1f17b1804b1-4bf48982fe4mr47270425e9.5.1798762807242;
        Thu, 31 Dec 2026 16:20:07 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:06 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:59 +0300
Subject: [PATCH 2/4] media: verisilicon: Reject G2 VP9 frames larger than
 the decoded format
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-2-d4670d050f40@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=1870;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=CWtNptMAiu4d15T8ZuuRSEGzZsPiDUpE97b/5jPbQgE=;
 b=vWNVYqs4kaOnMsBZ1MgBB4uPHk8zRJdOa6Ar4H/d5Z5F6/+wV0yKr5vG3F/TgPASUu/rW9sob
 L/kj6NMPeMQBs+gvdFI7FuhK3YPr1pTiRq5BzfPiff2IJH8K+bKt5/p
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_162009_308838_BB1A6FF2 
X-CRM114-Status: GOOD (  11.11  )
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

ZnJhbWVfd2lkdGhfbWludXNfMSBhbmQgZnJhbWVfaGVpZ2h0X21pbnVzXzEgb2YgdGhlIFZQOSBm
cmFtZSBjb250cm9sCmFyZSBub3QgY2hlY2tlZCBhZ2FpbnN0IGFueXRoaW5nLCBhbmQgdGhlIEcy
IGRlY29kZXIgaXMgcHJvZ3JhbW1lZCB3aXRoCnRoZW0uIFRoZSBjaHJvbWEgYW5kIG1vdGlvbiB2
ZWN0b3Igb2Zmc2V0cyBpbiB0aGUgZGVzdGluYXRpb24gYnVmZmVyIGFyZQpjb21wdXRlZCBmcm9t
IHRoZSBkZWNvZGVkIChyZWZlcmVuY2UpIGZvcm1hdCwgc28gYSBmcmFtZSB0aGF0IGlzIGxhcmdl
cgp0aGFuIHRoYXQgZm9ybWF0IG1ha2VzIHRoZSBkZWNvZGVyIHdyaXRlIHBhc3QgdGhlIGVuZCBv
ZiB0aGUgYnVmZmVyLgpya3ZkZWMgcmVqZWN0cyBzdWNoIGZyYW1lczsgaGFudHJvIGRvZXMgbm90
LgoKUmVqZWN0IGZyYW1lcyB0aGF0IGFyZSB3aWRlciBvciB0YWxsZXIgdGhhbiB0aGUgZGVjb2Rl
ZCBmb3JtYXQuIFNtYWxsZXIKZnJhbWVzLCBhcyBzdHJlYW1zIHdpdGggc3BhdGlhbCBsYXllcnMg
aGF2ZSwgYXJlIHN0aWxsIGFjY2VwdGVkLiBUaGlzCmZvbGxvd3Mgd2hhdCB3YXMgZG9uZSBmb3Ig
QVYxIGluIGNvbW1pdCAwMmIzY2NkYjc0YTcgKCJtZWRpYToKdmVyaXNpbGljb246IFJlamVjdCBB
VjEgZnJhbWVzIGxhcmdlciB0aGFuIHRoZSBDQVBUVVJFIGZvcm1hdCIpLgoKRml4ZXM6IGUyZGE0
NjU0NTVjZSAoIm1lZGlhOiBoYW50cm86IFN1cHBvcnQgVlA5IG9uIHRoZSBHMiBjb3JlIikKQ2M6
IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKQXNzaXN0ZWQtYnk6IENsYXVkZTpjbGF1ZGUtb3B1cy01
LTUKU2lnbmVkLW9mZi1ieTogT3JrdW4gRW1pbiBTYXLEsSA8c2FyaW9ya3VuZW1pbkBnbWFpbC5j
b20+Ci0tLQogZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNvbi9oYW50cm9fZzJfdnA5
X2RlYy5jIHwgOCArKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKQoKZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vdmVyaXNpbGljb24vaGFudHJvX2cyX3Zw
OV9kZWMuYyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vdmVyaXNpbGljb24vaGFudHJvX2cyX3Zw
OV9kZWMuYwppbmRleCA3ODEwMGQxYzdlLi5lMjYzOWFjYWFhIDEwMDY0NAotLS0gYS9kcml2ZXJz
L21lZGlhL3BsYXRmb3JtL3ZlcmlzaWxpY29uL2hhbnRyb19nMl92cDlfZGVjLmMKKysrIGIvZHJp
dmVycy9tZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNvbi9oYW50cm9fZzJfdnA5X2RlYy5jCkBAIC0z
OSw2ICszOSwxNCBAQCBzdGF0aWMgaW50IHN0YXJ0X3ByZXBhcmVfcnVuKHN0cnVjdCBoYW50cm9f
Y3R4ICpjdHgsIGNvbnN0IHN0cnVjdCB2NGwyX2N0cmxfdnA5XwogCQlyZXR1cm4gLUVJTlZBTDsK
IAkqZGVjX3BhcmFtcyA9IGN0cmwtPnBfY3VyLnA7CiAKKwkvKgorCSAqIFRoZSBkZWNvZGVyIHdy
aXRlcyB0aGUgZnJhbWUgaW50byBhIGJ1ZmZlciBsYWlkIG91dCBmb3IgdGhlCisJICogZGVjb2Rl
ZCBmb3JtYXQsIHNvIHRoZSBmcmFtZSBoYXMgdG8gZml0IGluIHRoYXQgZm9ybWF0LgorCSAqLwor
CWlmICgoKmRlY19wYXJhbXMpLT5mcmFtZV93aWR0aF9taW51c18xID49IGN0eC0+cmVmX2ZtdC53
aWR0aCB8fAorCSAgICAoKmRlY19wYXJhbXMpLT5mcmFtZV9oZWlnaHRfbWludXNfMSA+PSBjdHgt
PnJlZl9mbXQuaGVpZ2h0KQorCQlyZXR1cm4gLUVJTlZBTDsKKwogCWN0cmwgPSB2NGwyX2N0cmxf
ZmluZCgmY3R4LT5jdHJsX2hhbmRsZXIsIFY0TDJfQ0lEX1NUQVRFTEVTU19WUDlfQ09NUFJFU1NF
RF9IRFIpOwogCWlmIChXQVJOX09OKCFjdHJsKSkKIAkJcmV0dXJuIC1FSU5WQUw7CgotLSAKMi45
OC4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2Nr
Y2hpcAo=
