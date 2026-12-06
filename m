Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1C0606A6A2
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CTE6pRDP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVf40pGI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XI3xSEyutceNibNqmhUZvKAS2GoMwp+8C1/UJw3dYqU=; b=CTE6pRDPf2HThr9XK1Q23kpzM/
	53EnBZk7BHB2/gxJvLnwRFIfdRdx8rtwPFq9s7b1v0+GWW0JRPgBy6jni00P+jj6El0RWTg+yrcMz
	MTjfduP/pY0RP2T1CI5/OkWsw9MIeALUyItjLLPz2zRU4FbX41Id3CkWDhp9dsTWjxi0l/AnPTP0K
	s1hM+6XsLl/pVZGwZSX2yAFKamZJVYkSfcRvrX6PmvgNS/rC797lqiWVOL3/Di+12pBV29N0r9b7A
	isYfxlZWV32k9/XM1BmNGLSPsn9qn7HJIYFgju2lJR7XzjZzMwn/6odaf9tvEE8zA4YDyzZlWOaXZ
	jxvuldKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cC-000000039rH-0v17;
	Sun, 06 Dec 2026 03:08:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cA-000000039oz-0XTj;
	Sun, 06 Dec 2026 03:08:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0B0A60DBB;
	Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526516;
	b=onG1nxUpmqBZ7MjUCVq6N+zlfeBYz/x3RDbJr3/OZFNYivWZ77GDKjYT9N+Yb85M0xM2
	 sa0q6e+MXZ0k8aS6D0/wQJH3EQ7IOOAlzVgIVpr4Usaqo/ejO81nFaFY99TWZ0wsAlGjP
	 5qVD3Vmmo+SE5hHlLVmKrFqeWXaMjMpsA4ScdEBGX8xZVkbyD7iSjfe/0mib/LBAq6OLA
	 A71IHjWAlAsejNjFhmrODLRdsIDCM3vyWAkvQ40IXdynYpYBddzzznGufbJS5tRiF/rrM
	 g8u+r6f+qi6GEWze6Pc2hl6uEdSORT/i/1nKEyddgVHmHaIOloQwFECtROAKmbUTpGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ALD2/CRNU1XBAoDxPkmGdebCEPp7H6ujvEcDEgHBV74=;
	b=jys4Bm2sbXDuVypFwFVJAxw81d0f1K92V8xfDimTjtHDzTkdQ02929gsiDagtetH6exp
	 mcSAbJqJIBGRLdlSo/leW4b5rW44hMek3lCBDVXxNXmsCUTzYTqB0c/dxcCHr/qrv2J6u
	 U45mdnkHBa2ELk1T39T7zSlYotTgXvTKxr3fqCyewBvpUwtbkwd7N66dgMblj+PgGc/Yo
	 SENg6o7pPQMxI37ZiR3vWGlKNld7VxQqiGN12MgS5J+dKqAqh6t4J1EtghKz63J367Gxr
	 bC9KyMuXt7zJYjGlcLw8m48aFVvXLQeRbI9QeUho3iZhKPuQw/isNszuZ9tpWylD8TQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEF431F00A12;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526516;
	bh=ALD2/CRNU1XBAoDxPkmGdebCEPp7H6ujvEcDEgHBV74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mVf40pGIciMniJBFnN1aSm7BSfpXdfH1UkBU5Di12TsH6mrbA1CCojFHodcYGm8o/
	 yhwEKEl+l99cDkR/EdyUTSbYDQ31qOtuc8mk+k6OzncGm52WnkhPS4mK8l8D0nsQnY
	 479XbEpILmlLFiV+cRjrEeivzVlZQddrJrc2/Qk9o0r82v/FL+T9X/dRVBJRyFqE/H
	 uTF/+YtqaXlLREsT7r6KCM1/d7PX0zAVC6xMgoj5JnK7fDbtFikjcFZflolP+3q9rN
	 W86ZDCX19Sk/9lqDWpJCb8iByPrXbPt4IbRllMr2G2rn2gxUWCXoXUAMDKLR6F7QMT
	 iP46rfnFIg0rQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A0D95058C;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:34 +0100
Subject: [PATCH 3/5] drm/rockchip: vop: Use the RK3126 LVDS output bits for
 LVDS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-rk3128-lvds-v1-3-09543f8e1e9f@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=2915;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=nbgt69RcRS4WwzX+EgQc4aVAK57Ns4vpBHcL6equiYY=;
 b=gUjXQ6qQVq8QBlOuok7VpyVsuxp1lU8HFdmGvz6a+ZCCDlf1cubA5S7bmTH6bYYcl02UVkPs9
 WjQSyIKOSWnDuBpvxXRjFI/GYk8FdSme6cbWwNXaisd/5ZzOvo0CHhv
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

RnJvbTogTW9sbsOhciBNw6F0w6kgPG1hdGVtb2xuYXI4OEBnbWFpbC5jb20+CgpPbiBSSzMxMjYv
UkszMTI4IHRoZSBWT1AgaGFzIGEgc2VwYXJhdGUgb3V0cHV0IGVuYWJsZSBhbmQgZGNsayBwb2xh
cml0eQpiaXQgZm9yIExWRFMgaW4gQVhJX0JVU19DVFJMIChiaXRzIDI2IGFuZCAyNyksIG5leHQg
dG8gdGhlIFJHQiBvbmVzCihiaXRzIDI0IGFuZCAyNSkuIFRoZSBkcml2ZXIgY3VycmVudGx5IGRy
aXZlcyBhbiBMVkRTIGNvbm5lY3RvciB0aHJvdWdoCnRoZSBSR0IgYml0cywgc28gdGhlIExWRFMg
ZGNsayBpcyBuZXZlciBpbnZlcnRlZC4KClRoZSBwYW5lbCB0aGVuIGxhdGNoZXMgZGF0YSBvbiB0
aGUgd3JvbmcgY2xvY2sgZWRnZS4gT24gYSBEZW52ZXIKVEFRLTEwMTYyIHRhYmxldCB0aGlzIHNo
b3dzIHVwIGFzIHN0cmF5IGRhcmsgcGl4ZWxzIHdoZXJldmVyIGEgY2hhbm5lbApjcm9zc2VzIDB4
N2YvMHg4MCwgd2hpY2ggbG9va3MgbGlrZSBiYW5kaW5nIG9yIGEgMTYtYml0IHBpY3R1cmUuIFNl
dHRpbmcKdGhlIExWRFMgYml0cywgYXMgdGhlIHZlbmRvciBVLUJvb3QgZG9lcyAoQVhJX0JVU19D
VFJMID0gMHgwYzAwMDAwMCksCmdpdmVzIGEgY2xlYW4gaW1hZ2UuCgpEZXNjcmliZSB0aGUgdHdv
IGJpdHMgZm9yIFJLMzEyNiBhbmQgdXNlIHRoZW0gZm9yIExWRFMgb3V0cHV0cyB3aGVuIHRoZQpW
T1AgaGFzIHRoZW0uIE90aGVyIFZPUHMga2VlcCB1c2luZyB0aGUgUkdCIGJpdHMuCgpTaWduZWQt
b2ZmLWJ5OiBNb2xuw6FyIE3DoXTDqSA8bWF0ZW1vbG5hcjg4QGdtYWlsLmNvbT4KLS0tCiBkcml2
ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcC5jIHwgNiArKysrKysKIGRyaXZl
cnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wLmggfCAyICsrCiBkcml2ZXJzL2dw
dS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfdm9wX3JlZy5jIHwgMiArKwogMyBmaWxlcyBjaGFuZ2Vk
LCAxMCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlw
L3JvY2tjaGlwX2RybV92b3AuYyBiL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9k
cm1fdm9wLmMKaW5kZXggNjllNzI3MjdkLi45NWRkN2ViMTMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMv
Z3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wLmMKKysrIGIvZHJpdmVycy9ncHUvZHJt
L3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AuYwpAQCAtMTQwNyw2ICsxNDA3LDEyIEBAIHN0YXRp
YyB2b2lkIHZvcF9jcnRjX2F0b21pY19lbmFibGUoc3RydWN0IGRybV9jcnRjICpjcnRjLAogCiAJ
c3dpdGNoIChzLT5vdXRwdXRfdHlwZSkgewogCWNhc2UgRFJNX01PREVfQ09OTkVDVE9SX0xWRFM6
CisJCS8qIFJLMzEyNi9SSzMxMjggaGF2ZSBzZXBhcmF0ZSBMVkRTIG91dHB1dCBlbmFibGUgYW5k
IGRjbGsgcG9sYXJpdHkgYml0cyAqLworCQlpZiAoVk9QX0hBU19SRUcodm9wLCBvdXRwdXQsIGx2
ZHNfZW4pKSB7CisJCQlWT1BfUkVHX1NFVCh2b3AsIG91dHB1dCwgbHZkc19kY2xrX3BvbCwgMSk7
CisJCQlWT1BfUkVHX1NFVCh2b3AsIG91dHB1dCwgbHZkc19lbiwgMSk7CisJCQlicmVhazsKKwkJ
fQogCQlWT1BfUkVHX1NFVCh2b3AsIG91dHB1dCwgcmdiX2RjbGtfcG9sLCAxKTsKIAkJVk9QX1JF
R19TRVQodm9wLCBvdXRwdXQsIHJnYl9waW5fcG9sLCBwaW5fcG9sKTsKIAkJVk9QX1JFR19TRVQo
dm9wLCBvdXRwdXQsIHJnYl9lbiwgMSk7CmRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vcm9j
a2NoaXAvcm9ja2NoaXBfZHJtX3ZvcC5oIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tj
aGlwX2RybV92b3AuaAppbmRleCBmMDRjOTczMWEuLjRjOTE3MmU3MyAxMDA2NDQKLS0tIGEvZHJp
dmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AuaAorKysgYi9kcml2ZXJzL2dw
dS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcC5oCkBAIC0xMDYsNiArMTA2LDggQEAgc3Ry
dWN0IHZvcF9vdXRwdXQgewogCXN0cnVjdCB2b3BfcmVnIG1pcGlfZW47CiAJc3RydWN0IHZvcF9y
ZWcgbWlwaV9kdWFsX2NoYW5uZWxfZW47CiAJc3RydWN0IHZvcF9yZWcgcmdiX2VuOworCXN0cnVj
dCB2b3BfcmVnIGx2ZHNfZW47CisJc3RydWN0IHZvcF9yZWcgbHZkc19kY2xrX3BvbDsKIH07CiAK
IHN0cnVjdCB2b3BfY29tbW9uIHsKZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hp
cC9yb2NrY2hpcF92b3BfcmVnLmMgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBf
dm9wX3JlZy5jCmluZGV4IDcyMzAxZTBhMy4uMDdmNDZlY2VjIDEwMDY0NAotLS0gYS9kcml2ZXJz
L2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfdm9wX3JlZy5jCisrKyBiL2RyaXZlcnMvZ3B1L2Ry
bS9yb2NrY2hpcC9yb2NrY2hpcF92b3BfcmVnLmMKQEAgLTIzMyw2ICsyMzMsOCBAQCBzdGF0aWMg
Y29uc3Qgc3RydWN0IHZvcF9vdXRwdXQgcmszMTI2X291dHB1dCA9IHsKIAkuaGRtaV9kY2xrX3Bv
bCA9IFZPUF9SRUcoUkszMDM2X0FYSV9CVVNfQ1RSTCwgMHgxLCAyMyksCiAJLnJnYl9lbiA9IFZP
UF9SRUcoUkszMDM2X0FYSV9CVVNfQ1RSTCwgMHgxLCAyNCksCiAJLnJnYl9kY2xrX3BvbCA9IFZP
UF9SRUcoUkszMDM2X0FYSV9CVVNfQ1RSTCwgMHgxLCAyNSksCisJLmx2ZHNfZW4gPSBWT1BfUkVH
KFJLMzAzNl9BWElfQlVTX0NUUkwsIDB4MSwgMjYpLAorCS5sdmRzX2RjbGtfcG9sID0gVk9QX1JF
RyhSSzMwMzZfQVhJX0JVU19DVFJMLCAweDEsIDI3KSwKIAkubWlwaV9lbiA9IFZPUF9SRUcoUksz
MDM2X0FYSV9CVVNfQ1RSTCwgMHgxLCAyOCksCiAJLm1pcGlfZGNsa19wb2wgPSBWT1BfUkVHKFJL
MzAzNl9BWElfQlVTX0NUUkwsIDB4MSwgMjkpLAogfTsKCi0tIAoyLjQzLjAKCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFp
bGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
