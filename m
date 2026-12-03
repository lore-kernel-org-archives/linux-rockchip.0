Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D05606A32C
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 14:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AvbIjSAi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGxJ81hb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hgsRwWArDHop+Z0nDBACSRmS40/04eXSshI2JqIl9sc=; b=AvbIjSAiNQuIDTOXgniMF3C1Id
	IiTbnZbgK/9+HU35JzKl7Pn8v1Kvy2c+6iWzIvgZTw9CszV0dfGgd2eKyMJH6TAM6dQv7dffbacx/
	erJAk1lNCaAHO/aB3JUzjjLNZD6NbbtV5PWsdRO/uqsNakHDJLvdZZ8z5pu5AUfyj7lhge8TvCYg0
	C3AXRXdnfmlC+kK6Ch15InNmwasGORvoifvZnfCnyyvo+wO7ShU2ZA+FWFgKKu2ugDS8jQimv5psG
	7nW6pWQjTA+YVG77V2KPUVUP+yHN/CRpDRB455dbkZ+m0LItXYMavS97LTw51jCIzEmMV7A4SYEAU
	uSO/2BrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ87i-0000000Ezts-2HNo;
	Thu, 03 Dec 2026 14:49:26 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ87g-0000000Ezsr-0TZs
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 14:49:25 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-49412eb1474so9700943f8f.3
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 06:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309362; x=1796914162; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
        b=qGxJ81hbUVxlFAZ+t2Ge5k5azsSvBxOZ9DwndYiK4asceqvmVt9IblJKCobacx7i4O
         Il6rXrC5p30CuXUrUEcBIeCxwUb+REPz/Tov1S7+1ql3gdHQXtOUV3l/ubV3mnrBtzeJ
         7YDEExfzzw7l99kA4HXyS5Vk/sGxpsYy1/ZvrOM0VTAFgFUkKhz131JahvNc4IlHkKcX
         n7etqcqeNTIQchF4rwuDTjTKPEdYl52rqruFYAZi1HF3gfwGENTvjL5LOLBaqY0z7114
         VE1gjqSzsoL0DFw8gw9vQvucrAg4c1Vo0wY9WMbhSbemguf0GyLOPnBfOszmX4HuJcZK
         lpLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309362; x=1796914162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
        b=1afocS6tjAe9AXE7Q2+RiF91bbfxiZCepfxTEfNvmn/+rda9EsVpywQikyspXdkt+T
         JBOG0oDdfn2cRrugMEtp4zLg4MfIqyVQje3+8NibIWNq2IjHb5PJUGPm5cp60TbL5d3h
         aDjp69H0BqwQ4nrtcCiuBsZXZTIRyOrq+lsWlFV8FL8BZVpqh8If2pQ8+aRm2DJvHKQg
         z3eK0mh8m0a4whNXYqtgNMu26anO78U494Xo7O67TTYaGihBF6AiRaPTqYYFw9YaYWlk
         KsDHmEHWrXycDWb4rMeKs++xqvRgkM3aL59poI6wPixB/cmznjXLOpNAHtYzZXW7wMup
         V9Gg==
X-Forwarded-Encrypted: i=1; AL+hErEg44qIJBBKLDM2XrhlQu3RwSBCzZosQeZWim8NVal26Ty944w5IOT3Tgj4QBplufvpdWFW3KhU9L3NcliX4w==@lists.infradead.org
X-Gm-Message-State: APuU4Z/36smmVNf8jaUHBAp4+TMcQn1j2qeenppBosblncqBLVGp/q55
	PCTZEYumFnCN8v2if989BhfK3bftyAkvhCBWE8tffatlBxt4QQDMoy4=
X-Gm-Gg: AZFdTZfu5Mb72z9uuU+tdImdSJNRz880jOnOIxwrG3nafHzWzX0OZ/dhbgwhe0vLoCu
	BNXFIOsuXXh6KKfY0h7RQWDm8u9M4ajczLO+ZmqJ+ureygbNnLnCvMc0BO9Ebn806ZWaJ1vz3r3
	Ig9m5tGGqIqh9QKFHNVWmh3i68G2bc1nAhNeYa95cclNSeywjgFvq7EA/zeplhfvGS3S7bGsFJJ
	tjvnnfqLQcXUmorexco9WySROCJ9jgGhinm3kZNRu1HcAPRNWnJN2LT4PF42XAfp8bJmQ+m3YBZ
	XYdgoHkkK6eIepg1U4TIkH62NYsVbBkjvQhFqy9DlBWRmCWDMqR68uwYdgjwb8l6w21JCEGsYl4
	+ikW28QIHR/CCZzPqu+7hG8zWR/yxLLcRLVSvF8Mb+AAx3jUU0aiDb4wkPvJULP63AM+wLydMWy
	3E12+JqHPFOiYkvxB0I25gL1oDgjvBbDqKIsbAOP1JYsCh/qcRvX95JB2hERnSrR38crBTqcfKL
	gnixKAn6piHGIjIBkOCnKO47m58o3YA4tjv/OissTDURoXDMrt3kd2AMBh/dwsd9jY/DbGKN/l3
	Amq7GBM7CKAmald8png3S1W+c9i0zTfjpDBymUqe5E9CAwqLWpEqyh1pqbaqrWzhWlHybo95WQn
	BYI8IMXnamsQ+fSX7g9xOSrLvRA==
X-Received: by 2002:a05:6000:25ca:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4abb831077amr86250543f8f.53.1796309362291;
        Thu, 03 Dec 2026 06:49:22 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm71927084f8f.19.2026.12.03.06.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:49:21 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: u.kleine-koenig@baylibre.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	heiko@sntech.de,
	jernej.skrabec@gmail.com,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	robh@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Thu,  3 Dec 2026 15:49:09 +0100
Message-Id: <20261203144909.22899-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <axEqRBm9EJc4PtVe@monoceros>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com> <20261203013324.30650-3-gianfranco.mariotti94@gmail.com> <axEqRBm9EJc4PtVe@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_064924_227365_5CB4A5FE 
X-CRM114-Status: UNSURE (   9.67  )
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVXdlLAoKT24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMDk6Mzk6NDJBTSArMDEwMCwgVXdlIEts
ZWluZS1Lw7ZuaWcgd3JvdGU6Cj4gT24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMDI6MzM6MjRBTSAr
MDEwMCwgR2lhbmZyYW5jbyBNYXJpb3R0aSB3cm90ZToKPiA+ICsjaW5jbHVkZSA8bGludXgvaTJj
Lmg+Cj4gPiBbLi4uXQo+ID4gKyNpbmNsdWRlIDxsaW51eC9tb2RfZGV2aWNldGFibGUuaD4KPgo+
IDxsaW51eC9pMmMuaD4gYWxyZWFkeSBwcm92aWRlcyBpMmNfZGV2aWNlX2lkIGFuZCBvZl9kZXZp
Y2VfaWQgYW5kIGRvZXMKPiB0aGF0IG1vcmUgZWZmZWN0aXZlbHkgdGhhbiA8bGludXgvbW9kX2Rl
dmljZXRhYmxlLmg+IHdoaWNoIHNoaXBzIGFsbAo+ICpfZGV2aWNlX2lkIHN0cnVjdHMgYW5kIHRo
dXMgaW50cm9kdWNlcyBhIGJ1bmNoIG9mIHVubmVlZGVkIGJ1aWxkCj4gZGVwZW5kZW5jaWVzLgo+
Cj4gUGxlYXNlIGRyb3AgdGhlIGxhdHRlciwgYWxzbyBiZWNhdXNlIEkgd29yayBvbiByZW1vdmlu
ZyB0aGF0IGhlYWRlci4KClRoYW5rcyBmb3IgcG9pbnRpbmcgdGhpcyBvdXQsIEkgd2lsbCBkcm9w
IDxsaW51eC9tb2RfZGV2aWNldGFibGUuaD4gaW4KdjIuCgpCZXN0IHJlZ2FyZHMsCkdpYW5mcmFu
Y28KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2No
aXAK
