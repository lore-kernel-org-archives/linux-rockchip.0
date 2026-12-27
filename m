Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED632606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 27 Dec 2026 06:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NfqlaHR7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvTexcRb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IaSNnJ+0LoU16dJq9WZi6thXzME1jTplGcvlvh6Jpws=; b=NfqlaHR7tIKjTjjh/slg1AwB2C
	XlCuwvn9HAGxg+XZIpM4QcvN0Rcs+W1XV+2VMOCaYjtNtiQpXlkALNW1PpAKdIFlqhOqYN8PDq1kb
	rqNE6o90Yc7bs8zRWWPMQMj28xg8UVXJN8GF0cdIJdjDzdndx/4PMpmiQaVaHHSyFMPAByrRsw7Cb
	Zo+AZpHJqgzqCTERseKqGZ4sdFfynjalDGa+f5YpUmySHFGa/eSuAmAKyJGYLodOuUifVGEQF/hhi
	5r96ldBa2WIz69+Glc+qfbrkfILQG2HUUeDIUvMWAhg6uCEsNbfqqSS37zOfDXBiw9vuwyqSt3SDT
	3FEtuTxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhi4L-00000000VQf-47vz;
	Sun, 27 Dec 2026 06:49:25 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhi4I-00000000VPu-1QTf
	for linux-rockchip@lists.infradead.org;
	Sun, 27 Dec 2026 06:49:23 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so32658195e9.0
        for <linux-rockchip@lists.infradead.org>; Sat, 26 Dec 2026 22:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798354160; x=1798958960; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGM307HkEd6oqSma64LqRkhZXh06YL4hJ9YAU5tMz/c=;
        b=DvTexcRbc0CwZn72fU+5F/vmsnCqqAIw8R6ulRaKPHTkNmRL4YQDd7wwCAaN7kb3q3
         x0p0B2J8G/3Mkyv6cfaJVYwlsbZAas3mDazzeR83vmnNQkfRM7GgP6oxpxm49tfvdGyy
         1v0oc/a9KWFKPkDPbGI7VQjyT4FaVij0I5XDvQrkMokfbJ4eqN2yzw6Wf3Z4bG+exMRn
         BsvNU3EkFe2FHH4GRmDS1fPKVt1NyqzQBzQnmyddOeP1kSrILujMpvUxVW9idtDuoObx
         htJYYDhQMDlGfWqmTct6wqoQDu96R2OXsJjJyHOR0iszmkYzpKDBAfA4uMnN7Gasc1KP
         Dn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798354160; x=1798958960;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGM307HkEd6oqSma64LqRkhZXh06YL4hJ9YAU5tMz/c=;
        b=LB3+GrIUKBnTsEGHqHw740nk+NezoKgyn8IRjcetR/zOiNj3LcXxiFVnYGpDsJbFd/
         1bc/Dr3/9HGQlwvkAWN6960GdnFzBEphYbGqkNAUWowlctQMlyI6Gj5RKlhR1qwweTY8
         ypu0Fxwi4OQ8hUmhyZep+QgSEcPmKGku14h2t5wxV+jpHfzkYq/XcdoDL2UMwlH+13pM
         ErbV9vywa9McvOrOnT8Tu25CzOYi1ld4sEt+HvlI3SNeNqRGltY6ao0MevRGNRx1xT4j
         LhKNyz7onWyTUOCMSn7JBjjBtEiJHJQbXg5wqKG1XuYbBqGQUNmrgdXlFsUa2OIVOOJE
         PwGg==
X-Forwarded-Encrypted: i=1; AL+hErECcg3ROmvkH9FJ/sDMb0NRR+prUdv4Zl+NRkJFmvwvP6cWeqW2+0/nO7SVOfUNHe0rnWafdeRFbRhoUgsEuA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEq6tKpkpwLkypQl2+ObZnu1wCwNp8ZpU5bOT0tv0Gf1ydHXpSp
	BpdN8SS6XV9BHf7jB+Yr0WBzOVLUddbxII6TFekoYS+/W1HIDayzBS4v
X-Gm-Gg: AZFdTZeIkPfBRvPb+NCVna2++QKO6ivwQMjIQyO1P2IBOaSgNEEN4dN3MdS9CnY6SHG
	7rtQ1tBaMb5zCP65h70xXAr0FrVjVJwJhysPjiLuYbyPHrBEro1fZVH+Z8b//jRd4nqgIlVXctz
	+ePY4s0KFGntfh/9ZEVO7LJ27XLU500K5JtPAwRyv2ai9JHlUNVuq0iab3oWs6x3VlM+5j2toYv
	kC4APaSrGMDB1x/M6JQ09VsSI9F9yj5nPSw2L12A8PErcbdIW14i1BbhZS9jqow3/d3KYjAuwqO
	3/aOJ4Ry5V2rqJzg+qSNwsyPAGJxLWOuszOcUtXZQnuS+Re750SxyA1j9/14ix2zqIFqPKgCphm
	1HAkljX87GonGIAIY9qa0EQswM+eeabtBbpz7aJ/c/wVhGeC0A+Cpxa0SfMKRaXwUgkAyTqfYH1
	YidQE2kFhXQt/AZUOb5uLZJB3NAuQmQ8Q+/RoN+JfKo6VVomJAtw8JUciqlznJll/Xxjnqe/HLK
	3F+46QRpnVLjFqKB06D50DZQfgkyxM+0V+w97KO+RBz8ngo8cg1x5H6+WjjZyNn9XIqNxXlO55i
	BJevojw3QVlInT5hpnOBULsKBMp9pGQkQOPd0xx1ipfVM7/4tgqCMq1y3Ypsk01qWtoAyB7/DFz
	ZWb5pwk/KjaxJkwGjo9OT8dG3//2zYs2JA49+aRHWsyCP3Q==
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id 5b1f17b1804b1-4bdcf8ed148mr258438075e9.34.1798354159999;
        Sat, 26 Dec 2026 22:49:19 -0800 (PST)
Received: from DESKTOP-MARC ([2a00:1d36:9c45:b400:6b:8c9d:91de:5d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm620702435e9.12.2026.12.26.22.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:49:18 -0800 (PST)
From: =?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?= <ymiracuzumculer@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	=?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?= <ymiracuzumculer@gmail.com>
Subject: [PATCH] drm/rockchip: Only expose dirtyfb when self refresh is used
Date: Sun, 27 Dec 2026 09:49:14 +0300
Message-ID: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_224922_414174_A24E4674 
X-CRM114-Status: GOOD (  18.00  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q29tbWl0IDZjODNjYTc5NWYyYyAoImRybS9yb2NrY2hpcDogVXNlIGRpcnR5ZmIgaGVscGVyIikg
bWFkZSBESVJUWUZCCmdvIHRocm91Z2ggZHJtX2F0b21pY19oZWxwZXJfZGlydHlmYigpIHNvIHRo
YXQgZnJvbnRidWZmZXIgcmVuZGVyaW5nCndha2VzIHVwIHBhbmVscyB1c2luZyBzZWxmIHJlZnJl
c2ggKFZPUCB3aXRoIGFuYWxvZ2l4IGVEUCBQU1Igb24KUkszMzk5KS4gVGhlIGhlbHBlciBkb2Vz
IGEgYmxvY2tpbmcgYXRvbWljIGNvbW1pdCB0aGF0IHdhaXRzIGZvciB0aGUKbmV4dCB2Ymxhbmsu
CgpWT1AyIChSSzM1NjgvUkszNTg4KSBuZXZlciBpbml0aWFsaXNlcyB0aGUgc2VsZiByZWZyZXNo
IGhlbHBlcnMsIHNvIG9uCnRob3NlIFNvQ3MgdGhlIGhvb2sgb25seSBhZGRzIGxhdGVuY3k6IHRo
ZSBYb3JnIG1vZGVzZXR0aW5nIGRyaXZlcgpjYWxscyBESVJUWUZCIGZyb20gaXRzIGJsb2NrIGhh
bmRsZXIgYWZ0ZXIgZXZlcnkgZGFtYWdlZCBmcmFtZSwgYW5kCmVhY2ggY2FsbCBibG9ja3MgdGhl
IFggc2VydmVyIHVudGlsIHRoZSBuZXh0IHZibGFuay4gT24gYW4gT3JhbmdlIFBpIDUKKFJLMzU4
OFMsIEhETUkgMTkyMHgxMDgwQDYwLCBYb3JnIDIxLjEuMTYgbW9kZXNldHRpbmcgd2l0aCBnbGFt
b3Igb24KTWFsaS1HNjEwKSBzYW1wbGluZyB0aGUgWCBzZXJ2ZXIncyAvcHJvYyBzdGF0ZSBldmVy
eSAxMCBtcyB3aGlsZQpkcmFnZ2luZyBhIHdpbmRvdyBmb3IgMjAgcyBnYXZlOgoKICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIGhvb2sgcHJlc2VudCAgICBob29rIG5vdCBleHBvc2Vk
CiAgdGltZSBpbiBEIHN0YXRlICh3YWl0X2Zvcl92YmxhbmtzKSAgODgtOTEgJSAgICAgICAgIDAg
JQogIGxvbmdlc3QgdW5pbnRlcnJ1cHRlZCB3YWl0ICAgICAgICAgIH4xMDAwIG1zICAgICAgICAw
IG1zCiAgd2FpdHMgbG9uZ2VyIHRoYW4gMzAgbXMgICAgICAgICAgICAgPjE1ICAgICAgICAgICAg
IDAKClRoZSBob29rIGNhdXNlcyB0aGUgc2FtZSB3YWl0cyB3aXRoIGdsYW1vciBkaXNhYmxlZCwg
c28gdGhpcyBpcyBub3QgYQpHUFUgaXNzdWUuIFRoZSB2aXNpYmxlIHJlc3VsdCBpcyBzdHV0dGVy
aW5nIHdpbmRvdyBtb3Zlcywgd2hpY2ggYXJlCnNtb290aCB3aXRob3V0IGl0LgoKT25seSBleHBv
c2UgLmRpcnR5IHdoZW4gYXQgbGVhc3Qgb25lIENSVEMgb2YgdGhlIGRldmljZSB1c2VzIHNlbGYK
cmVmcmVzaC4gV2l0aG91dCBpdCwgRElSVFlGQiByZXR1cm5zIC1FTk9TWVMgYW5kIHRoZSBtb2Rl
c2V0dGluZyBkcml2ZXIKZGlzYWJsZXMgZGlydHkgdXBkYXRlcyAoIkRpc2FibGluZyBrZXJuZWwg
ZGlydHkgdXBkYXRlcywgbm90CnJlcXVpcmVkLiIpLCB3aGljaCBpcyB0aGUgY29ycmVjdCBiZWhh
dmlvdXIgZm9yIGNvbnRpbnVvdXNseSBzY2FubmVkCm91dCBkaXNwbGF5cy4gRGV2aWNlcyB3aG9z
ZSBDUlRDcyB1c2Ugc2VsZiByZWZyZXNoIGtlZXAgdGhlIGN1cnJlbnQKYmVoYXZpb3VyLgoKQSBz
aW1pbGFyIHVuY29uZGl0aW9uYWwgcmVtb3ZhbCB3YXMgcHJvcG9zZWQgZm9yIFJLMzM5OSBpbiAy
MDIxIGJ5IFRvbmkKU3BldHM7IHRoaXMgdmVyc2lvbiBrZWVwcyBkaXJ0eWZiIHdoZXJlIHNlbGYg
cmVmcmVzaCBuZWVkcyBpdC4KClRoZSBjYXVzZSB3YXMgdHJhY2tlZCBkb3duLCBhbmQgdGhlIGNv
ZGUgYW5kIHRoaXMgY2hhbmdlbG9nIHdlcmUKZHJhZnRlZCwgd2l0aCB0aGUgaGVscCBvZiBhbiBB
SSBhc3Npc3RhbnQgKENsYXVkZSkuIFRoZSBtZWFzdXJlbWVudHMKd2VyZSB0YWtlbiBieSBtZSBv
biByZWFsIGhhcmR3YXJlLgoKRml4ZXM6IDZjODNjYTc5NWYyYyAoImRybS9yb2NrY2hpcDogVXNl
IGRpcnR5ZmIgaGVscGVyIikKU2lnbmVkLW9mZi1ieTogWXVzdWYgTWlyYcOnIMOcesO8bWPDvGxl
ciA8eW1pcmFjdXp1bWN1bGVyQGdtYWlsLmNvbT4KLS0tCk5vdGVzOgotIFRoZSAiaG9vayBub3Qg
ZXhwb3NlZCIgY29sdW1uIHdhcyBtZWFzdXJlZCBvbiA2LjE4LjU2IHdpdGggLmRpcnR5CiAgcmVt
b3ZlZCB1bmNvbmRpdGlvbmFsbHkuIE9uIFJLMzU4OCB0aGlzIHBhdGNoIHRha2VzIHRoZSBzYW1l
IHBhdGggKG5vCiAgQ1JUQyBoYXMgc2VsZl9yZWZyZXNoX2RhdGEpLCBidXQgSSBoYXZlIG5vdCBy
ZXBlYXRlZCB0aGUgbWVhc3VyZW1lbnQKICB3aXRoIHRoaXMgZXhhY3QgdmVyc2lvbi4KLSBBcHBs
aWVzIGNsZWFubHkgdG8gbWFpbmxpbmUuIE5vdCB0ZXN0ZWQgb24gUkszMzk5IChubyBoYXJkd2Fy
ZSksIHdoZXJlCiAgdGhlIFZPUCBDUlRDcyBpbml0IHRoZSBzZWxmIHJlZnJlc2ggaGVscGVycywg
c28gLmRpcnR5IHNob3VsZCBzdGlsbCBiZQogIGV4cG9zZWQgYW5kIGJlaGF2aW91ciBzaG91bGQg
YmUgdW5jaGFuZ2VkLgotIEkgY2FuIHNoYXJlIHRoZSBtZWFzdXJlbWVudCBzY3JpcHQgaWYgdXNl
ZnVsLgoKIGRyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fZmIuYyB8IDI3ICsr
KysrKysrKysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAyNiBpbnNlcnRpb25zKCspLCAx
IGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tj
aGlwX2RybV9mYi5jIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV9mYi5j
CmluZGV4IDQ1NTg4YjcuLjAyOGQ2NDkgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9yb2Nr
Y2hpcC9yb2NrY2hpcF9kcm1fZmIuYworKysgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9j
a2NoaXBfZHJtX2ZiLmMKQEAgLTI0LDYgKzI0LDI5IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZHJt
X2ZyYW1lYnVmZmVyX2Z1bmNzIHJvY2tjaGlwX2RybV9mYl9mdW5jcyA9IHsKIAkuZGlydHkJICAg
ICAgID0gZHJtX2F0b21pY19oZWxwZXJfZGlydHlmYiwKIH07CiAKKy8qCisgKiBXaXRob3V0IHNl
bGYgcmVmcmVzaCBub3RoaW5nIGhhcyB0byBiZSB3b2tlbiB1cCBvbiBESVJUWUZCOiB0aGUgQ1JU
QworICogc2NhbnMgb3V0IHRoZSBmcmFtZWJ1ZmZlciBjb250aW51b3VzbHkuIERvbid0IGV4cG9z
ZSAuZGlydHkgaW4gdGhhdAorICogY2FzZSwgb3RoZXJ3aXNlIGV2ZXJ5IERJUlRZRkIgY2FsbCBm
cm9tIHVzZXJzcGFjZSAodGhlIFhvcmcgbW9kZXNldHRpbmcKKyAqIGRyaXZlciBpc3N1ZXMgb25l
IGFmdGVyIGVhY2ggZGFtYWdlZCBmcmFtZSkgYmVjb21lcyBhIGJsb2NraW5nIGF0b21pYworICog
Y29tbWl0IHRoYXQgd2FpdHMgZm9yIHRoZSBuZXh0IHZibGFuay4KKyAqLworc3RhdGljIGNvbnN0
IHN0cnVjdCBkcm1fZnJhbWVidWZmZXJfZnVuY3Mgcm9ja2NoaXBfZHJtX2ZiX2Z1bmNzX25vX2Rp
cnR5ID0geworCS5kZXN0cm95ICAgICAgID0gZHJtX2dlbV9mYl9kZXN0cm95LAorCS5jcmVhdGVf
aGFuZGxlID0gZHJtX2dlbV9mYl9jcmVhdGVfaGFuZGxlLAorfTsKKworc3RhdGljIGJvb2wgcm9j
a2NoaXBfZHJtX25lZWRzX2RpcnR5ZmIoc3RydWN0IGRybV9kZXZpY2UgKmRldikKK3sKKwlzdHJ1
Y3QgZHJtX2NydGMgKmNydGM7CisKKwlkcm1fZm9yX2VhY2hfY3J0YyhjcnRjLCBkZXYpCisJCWlm
IChjcnRjLT5zZWxmX3JlZnJlc2hfZGF0YSkKKwkJCXJldHVybiB0cnVlOworCisJcmV0dXJuIGZh
bHNlOworfQorCiBzdGF0aWMgY29uc3Qgc3RydWN0IGRybV9tb2RlX2NvbmZpZ19oZWxwZXJfZnVu
Y3Mgcm9ja2NoaXBfbW9kZV9jb25maWdfaGVscGVycyA9IHsKIAkuYXRvbWljX2NvbW1pdF90YWls
ID0gZHJtX2F0b21pY19oZWxwZXJfY29tbWl0X3RhaWxfcnBtLAogfTsKQEAgLTQyLDcgKzY1LDkg
QEAgcm9ja2NoaXBfZmJfY3JlYXRlKHN0cnVjdCBkcm1fZGV2aWNlICpkZXYsIHN0cnVjdCBkcm1f
ZmlsZSAqZmlsZSwKIAogCXJldCA9IGRybV9nZW1fZmJfaW5pdF93aXRoX2Z1bmNzKGRldiwgJmFm
YmNfZmItPmJhc2UsCiAJCQkJCSBmaWxlLCBpbmZvLCBtb2RlX2NtZCwKLQkJCQkJICZyb2NrY2hp
cF9kcm1fZmJfZnVuY3MpOworCQkJCQkgcm9ja2NoaXBfZHJtX25lZWRzX2RpcnR5ZmIoZGV2KSA/
CisJCQkJCSAmcm9ja2NoaXBfZHJtX2ZiX2Z1bmNzIDoKKwkJCQkJICZyb2NrY2hpcF9kcm1fZmJf
ZnVuY3Nfbm9fZGlydHkpOwogCWlmIChyZXQpIHsKIAkJa2ZyZWUoYWZiY19mYik7CiAJCXJldHVy
biBFUlJfUFRSKHJldCk7Ci0tIAoyLjQ3LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9j
a2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
