Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D670606A32E
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 01:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2uKOCA9P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jY2bbsu9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9i1eu9ZRnHUcCJp1UewxviKesKPeOI4PGI+ceqz47fY=; b=2uKOCA9Pjrm6Wm2V9nl55yKKQ4
	khigeWorR4BUf8vkESy3XfsKmsmtagk4+OAJ/46BqTtbKiV8mzcW9jtAuz6mUAdy6drhABTzc1tdi
	UXdAudC+3SFrL3IqWfYIFww+u+uqqrBrbrpDDYfJfLpYtkfDtR3Jmr/O9nQ/8SAbC0INYUH3OLBX6
	vBaq8q1/hr4FgkvVUNTjwJnHaiGKBbRzHTFafdktbjjrXHe5r9u1pDWmPM6A7GYSf5iBVKKbWHJPH
	6NA5sCOnn11QletNasUu8C3bBG0ps2Xg4sOpwSui+pogyIIf/sWAQUx5jm/ft9HQ9UockuTp+8KwC
	1Jvg/fIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMfv-00000000wBa-33kl;
	Fri, 18 Dec 2026 01:22:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMft-00000000wAH-1fK5;
	Fri, 18 Dec 2026 01:22:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D282260145;
	Fri, 18 Dec 2026 01:22:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797556940;
	b=0ym9IEfhpN+S72JdLLQWMc/f8EmBizfRjnh5+MW1F/k1hK+D0E6+g87OByDiVt5FEPdO
	 ycLtPwsQoJ1yiljr2Nf1RelfX16aiRNabjp4Yo7m5vLWRPAJKH0SGatCSPo8UJW1v3vP9
	 wH3htqTd5WwXK0Aj/f6pxdZcmMGWOAXNDPp8GKrTSP+B3aGavwFZ+1qkWSsEgWhyFxMzJ
	 Ab2PdF4D704G+IkM76dXgDNhU8e/L6jrsOMBkFnYOzZd8Ayl3gj85caQKAoy5FitFklFg
	 PQSzY+SI7mwHjfBMdDohWXDaAXNC3fdhxXM+tpC/RhaVCLzF7cMWdsP6aWpl95z+cBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556940;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FFSCatuGW1Y2F2wg0K+KOsLZCKlrmHgP8uucqyvyWQo=;
	b=0DciDROtIe3kixlWz4C5CoKH3xr5C3EQ/DyOuE1xrG9Ry52U/VmpD6/qaboVs3z2xNmJ
	 UteGe2s0iU6RcgN/+b+6LZI6wT3ehTvPrXZi8oqq/th39QmMgg/3+7RqHc0skHMYike8W
	 VPflt2umuGt/s1GG8/S5cB5jrcQfQeG+BXGDBrwAQnYZKmlHpZBdbMh+7eKUO9WrliTwx
	 zR8MfcCbHSbz6xxNeiNc/iqemPqVVXVwdzcbYc1xFR7DRbCghhcN8W8YWvvqV7kSUaU5A
	 I3PG5vxrqQlpAX/p+6TVTVtSsqVRydDcqUOfKlb8OWgoiTzqX14hqID0LrCQIAT6+1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C92B41F000DB;
	Fri, 18 Dec 2026 01:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556940;
	bh=FFSCatuGW1Y2F2wg0K+KOsLZCKlrmHgP8uucqyvyWQo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jY2bbsu9XXcP66GDrqspy7Anr9NZrz6ZcXY/2nTacRP9F4kcgm/U1uRyAY27F3Aqx
	 Itq9Wo65qh1cJyCQ5CyaIJRn4rfuCIC51LNsjoA6WaUSb6IzQw9x4Qxh8i7rBRpCAG
	 EomgQ5T26ICZDTtPM/gaakdrFwPgLiphtREnb7/ZFDCVhs+tWeAdjBa/UYswB8JK3h
	 WeV2Y3W3uehi5V6344RDpmZ5TauP8FCv2oMm1Eqz9JJ42eurkqqVDhwqlPsU+YYUff
	 n/C52HL/tekrEvrW3N5iKYRNzOZmtpLkln3BR6OF571NOlkfwmH9ps/2sA9GlJgrVJ
	 9mxJLFmZ1t05g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 575C042261;
	Fri, 18 Dec 2026 01:22:19 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 17:22:19 -0800
Subject: [PATCH RESEND v2 2/2] clk: rk808: Select the clock function of
 CLK32KOUT2 on the RK818
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-ppp_connectivity-v2-2-4bcfd79647b2@gmail.com>
References: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
In-Reply-To: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Lee Jones <lee@kernel.org>, Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Rudraksha Gupta <guptarud@gmail.com>, linux-clk@vger.kernel.org, 
 mfd@lists.linux.dev, Martijn Braam <martijn@brixit.nl>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797556938; l=3455;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=AB/REPrKQwCaER0csbHJmCPgA3kejMvsRW9pmLEewoI=;
 b=bpoF5wYcFjFVjtqNYyd7xUDNal98vYHPT739NcIQm7kj0U0lly+xcl1kTGTZ4ZQN8tNEaFRST
 gM7ramb2l3YDT8HDZV1s2xYrHpnclRdkHG/oI5JVj72nlahK3N0DHL2
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: guptarud@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTWFydGlqbiBCcmFhbSA8bWFydGlqbkBicml4aXQubmw+CgpPbiB0aGUgUks4MTggdGhl
IENMSzMyS09VVDIgcGluIGlzIHNoYXJlZCBiZXR3ZWVuIHRoZSAzMi43Njgga0h6IGNsb2NrCm91
dHB1dCBhbmQgYSByZWNvdmVyeSBmdW5jdGlvbiwgc2VsZWN0ZWQgYnkgYml0IDEgb2YgUks4MDhf
Q0xLMzJPVVRfUkVHLgpDTEszMktPVVQyX0VOIG9ubHkgdGFrZXMgZWZmZWN0IG9uIHRoZSBjbG9j
ayBmdW5jdGlvbiwgc28gdGhlIG91dHB1dCBjYW4KYmUgZW5hYmxlZCBhbmQgc3RpbGwgYmUgc2ls
ZW50LiBUaGUgZGF0YXNoZWV0IHJlc2V0cyB0aGUgcmVnaXN0ZXIgdG8KemVybywgYnV0IHRoYXQg
Y2Fubm90IGJlIHJlbGllZCBvbjogb24gdGhlIFBpbmU2NCBQaW5lUGhvbmUgUHJvIGl0IHJlYWRz
CjB4MDMgb25jZSBMaW51eCBpcyB1cCwgbGVhdmluZyB0aGUgd2lmaSBhbmQgYmx1ZXRvb3RoIHdp
dGhvdXQgdGhlaXIKMzIuNzY4IGtIeiByZWZlcmVuY2UuCgpTZWxlY3QgdGhlIGNsb2NrIGZ1bmN0
aW9uIHdoZW4gdGhlIG91dHB1dCBpcyBwcmVwYXJlZCwgc28gdGhhdCBpdCBjYW4KYWxzbyBiZSBn
aXZlbiBiYWNrLCBhbmQgcmVwb3J0IHRoZSBvdXRwdXQgYXMgcHJlcGFyZWQgb25seSB3aGVuIGl0
IGlzCmVuYWJsZWQgYW5kIG9uIHRoZSBjbG9jayBmdW5jdGlvbi4gVGhlIGJpdCBpcyBub3QgZGVm
aW5lZCBvbiB0aGUgb3RoZXIKdmFyaWFudHMsIHNvIGdpdmUgdGhlIFJLODE4IGl0cyBvd24gY2xr
X29wcy4gQm9hcmRzIHRoYXQgbmV2ZXIgdGFrZSB0aGUKY2xvY2sgYXJlIHVuYWZmZWN0ZWQuCgpC
YXNlZCBvbiBhbiBvdXQtb2YtdHJlZSBwYXRjaCBieSBNYXJ0aWpuIEJyYWFtICYgS2FtaWwgVHJ6
Y2nFhHNraSwKY2FycmllZCBieSBPbmRyZWogSmlybWFuLgoKU2lnbmVkLW9mZi1ieTogTWFydGlq
biBCcmFhbSA8bWFydGlqbkBicml4aXQubmw+ClNpZ25lZC1vZmYtYnk6IFJ1ZHJha3NoYSBHdXB0
YSA8Z3VwdGFydWRAZ21haWwuY29tPgotLS0KIGRyaXZlcnMvY2xrL2Nsay1yazgwOC5jICAgfCA0
NiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystCiBpbmNsdWRl
L2xpbnV4L21mZC9yazgwOC5oIHwgIDEgKwogMiBmaWxlcyBjaGFuZ2VkLCA0NiBpbnNlcnRpb25z
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9jbGsvY2xrLXJrODA4LmMg
Yi9kcml2ZXJzL2Nsay9jbGstcms4MDguYwppbmRleCA1YTc1YjVjOTE1NTUuLjRhYWJlMDIzNDc2
OSAxMDA2NDQKLS0tIGEvZHJpdmVycy9jbGsvY2xrLXJrODA4LmMKKysrIGIvZHJpdmVycy9jbGsv
Y2xrLXJrODA4LmMKQEAgLTcxLDYgKzcxLDQ5IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgY2xrX29w
cyByazgwOF9jbGtvdXQyX29wcyA9IHsKIAkucmVjYWxjX3JhdGUgPSByazgwOF9jbGtvdXRfcmVj
YWxjX3JhdGUsCiB9OwogCitzdGF0aWMgaW50IHJrODE4X2Nsa291dDJfZW5hYmxlKHN0cnVjdCBj
bGtfaHcgKmh3LCBib29sIGVuYWJsZSkKK3sKKwlzdHJ1Y3Qgcms4MDhfY2xrb3V0ICpyazgwOF9j
bGtvdXQgPSBjb250YWluZXJfb2YoaHcsCisJCQkJCQkJIHN0cnVjdCByazgwOF9jbGtvdXQsCisJ
CQkJCQkJIGNsa291dDJfaHcpOworCisJcmV0dXJuIHJlZ21hcF91cGRhdGVfYml0cyhyazgwOF9j
bGtvdXQtPnJlZ21hcCwgUks4MDhfQ0xLMzJPVVRfUkVHLAorCQkJCSAgUks4MThfQ0xLMzJLT1VU
Ml9GVU5DX01BU0sgfCBDTEszMktPVVQyX0VOLAorCQkJCSAgZW5hYmxlID8gQ0xLMzJLT1VUMl9F
TiA6IDApOworfQorCitzdGF0aWMgaW50IHJrODE4X2Nsa291dDJfcHJlcGFyZShzdHJ1Y3QgY2xr
X2h3ICpodykKK3sKKwlyZXR1cm4gcms4MThfY2xrb3V0Ml9lbmFibGUoaHcsIHRydWUpOworfQor
CitzdGF0aWMgdm9pZCByazgxOF9jbGtvdXQyX3VucHJlcGFyZShzdHJ1Y3QgY2xrX2h3ICpodykK
K3sKKwlyazgxOF9jbGtvdXQyX2VuYWJsZShodywgZmFsc2UpOworfQorCitzdGF0aWMgaW50IHJr
ODE4X2Nsa291dDJfaXNfcHJlcGFyZWQoc3RydWN0IGNsa19odyAqaHcpCit7CisJc3RydWN0IHJr
ODA4X2Nsa291dCAqcms4MDhfY2xrb3V0ID0gY29udGFpbmVyX29mKGh3LAorCQkJCQkJCSBzdHJ1
Y3Qgcms4MDhfY2xrb3V0LAorCQkJCQkJCSBjbGtvdXQyX2h3KTsKKwl1MzIgdmFsOworCisJaW50
IHJldCA9IHJlZ21hcF9yZWFkKHJrODA4X2Nsa291dC0+cmVnbWFwLCBSSzgwOF9DTEszMk9VVF9S
RUcsICZ2YWwpOworCisJaWYgKHJldCA8IDApCisJCXJldHVybiAwOworCisJcmV0dXJuICh2YWwg
JiAoUks4MThfQ0xLMzJLT1VUMl9GVU5DX01BU0sgfCBDTEszMktPVVQyX0VOKSkgPT0gQ0xLMzJL
T1VUMl9FTjsKK30KKworc3RhdGljIGNvbnN0IHN0cnVjdCBjbGtfb3BzIHJrODE4X2Nsa291dDJf
b3BzID0geworCS5wcmVwYXJlID0gcms4MThfY2xrb3V0Ml9wcmVwYXJlLAorCS51bnByZXBhcmUg
PSByazgxOF9jbGtvdXQyX3VucHJlcGFyZSwKKwkuaXNfcHJlcGFyZWQgPSByazgxOF9jbGtvdXQy
X2lzX3ByZXBhcmVkLAorCS5yZWNhbGNfcmF0ZSA9IHJrODA4X2Nsa291dF9yZWNhbGNfcmF0ZSwK
K307CisKIHN0YXRpYyBzdHJ1Y3QgY2xrX2h3ICoKIG9mX2Nsa19yazgwOF9nZXQoc3RydWN0IG9m
X3BoYW5kbGVfYXJncyAqY2xrc3BlYywgdm9pZCAqZGF0YSkKIHsKQEAgLTEzNCwxMSArMTc3LDEy
IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgY2xrX29wcyAqcmtwbWljX2dldF9vcHMobG9uZyB2YXJp
YW50KQogCWNhc2UgUks4MDlfSUQ6CiAJY2FzZSBSSzgxN19JRDoKIAkJcmV0dXJuICZyazgxN19j
bGtvdXQyX29wczsKKwljYXNlIFJLODE4X0lEOgorCQlyZXR1cm4gJnJrODE4X2Nsa291dDJfb3Bz
OwogCS8qCiAJICogRm9yIHRoZSBkZWZhdWx0IGNhc2UsIGl0IG1hdGNoIHRoZSBmb2xsb3dpbmcg
UE1JQyB0eXBlLgogCSAqIFJLODA1X0lECiAJICogUks4MDhfSUQKLQkgKiBSSzgxOF9JRAogCSAq
LwogCWRlZmF1bHQ6CiAJCXJldHVybiAmcms4MDhfY2xrb3V0Ml9vcHM7CmRpZmYgLS1naXQgYS9p
bmNsdWRlL2xpbnV4L21mZC9yazgwOC5oIGIvaW5jbHVkZS9saW51eC9tZmQvcms4MDguaAppbmRl
eCA3ZmZjOTA0Yzg2NGMuLmUzY2I1ODZkMzRhMCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9saW51eC9t
ZmQvcms4MDguaAorKysgYi9pbmNsdWRlL2xpbnV4L21mZC9yazgwOC5oCkBAIC0xMDUxLDYgKzEw
NTEsNyBAQCBlbnVtIHJrODA2X2R2c19tb2RlIHsKIAogI2RlZmluZSBWT1VUX0xPX0lOVAlCSVQo
MCkKICNkZWZpbmUgQ0xLMzJLT1VUMl9FTglCSVQoMCkKKyNkZWZpbmUgUks4MThfQ0xLMzJLT1VU
Ml9GVU5DX01BU0sJQklUKDEpCiAKICNkZWZpbmUgVEVNUDEwNUMJCQkweDA4CiAjZGVmaW5lIFRF
TVAxMTVDCQkJMHgwYwoKLS0gCjIuNTYuMQoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9j
a2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
