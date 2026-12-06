Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704C0606A332
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ejU9ang1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTK+Wyx7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F/XSuuT9ELeD2SLDWTjw2s2axiFS9w7u1ZLJPDy28sM=; b=ejU9ang1zUS0B/aE4bWmwI7f/v
	Ft0cNywoIHkj/j/djTufdVthVNGSA2wveRKH3BI9XnV062FM3IiE5/i4/RhISf7WOW0BQ4chorjAu
	JOWlymCExH8Wad5IGQbkMPnjWM9k4Llaw8/Yr0bEv8D/3PS2UdzYXFZqIPD9mN0diIfpdoXPptdr6
	0DaRqpsXoAMouHZhQd/HYTMSOp1X2z9vHaAQHRQGT+G7IexmDr3P4j5Iguyx2MEdQwtP75l4M9+hP
	IYOyyyvbRfp+6vgNgYfp87E3fhHFKn1yH+c52Mh+kqq7Xb87MOSNcFablGZcNDLejxHUBmjQ/neK5
	kLyGnCrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cB-000000039q8-2EgC;
	Sun, 06 Dec 2026 03:08:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2c9-000000039p0-3Yi9;
	Sun, 06 Dec 2026 03:08:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CE26453D1;
	Sun,  6 Dec 2026 03:08:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526517;
	b=3rqg23fhCnj57RCrcA3FDmzlN4dctIG+iEZi7Ks+Se/i9IWznB1JpNwrTNGyWFIHr9B/
	 W9q7nK+t3R5Od2DdVSfg2aK0qzRAZ4xR8mce1fUSZUkLcOvTSQUm5IX/4+XsCBWkpl0B3
	 9w/+MnmkRTWFROW+KdU79dUdyyFFbSkXMXVK1ZKBWfquqor0h9DiF07AIvHSrljTMAWtE
	 DY6kVjnzZj9+R/HIaymIPyBMwhuGKvXOzkgafd+gYEf8ns2eLjY6CRzIbZzvYL4XUKAn4
	 gN04eFRRMdGxYGdA8RmEZV3V7aJd23aNxWWTDc3e+t+DdKlh2QnjsbOINsJ9V+mttHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526517;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b8KPWXDG1NQS7g6hC++EAdIamdUvjXz6tD3WD+hA2lM=;
	b=e4IwIZVqOwTL4iTSrHjlIy7hToV1/SxgCy+LZ3do7W5kpuusaSzwIMkLYhkDxxML5Yd1
	 c30hWDJC3ajJKaHhGdoE2LftWFBiAhMTriid6xWkH2Za0Agb1cwDLWFqL9OuE2P3PkItR
	 PzN5OqyHCKY4BOnWE5E4fnKsKlaEKM8OW79TG2J4p2VlU9+e0/lwzBgh/UuS3CcXe0mmV
	 1sihzeEPR2kciFG/igKtje9xn/Pu0WE9r3SKPSM8dvbevpbDdDenVdN8l8UqrUGIIRXhC
	 qu8XnlcNtowdeu3pvzFVJmOb3B0lWa59zlCHP1/mQNdJqY4m3aRC2lgkrwKAn4NCiGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1393B1F00A10;
	Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526517;
	bh=b8KPWXDG1NQS7g6hC++EAdIamdUvjXz6tD3WD+hA2lM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XTK+Wyx7l6nKrH3PsC9CLhLeoN2fD01+vqLqSXXTlrm/dXkCk8ukeI9JFAJ5euccY
	 9fSYNodCGBwQMm7y1ZoIoxRsTl6vHYBf/z7bsErMxZJgK/fheK8CAhreG2pzKpgAH4
	 +Cvske4tTZnrp3JbB8oLEePuHIy+HKobAZLHdjIYmCWLVpjxIypVlb26OmtvLLYF2l
	 JqhscvsPhe513SiuWtHaOQF8QT+ZtjrAMuU9ALoYeKolKWlQ9W7yPJiwKYvu7jXeeD
	 uXOTZmSj/LXTx7dtMKE9vP7/0bdfAzARmvE3EDBP7r1mcK5H6zWIK/WLrEXIQHhvtC
	 Ljsj66KeqnGLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9315E50590;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:35 +0100
Subject: [PATCH 4/5] drm/rockchip: lvds: Add RK3128 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-rk3128-lvds-v1-4-09543f8e1e9f@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=4959;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=efs9adSRzv2qEJO7g5556RvJ1oxQohLn94NUZnvvGUY=;
 b=KOsihv/1J3XlMnEYkCTBD6pVLTTt7vm41+tiF9sWeWOCl2A8yyD3RKDz+8obyxLfzoNkmTCft
 +bSb/PN7p9JCG1v+wh9cXGKOqtgXFwNnzKnA2tqmbWbUzO3kfWy2Gpk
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
L1JLMzEyOCBMVkRTIHRyYW5zbWl0dGVyIHdvcmtzIGxpa2UgdGhlIFBYMzAgb25lOiB0aGUKc2Vy
aWFsaXplciBpcyBwYXJ0IG9mIHRoZSBzaGFyZWQgTUlQSS9MVkRTIElubm8gRC1QSFksIGFuZCB0
aGUgTFZEUwptb2RlLCBQMlMsIE1TQiBzZWxlY3QgYW5kIGRhdGEgZm9ybWF0IGJpdHMgbGl2ZSBp
biBHUkZfTFZEU19DT04wLiBUaGVyZQppcyBvbmx5IG9uZSBWT1AsIHNvIHRoZXJlIGlzIG5vIHNv
dXJjZSBzZWxlY3QuIFRoZSByZWdpc3RlciBsYXlvdXQgY29tZXMKZnJvbSB0aGUgUm9ja2NoaXAg
NC40IEJTUCByazMxMjZfbHZkc19lbmFibGUoKS4KCk1vdmUgdGhlIEQtUEhZIHNldHVwIG91dCBv
ZiBweDMwX2x2ZHNfcHJvYmUoKSBpbnRvIGEgaGVscGVyIGFuZCB1c2UgaXQKYXMgdGhlIFJLMzEy
OCBwcm9iZSBmdW5jdGlvbi4KClRlc3RlZCBvbiBhIERlbnZlciBUQVEtMTAxNjIgdGFibGV0IChS
SzMxMjYsIDEwMjR4NjAwIExWRFMgcGFuZWwpLgoKU2lnbmVkLW9mZi1ieTogTW9sbsOhciBNw6F0
w6kgPG1hdGVtb2xuYXI4OEBnbWFpbC5jb20+Ci0tLQogZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlw
L3JvY2tjaGlwX2x2ZHMuYyB8IDczICsrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tCiBk
cml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfbHZkcy5oIHwgIDYgKysrCiAyIGZpbGVz
IGNoYW5nZWQsIDY5IGluc2VydGlvbnMoKyksIDEwIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9sdmRzLmMgYi9kcml2ZXJzL2dwdS9k
cm0vcm9ja2NoaXAvcm9ja2NoaXBfbHZkcy5jCmluZGV4IDIzMTI1ODk3NC4uYTE4N2UxY2FmIDEw
MDY0NAotLS0gYS9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfbHZkcy5jCisrKyBi
L2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9sdmRzLmMKQEAgLTQyMiw2ICs0MjIs
NDMgQEAgc3RydWN0IGRybV9lbmNvZGVyX2hlbHBlcl9mdW5jcyBweDMwX2x2ZHNfZW5jb2Rlcl9o
ZWxwZXJfZnVuY3MgPSB7CiAJLmF0b21pY19jaGVjayA9IHJvY2tjaGlwX2x2ZHNfZW5jb2Rlcl9h
dG9taWNfY2hlY2ssCiB9OwogCisvKgorICogUkszMTI2L1JLMzEyODogdGhlIExWRFMgc2VyaWFs
aXplciBzaXRzIGluIHRoZSBzaGFyZWQgTUlQSS9MVkRTIElubm8gRC1QSFkKKyAqIGFuZCBpdHMg
bW9kZSBiaXRzIGFyZSBpbiBHUkZfTFZEU19DT04wLiBUaGVyZSBpcyBhIHNpbmdsZSBWT1AsIHNv
IHRoZXJlIGlzCisgKiBubyBzb3VyY2Ugc2VsZWN0LgorICovCitzdGF0aWMgdm9pZCByazMxMjhf
bHZkc19lbmNvZGVyX2VuYWJsZShzdHJ1Y3QgZHJtX2VuY29kZXIgKmVuY29kZXIpCit7CisJc3Ry
dWN0IHJvY2tjaGlwX2x2ZHMgKmx2ZHMgPSBlbmNvZGVyX3RvX2x2ZHMoZW5jb2Rlcik7CisJaW50
IHJldDsKKworCXJldCA9IHBtX3J1bnRpbWVfcmVzdW1lX2FuZF9nZXQobHZkcy0+ZGV2KTsKKwlp
ZiAocmV0IDwgMCkgeworCQlEUk1fREVWX0VSUk9SKGx2ZHMtPmRldiwgImZhaWxlZCB0byBnZXQg
cG0gcnVudGltZTogJWRcbiIsIHJldCk7CisJCXJldHVybjsKKwl9CisKKwlyZWdtYXBfd3JpdGUo
bHZkcy0+Z3JmLCBSSzMxMjhfR1JGX0xWRFNfQ09OMCwKKwkJICAgICBSSzMxMjhfTFZEU19QMlNf
RU4oMSkgfCBSSzMxMjhfTFZEU19NT0RFX0VOKDEpIHwKKwkJICAgICBSSzMxMjhfTFZEU19NU0JT
RUwoMSkgfCBSSzMxMjhfTFZEU19GT1JNQVQobHZkcy0+Zm9ybWF0KSk7Cit9CisKK3N0YXRpYyB2
b2lkIHJrMzEyOF9sdmRzX2VuY29kZXJfZGlzYWJsZShzdHJ1Y3QgZHJtX2VuY29kZXIgKmVuY29k
ZXIpCit7CisJc3RydWN0IHJvY2tjaGlwX2x2ZHMgKmx2ZHMgPSBlbmNvZGVyX3RvX2x2ZHMoZW5j
b2Rlcik7CisKKwlyZWdtYXBfd3JpdGUobHZkcy0+Z3JmLCBSSzMxMjhfR1JGX0xWRFNfQ09OMCwK
KwkJICAgICBSSzMxMjhfTFZEU19QMlNfRU4oMCkgfCBSSzMxMjhfTFZEU19NT0RFX0VOKDApKTsK
KwlwbV9ydW50aW1lX3B1dChsdmRzLT5kZXYpOworfQorCitzdGF0aWMgY29uc3QKK3N0cnVjdCBk
cm1fZW5jb2Rlcl9oZWxwZXJfZnVuY3MgcmszMTI4X2x2ZHNfZW5jb2Rlcl9oZWxwZXJfZnVuY3Mg
PSB7CisJLmVuYWJsZSA9IHJrMzEyOF9sdmRzX2VuY29kZXJfZW5hYmxlLAorCS5kaXNhYmxlID0g
cmszMTI4X2x2ZHNfZW5jb2Rlcl9kaXNhYmxlLAorCS5hdG9taWNfY2hlY2sgPSByb2NrY2hpcF9s
dmRzX2VuY29kZXJfYXRvbWljX2NoZWNrLAorfTsKKwogc3RhdGljIGludCByazMyODhfbHZkc19w
cm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2LAogCQkJICAgICBzdHJ1Y3Qgcm9ja2No
aXBfbHZkcyAqbHZkcykKIHsKQEAgLTQ1NiwxOSArNDkzLDExIEBAIHN0YXRpYyBpbnQgcmszMjg4
X2x2ZHNfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldiwKIAlyZXR1cm4gMDsKIH0K
IAotc3RhdGljIGludCBweDMwX2x2ZHNfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRl
diwKLQkJCSAgIHN0cnVjdCByb2NrY2hpcF9sdmRzICpsdmRzKQorc3RhdGljIGludCByb2NrY2hp
cF9sdmRzX2RwaHlfaW5pdChzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2LAorCQkJCSAgIHN0
cnVjdCByb2NrY2hpcF9sdmRzICpsdmRzKQogewogCWludCByZXQ7CiAKLQkvKiBNU0IgKi8KLQly
ZXQgPSAgcmVnbWFwX3VwZGF0ZV9iaXRzKGx2ZHMtPmdyZiwgUFgzMF9MVkRTX0dSRl9QRF9WT19D
T04xLAotCQkJCSAgUFgzMF9MVkRTX01TQlNFTCgxKSwKLQkJCQkgIFBYMzBfTFZEU19NU0JTRUwo
MSkpOwotCWlmIChyZXQpCi0JCXJldHVybiByZXQ7Ci0KLQkvKiBQSFkgKi8KIAlsdmRzLT5kcGh5
ID0gZGV2bV9waHlfZ2V0KCZwZGV2LT5kZXYsICJkcGh5Iik7CiAJaWYgKElTX0VSUihsdmRzLT5k
cGh5KSkKIAkJcmV0dXJuIFBUUl9FUlIobHZkcy0+ZHBoeSk7CkBAIC00ODQsNiArNTEzLDI2IEBA
IHN0YXRpYyBpbnQgcHgzMF9sdmRzX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYs
CiAJcmV0dXJuIHBoeV9wb3dlcl9vbihsdmRzLT5kcGh5KTsKIH0KIAorc3RhdGljIGludCBweDMw
X2x2ZHNfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldiwKKwkJCSAgIHN0cnVjdCBy
b2NrY2hpcF9sdmRzICpsdmRzKQoreworCWludCByZXQ7CisKKwkvKiBNU0IgKi8KKwlyZXQgPSAg
cmVnbWFwX3VwZGF0ZV9iaXRzKGx2ZHMtPmdyZiwgUFgzMF9MVkRTX0dSRl9QRF9WT19DT04xLAor
CQkJCSAgUFgzMF9MVkRTX01TQlNFTCgxKSwKKwkJCQkgIFBYMzBfTFZEU19NU0JTRUwoMSkpOwor
CWlmIChyZXQpCisJCXJldHVybiByZXQ7CisKKwlyZXR1cm4gcm9ja2NoaXBfbHZkc19kcGh5X2lu
aXQocGRldiwgbHZkcyk7Cit9CisKK3N0YXRpYyBjb25zdCBzdHJ1Y3Qgcm9ja2NoaXBfbHZkc19z
b2NfZGF0YSByazMxMjhfbHZkc19kYXRhID0geworCS5wcm9iZSA9IHJvY2tjaGlwX2x2ZHNfZHBo
eV9pbml0LAorCS5oZWxwZXJfZnVuY3MgPSAmcmszMTI4X2x2ZHNfZW5jb2Rlcl9oZWxwZXJfZnVu
Y3MsCit9OworCiBzdGF0aWMgY29uc3Qgc3RydWN0IHJvY2tjaGlwX2x2ZHNfc29jX2RhdGEgcmsz
Mjg4X2x2ZHNfZGF0YSA9IHsKIAkucHJvYmUgPSByazMyODhfbHZkc19wcm9iZSwKIAkuaGVscGVy
X2Z1bmNzID0gJnJrMzI4OF9sdmRzX2VuY29kZXJfaGVscGVyX2Z1bmNzLApAQCAtNDk1LDYgKzU0
NCwxMCBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHJvY2tjaGlwX2x2ZHNfc29jX2RhdGEgcHgzMF9s
dmRzX2RhdGEgPSB7CiB9OwogCiBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCByb2Nr
Y2hpcF9sdmRzX2R0X2lkc1tdID0geworCXsKKwkJLmNvbXBhdGlibGUgPSAicm9ja2NoaXAscmsz
MTI4LWx2ZHMiLAorCQkuZGF0YSA9ICZyazMxMjhfbHZkc19kYXRhCisJfSwKIAl7CiAJCS5jb21w
YXRpYmxlID0gInJvY2tjaGlwLHJrMzI4OC1sdmRzIiwKIAkJLmRhdGEgPSAmcmszMjg4X2x2ZHNf
ZGF0YQpkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2x2ZHMu
aCBiL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9sdmRzLmgKaW5kZXggMmQ5MjQ0
N2Q4Li4xYTJkNjM5Y2IgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2Nr
Y2hpcF9sdmRzLmgKKysrIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2x2ZHMu
aApAQCAtMTA5LDYgKzEwOSwxMiBAQAogI2RlZmluZSBMVkRTX1ZFU0FfMTgJCQkJMgogI2RlZmlu
ZSBMVkRTX0pFSURBXzE4CQkJCTMKIAorI2RlZmluZSBSSzMxMjhfR1JGX0xWRFNfQ09OMAkJCTB4
MTUwCisjZGVmaW5lICAgUkszMTI4X0xWRFNfUDJTX0VOKHZhbCkJCUZJRUxEX1BSRVBfV00xNihC
SVQoOSksICh2YWwpKQorI2RlZmluZSAgIFJLMzEyOF9MVkRTX01PREVfRU4odmFsKQkJRklFTERf
UFJFUF9XTTE2KEJJVCg2KSwgKHZhbCkpCisjZGVmaW5lICAgUkszMTI4X0xWRFNfTVNCU0VMKHZh
bCkJCUZJRUxEX1BSRVBfV00xNihCSVQoMyksICh2YWwpKQorI2RlZmluZSAgIFJLMzEyOF9MVkRT
X0ZPUk1BVCh2YWwpCQlGSUVMRF9QUkVQX1dNMTYoR0VOTUFTSygyLCAxKSwgKHZhbCkpCisKICNk
ZWZpbmUgUFgzMF9MVkRTX0dSRl9QRF9WT19DT04wCQkweDQzNAogI2RlZmluZSAgIFBYMzBfTFZE
U19USUVfQ0xLUyh2YWwpCQlGSUVMRF9QUkVQX1dNMTYoQklUKDgpLCAodmFsKSkKICNkZWZpbmUg
ICBQWDMwX0xWRFNfSU5WRVJUX0NMS1ModmFsKQkJRklFTERfUFJFUF9XTTE2KEJJVCg5KSwgKHZh
bCkpCgotLSAKMi40My4wCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcm9ja2NoaXAK
