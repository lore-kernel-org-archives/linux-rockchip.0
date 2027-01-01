Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCE5606A6AA
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 00:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pebsxN66;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew1hxzCY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kLoErFicxCAeby1qNtuCUiBuNHfci33B4yoXvq0+ezM=; b=pebsxN668dxYvZOCkdxcHGYNXD
	5vGU3R/ns8OeZpqlcs0+1Bzhz8uIxrPegKWzpEuOUF1+T2KxdBrrLAYgygXnmx38DUtOIcjxy+n8n
	oQhsdCEvOC2XFNyEHue5rTqvPzdzKFUBgh+tVrg1X0KrnGv5ktit3Eb6t/Tum/xSsl48LCGL9FLhV
	xyWqFH1bjhcQqdhQxuYeJ/P8xosYKNkzDssC/EKpVL4/wDQ2me8ZGY358/6Zi42DEYaK1FyucmQWE
	ZoDrxDAB2U/B3PSW5nOiXnNGBGuulWcRs4LBNYNVFxuTTTBP0h5uMbTU9I6hN6ykie6GBudI8z8Lq
	U1eB/qIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNN-00000000jaG-29g0;
	Fri, 01 Jan 2027 00:20:09 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNK-00000000jZb-3c5t
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 00:20:08 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3803364f8f.0
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 16:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762805; x=1799367605; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=24IdwrS9RIz4oCN185y05bP5HvM5mS7OstXj2vMuFdM=;
        b=Ew1hxzCYBM67kZIhnI/nCbDIDXf+jmJq/Ay/Vr1rPsHvgBl0PR2VAf7VeEdXuaoHPO
         owAug8TotcOvOaBe7Bq9nme3yAVjzZ6iaiQaSK3UA3hXuC7Wo++DKux3lm2O8aGTzgD/
         2b/8Zv/R2TwhrtroUP45UJqTN7jdpSN+MVLybI3vigcGhBO6KqsQSYI4C5CtoB+yEN2l
         NfVpK0H68lkfjC7VNqQoSx3keb3btPdR3QfYa3Rbsbwh37gSZsfksZNDwCNHLQRkwCWo
         dM0FMLCC8qdHH/E1mU4wnLaGeSB7DHbyUrVFM9+jKGdyNCjPpLEhai3HztOKlqeh2R7/
         Ok9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762805; x=1799367605;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24IdwrS9RIz4oCN185y05bP5HvM5mS7OstXj2vMuFdM=;
        b=iPGmnar+Hi6aPEFHwYwUUY3rExg+kCmUj5lTuHayNXi9AtxXn/A6nhp3i5Tw/KDq+v
         vIhEhiALGXAbSD5LJs8MzEDuzhdGpih2Ky5uqqA8w/+4tgBfGcY6tKZkLlM1s+5EvvF6
         QyL47tHfj2FSg/ynIAoeylxYHeo+9KISEEEWApKsozRstp/2E2O5Oc4jumf5t9fZs+F5
         WS5rNlvlQ33mfCDRxIkkN63EIgrq0IUSja6eFNhccVfaT2kx4FyWA+Z3s63Z6u27X8Jp
         c1IE4+0ySeXQua6GVfwKs5NikDYXgRh9ZAjUAalNN/ZjVmiyngSDVs+vl+OnvwKG15A1
         ec3A==
X-Forwarded-Encrypted: i=1; AL+hErFwDBIHOsug1KkqYRHBA/E1NAAjc30IdA6wvTgIYspzxrqT1JVl+tCbnpkXVtLb0Aj/fV6U8yAGaFAqB/3XBw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHT+ulnrgZVcxfqGKi8yUNSaC1KkFdDTqKZEJZQaXlNBiVrt89T
	nuHbTYN9ofOq808MrB/z4v+1cqGulHjYKo+cDX2JTBJPT7yg/emsewJH
X-Gm-Gg: AZFdTZenc6wmsZ4egIPiuLIQFQLiLvbjL+ZYurU0vf2FJaZLqkRNBpSx1F91uWDFEIf
	DF0ZBeXD0jcmEYgh83EUqxgvlE30zBRbhE5N2UoOpy9Mgam3tcz0Ah+7W0QtIsZUwYzbeLODb3l
	nAi0hiJ3+npGhiGwZe6DDk+Gfcn+PkBlJhAwRKa5BQ1Au0omI8+IyuEIv2+mc0GpHggGsNEpcOK
	kpywqc+pN9d5Ctaipnj5ZvWLTXC9HaOEWiBrcdoj2WquB8H1BJMSZeIL5HcVxYERA9ARqhaTPq1
	Bue5ZjiACux/edLLw7alkFyYVyLEVlA84+Emeh8tQyi/E4dbTs2x0PKBJbl8vuvb8fuROhaI0VR
	eeR+TJOlJWJIrSLKKCt8S+D6OdorBJXgw2rChsXWp8cht5sig7tRc7ikXcktzDpkT3l7Xijj0fq
	/7+Cq6AkRj9TrKXL5mZLO0kEjz05Z60NzhThA8FK+zQ2ViXUJuCTO8hpHJC4VoaJ5wHeP5fO8Ic
	ZYCJxQE8IYLQuHrGZzZ1pNtrAyOKhwD/ynrqMRkRQ54O5DC9bvJYrmUis/vR5N2QWF2wotyOBhx
	rPPgemcToNSi3dDvweGlwR2zDmx/2/1Ue70MYoDEOYxGMQkcT3BaSd/mgA==
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr508911035e9.12.1798762804890;
        Thu, 31 Dec 2026 16:20:04 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:04 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/4] media: verisilicon: G2 decoder buffer size checks
Date: Fri, 01 Jan 2027 03:19:57 +0300
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB0w0bSlVxEXJp3oiGjJJCKId
 zety+/B+w8QCkwC7+KAQBsLr0uGKgtwY78MhPzJBl3ph9K1wjzGsOJIm8PIM6FNXtA8X8Y0tjG
 +spC/30Ce93+37W5LshO5+IvBeV4ug3j6eQAAAA==
X-Change-ID: 20261231-hantro-hevc-tile-bufs-578554b45f0b
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=2203;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=fSGnzMwAyK7WMkGmqTBX5qg1WoTsZwOIVHY6Fh3LroU=;
 b=wMy4RgUItUjX+quuFnF6JNeADWoKjlAc8FZBTqIO4QA5/OeEknWFSTZeWxl2f0aILD8V5nYBC
 8cVeDKrtMFTDYvzBrPvNz4FiIXz7nPDTwY9SQ9VIekXU6P3YuwMe6Gt
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_162006_918603_30BA9886 
X-CRM114-Status: UNSURE (   9.21  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhyZWUgcGxhY2VzIHdoZXJlIHRoZSBHMiBkZWNvZGVyIGNhbiBiZSBwcm9ncmFtbWVkIHRvIHdy
aXRlIHBhc3QgYQpidWZmZXIsIGFuZCBvbmUgdW5jaGVja2VkIGFsbG9jYXRpb246CgoxLiBUaGUg
SEVWQyB0aWxlIGZpbHRlciwgU0FPIGFuZCBCU0QgYnVmZmVycyBhcmUgcmV1c2VkIGFzIGxvbmcg
YXMgdGhlCiAgIG51bWJlciBvZiB0aWxlIGNvbHVtbnMgZG9lc24ndCBncm93LCBhbHRob3VnaCB0
aGVpciBzaXplcyBhbHNvIGRlcGVuZAogICBvbiB0aGUgZnJhbWUgaGVpZ2h0IGFuZCBiaXQgZGVw
dGguIFNhbWUgcGF0dGVybiBhcyA5NThhOTJlZWE4CiAgICgibWVkaWE6IHZlcmlzaWxpY29uOiBD
aGVjayBldmVyeSBWUFU5ODEgQVYxIHRpbGUgY29sdW1uIGJ1ZmZlcgogICBiZWZvcmUgcmV1c2lu
ZyB0aGVtIikuCjIuIFRoZSBWUDkgZnJhbWUgc2l6ZSBpcyBub3QgY2hlY2tlZCBhZ2FpbnN0IHRo
ZSBkZWNvZGVkIGZvcm1hdCwgdW5saWtlCiAgIHJrdmRlYyBhbmQgdGhlIEFWMSBmaXggMDJiM2Nj
ZGI3NGE3LgozLiBUaGUgSEVWQyBTUFMgc2l6ZSBpcyBvbmx5IGNoZWNrZWQgZm9yIE5WMTJfNEw0
Lgo0LiBoYW50cm9faGV2Y19kZWNfaW5pdCgpIGxvc2VzIHRoZSByZXN1bHQgb2YgdGhlIHRpbGVf
c2l6ZXMKICAgYWxsb2NhdGlvbiAobmV3IGluIHRoaXMgbWVyZ2Ugd2luZG93LCBzbyBubyBzdGFi
bGUgdGFnKS4KClRoZSBvdmVycnVucyBhcmUgZGV2aWNlIHdyaXRlczsgb24gaS5NWDhNUSB0aGUg
RzIgY29yZSBoYXMgbm8gSU9NTVUuCgpGb3IgMiBhbmQgMyB0aGUgY2hlY2sgdXNlcyB0aGUgZGVj
b2RlZCAocmVmZXJlbmNlKSBmb3JtYXQgcmF0aGVyIHRoYW4KdGhlIENBUFRVUkUgZm9ybWF0LCBz
aW5jZSB0aGF0IGlzIHdoYXQgdGhlIGNocm9tYSBhbmQgbW90aW9uIHZlY3RvcgpvZmZzZXRzIGFy
ZSBjb21wdXRlZCBmcm9tLiBjdHgtPnJlZl9mbXQgd2FzIGFkZGVkIGluIGRiMzAwYWIwZTlkMwoo
Im1lZGlhOiB2ZXJpc2lsaWNvbjogU3RvcmUgcmVmZXJlbmNlIGZyYW1lcyBwaXhlbHMgZm9ybWF0
IiksIG1lcmdlZApmb3IgdjYuMTQsIHNvIG9sZGVyIHN0YWJsZSB0cmVlcyB3b3VsZCBuZWVkIGN0
eC0+ZHN0X2ZtdCBpbiBpdHMgcGxhY2UuCgpBcnVuLCBDYydpbmcgeW91IHNpbmNlIHlvdSdyZSB3
b3JraW5nIG9uIHRoZSBDQVBUVVJFIHNpemUgY2hlY2tzIGluIHRoaXMKZHJpdmVyOyB0aGVzZSBh
cmUgYWJvdXQgdGhlIGZyYW1lIHNpemUgYW5kIHRoZSBhdXhpbGlhcnkgYnVmZmVycyByYXRoZXIK
dGhhbiB0aGUgQ0FQVFVSRSBidWZmZXIgc2l6ZS4KCkJhc2VkIG9uIGN1cnJlbnQgbWFpbmxpbmUg
KGY2OTAzNWM4MWQpLiBCdWlsZC10ZXN0ZWQgd2l0aCBMTFZNPTEgVz0xIG9uCmFybTY0LiBOb3Qg
dGVzdGVkIG9uIGhhcmR3YXJlLgoKLS0tCk9ya3VuIEVtaW4gU2FyxLEgKDQpOgogICAgICBtZWRp
YTogdmVyaXNpbGljb246IGhldmM6IFJlYWxsb2NhdGUgdGhlIHRpbGUgYnVmZmVycyB3aGVuIHRo
ZXkgYXJlIHRvbyBzbWFsbAogICAgICBtZWRpYTogdmVyaXNpbGljb246IFJlamVjdCBHMiBWUDkg
ZnJhbWVzIGxhcmdlciB0aGFuIHRoZSBkZWNvZGVkIGZvcm1hdAogICAgICBtZWRpYTogdmVyaXNp
bGljb246IFJlamVjdCBIRVZDIHBpY3R1cmVzIGxhcmdlciB0aGFuIHRoZSBkZWNvZGVkIGZvcm1h
dAogICAgICBtZWRpYTogdmVyaXNpbGljb246IGhldmM6IENoZWNrIHRoZSB0aWxlIHNpemVzIGJ1
ZmZlciBhbGxvY2F0aW9uCgogLi4uL21lZGlhL3BsYXRmb3JtL3ZlcmlzaWxpY29uL2hhbnRyb19n
Ml92cDlfZGVjLmMgfCAgOCArKysrCiBkcml2ZXJzL21lZGlhL3BsYXRmb3JtL3ZlcmlzaWxpY29u
L2hhbnRyb19oZXZjLmMgICB8IDQ0ICsrKysrKysrKysrKysrKystLS0tLS0KIGRyaXZlcnMvbWVk
aWEvcGxhdGZvcm0vdmVyaXNpbGljb24vaGFudHJvX2h3LmggICAgIHwgIDIgLQogMyBmaWxlcyBj
aGFuZ2VkLCA0MCBpbnNlcnRpb25zKCspLCAxNCBkZWxldGlvbnMoLSkKLS0tCmJhc2UtY29tbWl0
OiBmNjkwMzVjODFkNzQzNTc0MDE1MjJiN2U0Mjc1ZmE2ZDdmNDgyYTg1CmNoYW5nZS1pZDogMjAy
NjEyMzEtaGFudHJvLWhldmMtdGlsZS1idWZzLTU3ODU1NGI0NWYwYgoKQmVzdCByZWdhcmRzLAot
LSAgCk9ya3VuIEVtaW4gU2FyxLEgPHNhcmlvcmt1bmVtaW5AZ21haWwuY29tPgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1h
aWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
