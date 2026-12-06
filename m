Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7811A606A681
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XmzhVCm8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lt0zk9Nt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RRI7W9U5vxTtumcECSyliVC6vL6CxCobzedDI5zbGhQ=; b=XmzhVCm8vLaxHh4igLOOAEm5De
	qKCt3/uc2bA7egPlSsUSP2nc8S2KEDXgE3Mv/kcbP28XgcQMXK+Tm5XJN6NgSmp0n7Jtce0zy5mwE
	edk+GARreFUNUHj3kEgRtCJtp3CcwedzTqKe76EHajQ4JdwZeRsNktXY8mc64JcBBdxbjApUfvZHm
	Ot3hpbTKVqC1AaE4j61iQZhN+28Us6JWaREZFwK8ZYI/H21l9C1TagU8WFNKhfM1ubNHW9RQESjsr
	VDHInW4NkxlJZIjsik8MKBnGdkxQmvmaR9clTrkR+h0QbY0BZ/iwUoTVSpzZOxbzk3PxB0gIQCVx7
	TptIKd7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cB-000000039qo-3SmM;
	Sun, 06 Dec 2026 03:08:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cA-000000039ox-0EeX;
	Sun, 06 Dec 2026 03:08:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6835F60E52;
	Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526516;
	b=m55lMT8fZx3KJLw6w9LNCXEj06hzP7tF6iF8Zr7WfUyQddJgd/ICWc5I4PsUMAr4dSEs
	 orZikxFjWMXNsdCQCqSM2ab4kmHRrrgXYBn8mRslS79Jyu0Ai2QeIuDRC0B7ihW6TqyX4
	 eSbnXp2hs61xzWoXSMYSpCFvkqx0vVE+YcKDlGHP0X7A0PZoZZxpd+3UXcG8XdxttU6sw
	 2S652y6xeT8sUXL572BpEB7cN7RDOFO3iRK01OHvPx50tikAA8mkTS9g7WrpFvJWBjFaY
	 KLh1CkgtubIQ+L4swsC5UVNs8imlelV09CwruEqhBjW8byXtvxkcb8hH8R5jjUWUJuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jSOORgnd4XfrgJ4LmYU9qQO/EU5qznZhWbcj4ofWnfY=;
	b=IGqIqoUPEygo1t6X/IbHswh8SvPTlkR346y4+bGFnBScaNz8CFxRbkPzJrRdkNZjktD/
	 yo0NiZvtBSP7SML5RNXQ2n1+ZPQwcEqS+78oFSKxyDxdmisUIet2t+6okMNO+MSwqBq/1
	 k4WKzXl00rxAWGHmOygebvVieDvNUD/M7pAU+f0Y/NdBdiJZ5Ji8IZ3qAWVmReGiidJJB
	 19gJgUAxhFowR5JdoWKqEFcYyhm8kZQPS3r3ZpMkAsGHuyMlS1K1BfpkFeY/WOUKifWbA
	 CSXQcsoV+Q18wfDxzYzy1bzu8z/88OG3Z7MhWRLK2rpg/XqSp6kYzLSDRhCCfx8WgYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CCA91F0093B;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526516;
	bh=jSOORgnd4XfrgJ4LmYU9qQO/EU5qznZhWbcj4ofWnfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Lt0zk9NtlwNN/uNRpR8DY+NI7o0hTzRdcFddyUW6CyYvv7DFv8bo3mn5y0KkQrKGB
	 eQ4XemH2H+bGGXG8F1PMzQQp9e2gt1s8nhNAkfvhkAS9sqh0GUmgOYych0JGRmUu/Q
	 o/bj+bzZ1T/IOW1DA7M1aHKC9/Ocd9yO2d1SKhUg1XDAeNKR7nf8bvoaaLvduBipX0
	 b0/ocGXEPPDRNsEmfXMw4CZASV1caDXrNFhF2c84VAJd4dGRTfkf3dc0Nea/3lSLnD
	 HdWKXibUefcCsof55fdp5ijVBppvfWsYqNTK5xV+jlWtPbQkQlGq+ByHmVe8wepvdF
	 xqU5B3BDTlohw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1901550558;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:32 +0100
Subject: [PATCH 1/5] drm/rockchip: lvds: Do not override the panel bridge
 funcs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-rk3128-lvds-v1-1-09543f8e1e9f@gmail.com>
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
 stable@vger.kernel.org, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=3139;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=W+c+AijGARjG3a7OkdRjhZFcajKjxytreUxicQFqjkA=;
 b=PhIMrYf9DXZ4cLKKRrgTnMJNQLNywGXI5yuGI9JH2frZKBRdDhfELjO9tsgIjtrMGZvMaWYRd
 ulvYoIXXFMSBmA0dBtnBHY7Og/wp56lcFAG/HvGpAnna8uuaEoBIhI1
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

RnJvbTogTW9sbsOhciBNw6F0w6kgPG1hdGVtb2xuYXI4OEBnbWFpbC5jb20+Cgpyb2NrY2hpcF9s
dmRzX2JpbmQoKSB3cmFwcyB0aGUgcGFuZWwgaW4gYSBwYW5lbCBicmlkZ2UgYW5kIHRoZW4gcmVw
bGFjZXMKdGhhdCBicmlkZ2UncyBmdW5jcywgb3BzIGFuZCBkcml2ZXJfcHJpdmF0ZSB3aXRoIGl0
cyBvd24sIHdoaWNoIG9ubHkKaW1wbGVtZW50IGdldF9tb2RlcygpIHRocm91Z2ggbHZkcy0+cGFu
ZWwuIFNpbmNlIGNvbW1pdCBiNzFhNjIzNTk4ZDMKKCJkcm0vcGFuZWw6IG9mX2RybV9maW5kX3Bh
bmVsKCkgcmV0dXJuIGEgY291bnRlZCByZWZlcmVuY2UiKSwgbHZkcy0+cGFuZWwKaXMgY2xlYXJl
ZCByaWdodCBhZnRlciB0aGUgcGFuZWwgYnJpZGdlIGlzIGNyZWF0ZWQsIHNvOgoKIC0gdGhlIHBh
bmVsIGJyaWRnZSdzIG93biBwcmVfZW5hYmxlL2VuYWJsZS9kaXNhYmxlL3Bvc3RfZGlzYWJsZSBh
cmUKICAgZ29uZSwgYW5kIG5vdGhpbmcgY2FsbHMgdGhlIHBhbmVsJ3MgcHJlcGFyZS9lbmFibGUg
YW55IG1vcmU7CiAtIHRoZSBkcm1fcGFuZWxfcHJlcGFyZSgpL2RybV9wYW5lbF9lbmFibGUoKSBj
YWxscyBsZWZ0IGluIHRoZSBSSzMyODgKICAgYW5kIFBYMzAgZW5jb2RlciBob29rcyBub3cgZ2V0
IGEgTlVMTCBwYW5lbCBhbmQgZG8gbm90aGluZy4KClRoZSBwYW5lbCBzdXBwbHkgaXMgbmV2ZXIg
ZW5hYmxlZCBhbmQgdGhlIHBhbmVsIHN0YXlzIGRhcmsuIE9uIGFuIFJLMzEyNgpib2FyZCB3aXRo
IGEgcGFuZWwtbHZkcyBwYW5lbCwgdmNjX2xjZCBpcyBzd2l0Y2hlZCBvZmYgYnkgdGhlIHJlZ3Vs
YXRvcgpjb3JlJ3MgdW51c2VkLXJlZ3VsYXRvciBjbGVhbnVwIHdoaWxlIHRoZSBDUlRDIGlzIGFj
dGl2ZS4KClRoZSBwYW5lbCBicmlkZ2UgYWxyZWFkeSBwcm92aWRlcyBtb2RlcywgYXRvbWljIHN0
YXRlIGhhbmRsaW5nIGFuZCB0aGUKcGFuZWwgcG93ZXIgc2VxdWVuY2UsIHNvIGRyb3AgdGhlIG92
ZXJyaWRlIGFuZCB0aGUgbm93IHVudXNlZApyb2NrY2hpcF9sdmRzX2JyaWRnZV9mdW5jcy4KCkZp
eGVzOiBiNzFhNjIzNTk4ZDMgKCJkcm0vcGFuZWw6IG9mX2RybV9maW5kX3BhbmVsKCkgcmV0dXJu
IGEgY291bnRlZCByZWZlcmVuY2UiKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpTaWduZWQt
b2ZmLWJ5OiBNb2xuw6FyIE3DoXTDqSA8bWF0ZW1vbG5hcjg4QGdtYWlsLmNvbT4KLS0tCiBkcml2
ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfbHZkcy5jIHwgMjYgLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAyNiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfbHZkcy5jIGIvZHJpdmVycy9ncHUv
ZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2x2ZHMuYwppbmRleCA2YjUxZmFiNDQuLjIzMTI1ODk3NCAx
MDA2NDQKLS0tIGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2x2ZHMuYworKysg
Yi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfbHZkcy5jCkBAIC02MCwxMSArNjAs
NiBAQCBzdHJ1Y3Qgcm9ja2NoaXBfbHZkcyB7CiAJc3RydWN0IGRldl9waW5faW5mbyAqcGluczsK
IH07CiAKLXN0YXRpYyBpbmxpbmUgc3RydWN0IHJvY2tjaGlwX2x2ZHMgKmJyaWdlX3RvX2x2ZHMo
c3RydWN0IGRybV9icmlkZ2UgKmJyaWRnZSkKLXsKLQlyZXR1cm4gKHN0cnVjdCByb2NrY2hpcF9s
dmRzICopYnJpZGdlLT5kcml2ZXJfcHJpdmF0ZTsKLX0KLQogc3RhdGljIGlubGluZSBzdHJ1Y3Qg
cm9ja2NoaXBfbHZkcyAqZW5jb2Rlcl90b19sdmRzKHN0cnVjdCBkcm1fZW5jb2RlciAqZW5jb2Rl
cikKIHsKIAlzdHJ1Y3Qgcm9ja2NoaXBfZW5jb2RlciAqcmtlbmNvZGVyID0gdG9fcm9ja2NoaXBf
ZW5jb2RlcihlbmNvZGVyKTsKQEAgLTEwNSwyMyArMTAwLDYgQEAgc3RhdGljIGlubGluZSBpbnQg
cm9ja2NoaXBfbHZkc19uYW1lX3RvX291dHB1dChjb25zdCBjaGFyICpzKQogCXJldHVybiAtRUlO
VkFMOwogfQogCi1zdGF0aWMgaW50Ci1yb2NrY2hpcF9sdmRzX2JyaWRnZV9nZXRfbW9kZXMoc3Ry
dWN0IGRybV9icmlkZ2UgKmJyaWRnZSwgc3RydWN0IGRybV9jb25uZWN0b3IgKmNvbm5lY3RvcikK
LXsKLQlzdHJ1Y3Qgcm9ja2NoaXBfbHZkcyAqbHZkcyA9IGJyaWdlX3RvX2x2ZHMoYnJpZGdlKTsK
LQlzdHJ1Y3QgZHJtX3BhbmVsICpwYW5lbCA9IGx2ZHMtPnBhbmVsOwotCi0JcmV0dXJuIGRybV9w
YW5lbF9nZXRfbW9kZXMocGFuZWwsIGNvbm5lY3Rvcik7Ci19Ci0KLXN0YXRpYyBjb25zdAotc3Ry
dWN0IGRybV9icmlkZ2VfZnVuY3Mgcm9ja2NoaXBfbHZkc19icmlkZ2VfZnVuY3MgPSB7Ci0JLmF0
b21pY19kdXBsaWNhdGVfc3RhdGUgPSBkcm1fYXRvbWljX2hlbHBlcl9icmlkZ2VfZHVwbGljYXRl
X3N0YXRlLAotCS5hdG9taWNfZGVzdHJveV9zdGF0ZSA9IGRybV9hdG9taWNfaGVscGVyX2JyaWRn
ZV9kZXN0cm95X3N0YXRlLAotCS5hdG9taWNfY3JlYXRlX3N0YXRlID0gZHJtX2F0b21pY19oZWxw
ZXJfYnJpZGdlX2NyZWF0ZV9zdGF0ZSwKLQkuZ2V0X21vZGVzID0gcm9ja2NoaXBfbHZkc19icmlk
Z2VfZ2V0X21vZGVzLAotfTsKLQogc3RhdGljIGludAogcm9ja2NoaXBfbHZkc19lbmNvZGVyX2F0
b21pY19jaGVjayhzdHJ1Y3QgZHJtX2VuY29kZXIgKmVuY29kZXIsCiAJCQkJICAgc3RydWN0IGRy
bV9jcnRjX3N0YXRlICpjcnRjX3N0YXRlLApAQCAtNjE4LDEwICs1OTYsNiBAQCBzdGF0aWMgaW50
IHJvY2tjaGlwX2x2ZHNfYmluZChzdHJ1Y3QgZGV2aWNlICpkZXYsIHN0cnVjdCBkZXZpY2UgKm1h
c3RlciwKIAl9CiAKIAlpZiAobHZkcy0+YnJpZGdlKSB7Ci0JCWx2ZHMtPmJyaWRnZS0+ZHJpdmVy
X3ByaXZhdGUgPSBsdmRzOwotCQlsdmRzLT5icmlkZ2UtPm9wcyA9IERSTV9CUklER0VfT1BfTU9E
RVM7Ci0JCWx2ZHMtPmJyaWRnZS0+ZnVuY3MgPSAmcm9ja2NoaXBfbHZkc19icmlkZ2VfZnVuY3M7
Ci0KIAkJcmV0ID0gZHJtX2JyaWRnZV9hdHRhY2goZW5jb2RlciwgbHZkcy0+YnJpZGdlLCBOVUxM
LCBEUk1fQlJJREdFX0FUVEFDSF9OT19DT05ORUNUT1IpOwogCQlpZiAocmV0KQogCQkJZ290byBl
cnJfZnJlZV9icmlkZ2U7CgotLSAKMi40My4wCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1y
b2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
