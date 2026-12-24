Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6600E606A33B
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 04:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NFGq8ryG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=flL6Gdsk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=SvBpxP56
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-ID:Subject:Cc
	:To:From:References:In-Reply-To:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fFAONJi6UtzYu3XINUxfja4pFIEY7rGglMdsZ/zK870=; b=NFGq8ryGuq851fH7hiqTtBoqOt
	u8bimGO+OXi57sMzdo2VS9Y13EA5OjQVxxHenNdDKlxPP8czdPlxxXJv+vjqDuj8fcye0sfhX0BsR
	+aC/eGj3HvrRAqMPFzTPllKftaeLrX2KVdNlw1SiCfyzqtiqKNkU7Iq3LB+VQo7lt8wIDh5MrD1aU
	HOYPZjnp1eQeF77cD5hIQjj7wFI0y0La0B2BFAUoFQMSDC4wVT6G4Vq5ud/8iEjqDuTlM7d8PEg6f
	7iRreJqWSbGRcNV1Mhe2AAdCi7NPgr/jmM53fraR2h3VFQBMVY/4w3sx9ktsDk+qGi9xpGn/yV6ZE
	d2HwTJEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaRw-0000000ESE7-10pg;
	Thu, 24 Dec 2026 04:29:08 +0000
Received: from a48-60.smtp-out.amazonses.com ([54.240.48.60])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaRt-0000000ESCm-0TyR;
	Thu, 24 Dec 2026 04:29:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1798086542;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=UHvP5meqG1/OrdkVfkt6USNGWWL/zgZAWVtCGoK7u0k=;
	b=flL6GdskfnSWhEB5xg9DyANrWQ2ph02usAOXqjkLHOTRaOefrDLn0GHIDXK8ow1e
	xBN8IHPRGExrqGsj98J02LLikDYMma5xQh8vH3VK2dFcEPZY/jChLtmSqBh/+uZ44ok
	XyIjsFyPJP+Fv/NKXkcJ4hzKfcsxra6n0viMkTc4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798086542;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=UHvP5meqG1/OrdkVfkt6USNGWWL/zgZAWVtCGoK7u0k=;
	b=SvBpxP564YCaCd5+Qp3QiP0FvJ1U5IAg6613frYlKKTNWQmYPZLCTMJHNX4B7TDJ
	BzAahStdFD4w63BxA8xdGPPpiEDdHFKgIdgEKGXEfhuGozYR7DotxG5kN1S6RuiN2L4
	WP/+2R8uRb2+tCFY9Fw2Jb5lOSLGoVtqMEUZfq1Y=
In-Reply-To: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
References: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, andrew@lunn.ch, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a2a64f4437-0375b3a5-9d5a-4c78-87b9-9848ca503c0e-000000@email.amazonses.com>
Date: Thu, 24 Dec 2026 04:29:02 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.24-54.240.48.60
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_202905_225093_696B03E8 
X-CRM114-Status: UNSURE (   4.73  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UmVnaXN0ZXIgbmxuZXQgZm9yIHRoZSBjb21tdW5pdHktZGV2ZWxvcGVkIFhpR3VhUGkgYm9hcmRz
LiBUaGUKcHJvamVjdCdzIG9yaWdpbmFsIGZpcm13YXJlIHVzZWQgTkxuZXQgYXMgdGhlIHZlbmRv
ciBuYW1lIGluIGl0cwpidWlsZCBzeXN0ZW0gaW4gQXByaWwgMjAyMywgYmVmb3JlIHRoZSBWMyB3
YXMgaW50cm9kdWNlZC4KClRoZSBsZXR0ZXJzIE5MIG1heSBiZSB0aGUgcGlueWluIGluaXRpYWxz
IG9mICLliqrlipsiIChOdSBMaSksIHBhcnQKb2YgdGhlIG9yZ2FuaXplcidzIG9ubGluZSBoYW5k
bGUuIFRoaXMgZGVyaXZhdGlvbiBpcyB1bmNvbmZpcm1lZC4KS2VlcCB0aGUgcHJlZml4IHVzZWQg
YnkgZG93bnN0cmVhbSBmaXJtd2FyZSB0byBpZGVudGlmeSB0aGUgVjMuCgpMaW5rOiBodHRwczov
L2dpdGh1Yi5jb20vNmFuZzk5Ni9sZWRlL2NvbW1pdC81NWU1ZTgyNDRmNjY4ZTk4M2VjZTM4OTFi
MmM2ZDI5YWFiZDAyOTIyCkxpbms6IGh0dHBzOi8vd3d3LnJpZ2h0LmNvbS5jbi9mb3J1bS90aHJl
YWQtODMwMjgxMS0xLTEuaHRtbApMaW5rOiBodHRwczovL2dpdGh1Yi5jb20vaW1tb3J0YWx3cnQv
aW1tb3J0YWx3cnQvY29tbWl0L2VkZjkxNTRmNmQyNDM2ZGEzYWYyZDY2NjA2MDQ0YzNlZDg0MDE2
MzkKU2lnbmVkLW9mZi1ieTogQXJ0aHVyIFNheWxvciA8bWVAYXNhaWxvci5vcmc+Ci0tLQpDaGFu
Z2VzIGluIHY0OgotIENsYXJpZnkgd2hpY2ggcHJvamVjdCB1c2VzIE5MbmV0IGFuZCBkb2N1bWVu
dCB0aGUgbmFtZSdzIGhpc3RvcnkKICBhcyByZXF1ZXN0ZWQgYnkgQ29ub3IgRG9vbGV5LgoKZGlm
ZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy92ZW5kb3ItcHJlZml4
ZXMueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy92ZW5kb3ItcHJlZml4
ZXMueWFtbAppbmRleCA1NDcxYTA2ZjkzZjEuLjlmNDFlMjgzZjY1MSAxMDA2NDQKLS0tIGEvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3ZlbmRvci1wcmVmaXhlcy55YW1sCisrKyBi
L0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy92ZW5kb3ItcHJlZml4ZXMueWFtbApA
QCAtMTIxNCw2ICsxMjE0LDggQEAgcGF0dGVyblByb3BlcnRpZXM6CiAgICAgZGVzY3JpcHRpb246
IE5pcHBvbiBDZXJhbWljIENvLiwgTHRkLgogICAiXm5pbnRlbmRvLC4qIjoKICAgICBkZXNjcmlw
dGlvbjogTmludGVuZG8KKyAgIl5ubG5ldCwuKiI6CisgICAgZGVzY3JpcHRpb246IE5MbmV0IChY
aUd1YVBpIGhhcmR3YXJlIHByb2plY3QpCiAgICJebmx0LC4qIjoKICAgICBkZXNjcmlwdGlvbjog
TkxUIFRlY2hub2xvZ2llcywgTHRkLgogICAiXm5va2lhLC4qIjoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlz
dApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
