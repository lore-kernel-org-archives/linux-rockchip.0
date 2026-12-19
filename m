Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C95606A32F
	for <linux-rockchip@archiver.kernel.org>; Sat, 19 Dec 2026 12:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p1fvNW+H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=UIrF4R4i;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=B4F0FFIs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-ID:Subject:Cc
	:To:From:References:In-Reply-To:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hz4rfyulTHI1HtdpSforxGkW2H8YpmFoCgJkkXZ2DhU=; b=p1fvNW+HO9J25jjIPSH1LG+OQ+
	BgYE4PztK5ViyeGdR3xRsoM+dvcTJbWACLXwrn/bocyxvtk+th+a1iSmuhleqkfsvhyIxtjMQMFwG
	nZAzAuuYoIcckRUDGpadNvGkQ0JgtB19oOGWvyh6GtltIs49MWIi/3l/oxlRfJ1BHzDugBiRWEh2z
	jbmSIpjhTa0WwU6NQ9v1FJ3hrCI+kbh5v7urU/QfVGWTJXdj2M0cF/YCOzn1ITpDIiVoecjbbSns0
	b1njdzWOAfE05dnAO39mubBCZhlrWdxcKJfiwQIF15otyEdo6r8RFVDSYXLbIwJ/4dLtLBQGjPYVO
	2k1bWJww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetSy-00000004nP7-3CCN;
	Sat, 19 Dec 2026 12:23:12 +0000
Received: from a48-63.smtp-out.amazonses.com ([54.240.48.63])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetSv-00000004nOY-1917;
	Sat, 19 Dec 2026 12:23:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797682986;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=nQwRrmYpb0BNr+HAnC6T69Q9Ye8+4dse9lpw6J9og0o=;
	b=UIrF4R4iiyJoYntBr2hvgkEXlAkdR/Fh/jYdPRZ83tkCJdl7vkz1yojY9bCGnC7P
	/38bg+xp5lhjn4W/XbrO7Zi+P5qZQ0CIUegVK31s04SQWrQQMP1nWeLjW66+6qyb1qh
	o3EQmZeF7jYzFTz8IY21r8B24ttAIsT+rh1+DJnw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797682986;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=nQwRrmYpb0BNr+HAnC6T69Q9Ye8+4dse9lpw6J9og0o=;
	b=B4F0FFIsDBZU5BGe0VgNg/jF/Nrl7OilQDRIN9mEP4kkPwsWcsVghPwI/V+LQj//
	VCQ5D8RN2IEeO0rkAtz+N4L/TQR3aJpwxj/N/9Mqv5ADt2/cL342L+ycjoyXxFPwwe1
	Yd7D5ww2zFFKrnwsYQypqt3Gpp5GntsNRbKDMfoY=
In-Reply-To: <20261218-elephant-scribing-a7eee8b9452a@spud>
References: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
 <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
 <20261218-elephant-scribing-a7eee8b9452a@spud>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: Conor Dooley <conor@kernel.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a28e417cef-9165a227-d00c-4988-b409-6b262f9c0844-000000@email.amazonses.com>
Date: Sat, 19 Dec 2026 12:23:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.19-54.240.48.63
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_042309_408919_EC07F499 
X-CRM114-Status: UNSURE (   8.28  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgMDY6Mjc6MjBQTSArMDAwMCwgQ29ub3IgRG9vbGV5IHdy
b3RlOgo+IE1heWJlIGp1c3QgdXNlICJudWxpIj8KCkhpIENvbm9yLAoKVGhhbmtzIGZvciBsb29r
aW5nIGludG8gdGhpcyBhbmQgZGlzY3Vzc2luZyBpdCB3aXRoIEdlZXJ0LiBJIHJlYWxseQphcHBy
ZWNpYXRlIGl0LgoKQXMgYSBDaGluZXNlIGRldmVsb3BlciwgSSdtIGZhaXJseSBjb25maWRlbnQg
dGhhdCB0aGUgIk5MIiBpbiAiTkxuZXQiCmNvbWVzIGZyb20gdGhlIFBpbnlpbiBpbml0aWFscyBv
ZiAi5Yqq5YqbIiAoTnUgTGkpLiBVc2luZyB0aGUgUGlueWluCmluaXRpYWxzIG9mIGFuIG9ubGlu
ZSBoYW5kbGUgaXMgcXVpdGUgY29tbW9uIGluIENoaW5lc2Ugb25saW5lCmNvbW11bml0aWVzLCBh
bHRob3VnaCBJIGhhdmVuJ3QgYmVlbiBhYmxlIHRvIGNvbmZpcm0gdGhlIG9yaWdpbiBvZiB0aGlz
CnBhcnRpY3VsYXIgbmFtZSBkaXJlY3RseS4KCk15IG9ubHkgaGVzaXRhdGlvbiBhYm91dCB1c2lu
ZyAibnVsaSIgaXMgdGhhdCBJIGhhdmVuJ3QgY29tZSBhY3Jvc3MgaXQKYmVpbmcgdXNlZCBhcyBh
IG5hbWUgZm9yIHRoZSBwcm9qZWN0IGl0c2VsZi4KCiJOTG5ldCIgbWF5IHdlbGwgaGF2ZSBzdGFy
dGVkIGFzIGFuIGluZm9ybWFsIG5hbWUgY2hvc2VuIGJ5IHRoZSBwcm9qZWN0Cm9yZ2FuaXplciBi
YXNlZCBvbiB0aGVpciBvbmxpbmUgaGFuZGxlLiBJdCBoYXMsIGhvd2V2ZXIsIGJlZW4gaW4gdXNl
CnNpbmNlIDIwMjMsIGFjcm9zcyBtdWx0aXBsZSBnZW5lcmF0aW9ucyBvZiB0aGUgaGFyZHdhcmUg
WzFdLgoKQm90aCBJbW1vcnRhbFdydCBhbmQgaVN0b3JlT1MsIHR3byBkb3duc3RyZWFtIE9wZW5X
cnQgcHJvamVjdHMgd2l0aApsYXJnZSB1c2VyIGJhc2VzIGluIENoaW5hLCBoYXZlIGFsc28gYWRv
cHRlZCB0aGUgbmFtZS4gSW1tb3J0YWxXcnQKYWxyZWFkeSB1c2VzICJubG5ldCx4aWd1YXBpLXYz
IiBmb3IgYm9hcmQtc3BlY2lmaWMgbmV0d29yawpjb25maWd1cmF0aW9uIFsyXS4KCkdpdmVuIHRo
ZSBleGlzdGluZyBkb3duc3RyZWFtIHVzYWdlLCB3b3VsZCBpdCBtYWtlIHNlbnNlIHRvIGtlZXAg
dGhlCiJubG5ldCIgcHJlZml4IGFuZCBjbGFyaWZ5IHRoZSBkZXNjcmlwdGlvbiBpbiB2ZW5kb3It
cHJlZml4ZXMueWFtbAphbG9uZyB0aGVzZSBsaW5lcz8KCiAgIl5ubG5ldCwuKiI6CiAgICBkZXNj
cmlwdGlvbjogTkxuZXQgKFhpR3VhUGkgaGFyZHdhcmUgcHJvamVjdCkKCldlIGNvdWxkIGFsc28g
aW5jbHVkZSB0aGUgQ2hpbmVzZSBuYW1lIGluIHRoZSBkZXNjcmlwdGlvbiBpZiB0aGF0J3MKd2hh
dCBHZWVydCBoYWQgaW4gbWluZC4KCkknbSBvcGVuIHRvIG90aGVyIHN1Z2dlc3Rpb25zLCBvZiBj
b3Vyc2UuCgpUaGFua3MsCkFydGh1cgoKWzFdIGh0dHBzOi8vZ2l0aHViLmNvbS82YW5nOTk2L2xl
ZGUvY29tbWl0LzU1ZTVlODI0NGY2NjhlOTgzZWNlMzg5MWIyYzZkMjlhYWJkMDI5MjIKWzJdIGh0
dHBzOi8vZ2l0aHViLmNvbS9pbW1vcnRhbHdydC9pbW1vcnRhbHdydC9ibG9iLzc4ZWIxYzRhZWIy
NGVmM2Y0ODY3NmE2ODIyNTViZWI3ZmEzMWJjOGIvdGFyZ2V0L2xpbnV4L3JvY2tjaGlwL2FybXY4
L2Jhc2UtZmlsZXMvZXRjL2JvYXJkLmQvMDJfbmV0d29yayNMMTE0LUwxMTgKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxp
bmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
