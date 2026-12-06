Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518FB606A69F
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OK36fugb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C91ymQOA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5tirdEEYgM7a9MnNrVNYOWGJ71bcJtKhBo2X4RgNgZU=; b=OK36fugbfIaRG8ojowQ1T9xeJa
	IfzENqGihBdGGhodY4ReuuwKF9k92cKaPiC3OaZd+oaBOJSfRwXp3DY3bYZWU/rLdRYU1KypsJP4R
	lTI+6RQ8PYP5IffFldvt+pWLFH7DDG93wq4yM2+Z+TSCTRq2aTi9HGI29Q+NNeKIOQeYp13vN72jr
	3BBkouo7aTCe0+k7lXckTEpAmMMcrIMrOxVKnNUolNKq4akdipRcl29HTbt62W7c20joyx5o07Ncu
	+befSgysppwGnFcX4SX9hS6sPr3VM8+lUaZ41syfrkrYgoPNebUYuSiGJBP4XT4GpwZhZYfj0dtiN
	lVyHMbzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cB-000000039q3-1wxL;
	Sun, 06 Dec 2026 03:08:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2c9-000000039oy-3Ybh;
	Sun, 06 Dec 2026 03:08:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 11EBB43AA2;
	Sun,  6 Dec 2026 03:08:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526516;
	b=iSJA5GUUKMAcU8wDPnwufUnNxh8X0TEXadl57U0u2cfTPRkzsIAzWuDEqZB3hlG+lVjD
	 TBdMmN0gQ6mhPkewUklSylS6hcdkQ+X7oiVik9Vvya2tyL47snqvyLR/LkHp3B+hOwNXx
	 3wRONXiOqi5BV4BtRi8fV23LWTUtXYSQ7Phq+o5EM35fEGAcvLdbHLYlFOx91rwuAAgbd
	 SyE03WqWP2ujG8yYGiKIafoUrcTQJmiyaBWll+bPVygZAB/p7UOGcgkmaN9C22lB7vq4h
	 Mdv1wDj8BMjwC2wloDWzu5iPgxNGsAAOngjVp3tBI3r/Pbwnh9nkUfW9wyiKqbr/ICA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kgLJ0irRZ/M2ZKTABdDbQdvYBZIGlveXRXHp+h3xTGU=;
	b=fm1xJdgCAqzqegbqX6PocOFbtUznTCDvqK04k8GF5Oe3vl0t+E++EILHy0Cdj3ZSXcS2
	 hdkTIX9RPiUGfwqLXsRVwm2VS/EG6t9xdaJZWyESW7SM/vX+qJ48vPm9YwD7N3ITkNF0f
	 B/cbhrbifLtJIZXIWvMq00gCbMzoGSK1wsyoNm/kfKX2ukRJ0s2SAIEz+DvHXmKnD9O/6
	 W2kWkmMggGuaoC87h1mdWgJEWf6TQb2i/r8QY8sE4ZOxwRnhqQQULCRLQ95fJhMikBXM6
	 jomF7xul4MVPPqlJxgVNCZpdWHuPQJMXiuAsdpPWt9oFTmDy+TXIstzpKs8IOxoo/3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 39D2D1F00A14;
	Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526516;
	bh=kgLJ0irRZ/M2ZKTABdDbQdvYBZIGlveXRXHp+h3xTGU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C91ymQOA3CfwFvPv9D5BQOS0ub1nLG1YVqv32pMPKMhFf24gOLJdOKdjXcHZ15F+0
	 lOdVRZ8rwDNS4mf+jl93ghoiu3QLxDGQzium5lI/iE7RCm5Gz1SHeXEt9OR01m/etU
	 QgpXrfuDirW8RFjjmvvtf+bWIeZAwB7m8j+xnvTTRlcbQmlYeFNAgcKXWJfxQ7Fr8S
	 HUui++TrZzXu8XFLRRoEwi8kGTATTTa3IXek2kiP/8xEnNoArvIhFmoNxDkillHyVA
	 xFCfHv6SwWH4urbrMapIPXb7Hmit9ob38wqtxcqzDkmxME2zfi60NQfu/go3vBniW1
	 5FshUlU83ALcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD99D50594;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:36 +0100
Subject: [PATCH 5/5] ARM: dts: rockchip: rk3128: Add LVDS node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-rk3128-lvds-v1-5-09543f8e1e9f@gmail.com>
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
In-Reply-To: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Albert Esteve <aesteve@redhat.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=1422;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=VZ6xGUchpOgeiwxquJioiSpJ52QuirGDPfqMxQ6tztk=;
 b=IF/REAjmatHdEy//+2Fv0QRo/pdGWsKODlLvr6P/KtBdlhvWXNrp5bZuuD3GxDE6g2AUaLt1k
 WOGnmbk0cc6CYZ5qDO7nncvvx11bWhC37mZ4m08kNZ7eccv4es38Mq5
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: matemolnar88@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTW9sbsOhciBNw6F0w6kgPG1hdGVtb2xuYXI4OEBnbWFpbC5jb20+CgpBZGQgdGhlIExW
RFMgZW5jb2Rlciwgd2hpY2ggZHJpdmVzIHRoZSBzaGFyZWQgTUlQSS9MVkRTIEQtUEhZLCBhbmQK
Y29ubmVjdCBpdCB0byB0aGUgVk9QLiBCb2FyZHMgd2l0aCBhbiBMVkRTIHBhbmVsIGVuYWJsZSBp
dCBhbmQgYWRkIHRoZQpwYW5lbCBvbiBwb3J0QDEuCgpTaWduZWQtb2ZmLWJ5OiBNb2xuw6FyIE3D
oXTDqSA8bWF0ZW1vbG5hcjg4QGdtYWlsLmNvbT4KLS0tCiBhcmNoL2FybS9ib290L2R0cy9yb2Nr
Y2hpcC9yazMxMjguZHRzaSB8IDMxICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIDEg
ZmlsZSBjaGFuZ2VkLCAzMSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvYXJjaC9hcm0vYm9v
dC9kdHMvcm9ja2NoaXAvcmszMTI4LmR0c2kgYi9hcmNoL2FybS9ib290L2R0cy9yb2NrY2hpcC9y
azMxMjguZHRzaQppbmRleCBjNDkwOTk5NTQuLjhhNmJlN2ViNyAxMDA2NDQKLS0tIGEvYXJjaC9h
cm0vYm9vdC9kdHMvcm9ja2NoaXAvcmszMTI4LmR0c2kKKysrIGIvYXJjaC9hcm0vYm9vdC9kdHMv
cm9ja2NoaXAvcmszMTI4LmR0c2kKQEAgLTEyNyw2ICsxMjcsMzIgQEAgZGlzcGxheV9zdWJzeXN0
ZW06IGRpc3BsYXktc3Vic3lzdGVtIHsKIAkJc3RhdHVzID0gImRpc2FibGVkIjsKIAl9OwogCisJ
bHZkczogbHZkcyB7CisJCWNvbXBhdGlibGUgPSAicm9ja2NoaXAscmszMTI4LWx2ZHMiOworCQlw
aHlzID0gPCZkcGh5PjsKKwkJcGh5LW5hbWVzID0gImRwaHkiOworCQlyb2NrY2hpcCxncmYgPSA8
JmdyZj47CisJCXJvY2tjaGlwLG91dHB1dCA9ICJsdmRzIjsKKwkJc3RhdHVzID0gImRpc2FibGVk
IjsKKworCQlwb3J0cyB7CisJCQkjYWRkcmVzcy1jZWxscyA9IDwxPjsKKwkJCSNzaXplLWNlbGxz
ID0gPDA+OworCisJCQlsdmRzX2luOiBwb3J0QDAgeworCQkJCXJlZyA9IDwwPjsKKworCQkJCWx2
ZHNfaW5fdm9wOiBlbmRwb2ludCB7CisJCQkJCXJlbW90ZS1lbmRwb2ludCA9IDwmdm9wX291dF9s
dmRzPjsKKwkJCQl9OworCQkJfTsKKworCQkJbHZkc19vdXQ6IHBvcnRAMSB7CisJCQkJcmVnID0g
PDE+OworCQkJfTsKKwkJfTsKKwl9OworCiAJZ3B1X29wcF90YWJsZTogb3BwLXRhYmxlLTEgewog
CQljb21wYXRpYmxlID0gIm9wZXJhdGluZy1wb2ludHMtdjIiOwogCkBAIC0zMTIsNiArMzM4LDEx
IEBAIHZvcF9vdXRfZHNpOiBlbmRwb2ludEAxIHsKIAkJCQlyZWcgPSA8MT47CiAJCQkJcmVtb3Rl
LWVuZHBvaW50ID0gPCZkc2lfaW5fdm9wPjsKIAkJCX07CisKKwkJCXZvcF9vdXRfbHZkczogZW5k
cG9pbnRAMiB7CisJCQkJcmVnID0gPDI+OworCQkJCXJlbW90ZS1lbmRwb2ludCA9IDwmbHZkc19p
bl92b3A+OworCQkJfTsKIAkJfTsKIAl9OwogCgotLSAKMi40My4wCgoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcg
bGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
