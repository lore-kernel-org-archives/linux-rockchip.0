Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1DB606A31F
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 00:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bGmpl/PR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwKbcHZb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4H2yoeXYT7le9KDp0xo3bs4bQUSBL//LxJLXGU4gOJE=; b=bGmpl/PR5veza+octQ7Oar8rW4
	g9sYzBJJWrVCUzZCwGkn0ZhocVZl3u0x/fYRCZzgvP41nMcmHcFT6k0sPk4aRf4+/LHL3rkGRM2wt
	qCtFhwiEjBNSm9dSaTRiUxFpe2EvFx6aU04QwT0Ubpc+wWzbjC+iDIG2HLxCgRvO5OYBzaDqTtdAy
	ZFHkUnxK4iuqVjvrBYxL6bxU3ALSPFD0XRBQ9tnvsAZ9gINo2mF+zOhxcKp+OP7K96IGDNsZ2q76z
	p/EOjFXHUuIcOXQgwxJSAM2g7/SpIWx+XnDvS0Qxd4Yr5j6Q/EhRVMesdkstjs9whehJnXgens6FO
	y2BQfG/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKq-00000000j7i-3U6j;
	Fri, 01 Jan 2027 00:17:32 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKh-00000000j1k-3ICT
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 00:17:25 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso6180107f8f.0
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 16:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762642; x=1799367442; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=uwKbcHZbGNA0zohsXom32M3iO9TjKMKfLmLWlI7hAtTvHZnh2Wz02CxKLGOYcZLwbc
         DJcJ8lRnWh2+ZzNvoKmiCiCms5feNq/KDgoxPTLf3Jrze6k54IQPMSvifZaVO3Vp4Ie/
         MjB0XNYEQx88GlgCUtWNSLHU6stO9tZqwTSVdKIuGZ3M6y890ahwLG2QGSzeoytBGNp/
         IGtSolyJbtLt6uwzN1cstrTwTwLGly6lGgYKqyi48Uy22dliROtpmHdqd7g9w0kIdvYm
         O1gl7ymCVOWs1NLcxjx4+bM90MjtIon/Ie/PjTr96Ja1p3HXCvLBmpQ+jm4IJIFbO6uB
         +rAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762642; x=1799367442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=RNlSeSi1JILpud+8pKKwQelgVr7ijUagTa9vk854aEqxtR69tTSfzH541Ic2oQuCpV
         Ht3wzi1HxtUrbCH8vPGZmwIWca6Aq6fyYgmIaMXbim+oZwW35V4IE3lgjwVR4Fz9u1vi
         pdqckMmMpKJq36phqDPDL+0cLBcpZiKJrDh9oScVnzVfiaeX8NiY3hnoZmnMxNRdFUse
         aMimyuD9VrwyFDZs9Sj+er+tiSLJOP39s/if+3iijNI+U4ALtlPQ1ppTvF8OwAxvATIE
         QZufTO3h4sHwxKF6yKAKc5FBby0MV5H8JaObAQtfIi5rexqsfjrxDfFnZfnj2MNNM5e7
         wgWw==
X-Forwarded-Encrypted: i=1; AL+hErEpXuTamg6aIMaKNyHBn50O7XU+1YENu0dLROec+FfymaeXrnckShOkDgSJI2yROyYI9wO0/EA9Pu0VdjNlyg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFaasZd2rTlkcOT0Jnz6UJGVWI7TiWxIEj3yh866n2/5EbUr/V3
	1hpdMgKv1AcA+jBPrSmM1dMnAX+JQhuIeabTjJZkyEgE55gku5N9FWNP
X-Gm-Gg: AZFdTZdal+R7H3UQZs1RrkHWnW4wifANtCU+kFkBMtLCihAsNj8016WNzxADS0HXbOa
	9EnIOo3Jx3XJhUMNNfo9fsZ7Lp/MhAjDS/zeLT0aWf2v5q7g67UtOP7yGnKlmA9HbADH7ClEwHA
	D40yO+q8bO23nT+AwHHudxS6psAkrYo8cfoggHa2Zk0jNGzy9PCoZtlzj0MFfW9vF15pT3b9QsJ
	Vrya+pQC+G8jg/20EyFxQ/5LV6MRG7LhAopt4j0vWYkumWIteuqhqtJ5wE+lvYu5TA7khHTCUt3
	olEfJce+945IxRmVZ/SxSIpaKVFHRhrRcwCoy3+PV+NEUSrh/GnqBYbdRvM0VdVPUM6cpgtOM+z
	V4/zfg2XPTdWfZIZT73kiHtS8l1k8V4GYOSw6iHCvoJmv7jkaj+jb59sydNIWAHDg1RTV4OkJWQ
	dNL2/k3JC9KDPCayEFQNt66MOoorS8EK8QT3G8YZPpZyuLs+mp8HiYm+p5AUiRvSVitn5RSHPua
	52dClpNQFJBMR3Kfeaur+pwciazBzvb4K8ng2WvcStw85vhyhfdfQUO7+XH787ZjQpvfGtCdfoA
	0xE827RzNSOmHpDXYv0rthCPUVWgcesviRxEN0vLHqkOFfAK84WcFtMusfLQ/utHIQI/pV5Zn99
	ciU4=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr51625477f8f.15.1798762641792;
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:11 +0300
Subject: [PATCH 2/2] media: rkvdec: hevc: don't index the DPB with a
 missing reference
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270101-hevc-ref-idx-dpb-v1-2-4e0a5c5e8604@gmail.com>
References: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
In-Reply-To: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=3027;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=7gRLesle9ovbJyX+iIds9CcYaxyUmIkplf2qQ/BuAuU=;
 b=wEtMSwonanbB+hfuHnnMQb3o3mBdsg9dc1JOyd0c5NV4JkpmlZUTQJlQBpXaNRpXAF+zIcAxV
 hBmTqNA3UegDj6cb5au/OTXJrMHixIFR/fi2mej5XrNaC6WtWqKA5LK
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_161723_847104_44AC0AF5 
X-CRM114-Status: GOOD (  14.01  )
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

YXNzZW1ibGVfaHdfcnBzKCkgdXNlcyBlYWNoIGFjdGl2ZSByZWZfaWR4X2wwW10gYW5kIHJlZl9p
ZHhfbDFbXSBlbnRyeQpvZiB0aGUgc2xpY2UgcGFyYW1ldGVycyB0byBpbmRleCB0aGUgMTYtZW50
cnkgZHBiW10gYXJyYXkgb2YgdGhlIGRlY29kZQpwYXJhbWV0ZXJzLiBUaGUgZW50cmllcyBhcmUg
dTggYW5kIHRoZSBjb3JlIGRlbGliZXJhdGVseSBhY2NlcHRzCm91dC1vZi1yYW5nZSB2YWx1ZXMg
c3VjaCBhcyAweGZmIGZvciBtaXNzaW5nIHJlZmVyZW5jZXMsIHNvIHN1Y2ggYW4KZW50cnkgbWFr
ZXMgdGhlIGRyaXZlciByZWFkIHVwIHRvIGFib3V0IDQgS2lCIHBhc3QgdGhlIGFycmF5LCBiZXlv
bmQKdGhlIGNvbnRyb2wncyBhbGxvY2F0aW9uLgoKT25seSBsb29rIHVwIHRoZSBEUEIgZm9yIGlu
ZGV4ZXMgaW5zaWRlIGl0LCBhbmQgdHJlYXQgb3RoZXIgZW50cmllcyBhcwpzaG9ydC10ZXJtIHJl
ZmVyZW5jZXMgdGhhdCBkbyBub3QgYWZmZWN0IHRoZSBsb3ctZGVsYXkgZGVjaXNpb24uIFRoZQpp
bmRleCBpdHNlbGYgaXMgc3RpbGwgd3JpdHRlbiB0byB0aGUgUlBTIGFzIGJlZm9yZS4KCkZpeGVz
OiAzNTk1Mzc1YzIzMDEgKCJtZWRpYTogcmt2ZGVjOiBBZGQgSEVWQyBiYWNrZW5kIikKQ2M6IHN0
YWJsZUB2Z2VyLmtlcm5lbC5vcmcKQXNzaXN0ZWQtYnk6IENsYXVkZTpjbGF1ZGUtb3B1cy01LTUK
U2lnbmVkLW9mZi1ieTogT3JrdW4gRW1pbiBTYXLEsSA8c2FyaW9ya3VuZW1pbkBnbWFpbC5jb20+
Ci0tLQogLi4uL21lZGlhL3BsYXRmb3JtL3JvY2tjaGlwL3JrdmRlYy9ya3ZkZWMtaGV2Yy5jICAg
fCAzOCArKysrKysrKysrKysrLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjMgaW5zZXJ0aW9u
cygrKSwgMTUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9tZWRpYS9wbGF0Zm9y
bS9yb2NrY2hpcC9ya3ZkZWMvcmt2ZGVjLWhldmMuYyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0v
cm9ja2NoaXAvcmt2ZGVjL3JrdmRlYy1oZXZjLmMKaW5kZXggODhlOTBjNDM4ZS4uMzJlYjY3MTlm
MCAxMDA2NDQKLS0tIGEvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS9yb2NrY2hpcC9ya3ZkZWMvcmt2
ZGVjLWhldmMuYworKysgYi9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3JvY2tjaGlwL3JrdmRlYy9y
a3ZkZWMtaGV2Yy5jCkBAIC0zMzgsMjYgKzMzOCwzNCBAQCBzdGF0aWMgdm9pZCBhc3NlbWJsZV9z
d19ycHMoc3RydWN0IHJrdmRlY19jdHggKmN0eCwKIAkJbWVtc2V0KGh3X3BzLCAwLCBzaXplb2Yo
Kmh3X3BzKSk7CiAKIAkJZm9yIChpID0gMDsgaSA8IG51bV9sMF9yZWZzOyBpKyspIHsKLQkJCWNv
bnN0IHN0cnVjdCB2NGwyX2hldmNfZHBiX2VudHJ5IGRwYl9sMCA9IGRwYltzbF9wYXJhbXMtPnJl
Zl9pZHhfbDBbaV1dOwotCi0JCQlXUklURV9SUFMoISEoZHBiX2wwLmZsYWdzICYgVjRMMl9IRVZD
X0RQQl9FTlRSWV9MT05HX1RFUk1fUkVGRVJFTkNFKSwKLQkJCQkgIFJFRl9QSUNfTE9OR19URVJN
X0wwKGkpKTsKLQkJCVdSSVRFX1JQUyhzbF9wYXJhbXMtPnJlZl9pZHhfbDBbaV0sIFJFRl9QSUNf
SURYX0wwKGkpKTsKLQotCQkJaWYgKGRwYl9sMC5waWNfb3JkZXJfY250X3ZhbCA+IHNsX3BhcmFt
cy0+c2xpY2VfcGljX29yZGVyX2NudCkKLQkJCQlsb3dkZWxheSA9IDA7CisJCQl1OCBpZHggPSBz
bF9wYXJhbXMtPnJlZl9pZHhfbDBbaV07CisJCQlpbnQgaXNfbG9uZ190ZXJtID0gMDsKKworCQkJ
LyogSW5kZXhlcyBwYXN0IHRoZSBEUEIgbWFyayBtaXNzaW5nIHJlZmVyZW5jZXMuICovCisJCQlp
ZiAoaWR4IDwgVjRMMl9IRVZDX0RQQl9FTlRSSUVTX05VTV9NQVgpIHsKKwkJCQlpc19sb25nX3Rl
cm0gPSAhIShkcGJbaWR4XS5mbGFncyAmCisJCQkJCQkgIFY0TDJfSEVWQ19EUEJfRU5UUllfTE9O
R19URVJNX1JFRkVSRU5DRSk7CisJCQkJaWYgKGRwYltpZHhdLnBpY19vcmRlcl9jbnRfdmFsID4g
c2xfcGFyYW1zLT5zbGljZV9waWNfb3JkZXJfY250KQorCQkJCQlsb3dkZWxheSA9IDA7CisJCQl9
CisKKwkJCVdSSVRFX1JQUyhpc19sb25nX3Rlcm0sIFJFRl9QSUNfTE9OR19URVJNX0wwKGkpKTsK
KwkJCVdSSVRFX1JQUyhpZHgsIFJFRl9QSUNfSURYX0wwKGkpKTsKIAkJfQogCiAJCWZvciAoaSA9
IDA7IGkgPCBudW1fbDFfcmVmczsgaSsrKSB7Ci0JCQljb25zdCBzdHJ1Y3QgdjRsMl9oZXZjX2Rw
Yl9lbnRyeSBkcGJfbDEgPSBkcGJbc2xfcGFyYW1zLT5yZWZfaWR4X2wxW2ldXTsKLQkJCWludCBp
c19sb25nX3Rlcm0gPQotCQkJCSEhKGRwYl9sMS5mbGFncyAmIFY0TDJfSEVWQ19EUEJfRU5UUllf
TE9OR19URVJNX1JFRkVSRU5DRSk7CisJCQl1OCBpZHggPSBzbF9wYXJhbXMtPnJlZl9pZHhfbDFb
aV07CisJCQlpbnQgaXNfbG9uZ190ZXJtID0gMDsKIAotCQkJV1JJVEVfUlBTKGlzX2xvbmdfdGVy
bSwgUkVGX1BJQ19MT05HX1RFUk1fTDEoaSkpOwotCQkJV1JJVEVfUlBTKHNsX3BhcmFtcy0+cmVm
X2lkeF9sMVtpXSwgUkVGX1BJQ19JRFhfTDEoaSkpOworCQkJaWYgKGlkeCA8IFY0TDJfSEVWQ19E
UEJfRU5UUklFU19OVU1fTUFYKSB7CisJCQkJaXNfbG9uZ190ZXJtID0gISEoZHBiW2lkeF0uZmxh
Z3MgJgorCQkJCQkJICBWNEwyX0hFVkNfRFBCX0VOVFJZX0xPTkdfVEVSTV9SRUZFUkVOQ0UpOwor
CQkJCWlmIChkcGJbaWR4XS5waWNfb3JkZXJfY250X3ZhbCA+IHNsX3BhcmFtcy0+c2xpY2VfcGlj
X29yZGVyX2NudCkKKwkJCQkJbG93ZGVsYXkgPSAwOworCQkJfQogCi0JCQlpZiAoZHBiX2wxLnBp
Y19vcmRlcl9jbnRfdmFsID4gc2xfcGFyYW1zLT5zbGljZV9waWNfb3JkZXJfY250KQotCQkJCWxv
d2RlbGF5ID0gMDsKKwkJCVdSSVRFX1JQUyhpc19sb25nX3Rlcm0sIFJFRl9QSUNfTE9OR19URVJN
X0wxKGkpKTsKKwkJCVdSSVRFX1JQUyhpZHgsIFJFRl9QSUNfSURYX0wxKGkpKTsKIAkJfQogCiAJ
CVdSSVRFX1JQUyhsb3dkZWxheSwgTE9XREVMQVkpOwoKLS0gCjIuOTguMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxp
bmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
