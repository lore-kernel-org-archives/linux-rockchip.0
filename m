Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4DC606A69B
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aWFt8Vgb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwOJr+dX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IITjLZfz2jhj7rnWjVTVjIxtmykLHnmrWLcU1kMZ3zY=; b=aWFt8Vgbpu1J1VIsi+GNAmQMUr
	XovmLm4XVqzS7E3Hgmwn6X4N5ren2bKqyMyB4qmLTLSXlkLYIxKVzDGXbnkx9Xy7lxmGSqCXS5CHY
	3v6Li1M7g7y4p62bIoyVu8tnl2TsZd7VPzQ1j1wkYUZ92LZmWaK7YK6tEbRDw5/4b+ZH3KCBEbS++
	csETVqmxtKGX4+YduUYQs6FGi9YK2/uLNRf/eMXRPsrzTS/iWj799bBOMXXf9yceTsmXA2x2HJdG/
	5rGxW1FYg4EOtkwHOsOkrEbDm3BdtjT8vxKOdb2HBSbDIRvojbuyY6v7YGPaVovcwjU1M3Rognuhl
	+Yw7X/+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cC-000000039rs-1kiN;
	Sun, 06 Dec 2026 03:08:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cA-000000039ov-0WeQ;
	Sun, 06 Dec 2026 03:08:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D668A6021F;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526515;
	b=YVsauzhi9K8NTlZ9d2w8itSei+ekdztFXvErxHeRkXDV7HB27r2kNY7l7fBopD97xDZ+
	 4+RvpcONmylutl5sRe0HzSfgamAFKl0C0IqxmraAnjb7dyiFEQMl7EmMTnWSJsrqkcX9q
	 maEQNnfJdtdixbsaew3I9GRvJAMQAq2vMPOf2+NDOV+uPHytohALCtBLOIhkFXy+jY0o+
	 0u292mLrWpSU+O8vCLqKctkTTVUxKia2+0zQo1M94Dlrro6PpeC8JpwJdvbOVdHBpKyYS
	 KkUIxrDUE21rZs3AJXoXnNm9d4Exe7vKTLqVM02c1qqc+lpE/VKXTs4F23JhIsUNdEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526515;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9bNmEcz7syZ99FQxiwFTXuY0kt7VxTN8y0oH3h7OPig=;
	b=fuSQb4R52tRzI4Fff8WqL7xfQkhqegsxH2rbgYacsqrNtz2/uudg0XsL1cpRw8hWgsL0
	 UGw+2MuxohHegYR3L9WHtbNZr4Vh3LeEk/y9s33vPo1jzFyccu9qLe0v1C4GDms2LWSCD
	 pvP5jNtXyo2ZJ2G0c7p3xVOzEh51Ho2JlEs8LhZCDfgXKesNg5G4FVl4m8u/ebJnIeA9H
	 h+kiD/wFJL8Yu7CZm6FjafBfxCHi610NCn+icWrNiID2FUPgDDVoczqQ/02VUZKxO6c2P
	 gihlm5o7f6Mtjh4/WHyrYWhEq45o4JHaXpxBtnUgjb4q4bGw6cY0L25t1rzbp67p+jQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 167191F0092B;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526515;
	bh=9bNmEcz7syZ99FQxiwFTXuY0kt7VxTN8y0oH3h7OPig=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TwOJr+dX8SrnRErkGC5V3Do7ZvuQ/Hhv+v8G5XzHwjXfkzL+q4Lr5fBTWz/227EFo
	 aUOScCOLJzxjA6g+rSaDogH5//5LE4UzjBZKDTPBnUbiXPKNpnm8AVwECCYIWCLq93
	 ++hOX1ggqkdrgmO3Y3TAXqC/NPpOT/U8CzEz3seW5WzWP93FiVpyWJsG98RAeI+qRj
	 0lMgpud4eXFSnY+cn508WmGhArTbCNhKbNY78+hqghjGTscu6quIgcUNFOS+M3MPhf
	 HAr6jHw327JY0WrEJNyYqrgyKZ7KrUA3Ic21nsznP8jfJwZcUtSwY3yFuapzeVOqs3
	 /Hbaoa2Gq4Tyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8521B50584;
	Sun,  6 Dec 2026 03:08:34 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Subject: [PATCH 0/5] drm/rockchip: Add RK3126/RK3128 LVDS support
Date: Sun, 06 Dec 2026 04:08:31 +0100
Message-Id: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAK/RFGsC/yXMTQ5AMBBA4avIrDVpK6pcRSz8DAZBOohE3F2x/
 BbvXcDoCBmy4AKHBzEts4cKA6j7cu5QUOMNWmqjtDTCjZHSVkxHwyKySZyatrSxkuCL1WFL53f
 Li9+8VwPW27uA+34AEG3z6m8AAAA=
X-Change-ID: 20261206-rk3128-lvds-387596fa8510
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
 stable@vger.kernel.org, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=2383;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=LYY8S8Sv0XsFJ+zsBIMuRX4mfXtNPb2c3ugxLN6wsUU=;
 b=tkgxyRoNP8lCXuUHWG2hR2AZvWhDBolKHbzA0ogpeVeYiPwz1SXfQDD3F7aUIvK/a+GplyblI
 U8leuTPedH7CdpIMTsfJckB+Xi/uMjsFkrCal6g0rRzce4kZKtBMfaY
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBhZGRzIExWRFMgb3V0cHV0IGZvciB0aGUgUkszMTI2L1JLMzEyOC4gVGhlIExWRFMgc2Vy
aWFsaXplciBvbgp0aGVzZSBTb0NzIGlzIHBhcnQgb2YgdGhlIHNoYXJlZCBNSVBJL0xWRFMgSW5u
byBELVBIWSwgd2hpY2ggaXMgYWxyZWFkeQpzdXBwb3J0ZWQgZm9yIERTSSwgYW5kIHRoZSByZW1h
aW5pbmcgc2V0dXAgaXMgYSBmZXcgR1JGIGJpdHMsIHNvIHRoZQplbmNvZGVyIHNpZGUgaXMgY2xv
c2UgdG8gdGhlIFBYMzAgb25lLgoKUGF0Y2ggMSBpcyBhIGZpeCBmb3IgdGhlIGV4aXN0aW5nIGRy
aXZlciBhbmQgaXMgaW5kZXBlbmRlbnQgb2YgdGhlCnJlc3Q6IHNpbmNlIHRoZSBwYW5lbCByZWZl
cmVuY2UgaGFuZGxpbmcgY2hhbmdlZCwgcm9ja2NoaXBfbHZkcyBrZWVwcwpvdmVycmlkaW5nIHRo
ZSBwYW5lbCBicmlkZ2UgZnVuY3Mgd2hpbGUgbHZkcy0+cGFuZWwgaXMgTlVMTCwgc28gbm8gb25l
CnBvd2VycyB0aGUgcGFuZWwgdXAgYW55IG1vcmUuIFRoaXMgYWZmZWN0cyB0aGUgUkszMjg4IGFu
ZCBQWDMwIHBhbmVscwp0b28sIGhlbmNlIHRoZSBzdGFibGUgdGFnLgoKUGF0Y2ggMyBtYXR0ZXJz
IG9uIGl0cyBvd24gYXMgd2VsbDogdGhlIFJLMzEyNiBWT1AgaGFzIHNlcGFyYXRlIExWRFMKb3V0
cHV0IGVuYWJsZSBhbmQgZGNsayBwb2xhcml0eSBiaXRzLCBhbmQgZHJpdmluZyBMVkRTIHRocm91
Z2ggdGhlIFJHQgpiaXRzIGxlYXZlcyB0aGUgTFZEUyBkY2xrIG5vbi1pbnZlcnRlZC4gVGhlIHBh
bmVsIHRoZW4gc2FtcGxlcyBvbiB0aGUKd3JvbmcgZWRnZSwgd2hpY2ggc2hvd3MgdXAgYXMgc3Ry
YXkgZGFyayBwaXhlbHMgYXQgMHg3Zi8weDgwCnRyYW5zaXRpb25zLgoKVGVzdGVkIG9uIG5leHQt
MjAyNjEyMDEgb24gYSBEZW52ZXIgVEFRLTEwMTYyIHRhYmxldCAoUkszMTI2LCAxMDI0eDYwMApM
VkRTIHBhbmVsLCBwYW5lbC1sdmRzKSB3aXRoIFBob3NoIG9uIHRvcDogd2l0aG91dCBwYXRjaCAx
IHRoZSBwYW5lbApzdXBwbHkgaXMgc3dpdGNoZWQgb2ZmIGFzIHVudXNlZCBhbmQgdGhlIHNjcmVl
biBzdGF5cyBkYXJrLCB3aXRoIGl0IHRoZQpwaWN0dXJlIGlzIGNsZWFuLiBUaGUgYm9hcmQgRFRT
IHdpbGwgZm9sbG93IGluIGEgc2VwYXJhdGUgc2VyaWVzIG9uY2UKdGhlIHJlbWFpbmluZyBwaWVj
ZXMgKEFYUDE5MiBiaXRzLCB0b3VjaHNjcmVlbikgYXJlIHJlYWR5LgoKSSB1c2VkIGFuIEFJIGNv
ZGluZyBhc3Npc3RhbnQgKENsYXVkZSkgdG8gZmluZCB0aGUgcGFuZWwgYnJpZGdlIGJ1ZywKZHJh
ZnQgdGhlIHBhdGNoZXMgYW5kIGNvbW1pdCBtZXNzYWdlcywgYW5kIHJ1biB0aGUgaGFyZHdhcmUg
dGVzdHM7IEkKaGF2ZSByZXZpZXdlZCBhbmQgdGVzdGVkIGV2ZXJ5IHBhdGNoIG15c2VsZi4KCi0t
LQpNb2xuw6FyIE3DoXTDqSAoNSk6CiAgICAgIGRybS9yb2NrY2hpcDogbHZkczogRG8gbm90IG92
ZXJyaWRlIHRoZSBwYW5lbCBicmlkZ2UgZnVuY3MKICAgICAgZHQtYmluZGluZ3M6IGRpc3BsYXk6
IHJvY2tjaGlwLGx2ZHM6IEFkZCBSSzMxMjggTFZEUwogICAgICBkcm0vcm9ja2NoaXA6IHZvcDog
VXNlIHRoZSBSSzMxMjYgTFZEUyBvdXRwdXQgYml0cyBmb3IgTFZEUwogICAgICBkcm0vcm9ja2No
aXA6IGx2ZHM6IEFkZCBSSzMxMjggc3VwcG9ydAogICAgICBBUk06IGR0czogcm9ja2NoaXA6IHJr
MzEyODogQWRkIExWRFMgbm9kZQoKIC4uLi9iaW5kaW5ncy9kaXNwbGF5L3JvY2tjaGlwL3JvY2tj
aGlwLGx2ZHMueWFtbCAgIHwgIDUgKy0KIGFyY2gvYXJtL2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzEy
OC5kdHNpICAgICAgICAgICAgIHwgMzEgKysrKysrKwogZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlw
L3JvY2tjaGlwX2RybV92b3AuYyAgICAgICAgfCAgNiArKwogZHJpdmVycy9ncHUvZHJtL3JvY2tj
aGlwL3JvY2tjaGlwX2RybV92b3AuaCAgICAgICAgfCAgMiArCiBkcml2ZXJzL2dwdS9kcm0vcm9j
a2NoaXAvcm9ja2NoaXBfbHZkcy5jICAgICAgICAgICB8IDk5ICsrKysrKysrKysrKysrLS0tLS0t
LS0KIGRyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9sdmRzLmggICAgICAgICAgIHwg
IDYgKysKIGRyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF92b3BfcmVnLmMgICAgICAg
IHwgIDIgKwogNyBmaWxlcyBjaGFuZ2VkLCAxMTQgaW5zZXJ0aW9ucygrKSwgMzcgZGVsZXRpb25z
KC0pCi0tLQpiYXNlLWNvbW1pdDogZDEzODU5NmU5ZjgyMjAzMzQ5MGIyZTU3N2VjMmVhNjRmMmFh
MjQ2YwpjaGFuZ2UtaWQ6IDIwMjYxMjA2LXJrMzEyOC1sdmRzLTM4NzU5NmZhODUxMAoKQmVzdCBy
ZWdhcmRzLAotLSAgCk1vbG7DoXIgTcOhdMOpIDxtYXRlbW9sbmFyODhAZ21haWwuY29tPgoKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2Nr
Y2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
