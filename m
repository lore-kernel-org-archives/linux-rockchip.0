Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577C6606A685
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 00:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wJGK0l94;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdU8yxzl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AIobNY4Kq00Le9SWfyfaZA0ZmatzmkeKfFPjqY3mCAk=; b=wJGK0l94H/7wsw9qxGNJe6IyHv
	pM14ewUCyoz33pbcnhDo7ddu8BdKTgKz/5ptjTghSrQoe/te/NX+WGx394xO9vxiD0GhipzK2LI9+
	Ivq5cxoKTv9NtBhrPi17nTq1MtixuK30QX0uvatlw+6kFB+6qTnGXAy/OEBe7Gp4DfoHNLmK786dh
	yvRnYVEMkH7PHaa9z78MlKdHDym/WtDcmfODuQL46OR+V+77jekko93+tGgTBoqjOvb+4CLRbI9n7
	nL6beAepf5MF4e+fB1NmnYiIo1n+3qwnwQEwPwKA8tbAFXZCM88Oze+UNeQ1VvHmA0HsL/3L1aOZE
	5DgpHqfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNQ-00000000jcx-3A0Q;
	Fri, 01 Jan 2027 00:20:12 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNO-00000000jaF-1f2e
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 00:20:11 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso59541355e9.0
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 16:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762808; x=1799367608; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
        b=WdU8yxzlY78nAUZblQJcJgZSXb49dnPaYmljJJPX3WhNDab7OFYy5pLnqz+I9fYxlx
         oXTSSN4HDlmRnyYenqguLlbNqtoFwmUMXyDUp6UIIhWPSm7n8Ql6jn4ZtT43rmo02Q4M
         8eB/mamoSIE3lSY1h2eVEwcQ3drhijBq8rn3H5PMQLIxI/Se42hk+zXk3fRFOu5UQ/BV
         MqnQ6l7nTrAr07efUltjpBk6EQzdqFBAH+sQfbJaDpLUeqnyR+Mq3G7lXCie0nt2qZ6G
         cztdkcFKdrfBIoKbor1Cyp3Rcpw6Q6QdxkgIvm1x5ltTVOsurCB2GXyc+uZ9yS7G/sE/
         b82A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762808; x=1799367608;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
        b=L6okVSPvZY7/NlwJuRI9XQoInczT/v/i8SNHuwr6cfdCGE6Dl7s2tP5YQesBveVl0+
         zKA5XfhI0aQsZPQt+Zupmx7YsUFwE922LfcYVUdwI23Ss50pmnbIwPBjfJDwdUT2Q6u3
         i42WjoNTFcO+/4ZAG0g9h3viw3Vkg7gIyGCr2th6rq+zdhsKvkUc4C85gBpoDVQNr1FX
         O8logRh0ksLeu4EOYNs6LBkI1x9mz3QzT/++KlFDNIMnb4n2y/PXIN4uBOvD4QZ4CdZI
         GPHkWAtlbpAddiOp9wZegdRZ8K5XB5O12pvR99aIpozZwAn9lnhW4rfLC8mvJXXbYMnO
         gzew==
X-Forwarded-Encrypted: i=1; AL+hErFJC+CaQEQF4oUCpg3sJQfBo6Hv+EVy0fJFaFAFpWncvEdX3k1tzsbPzZTT2WxoH7ifFMNaLq3cLZzxJjKqWA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH1omsKnnam1edZsZvniAHeqnNzhMUf3eW/DLvrALTL4d+u1q/4
	hHLJBvMWuMYena3TvO/94qzSRo3mVDQ0OMUgxAhqFUVLW0ncfGe8fs9AeCa+v64z
X-Gm-Gg: AZFdTZeuGfA3ryxfv1UYlAOR+N1dfTSfo3XZBRgXHFG89KadSq6Yl/CfEJztTgHNNqX
	z8wq2xHwbb6Q50lc/JH4BSeFGOiEDYhij4t6WUTWqOdHAesU0NbV/WhMJrXbP7Qb+40DlYjjSqo
	SefofefmFWjav5vM/yxOLPH8KpwMtovlWVtvADCGvG1HZfuuXFK6wnhkUEA5QMK+LOiTF27FgAa
	15fi5MphIYrQz0opWlcNE1WPt7Ve2HfU+BkDl0cPvLYRKGqX9fUBLo5mfszW9NmivirWL3nNHiM
	TVGP9Hw4aMrl5u14x8ymBV5YSyVpFszSEji98ZnqY58TKImVHH5HLsXAP4uzfrRMZFk/l7lf9/d
	pYsVotkHbxIFv6iNme00og+Son8rMi3sgfIv7pWcjnEHSJ9aLABgTv+SNHqRjkZOMglwNk0ziM7
	0aagkVSQvmVtH1v7FFsdK/iqiqKv3s6rNUpoKsDugfT1tH6Pr9zFJ9aTqAyFlugftmNapGUu7oH
	TqSQwujx9GATIhcK/mIxiEPEBiekq4nqIt7sqslbX3E8/tznztBmeISRNQwHQHgDUf0V1hPkUwx
	LQeBnjDvYLdCNx0i4bIzfi/PHZB6f5uyfaoWBaJtrg92DWzKzxIVAsYZFA==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr461579555e9.30.1798762808438;
        Thu, 31 Dec 2026 16:20:08 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:08 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:00 +0300
Subject: [PATCH 3/4] media: verisilicon: Reject HEVC pictures larger than
 the decoded format
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-3-d4670d050f40@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=1691;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=NP0XMiqOY4Qlop9mIfPGk3IhahYeo38bvQh+KZAV4+A=;
 b=54BpMJlqW1PF+oPEBG+oYJMogO1+ZqaZMGSonBy3auAbbXxnRIqjA3zBgSl9BQIsPPnW0FFfw
 zkxZWAqUFU2BnmWVZGs5s331/StdGkQC0v0iWVpBqA+3cZeX9fYpnbU
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_162010_444930_B8992D7C 
X-CRM114-Status: GOOD (  11.99  )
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

aGFudHJvX2hldmNfdmFsaWRhdGVfc3BzKCkgb25seSBjaGVja3MgdGhlIFNQUyBwaWN0dXJlIHNp
emUgd2hlbiB0aGUKQ0FQVFVSRSBmb3JtYXQgaXMgTlYxMl80TDQuIEZvciB0aGUgb3RoZXIgZm9y
bWF0cywgTlYxNV80TDQgYW5kIHRoZQpwb3N0LXByb2Nlc3NlZCBOVjEyIGFuZCBQMDEwLCB0aGUg
cGljdHVyZSBzaXplIGlzIG5vdCBjaGVja2VkIGF0IGFsbCwKd2hpbGUgdGhlIGRlY29kZXIgd3Jp
dGVzIHRoZSBwaWN0dXJlIGFuZCBpdHMgbW90aW9uIHZlY3RvcnMgYXQgb2Zmc2V0cwpjb21wdXRl
ZCBmcm9tIHRoZSBkZWNvZGVkIChyZWZlcmVuY2UpIGZvcm1hdC4gV2hlbiB0aGUgcG9zdC1wcm9j
ZXNzb3IKaXMgdXNlZCwgdGhhdCBidWZmZXIgaXMgdGhlIHBvc3QtcHJvY2Vzc29yJ3MgYXV4aWxp
YXJ5IGJ1ZmZlciwgd2hpY2ggaXMKYWxzbyBzaXplZCBmcm9tIHRoZSBkZWNvZGVkIGZvcm1hdC4K
ClJlamVjdCBhbiBTUFMgd2hvc2UgcGljdHVyZSBpcyB3aWRlciBvciB0YWxsZXIgdGhhbiB0aGUg
ZGVjb2RlZCBmb3JtYXQsCndoYXRldmVyIHRoZSBDQVBUVVJFIGZvcm1hdCBpcy4gRm9yIE5WMTJf
NEw0IHRoZSBleGlzdGluZyBjaGVja3MgYWxyZWFkeQppbXBseSB0aGlzLgoKRml4ZXM6IDBkMjUx
N2IzNzY1YSAoIm1lZGlhOiBoYW50cm86IFN1cHBvcnQgTlYxMiBvbiB0aGUgRzIgY29yZSIpCkNj
OiBzdGFibGVAdmdlci5rZXJuZWwub3JnCkFzc2lzdGVkLWJ5OiBDbGF1ZGU6Y2xhdWRlLW9wdXMt
NS01ClNpZ25lZC1vZmYtYnk6IE9ya3VuIEVtaW4gU2FyxLEgPHNhcmlvcmt1bmVtaW5AZ21haWwu
Y29tPgotLS0KIGRyaXZlcnMvbWVkaWEvcGxhdGZvcm0vdmVyaXNpbGljb24vaGFudHJvX2hldmMu
YyB8IDkgKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspCgpkaWZmIC0t
Z2l0IGEvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNvbi9oYW50cm9faGV2Yy5jIGIv
ZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNvbi9oYW50cm9faGV2Yy5jCmluZGV4IDgz
YWVjZTQyNmQuLmEzZDE2MWFlOTMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0v
dmVyaXNpbGljb24vaGFudHJvX2hldmMuYworKysgYi9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3Zl
cmlzaWxpY29uL2hhbnRyb19oZXZjLmMKQEAgLTE0Nyw2ICsxNDcsMTUgQEAgc3RhdGljIGludCBo
YW50cm9faGV2Y192YWxpZGF0ZV9zcHMoc3RydWN0IGhhbnRyb19jdHggKmN0eCwgY29uc3Qgc3Ry
dWN0IHY0bDJfY3QKIAkJCXJldHVybiAtRUlOVkFMOwogCX0KIAorCS8qCisJICogVGhlIGRlY29k
ZXIgd3JpdGVzIHRoZSBwaWN0dXJlIGludG8gYSBidWZmZXIgbGFpZCBvdXQgZm9yIHRoZQorCSAq
IGRlY29kZWQgZm9ybWF0LCBhbHNvIHdoZW4gdGhlIHBvc3QtcHJvY2Vzc29yIGlzIHVzZWQsIHNv
IHRoZQorCSAqIHBpY3R1cmUgaGFzIHRvIGZpdCBpbiB0aGF0IGZvcm1hdC4KKwkgKi8KKwlpZiAo
c3BzLT5waWNfd2lkdGhfaW5fbHVtYV9zYW1wbGVzID4gY3R4LT5yZWZfZm10LndpZHRoIHx8CisJ
ICAgIHNwcy0+cGljX2hlaWdodF9pbl9sdW1hX3NhbXBsZXMgPiBjdHgtPnJlZl9mbXQuaGVpZ2h0
KQorCQlyZXR1cm4gLUVJTlZBTDsKKwogCXJldHVybiAwOwogfQogCgotLSAKMi45OC4wCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2No
aXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
