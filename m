Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB4F606A31C
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 17:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VfBb8s6Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=m+8Fir0+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nEhDcoMlDEEvHquW2oTJKTfV0Lbauk7DkabRkBMmlAg=; b=VfBb8s6Q9ZIjlaGwEUDmeB4Srf
	VtoMBZwjU9rm5Uk40hKFq0Y62mVivxbrpD1SNGAF2P3fSo5fRRd6nufdMxZk2f74DDG7N/UXW5Bf7
	BLFsc4TbYNwfirJy1sjuKWv8tTQvV6DUZermJDG83KIazEbCPh+PFWW8avtQlCIFswyLY4q46EMwQ
	K6vOFqdUfr8Tfa0/YryPyAF+86VO86igzxKowfwnRD98IqRa7fAbfTjqHQWGjPeIUT1oH0NdW04ui
	+jcOfTb1XQ5V9nuRMK9pJ9jxQD4/Gyf1X6pzkMRocGlvoMkmJPaXJORR3cXkE44rFZHdksGruzMuM
	qFBELePw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiVs-00000002I9y-2KZx;
	Sun, 29 Nov 2026 17:16:32 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiVp-00000002I8q-2Zjv;
	Sun, 29 Nov 2026 17:16:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=w7aSa+yPe5615EIW9ncTA0/P2rZdwQNXA8EB7MQdthA=; b=m+8Fir0+0VdppC8Zn6IZ1bEAFh
	VNCnunm1Wwxbz7XNXClWu7ZVL3XgRg6ISZSNW4HVdt6ThF71buLnDvRH0ZTEq/7FHY5ztN3Rj5Hon
	uOk4mTh4z/QioVwEuYv7B41mRFb298qyLrI1K5zap165Xx1nydahyyn4L3J4Loeb05zFGv+OnO7yq
	Nx1gIGRMwVa8s3Kmm58BoMi3HOzdT6MutUPqCrczDV6qdtcxThq7OdkD3I+klCKszFGQ4goakG3dq
	snWXd5xe5Yepxv0UnrNGdVZ6tLP75nHiJ5ubU29brpDj0iZYds4ubb9ZCil2hiBqsTJS/cGpa1bWI
	5nRTLthQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, aiyengar1990@gmail.com
Cc: Pranjal Shrivastava <praan@google.com>,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Finley Xiao <finley.xiao@rock-chips.com>,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: iommu: arm,smmu-v3: Allow a clock and a reset
Date: Sun, 29 Nov 2026 18:16:20 +0100
Message-ID: <hlVct_BEQxOM1Y_DkHlkMA@sntech.de>
In-Reply-To: <20261126-smmu-v3-pcie-pd-v4-1-c340c2dbd1d2@gmail.com>
References: <20261126-smmu-v3-pcie-pd-v4-0-c340c2dbd1d2@gmail.com>
 <20261126-smmu-v3-pcie-pd-v4-1-c340c2dbd1d2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_091629_694912_55E1D1A9 
X-CRM114-Status: UNSURE (   7.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRG9ubmVyc3RhZywgMjYuIE5vdmVtYmVyIDIwMjYsIDEwOjU0OjEzIE1pdHRlbGV1cm9ww6Rp
c2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQXJ1biBJeWVuZ2FyIHZpYSBCNCBSZWxheToKPiBGcm9t
OiBBcnVuIEl5ZW5nYXIgPGFpeWVuZ2FyMTk5MEBnbWFpbC5jb20+Cj4gCj4gVGhlIFJLMzU4OCBQ
Q0llIE1NVS02MDAgaGFzIGEgY2xvY2sgKEFDTEtfTU1VX1BDSUUpIGFuZCBhIHJlc2V0Cj4gKFNS
U1RfQV9NTVVfUENJRSkgaW4gdGhlIENSVS4gV2hlbiBubyBQQ0llIGNvbnRyb2xsZXIgaG9sZHMg
dGhlIGNsb2NrLAo+IGl0IGlzIGdhdGVkIGFzIHVudXNlZCBhbmQgdGhlIFNNTVUgc3RvcHMgcmVz
cG9uZGluZy4gQWxsb3cgb25lIGNsb2NrIGFuZAo+IG9uZSByZXNldC4KPiAKPiBBY2tlZC1ieTog
Um9iIEhlcnJpbmcgKEFybSkgPHJvYmhAa2VybmVsLm9yZz4KPiBTaWduZWQtb2ZmLWJ5OiBBcnVu
IEl5ZW5nYXIgPGFpeWVuZ2FyMTk5MEBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogSGVpa28gU3R1
ZWJuZXIgPGhlaWtvQHNudGVjaC5kZT4KCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tj
aGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
