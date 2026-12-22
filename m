Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5BD606A333
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OLK5zYBF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9jCh5S/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rC/giTjVAOlYfoPhCc6JBXOBUGBKXfyyj2hM5TpJXGk=; b=OLK5zYBFZVbkx3eLhtP7KHuty2
	/sBTXA2bBAi1XK+egBVRMeywO4xZIyZpdfFiPMh9K+0gfmfLuI/mmdOQ2SyE+YY9qoHJiUEx2HXbZ
	njC10NCKURQcymiJImHW4FdOHN/iSDIwI26z0mjJM2d2okVOBjlw+bmFoqhjPolc40Psd9y90HUZA
	mXNTR7EVtyvN6ZAHTs3x3JJeApFmm3sOMI/H2jGRUSYYX4UW+rlG+TWxXxEnsLBopNEwjBqxoxLfX
	3H35GhZQsePagJLCfFv9WDssrD7cf9Q9+aHWkH7CfHpH+DWEj8Ri9VeXXZEkfxgfauB1jLJ0gpj2C
	amnrGMgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4O-0000000AdsL-1zgt;
	Tue, 22 Dec 2026 12:34:20 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz41-0000000AdP2-1HHl
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:58 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so5916225e9.0
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 04:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942835; x=1798547635; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=;
        b=s9jCh5S/EGKC0CX4GVoNHT23ru3/gWnslNPvi01lCQ3qk79JU4WS8J0IJYPzGK8euT
         9o9iUtAJH93l7/WTAxbY+hIDH9Ir0pDfqapUtkvVzbH83baXX9aXm41B2VL4hbiOD+UI
         2xEzTnqrZjulU6vxp0TxImPFhMc2lA7s5feQTR+CWPNAF8koLFLatenyipljYuHMe7n4
         gtA5Nz2VnfNLnprna5erJTlmbxJCU8TXwJgUNPEBKcuu3DBiqSjKXhPfaQMFwed2Lit4
         QAp9qqmqSENkTT60w7HQJ+BNply5I1lbC6O7u1COcP9/ApByuK/+hPCUkxKpm7VGiUtQ
         Nu5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942835; x=1798547635;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=;
        b=eVYRjzsD/CgFy1z8/fRgoA+enGI4ezq9htY11MNREGFbEusRKGglk+VtrdE6WY2Mr2
         6Tb92B9FFXYxq4i2pDXAVnLYtZb+AjITLPeaC/2I/tUCJdZfXcLP/KALeLwdC5muCcEl
         cyWZHXj6nOOZ4fnJc4sqYT4bAlYWKsbtDUvEIkf50NqxCiJ54C8ACqNYnMUrIgVZJVWX
         k0Z4AVM9TCSbPBOgY6poM+LmmrY/UOnQXzMW9zHq2RJE8yoMqQptU8mg1hiVwnShM6V3
         d9m42KW0n3yAMCsFowgeqKCkkGFAl8rJ7jm4CtmdK2sZlWg2nTIXcpoTCX2qKQ7WGvXg
         BZxQ==
X-Forwarded-Encrypted: i=1; AL+hErFmGrCY7CT7YkgpPF8M4qzEXjYfFqfPD0G8dQ7vYplznK66DBzmMp19zHgR0DYoc/wRrRlTNYY+wilFzbA1AQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF3GgVx6NVwNeqoSJZIFQThPJn+UC/4TNNZoJCK26nGnO7kEONv
	PicFa5tQ3t1Uv1ld+hzB+SQLewCa7xJME1hzRrmg1DgikPuskEfKyiRo
X-Gm-Gg: AZFdTZcoSMy/rXmH0n28e9XS9niSncrVMZERkucS3DI+jVDC+hKKu25S1qsellNQ77M
	aEi4Tu1VuwnOsDeH+EQzzSHpmvTURv7qM9w3jqfoP1rLxG/lp5OWgVTcOTT7XS8GoT5DfGY4CKH
	OVh6FwZKJQqwBGXnPN2WSjDHL6uD54OJDbP2HaB3TQIN3U6XvKXd7B6zNi/Z2axUspuW0+mxTW6
	2BeUz40CIoP64+ppMaiZXUwYitY/48INViBHdjYZ9BaTQWTyqNp+DW+5KlYAc20jzZxutHC4K6f
	dSjqWCHzBTRvjCqG621puJrrCpdv+S9YJl1AZ2TR6dDYM0KsY7Bwop8P9m6XuhVGUgHBjipPskg
	DA9wD3bo27CNwHqoUurf/MmF3JcPbkgXdtm4eewuGdn4d3oSBa2XHxUdbQLb2Ib8SBSSqKNmJrO
	lu5tpX1cPW1boWXFNuv1ycyHwlb8fMumAssm4CHLAajtW7Zo1A5Z3fmMdicFWURpsw2bmseO2q2
	eCqNR0rA42Y9lrXNWOqCOuDLE2PMtB+oPY8xnpKldbh0pBUZ+UIuStkcatMlyENtEridYu6j4hQ
	KK7Wf/4hqES1DGpfO3922baeGyrIfUdZ9sVBZ4C2Z6d3BD9zZ+g/ArgtFClo03Ivgjy8y3+t/Pv
	BAiOAFuCmEnTxXwmzPrTR
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id 5b1f17b1804b1-4bdcf85c52fmr39421485e9.2.1797942835255;
        Tue, 22 Dec 2026 04:33:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:54 -0800 (PST)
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
Subject: [PATCH v12 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 13:33:49 +0100
Message-Id: <20261222123354.89289-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043357_366154_B59E4336 
X-CRM114-Status: GOOD (  12.54  )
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
Y2VsIHN1YnN5c3RlbSIpOiB0aGUgZHJpdmVyCnNlcmllcyAoIltQQVRDSCB2MTIgMDAvMDldIFJL
MzU2OCBOUFUgc3VwcG9ydCBmb3IgdGhlIHJvY2tldAphY2NlbGVyYXRvciAoZHJpdmVyIHNlcmll
cykiLCBzZW50IHNlcGFyYXRlbHkgdG8gZHJpLWRldmVsKSBkb2VzIG5vdApkZXBlbmQgb24gdGhl
c2UgcGF0Y2hlcy4KCkZyZXNoIHRocmVhZCBvbiBwdXJwb3NlIChiNC1zdHlsZSkuCgpDaGFuZ2Vz
IHNpbmNlIHYxMToKLSAwMi8wNTogY29tbWl0IG1lc3NhZ2UgYW5kIHRoZSByazM1NjguZHRzaSBj
b21tZW50IG5vdyByZWZsZWN0IHRoYXQKICB0aGUgUkszNTY2IGhhcyBhbiBOUFUgdG9vIGFuZCB3
b3JrcyB3aXRoIHRoaXMgZHJpdmVyIChKaWF4aW5nIEh1LAogIFRhaXNoYW5QaSAxTSksIGJ1dCBp
dHMgTU1VIGlzIGEgdjIgcmV2aXNpb24gKHJvY2tjaGlwLHJrMzU2OC1pb21tdSkKICB3aGlsZSB0
aGUgUkszNTY4IE5QVSBNTVUgaXMgYW4gZWFybGllciB2MSByZXZpc2lvbiDigJQgc28gdGhlIG5v
ZGVzCiAgc3RheSBpbiByazM1NjguZHRzaSBhbmQgbXVzdCBub3QgbW92ZSB0byB0aGUgc2hhcmVk
IHJrMzU2eC1iYXNlLmR0c2kKICAoRHJhZ2FuIFNpbWljJ3MgYW5kIEppYXhpbmcgSHUncyByZXZp
ZXdzIG9mIHYxMSwgMjAyNi0xMi0yMS8yMjsKICByazM1NjIuZHRzaSBkb2VzIG5vdCBpbmNsdWRl
IHJrMzU2eC1iYXNlLmR0c2kpLgotIDA0LzA1OiB0aGUgWUFNTCBjb21tZW50IG5vIGxvbmdlciBy
ZWZlcmVuY2VzIHRoZSBkcml2ZXIgc2VyaWVzICh0aGUKICBiaW5kaW5nIHN0YW5kcyBvbiBpdHMg
b3duKS4KLSAwNS8wNTogYWRkZWQgYSBMaW5rOiB0YWcgdG8gdGhlIFJvY2tjaGlwIGxvcmUgdGhy
ZWFkIGRvY3VtZW50aW5nCiAgd2h5IHRoZSBOUFUgTU1VIGlzIGFuIGVhcmxpZXIgcmV2aXNpb24g
d2l0aCAzMi1iaXQgRFRFL1BUIGZldGNoCiAgKERpZWRlcmlrIGRlIEhhYXMnIHJldmlldyBvZiB2
MTEsIDIwMjYtMTItMjEpLiBBbGwgb3RoZXIgcGF0Y2hlcwogIGFyZSBpZGVudGljYWwgdG8gdjEx
LgoKTm90ZTogMDUvMDUgZGVwZW5kcyBvbiB0aGUgZHJpdmVyIHNlcmllcyBsYW5kaW5nIDA5LzA5
ICh0aGUKcm9ja2NoaXAscmszNTY4LW5wdS1pb21tdSBjb21wYXRpYmxlIGlzIG1hdGNoZWQgYnkg
dGhlIElPTU1VIGRyaXZlcgpjaGFuZ2UpOyB0aGUgZHJpdmVyIGRvZXMgTk9UIGRlcGVuZCBvbiB0
aGlzIERUIHNlcmllcywgc28gdGhlIERUCnNlcmllcyBjYW4gYmUgYXBwbGllZCBhZnRlciB0aGUg
ZHJpdmVyIG9uZS4KClRoZSB3aG9sZSBzZXJpZXMgd2FzIHJ1biB0aHJvdWdoIHNjcmlwdHMvY2hl
Y2twYXRjaC5wbCBhbmQKc2NyaXB0cy9jaGVja3BhdGNoLnBsIC0tc3RyaWN0OyBubyB3YXJuaW5n
cyByZW1haW4uCgpTYW1lIGJhc2UgYXMgdjExICh2Ny40LXJjNDsgYWxzbyBhcHBsaWVzIGNsZWFu
bHkgb24gdjcuNCBmaW5hbCkuCgpWZXJpZmllZCBvbiBhIFJhZHhhIFJPQ0sgM0IgKFJLMzU2OCwg
OCBHaUIpIHdpdGggdGhpcyBleGFjdCBEVCBjb250ZW50Ogp0aGUgTlBVIHByb2JlcywgcG93ZXJz
IGFuZCBzdWJtaXRzIGNsZWFubHksIGNvbnYyZC1jYWwgaW50OCBtYXhkaWZmPTEsCk1vYmlsZU5l
dFYxIGludDggdG9wMSBtYXRjaCwgMCBXQVJOLgoKVG9vbGluZyBkaXNjbG9zdXJlOiBkcmFmdGVk
IHdpdGggQUkgYXNzaXN0YW5jZSAoTWlzdHJhbCBWaWJlKSwgdGhlbgpyZXZpZXdlZCwgbW9kaWZp
ZWQgYW5kIHZlcmlmaWVkIGJ5IHRoZSBhdXRob3Igb24gYSBST0NLIDNCIGJvYXJkLgoKTWlkZ3kg
QkFMT04gKDUpOgogIGR0LWJpbmRpbmdzOiBucHU6IHJvY2tjaGlwLHJrMzU4OC1ya25uLWNvcmU6
IEFkZCBSSzM1NjgKICBhcm02NDogZHRzOiByb2NrY2hpcDogcmszNTZ4OiBBZGQgdGhlIE5QVSBh
bmQgaXRzIElPTU1VCiAgYXJtNjQ6IGR0czogcm9ja2NoaXA6IHJrMzU2OC1yb2NrLTNiOiBFbmFi
bGUgdGhlIE5QVQogIGR0LWJpbmRpbmdzOiBpb21tdTogcm9ja2NoaXA6IEFkZCB0aGUgcm9ja2No
aXAscmszNTY4LW5wdS1pb21tdQogICAgY29tcGF0aWJsZQogIGFybTY0OiBkdHM6IHJvY2tjaGlw
OiByazM1Njg6IFVzZSB0aGUgTlBVLXNwZWNpZmljIElPTU1VIGNvbXBhdGlibGUKICAgIGZvciB0
aGUgTlBVIE1NVQoKIC4uLi9kZXZpY2V0cmVlL2JpbmRpbmdzL2lvbW11L3JvY2tjaGlwLGlvbW11
LnlhbWwgIHwgIDMgKysKIC4uLi9kZXZpY2V0cmVlL2JpbmRpbmdzL25wdS9yb2NrY2hpcCxyazM1
ODgtcmtubi1jb3JlLnlhbWwgfCAxNSArKysrKysrKy0KIGFyY2gvYXJtNjQvYm9vdC9kdHMvcm9j
a2NoaXAvcmszNTY4LXJvY2stM2IuZHRzICAgIHwgMTYgKysrKysrKystCiBhcmNoL2FybTY0L2Jv
b3QvZHRzL3JvY2tjaGlwL3JrMzU2OC5kdHNpICAgICAgICAgICB8IDM4ICsrKysrKysrKysrKysr
KysrKysrKysKIGFyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTZ4LWJhc2UuZHRzaSAg
ICAgIHwgIDkgKysrKysKIDUgZmlsZXMgY2hhbmdlZCwgNzkgaW5zZXJ0aW9ucygrKSwgMiBkZWxl
dGlvbnMoLSkKCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
