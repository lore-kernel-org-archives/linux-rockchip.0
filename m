Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25EA606A689
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 16:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ux+nSd+E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Faq04z8n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/6gnew71dvyaUa/LUpryzjjRN1xrsxBEjlqtkfYVuGw=; b=ux+nSd+EqUiN8xXtVOcSbkNlsd
	PDuxFtxYiVZLjCzJnJBGzEmzPFQ18lLjLnED8ExjsR7fX2iHOZH6zEvsiawJuI2dGx3v9Xc7a9Iqu
	uMvFGeQuSa6u7n5nURwGPMCJ1dkc8DA4ETrZXNxc+4iHGgo0xs29WeI2c0j3LaGwL0YaqZzBJ5eRT
	zljQryHivNqPIHcrXJSaFGuNEh+RighQHbUja64xXTqTRvH8qKxtUiVdgetySTax0MEyprRAVupPr
	1eSDVmAg04U4ZKHI3YVVC4/TNESTiuI9UpIkSKnuWluao0Odrse7YfFG8pzbehaJ4IB23xJYvzJ4c
	en3C/5hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwKP-000000061er-1RFc;
	Wed, 30 Dec 2026 16:15:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwKN-000000061dr-2C5N;
	Wed, 30 Dec 2026 16:15:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2BF1E6198F;
	Wed, 30 Dec 2026 16:15:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798647301;
	b=Xv8yZsx3cawfWi8qjQbmUKaj80GkrzUTEcv8TSXvGX8w3H9Mk+a9q+tCESZ3qUb3o42h
	 4JoJliZW3IZH9ASCtArRWSbIumrOn9y2zdFWGiJdeAn0a+zpFk0yZoKKs+kGr2XdTNLqM
	 u6+nAxSO6BQKPq0ugoYWNIUH6ndI60I8SkzxBxtc5Ce+8z0C6x+6osUYk2L4K4dfocWgA
	 o4MwRjmJ1nimMjDJdveqzUA2Xdaser3X7NvqLsNGBnF0ZGDOucAGk1i7ERariMU959S+8
	 qkBJkGGThKnk6sT6YySyVwHU48IyvSfVlJIGe89Jsf1r/pSZQOFVpijfIA393waFQrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798647301;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=iE/AKOL6ZJA1elLhVhsSO7KuwSmS6Uv3txGEcEY54JI=;
	b=MIzo3OeQU2uPw8J//0d6SLmjekb9j4Tvb3Z1DG8nSpZFopM0h6CcYbVlNLmIImt7PjPg
	 yosZxuAcJNM3rRoi+z4+2r6K9YsIxRUJMvHpZEfO+MZcZoJW9NTjUfTyZVfrmsnoEr8Q0
	 THzu2PZbedAaEQeMpf56d7hfPGNR8GeSlmMlnfSNDnThjYCGJdcAltc4CCw9x5v5Y4eEk
	 NUgeV8S/SEZwA9lfIrbHlsmiSPZE3YQufCYWZ/4mmQlexKvG3Q7Y6b2i0vaQ+enHO6GSR
	 J/xiD2SfgG1JI6aJWTgcrxIEPgGLTrCx0M2hZm3hj3ggzfUUmW8BcXY1u+xjxTq5QOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A3131F000D9;
	Wed, 30 Dec 2026 16:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647301;
	bh=iE/AKOL6ZJA1elLhVhsSO7KuwSmS6Uv3txGEcEY54JI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Faq04z8nKtNc3xXyxVINvdzd1SFsdIM18AiflGNDtvmN09toio1nHsotqEKAW+ocC
	 jnyWZaqk2un2Dr2MOOvOAc9vTzG4YbJDEKZ8VkH+6nbC8Zcp1OwH3Hxcb5s3DSRR/J
	 Tp/ltoJYKlZFo6d+4wstBAVKoiaDjn3/UxwCEaBD/BvOozqd+p7kKcQX4evQZbGQBj
	 rKiXF8fBhdC+Ifr0IKpUE0NHbr8WudAvvR9r/8F3oyFCEYUY9fK+JYC2ndhSPgfvT9
	 q1SGkjz6Q3w2OuZLJV80/lzjHxYOuYoWCdluqUjxU5jy4zcdqZCXbXf/ObVDbvkWIl
	 nvv0wb5s7AyGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6914858BBF;
	Wed, 30 Dec 2026 16:15:00 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Subject: [PATCH v5 0/3] drm/rockchip: vop2 endpoint ids and NanoPi R3S HDMI
Date: Wed, 30 Dec 2026 16:14:59 +0000
Message-Id: <20261230-bradfitz-vop2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAMuNWsC/53OPW4DIRAF4KtY1MFiWFhIqtwjcsHPEBMpywo2y
 Im1dzfYzcqVnWKKJz19b86kYI5YyNvuTDLWWGKaWpAvO+KOZvpEGn3LhDM+AueK2mx8iMsfrWn
 mFCc/pzgttB3mYFzvUwZaeG61kkqRJs0ZQzxdVz4Ot1x+7Be6pdO9cYxlSfn3+kaF3ntusQJlF
 HXgkiFAAPXu2/Nm79I36YuV/8PkzZSWobbBKAdwbw5bUz9mDs1UAFoZYdkw6ntTbM3Xx0zRzFF
 De9R7K+SwNdd1vQCEZJNw5AEAAA==
X-Change-ID: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798647300; l=3158;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=ZJySYPT3Y/dbGwy8Tamc0sJA5JBOCwA15CfrlTh6FrY=;
 b=dkHA6FC+hiPDKRoXvmLPiw5vK8oaGVBcWZwHmcZROtzQpzoAGfggFx1XdPSiAMceM09dqjP1K
 3zFjgYMnwURBMtPBQL0bPIWXh68nidKIEPcHdQACL+QqTxgwglYiNEV
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: brad@danga.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VHdvIHJlbGF0ZWQgcGllY2VzIGZyb20gYnJpbmdpbmcgdXAgSERNSSBvbiBhIE5hbm9QaSBSM1Mg
KFJLMzU2NiksCndob3NlIGJvYXJkIGR0cyBzaGlwcyB0aGUgcG9ydCBkaXNhYmxlZCB3aXRoIG5v
IGVuZHBvaW50cy4KClBhdGNoIDEgbWFrZXMgdGhlIHZvcDIgYmluZGluZyByZXF1aXJlIHRoZSBv
dXRwdXQgaW50ZXJmYWNlIGlkIG9uCnZpZGVvIHBvcnQgZW5kcG9pbnRzLCBzbyBhbiBhY2NpZGVu
dGFsbHkgbWlzd3JpdHRlbiB6ZXJvIHJlZyBmYWlscwpkdGJzX2NoZWNrIGF0IGJ1aWxkIHRpbWUu
IChXaGljaCBpcyB3aGF0IGJpdCBtZSB3aGlsZSB0cnlpbmcgdG8gd3JpdGUKYW4gb3ZlcmxheSB1
bnRpbCBJIHdyb3RlIHBhdGNoIDIgaW4gdGhlIHNlcmllcywgbGVhZGluZyB0byBteXN0ZXJpb3Vz
CnBvcnQgbXV4IHRpbWVvdXRzIHRoYXQgbG9vayBsaWtlIGEgVk9QMiB0aW1pbmcgYnVnLikKClBh
dGNoIDIgYWRkcyBhIG5ldyBOYW5vUGkgUjNTLUxUUyBib2FyZCBkdHMsIGJlY2F1c2UgdGhlCm9y
aWdpbmFsIFIzUyBoYXMgbm8gSERNSSBwb3J0IGF0IGFsbDogb25seSB0aGUgTFRTIHJldmlzaW9u
IGRvZXMsCnBlciBGcmllbmRseUVMRUMncyBvd24gcmV2aXNpb24gY29tcGFyaXNvbi4gVGhlIHNo
YXJlZCBkdHMgaXMgbGVmdAp1bnRvdWNoZWQuIEhETUkgdmlkZW8gYW5kIGF1ZGlvIGZyb20gdGhl
IExUUyB3aXJpbmcgYXJlIHZlcmlmaWVkIG9uCmhhcmR3YXJlLgoKVG86IGRldmljZXRyZWVAdmdl
ci5rZXJuZWwub3JnCkNjOiBTaGF3biBMaW4gPHNoYXduLmxpbkByb2NrLWNoaXBzLmNvbT4KVG86
IFNhbmR5IEh1YW5nIDxoamNAcm9jay1jaGlwcy5jb20+ClRvOiBIZWlrbyBTdMO8Ym5lciA8aGVp
a29Ac250ZWNoLmRlPgpUbzogQW5keSBZYW4gPGFuZHlzaHJrQDE2My5jb20+ClRvOiBDaGFveWkg
Q2hlbiA8Y2hhb3lpLmNoZW5Acm9jay1jaGlwcy5jb20+ClRvOiBEYW1vbiBEaW5nIDxkYW1vbi5k
aW5nQHJvY2stY2hpcHMuY29tPgpUbzogRGF2aWQgQWlybGllIDxhaXJsaWVkQGdtYWlsLmNvbT4K
VG86IFNpbW9uYSBWZXR0ZXIgPHNpbW9uYUBmZndsbC5jaD4KVG86IE1hYXJ0ZW4gTGFua2hvcnN0
IDxtYWFydGVuLmxhbmtob3JzdEBsaW51eC5pbnRlbC5jb20+ClRvOiBNYXhpbWUgUmlwYXJkIDxt
cmlwYXJkQGtlcm5lbC5vcmc+ClRvOiBUaG9tYXMgWmltbWVybWFubiA8dHppbW1lcm1hbm5Ac3Vz
ZS5kZT4KVG86IFJvYiBIZXJyaW5nIDxyb2JoQGtlcm5lbC5vcmc+ClRvOiBLcnp5c3p0b2YgS296
bG93c2tpIDxrcnprK2R0QGtlcm5lbC5vcmc+ClRvOiBDb25vciBEb29sZXkgPGNvbm9yK2R0QGtl
cm5lbC5vcmc+ClRvOiBkZXZpY2V0cmVlQHZnZXIua2VybmVsLm9yZwpDYzogZHJpLWRldmVsQGxp
c3RzLmZyZWVkZXNrdG9wLm9yZwpDYzogbGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpDYzogbGludXgtYXJtLWtlcm5lbEBsaXN0cy5pbmZyYWRlYWQub3JnCkNjOiBTaGF3biBMaW4g
PHNoYXduLmxpbkByb2NrLWNoaXBzLmNvbT4KQ2hhbmdlcyBpbiB2MjoKLSBSZXdvcmtlZCB0aGUg
TmFub1BpIFIzUyBIRE1JIHBhdGNoIGludG8gYSBuZXcgTmFub1BpIFIzUy1MVFMgYm9hcmQKICBk
dHMsIGFmdGVyIHJldmlldyBwb2ludGVkIG91dCB0aGF0IHRoZSBvcmlnaW5hbCBSM1MgaGFzIG5v
IEhETUkKICBwb3J0OiBvbmx5IHRoZSBMVFMgcmV2aXNpb24gZG9lcywgcGVyIEZyaWVuZGx5RUxF
QydzIG93biByZXZpc2lvbgogIGNvbXBhcmlzb24uIFRoZSBzaGFyZWQgcmszNTY2LW5hbm9waS1y
M3MgZHRzIGlzIG5vdyB1bnRvdWNoZWQuCi0gQWRkZWQgYSByb2NrY2hpcC55YW1sIGNvbXBhdGli
bGUgZW50cnkgZm9yIHRoZSBMVFMgYm9hcmQuCgpDaGFuZ2VzIGluIHYzOgotIERyb3BwZWQgdGhl
IHZlcmJvc2UgZXhwbGFuYXRpb24gb2YgaW5jb3JyZWN0IGVuZHBvaW50IHJlZyB2YWx1ZXMKICBm
cm9tIHRoZSB2b3AyIGJpbmRpbmcgZGVzY3JpcHRpb24sIHBlciByZXZpZXcuCgpDaGFuZ2VzIGlu
IHY0OgotIFJlc3RvcmVkIHRoZSBTaWduZWQtb2ZmLWJ5IGRyb3BwZWQgZnJvbSBwYXRjaCAxIGR1
cmluZyB0aGUgdjMKICByZXdvcmsuCi0gQ2FycmllZCBLcnp5c3p0b2YncyBBY2tlZC1ieSBmb3Ig
dGhlIHJvY2tjaGlwLnlhbWwgcGF0Y2guCgpDaGFuZ2VzIGluIHY1OgotIFJld29yZGVkIHRoZSBl
bmRwb2ludCByZWcgZGVzY3JpcHRpb24gdG8gZGVzY3JpYmUgdGhlIFZPUDItc2lkZQogIGhhcmR3
YXJlIHBvcnQsIGFuZCBkcm9wcGVkIHRoZSBkdGJzX2NoZWNrIHZlcmlmaWNhdGlvbiBub3RlIGZy
b20KICB0aGUgc2NoZW1hIHBhdGNoJ3MgY29tbWl0IG1lc3NhZ2UsIHBlciByZXZpZXcuCgpTaWdu
ZWQtb2ZmLWJ5OiBCcmFkIEZpdHpwYXRyaWNrIDxicmFkQGRhbmdhLmNvbT4KLS0tCkJyYWQgRml0
enBhdHJpY2sgKDMpOgogICAgICBkdC1iaW5kaW5nczogZGlzcGxheTogdm9wMjogcmVxdWlyZSB0
aGUgb3V0cHV0IGludGVyZmFjZSBpZCBpbiBwb3J0IGVuZHBvaW50cwogICAgICBkdC1iaW5kaW5n
czogYXJtOiByb2NrY2hpcDogYWRkIE5hbm9QaSBSM1MtTFRTIGJvYXJkCiAgICAgIGFybTY0OiBk
dHM6IHJvY2tjaGlwOiBhZGQgTmFub1BpIFIzUy1MVFMgYm9hcmQKCiAuLi4vZGV2aWNldHJlZS9i
aW5kaW5ncy9hcm0vcm9ja2NoaXAueWFtbCAgICAgICAgICB8ICA1ICsrCiAuLi4vYmluZGluZ3Mv
ZGlzcGxheS9yb2NrY2hpcC9yb2NrY2hpcC12b3AyLnlhbWwgICB8IDEzICsrKysrCiBhcmNoL2Fy
bTY0L2Jvb3QvZHRzL3JvY2tjaGlwL01ha2VmaWxlICAgICAgICAgICAgICB8ICAxICsKIC4uLi9i
b290L2R0cy9yb2NrY2hpcC9yazM1NjYtbmFub3BpLXIzcy1sdHMuZHRzICAgIHwgNjYgKysrKysr
KysrKysrKysrKysrKysrKwogNCBmaWxlcyBjaGFuZ2VkLCA4NSBpbnNlcnRpb25zKCspCi0tLQpi
YXNlLWNvbW1pdDogNGRjZTk3YzZjMjY1NTQ0MzQyZTcxNmU2MmZkMjRiYmIyMzI1OTBjNQpjaGFu
Z2UtaWQ6IDIwMjYxMjI3LWJyYWRmaXR6LXZvcDItZW5kcG9pbnQtaW50ZXJmYWNlLWlkLTAxODRk
MmI4NzU3NwoKQmVzdCByZWdhcmRzLAotLSAgCkJyYWQgRml0enBhdHJpY2sgPGJyYWRAZGFuZ2Eu
Y29tPgoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpM
aW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJv
Y2tjaGlwCg==
