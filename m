Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7623C606A6A0
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wRvbNj1m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDWgiCol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C/qrzJ8vI12rltnF22P+kZ10O3vZ6fo8yCQF+tfKc9M=; b=wRvbNj1mvehzsCqJC1CwGI+2jO
	hqz6ETs+vAoGkLkbnpZlVT3WsqkO/IMxZf9HMMCNTGfaGgvEnFlsfC+xUqmd7SswlTdxtAaY7oE5j
	LQa8vL1WyyXnFrD7gqJ/O5myk+/IJleqdDZCJCeeWcO6T/0ykF1ATgtotIHWoEuEDfY12c0HNRHT+
	pdatmQ+YGCBta5QM2nz6bKLETXZ3jwthWrZJujNCUePs1eqWGt/AQWP6R88shrAJRebBN5Zxtpe4v
	2LlSrnRSqlgUfU71+jORnygPaHWYv6VoLWJdWIl4ZwB2qP+SS0hSu//FyhED26GAXLXrCgrkwB6f8
	PV8+WCfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cB-000000039qV-2eKq;
	Sun, 06 Dec 2026 03:08:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2c9-000000039ow-3fac;
	Sun, 06 Dec 2026 03:08:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 623114431C;
	Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526516;
	b=RlGJWGe1yXSMWVAQ7easVcpa8HcHOyGLSyMXv/0RbonWF9M5V+olNWSddshQuJ5nbX2p
	 IGQqijn70ejQL2NY4ZxGfp72ev99RSVnV6lAMGJfMMPLCZr7KLwhrmAzAQIjP5If1lsTK
	 GrU2RyNzvYWgy6vyvJomNcH567XvOks3j7n/oTupPRpRy7N7HnK83kuYO3jqRccuFjR4S
	 1sE+8wPO92VkV+ak8cH2RnG+IHFOuK2y+BpCx5+0lvsPaGNkkxn56rTn2XGO25oB+U0pj
	 tHagUBLvzX65r2lbpKCpKSseQGvcQuNdSeT0LzgZ7/voAIzCJveeRp1z+KUw6a+jLiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sTnZKsGQQolcFp+oF5Qgfkbbph+dBYKCl8M2Xwh3oRg=;
	b=NVZkxdZv+guTrbjeR1Qq8UAmWrnnZDya0Bd8JjoEOV0vrqOr29/8xPag4s3452XwGZKa
	 Hv1er0MjAxJV/rHqzzBt3eVtwhncjOlhqGu7suOWvtVYb6s1HUnRxisvRie1lU6buMl4Y
	 T+sKpRaRbi6O2bsYFHrOub9RYZn2ZlildbU/mq9noXR861IiHK4gzR5CfFnZXtEbplE9u
	 QvaUig/JGKg6CoJVE21FPfkOCyQL+buOmZW51FmX+VHJjZo05FxN3vr5EA8GOsmOA1HmL
	 sU8y/HRIn+IRbvQ1V5jiEDT2AXq+eod3bAWlFzZx/kIKT7umqCI2Hg+3Uqcrl6MTM0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B691D1F00A07;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526516;
	bh=sTnZKsGQQolcFp+oF5Qgfkbbph+dBYKCl8M2Xwh3oRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SDWgiColg95TSDdJPLJeJUeQpHNINeu4q7JwhZQq8+6ajcK1aSnc7vgVIZx7f3cki
	 vZnU+Bqc4ixxp+9Ao7yfHDXSudyVjTbU3h5nISDofReYVel3zJv5wfUIhAr0oLCF4F
	 zawdEGafX0VVHgahuhcFq9kVsDdGLzMI4l4K2sxB/zCFPQtt9f2/70DPvpgMzKhLBd
	 cWt/MFgzG/43gg370VcrBi7MS0tT2jiUS7TIc/QzoZ8lF38hW21IPEeFgCgQMFHY+U
	 VSGC5rM3X0AeAyfrw2uJe5Gm5xDbqLjSL5nZtAG1dNsHU0A4LiTIDDHT7f9OBvOvMx
	 nVR9vA3vDuIFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42B9150588;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:33 +0100
Subject: [PATCH 2/5] dt-bindings: display: rockchip,lvds: Add RK3128 LVDS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-rk3128-lvds-v1-2-09543f8e1e9f@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=1183;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=q+jsdtQAJtiN7twADWxyjbS+vKUNTe7+uVFK2KJeCZM=;
 b=+DelCPyvdgisHHkjvYkoopNigcBxWqBHO3CUNkiv9w1I0JJvvkO/f6nz8veLLF80G1TxCD4sm
 RCWyy7G0ioOBrkkjHCzjAe2lWfb3YnD2ZS1x+YtTb0WkCh/KJcC3sz3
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

RnJvbTogTW9sbsOhciBNw6F0w6kgPG1hdGVtb2xuYXI4OEBnbWFpbC5jb20+CgpUaGUgUkszMTI2
L1JLMzEyOCBMVkRTIHRyYW5zbWl0dGVyIGlzIHRoZSBzaGFyZWQgTUlQSS9MVkRTIElubm8gRC1Q
SFksCmNvbmZpZ3VyZWQgdGhyb3VnaCB0aGUgR1JGLCB0aGUgc2FtZSBhcyBvbiBQWDMwLiBJdCBo
YXMgbm8gcmVnaXN0ZXIKYmxvY2ssIGNsb2NrIG9yIHN1cHBsaWVzIG9mIGl0cyBvd24sIHNvIGRl
c2NyaWJlIGl0IGxpa2UgUFgzMC4KClNpZ25lZC1vZmYtYnk6IE1vbG7DoXIgTcOhdMOpIDxtYXRl
bW9sbmFyODhAZ21haWwuY29tPgotLS0KIC4uLi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkv
cm9ja2NoaXAvcm9ja2NoaXAsbHZkcy55YW1sICAgICAgICAgIHwgNSArKysrLQogMSBmaWxlIGNo
YW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL0RvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L3JvY2tjaGlwL3JvY2tjaGlwLGx2
ZHMueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L3JvY2tj
aGlwL3JvY2tjaGlwLGx2ZHMueWFtbAppbmRleCAwM2IwMDJhMDUuLjI0OWE3NDAyZiAxMDA2NDQK
LS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvcm9ja2NoaXAv
cm9ja2NoaXAsbHZkcy55YW1sCisrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5n
cy9kaXNwbGF5L3JvY2tjaGlwL3JvY2tjaGlwLGx2ZHMueWFtbApAQCAtMTQsNiArMTQsNyBAQCBw
cm9wZXJ0aWVzOgogICBjb21wYXRpYmxlOgogICAgIGVudW06CiAgICAgICAtIHJvY2tjaGlwLHB4
MzAtbHZkcworICAgICAgLSByb2NrY2hpcCxyazMxMjgtbHZkcwogICAgICAgLSByb2NrY2hpcCxy
azMyODgtbHZkcwogCiAgIHJlZzoKQEAgLTg3LDcgKzg4LDkgQEAgYWxsT2Y6CiAgICAgICBwcm9w
ZXJ0aWVzOgogICAgICAgICBjb21wYXRpYmxlOgogICAgICAgICAgIGNvbnRhaW5zOgotICAgICAg
ICAgICAgY29uc3Q6IHJvY2tjaGlwLHB4MzAtbHZkcworICAgICAgICAgICAgZW51bToKKyAgICAg
ICAgICAgICAgLSByb2NrY2hpcCxweDMwLWx2ZHMKKyAgICAgICAgICAgICAgLSByb2NrY2hpcCxy
azMxMjgtbHZkcwogCiAgICAgdGhlbjoKICAgICAgIHByb3BlcnRpZXM6CgotLSAKMi40My4wCgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJv
Y2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
