Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60B1606A335
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 11:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ESVQZXMk;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=cowSJ6Ia;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=G2OK8rgO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:Message-ID:MIME-Version:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QbGnfRXXwo88CwTKJ0RHJCz451VfGmTtzadY25JcaQU=; b=ESVQZXMkvnUs6g5bzlCNdWHzbX
	NB4Do7msf+SsiDNsfwLhY3x5GPsc9dLilAZ/RqF/XNH+Av/iuAV/Gle8pDANElokRu7mlfoTxDw2N
	bleyGidrIgbrNYw+YKTB2ayWdQACzTuf1LeE7aiNVbVLICF6P24yD1MbathmrpE0ylb1eXIsHgmmW
	X1rmnOjsEyTzHVRjsS5Jj6VRqR/EATt95rXlv1hQFeG6oDovD5DvNUTd5AcwkSzrQVk3IspF1mhmd
	k+P8HaUZpCqty08x/3Vrmr18dkme8k+9rwHJnpngVubvBM2B+fJUUh8x0xxp1tNX39qf3erAF6eeA
	wrOS2jnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzI-00000000aTI-2q57;
	Fri, 11 Dec 2026 11:40:32 +0000
Received: from c177-17.smtp-out.ap-northeast-2.amazonses.com ([76.223.177.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzD-00000000aOJ-0WyC
	for linux-rockchip@lists.infradead.org;
	Fri, 11 Dec 2026 11:40:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=n63wckwwhv5j2ou6kbst6kksyd443bf7; d=chinamailserve.com;
	t=1796989223;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=opijX4CpTePZY6pvww8LTwV4ZMEb9fVjoW+IU0NU7EU=;
	b=cowSJ6Iab4rinO7uTEStfQd14SIsdsoNHXI9t2I9zEn8iZZ9L+CprWVyhWzCwETy
	iuSZ51BdyEGF6qoLFMVInoK6HGv19fNKPIrr3MyA6RHstOox6Sct0JtmfXyZDhw9cKu
	L4rHBvr152MGHum4cL2HZw1HHNKW1ODD90xwB5cbfAXQOaQ9doHhKQxGdRcyZv5f4Y9
	hWP9CMGE/ygudp5R/kfth8W/e7UL9kXWZRTE9XQEjsFdmC9RxFEZFGZinEY4RsZocth
	U1YjYd8B52VvCuajoqtsUm58rylrkpxg2s4vrGDyDkdpLWHokwAXK6MjBhTJBStRYME
	e/TQfJ3+kA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=fjorytowieawoqs5yj2get7wp7ckelq7; d=amazonses.com; t=1796989223;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=opijX4CpTePZY6pvww8LTwV4ZMEb9fVjoW+IU0NU7EU=;
	b=G2OK8rgObw2B+xT3VUFFJgodFzACBOFeIvH4IpaC1ELDRmy2LNW3MpzfDnGEPLCD
	aj3GhAJKb0w+AkvaY20bmAGw5lRCqJG3Ug5VlY67TqppX+nMqpnoaFjLykpd78nrld/
	3X9K1iyUa5Vpqt9Etl6A51VulNAi4eRjJaTbnMrQ=
From: Accounts Team <accounts@chinamailserve.com>
To: linux-rockchip@lists.infradead.org
Subject: =?UTF-8?Q?Your_AWS_account_is_pending_suspension=E2=80=8D=E2=80=8D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <010c01a264e7824e-7bde7e22-50a9-4977-8f1b-9fc628a41b4d-000000@ap-northeast-2.amazonses.com>
Date: Fri, 11 Dec 2026 11:40:23 +0000
Feedback-ID: ::1.ap-northeast-2.yYauvnuckIaAa3cWxu12dMU9SQ7F5wn0yPS01W03BRI=:AmazonSES
X-SES-Outgoing: 2026.12.11-76.223.177.17
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034027_304906_CFE10509 
X-CRM114-Status: UNSURE (   2.08  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE,
	URIBL_ABUSE_SURBL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sCgpPdXIgcmVjb3JkcyBzaG93IGFuIG91dHN0YW5kaW5nIGJhbGFuY2Ugb24geW91ciBB
V1MgYWNjb3VudC4gSWYgdGhlIGJhbGFuY2UgcmVtYWlucyB1bnBhaWQsIHRoZSBhY2NvdW50IHdp
bGwgYmUgcGxhY2VkIHVuZGVyIHN1c3BlbnNpb24gb24gMTcgRGVjZW1iZXIgMjAyNiBhbmQgYWxs
IHJ1bm5pbmcgc2VydmljZXMgd2lsbCBzdG9wLgoKVG8gYXZvaWQgaW50ZXJydXB0aW9uLCBzaWdu
IGluIHRvIHlvdXIgQVdTIGNvbnNvbGUgYW5kIHNldHRsZSB0aGUgb3V0c3RhbmRpbmcgYW1vdW50
LgoKS2luZCByZWdhcmRzLApBY2NvdW50cyBUZWFtCgpodHRwczovL3VzLWVhc3QtMi1iaWxsaW5n
LW5vdGljZS01ZjdkLnMzLnVzLWVhc3QtMi5hbWF6b25hd3MuY29tL2FjY291bnQvc3VzcGVuc2lv
bi5odG1sCuKAi+KAjAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1yb2NrY2hpcAo=
