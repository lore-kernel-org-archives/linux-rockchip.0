Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361C0606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 12:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hlvc5ORG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=dilyn8Bv;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=RVomqQjN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-ID:Subject:Cc
	:To:From:In-Reply-To:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=U7f0XNlbQDPifg5cTFEFFYx6ZQwcXm01rDlrCeMemNQ=; b=hlvc5ORGcWRFZ91YeqzaTcp60a
	+eZE+u+sBp3UReyX8s6fH62gXKF3pbfyn8UR85eb1mclso1cHseP1px0wv5CmGsqy0KGj7cHb1T5I
	W7vO5TNVfGLBXr3N6K0YwGGz5TEmn29ynbAdScOrJ1xSb2iiT267GHc6PU3wJXNtnULP7fZ8OBqfP
	XRF+aOzT5qsHBYaRuqV5hNPXTqjB7N27qnFxjWQ8oso7jZl4KWWMC3RjZaUVLbcoUdt0Y74BSCEoA
	QPUZSVE56/4MkYvoQJe1yfm261My0g/pn+ms8+Zheyb9gfvDwJO2PWzuut91hBZDio/fHBIIvuQO4
	Rdw/Qaig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAyp-0000000GnQr-11RU;
	Thu, 17 Dec 2026 12:53:07 +0000
Received: from a48-49.smtp-out.amazonses.com ([54.240.48.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAyk-0000000GnOm-0VVq;
	Thu, 17 Dec 2026 12:53:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797511979;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=9CSqaV+ByK6u2zlHjojqlpkyGxRL1UtYe9W/BgVdN5M=;
	b=dilyn8BvxQtOyzCdNrZsYJPzzPqaCNSDLafG0YhZfz6Y319sh3YGe/fe9PANDNo8
	SBjMzkes8zWfYt9q4DkfU9JDv22W7/8Sts0xUTvVTmd6PTFWAKT8pOXWwmNpuuI2eRI
	pKIll/SilRo7l3oOqdjBgyW3CmIpO7GWxgEMN8pA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797511979;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=9CSqaV+ByK6u2zlHjojqlpkyGxRL1UtYe9W/BgVdN5M=;
	b=RVomqQjNn3jPGJcGH+cozzF62xXINI6FUPUAJ+HLO0CxCT4gPf+dkjBa48ghTa2F
	CtCS8GlCqu/N46/PkInnIdKHnK96HYMqZy4sZd2Ntql9jo06NWgGTHUlML/RQ3JVHx6
	sTX3+oXsKCyZPso5kuTXGfWcPFkIhzsFh6fI1G3w=
In-Reply-To: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, conor@kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
Date: Thu, 17 Dec 2026 12:52:59 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.17-54.240.48.49
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045302_252891_CD6FABB2 
X-CRM114-Status: UNSURE (   8.90  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMDE6MDA6MDNQTSArMDEwMCwgSGVpa28gU3R1ZWJuZXIg
d3JvdGU6Cj4gSSBfdGhpbmtfIHRoaXMgY291bGQgYWxzbyBiZSBvbmUgb2YgdGhlc2UgY2FzZXMs
IHdoZXJlIGp1c3QgYW4gZXhpc3RpbmcKPiB0aGluZyB3YXMgY29waWVkLgoKSGkgSGVpa28sCgpU
aGFua3MsIHRoYXQncyBhIGZhaXIgcG9pbnQuCgpJIGxvb2tlZCBhIGJpdCBmdXJ0aGVyIGludG8g
dGhlIGhpc3Rvcnkgb2YgdGhlIGJvYXJkLiBYaUd1YVBpIGFwcGVhcnMKdG8gYmUgYSBjb21tdW5p
dHktZHJpdmVuIERJWSBoYXJkd2FyZSBwcm9qZWN0IGluIENoaW5hLCBvcmlnaW5hbGx5Cm9mZmVy
ZWQgdGhyb3VnaCBzbWFsbCBncm91cCBidXlzIFsxXS4gVGhlcmUgbWF5IG5vdCBiZSBhIGNvbnZl
bnRpb25hbApjb21wYW55IG9yIGNvbW1lcmNpYWwgYnJhbmQgYmVoaW5kIGl0LgoKT25lIHBvc3Np
YmxlIGV4cGxhbmF0aW9uIGZvciB0aGUgbmFtZSBpcyB0aGF0IHRoZSBvcmdhbml6ZXIncyBvbmxp
bmUKaGFuZGxlIGNvbnRhaW5zICLliqrlipsiIChOdSBMaSBpbiBNYW5kYXJpbiksIHdob3NlIGlu
aXRpYWxzIGFyZSAiTkwiLgpUaGUgc2FtZSBuYW1lIGFsc28gYXBwZWFycyBpbiB0aGUgcHJvamVj
dCdzIG9mZmljaWFsIFFRIGdyb3VwIChhCkNoaW5lc2UgbWVzc2FnaW5nIHBsYXRmb3JtKSwgd2hl
cmUgdGhlIGZpcm13YXJlIHJlcG9zaXRvcnkgWzJdIHdhcwpzaGFyZWQgYXMgdGhlIG9mZmljaWFs
IHNvdXJjZS4KClRoaXMgaXMgb25seSBhIHBvc3NpYmxlIGV4cGxhbmF0aW9uLCB0aG91Z2gsIGFu
ZCBJIGhhdmVuJ3QgYmVlbiBhYmxlCnRvIGNvbmZpcm0gdGhlIG9yaWdpbiBvZiB0aGUgbmFtZSBk
aXJlY3RseS4KClRoZSBOTG5ldCBuYW1lIGRhdGVzIGJhY2sgdG8gdGhlIG9yaWdpbmFsIGJvYXJk
IHN1cHBvcnQgaW4gQXByaWwgMjAyMwpbM10uIEknZCBwcmVmZXIgdG8gcmV0YWluIHRoZSBleGlz
dGluZyBjb21wYXRpYmxlIGZvciBjb25zaXN0ZW5jeSB3aXRoCmRvd25zdHJlYW0gdXNlcnMsIHBy
b3ZpZGVkIHRoZSBwcmVmaXggaXMgYXBwcm9wcmlhdGUuCgpHaXZlbiB0aGUgY29tbXVuaXR5LWRy
aXZlbiBuYXR1cmUgb2YgdGhpcyBwcm9qZWN0LCBob3cgd291bGQgeW91CnN1Z2dlc3Qgd2UgaGFu
ZGxlIHRoZSB2ZW5kb3IgcHJlZml4IGluIHRoaXMgY2FzZT8KClRoYW5rcywKQXJ0aHVyCgpbMV0g
aHR0cHM6Ly93d3cucmlnaHQuY29tLmNuL2ZvcnVtL3RocmVhZC04MzAyODExLTEtMS5odG1sClsy
XSBodHRwczovL2dpdGh1Yi5jb20vNmFuZzk5Ni9sZWRlL3RyZWUvcmszNTZ4LXhncF9zdXBwb3J0
ClszXSBodHRwczovL2dpdGh1Yi5jb20vNmFuZzk5Ni9sZWRlL2NvbW1pdC81NWU1ZTgyNDRmNjY4
ZTk4M2VjZTM4OTFiMmM2ZDI5YWFiZDAyOTIyCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9j
a2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
