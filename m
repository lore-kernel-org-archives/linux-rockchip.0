Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12E8606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rjndfor/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlH3//n9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=a+ZyTzPWKi8JA9crTtbmRkNxYgVeP6rdI0BxBpWz5B4=; b=Rjndfor/N7Cv40Lc5PXU5GlXxx
	2LXqNqLZ71lRerSUV++/GeTNPaX5qREnfMAO0fSrb/pzAuwTlUrEs+EY8rErtS0yuRLnwvJT2Rh+M
	0ii3hxo+z0J7oQw0RwVktDDpXkmEdbhWBIaC8ivN4mLyjQOXZlKrlI51iHle0vhoeQj9AsmziiI1R
	oCOSpGwNMwdEAgvTVrH7/ELQJnXzXjTPGeXC5jt7dcAEBUoD5BalsZJPkCKiVsavQNgMVL3e2inJH
	YdiYEQ7/CTVPVKei73/U1s5OE+tYMRYDGL172+ajS25EpzmNkbqQ0tEb5E0gqVkrbamCBYtjXB3Oq
	VH2Y1L+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc1y-00000007u7v-0l7k;
	Mon, 21 Dec 2026 11:58:18 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc10-00000007t63-0Bl1
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:19 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so675235e9.1
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854236; x=1798459036; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=;
        b=dlH3//n9hIiUQ2OHbhvpIAS6ZGKOc3hnS+4e51sQgJwZrU/OerDNPSc+BAiCKZko0V
         V4JNPtKIM/HkZGvsW9lPADeXRdcSuUvab3SCWz/E/tkMF2A3VPnAPPqc0mj0Jh2VAkbh
         CLXYinLPvAH/4O4hB4nJZOk9Z/5utaULNkkDFhI6YYnraAj+D1WvmklX0GvSxd9YtvyV
         BnRRtNzfprI4djV5RGJajWfioiCyl3UFDvjDXWUTSMljr0wQaI95a7LusMt6xcuZ3MVh
         2P5QmS0HEPk6h9FDBgP2X5Ak/VwZnyDxC7GD+xNTe7WUix/5bj0I1JeaRH+iIsCqJ1sA
         6sJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854236; x=1798459036;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=;
        b=vGPW3eetFJApyuvjbDkX79G+yTCLGDAQQ0dwOxORqMW/FeRTamYf6V8rslwZmjCEW2
         s2SdbJuonKZD/Eog9wUT9hLuBLnc52lav5/JXPW7XNyhutdOCv1eAAp7Xqm2CD6ISjEh
         5owLaUicfoAtef8pr6MZ1lPnPxBEVNGPmvxXGbNBZVIqJKiORfsL5mHCB7NFlkJo8hpq
         Qv0T9tJd3Ef9ckfTbnt6f/H3UAC2Q3Xia+wfpPQlI/1JPFr8NuXtqdrWlaXE+w32tDax
         xD6ob6QqhTz+3qbk42PGD7VWFlHFD3JmxciM+exYylZSQ8AH+CgFR5reb7yCpy4hdvBQ
         RbrA==
X-Forwarded-Encrypted: i=1; AL+hErGJ2VOPbBJWGXu6wnsgX/OrVJI8qZ6BLIOjltu6mbeFXpV/bhR7WpoxcEtUDEnJK4WHrzDwunaA0gMA/K/j4w==@lists.infradead.org
X-Gm-Message-State: AB4q+uGjLPqCQvi9qOVv14MW3gerQlXfqDPx/liEAS6TJrU+r17A7M2F
	Uqdr1nglzrSpSOGTYv7CKgzqnXb+7YB027IPkMPoJKCTOXJu20xHGFjQ
X-Gm-Gg: AZFdTZc5WEBnXgRGGMTpjOlP945vUBsQqnP5MVGKDwRvW5bTGdKQm/v4C2F/bG0w21R
	u/Brf4QXsaXVF0vpSZQQMsnfbQDduXAOP++U8fdyoegJWOAuVcsNMN7QpyKa8yObGjpVA94igId
	jc+SsHC+1a6NIdtj511jJ5SNf1nFzpLG+lUpmtORSWTAXvvmlDdB5Tm3FXQrWW+Heu+ycwTRYVC
	TXc9IarQAEQKwM8uCXagol5E8a2SnRcfOwBaqNpt4hZlRgTNMoDYRuUStVe6Z7l+0cl5k4UQjE3
	Cn2Tvp21QN8krcdTa6sDOscbZ4hJx1UPZ/scyrDfe2ZfR2yj2Au+9sXPM7zj4IbwAquuy3eUBi6
	fkGBdMTkb8hnFg6UF+P0FEd1tuM20blZBVa2y7amCzZmNgGdfMVhvzApEN4ww5isr0j1z2E91Lc
	wmqyn4wfB5rxZrZ82we5bAW28/Oq4WbPlltGOIcQWg/n2K7F4NMnarLVghN1NAy6YEMreizhX1E
	6gzxvimY/LpRl8wWR9//W2PJ6F80XL/1QOCKTsaV0+3w455HGhNu8Q3JqLSPjrqIYgOevoflUxZ
	K97+1Bl7qAi89Ay7E8QyIZzj3s/m9KT67ws8x6qPwOajy1nlEF176l2quM9ERdT1LxoYtlSR9c7
	nx4zbH/uLsR0gpVt80Rnqiw==
X-Received: by 2002:a05:600c:468b:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bdb258b829mr117197845e9.15.1797854236317;
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 00/05] RK3568 NPU device tree support (DT series)
Date: Mon, 21 Dec 2026 12:57:09 +0100
Message-Id: <20261221115714.99826-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035718_104308_C28AFCE3 
X-CRM114-Status: GOOD (  11.87  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGV2aWNlLXRyZWUgc2lkZSBvZiB0aGUgUkszNTY4IE5QVSBzdXBwb3J0IGZvciB0aGUgbWFpbmxp
bmUgcm9ja2V0CmFjY2VsZXJhdG9yLCBzcGxpdCBvdXQgb2YgdGhlIGNvbWJpbmVkIHY5IHNlcmll
cyBwZXIgS3J6eXN6dG9mCktvemxvd3NraSdzIHJldmlldyAoIkRUUyBDQU5OT1QgZ28gdmlhIGFj
Y2VsIHN1YnN5c3RlbSIpOiB0aGUgZHJpdmVyCnNlcmllcyAoIltQQVRDSCB2MTEgMDAvMDldIFJL
MzU2OCBOUFUgc3VwcG9ydCBmb3IgdGhlIHJvY2tldAphY2NlbGVyYXRvciAoZHJpdmVyIHNlcmll
cykiLCBzZW50IHNlcGFyYXRlbHkgdG8gZHJpLWRldmVsKSBkb2VzIG5vdApkZXBlbmQgb24gdGhl
c2UgcGF0Y2hlcy4KClRoaXMgaXMgYSBORVcgdGhyZWFkIG9uIHB1cnBvc2U6IHY5IHdhcyAoaW5j
b3JyZWN0bHkpIHRocmVhZGVkIHVuZGVyCnY4LgoKQ2hhbmdlcyBzaW5jZSB2MTA6IE5PTkUg4oCU
IHRoZSBEVCBzZXJpZXMgaXMgYnl0ZS1pZGVudGljYWwgdG8gdGhlIHYxMApEVCBzZXJpZXMgKDAw
LzA1KTsgdjExIG9ubHkgY2hhbmdlcyBkcml2ZXIgcGF0Y2hlcyAwNS8wOSBhbmQgMDcvMDkgb2Yg
dGhlCmRyaXZlciBzZXJpZXMgKFNpZG9uZyBZYW5nJ3MgcmV2aWV3KSwgd2hpY2ggdGhpcyBzZXJp
ZXMgZG9lcyBub3QgZGVwZW5kIG9uLgoKQ2hhbmdlcyB2cyB0aGUgRFQgcGFydCBvZiB2OToKCi0g
djkgMDQvMTMgdG91Y2hlZCBib3RoIHRoZSByb2NrY2hpcCxpb21tdSBiaW5kaW5nIGFuZCByazM1
NjguZHRzaSBpbgogIG9uZSBwYXRjaCAoY2hlY2twYXRjaDogIkRUIGJpbmRpbmcgZG9jcyBhbmQg
aW5jbHVkZXMgc2hvdWxkIGJlIGEKICBzZXBhcmF0ZSBwYXRjaCIpLiAgSXQgaXMgc3BsaXQgaGVy
ZSBpbnRvIDA0LzA1IChiaW5kaW5nIG9ubHkpIGFuZAogIDA1LzA1IChkdHMgb25seSkuCi0gVGhl
IHdob2xlIHNlcmllcyB3YXMgcnVuIHRocm91Z2ggc2NyaXB0cy9jaGVja3BhdGNoLnBsIGFuZAog
IHNjcmlwdHMvY2hlY2twYXRjaC5wbCAtLXN0cmljdDsgbm8gd2FybmluZ3MgcmVtYWluLgoKU2Ft
ZSBiYXNlIGFzIHY5ICh2Ny40OyBhbHNvIGFwcGxpZXMgY2xlYW5seSBvbiB2Ny40IGZpbmFsKS4K
ClZlcmlmaWVkIG9uIGEgUmFkeGEgUk9DSyAzQiAoUkszNTY4LCA4IEdpQikgd2l0aCB0aGlzIGV4
YWN0IERUIGNvbnRlbnQKKGRlcGxveWVkIGFzIGV4dGxpbnV4IGwyNS9sMjYgb24gdGhlIHYxMCBh
bmQgdjExIGJ1aWxkcyk6IHRoZSBOUFUgcHJvYmVzLApwb3dlcnMgYW5kIHN1Ym1pdHMgY2xlYW5s
eSBvbiBzdG9jayBtYWlubGluZQoodjcuNCksIGNvbnYyZC1jYWwgaW50OCBtYXhkaWZmPTEsIE1v
YmlsZU5ldFYxIGludDggdG9wMSBtYXRjaAooY2xhc3MgNTUwKSwgMCBXQVJOOyBGbHVzdGVyLXZl
cmlmaWVkIGFib3ZlLTQtR2lCIGJlaGF2aW9yIG9mIHRoZSB2MgpNTVVzIG9uIHRoZSA4IEdpQiBi
b2FyZC4KClRvb2xpbmcgZGlzY2xvc3VyZTogZHJhZnRlZCB3aXRoIEFJIGFzc2lzdGFuY2UgKE1p
c3RyYWwgVmliZSksIHRoZW4KcmV2aWV3ZWQsIG1vZGlmaWVkIGFuZCB2ZXJpZmllZCBieSB0aGUg
YXV0aG9yIG9uIGEgUk9DSyAzQiBib2FyZC4KCk1pZGd5IEJBTE9OICg1KToKICBkdC1iaW5kaW5n
czogbnB1OiByb2NrY2hpcCxyazM1ODgtcmtubi1jb3JlOiBBZGQgUkszNTY4CiAgYXJtNjQ6IGR0
czogcm9ja2NoaXA6IHJrMzU2eDogQWRkIHRoZSBOUFUgYW5kIGl0cyBJT01NVQogIGFybTY0OiBk
dHM6IHJvY2tjaGlwOiByazM1Njgtcm9jay0zYjogRW5hYmxlIHRoZSBOUFUKICBkdC1iaW5kaW5n
czogaW9tbXU6IHJvY2tjaGlwOiBBZGQgdGhlIHJvY2tjaGlwLHJrMzU2OC1ucHUtaW9tbXUKICAg
IGNvbXBhdGlibGUKICBhcm02NDogZHRzOiByb2NrY2hpcDogcmszNTY4OiBVc2UgdGhlIE5QVS1z
cGVjaWZpYyBJT01NVSBjb21wYXRpYmxlCiAgICBmb3IgdGhlIE5QVSBNTVUKCiAuLi4vYmluZGlu
Z3MvaW9tbXUvcm9ja2NoaXAsaW9tbXUueWFtbCAgICAgICAgfCAgMyArKwogLi4uL25wdS9yb2Nr
Y2hpcCxyazM1ODgtcmtubi1jb3JlLnlhbWwgICAgICAgIHwgMTUgKysrKysrKysrKysrKy0KIGFy
Y2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTY4LXJvY2stM2IuZHRzIHwgMTYgKysrKysr
KysrKysrKy0KIGFyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTY4LmR0c2kgICAgICB8
IDMzICsrKysrKysrKysrKysrKysrLS0tCiA0IGZpbGVzIGNoYW5nZWQsIDY3IGluc2VydGlvbnMo
KyksIDQgZGVsZXRpb25zKC0pCgotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4
LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
