Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C802F606A681
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lf/9D+1w;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=V4HufmaF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2ziUfKD5liBOd2gNrf4D+dxVsMUCu776FfXVSBygeV4=; b=lf/9D+1wWyZyQI4i7/ppHw7XYt
	cenE4yBwG4RXUML1oYWLFIyE88o7h2TowiXkrBu0d2IxDfy8ZxYZfMmrH6XgfNTM26OCHEIJtFDqG
	tKRd6aBMEt52KBF8nhqc99VjcGmJFjPL4AMtfIn83z9p0MKbdunV6uBKlGgFJB//RUp09biyn0zhd
	RT63vf1klhut5qVWnKkQpC88FKYRardXlTI9utRjC+zwNlIo23HGXNF2nJkoWK29P5rIObgb2l19H
	zAt8JjKy7EuQeitR6K6/dV0d85a5pxqw9/7BTF4uZFWxqXhE18G9xtGh2v8WFYwHjd7bfrMhGJ0Up
	PYtyb5DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDeR-0000000BKHx-1QIP;
	Wed, 09 Dec 2026 09:07:51 +0000
Received: from sender6-op-o11.zoho.com ([165.173.180.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDde-0000000BKEi-1yUi;
	Wed, 09 Dec 2026 09:07:24 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796807210; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=IzQUpOhSi75HgUxlWfS3kbcTJwrPhmUDp7+pZtwl8xNubRMhKnA8rv7dT20MrRBzmK9eyMaexGLdtowctfTjuoM3v7WAyY6cyvhMkAZctI0LD5RI9vcx1Xn1+LPRf9odNCkDpWxILp1L00TcyM0KY2pc7vnJcIF1BWoIK7OT8pE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796807210; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5mZvvOYNfkpm96fJXKD+FV11Fy9f19bWz1NJTJ0Mcp0=; 
	b=LPIzBPzCoX6xgr62Ajbo6svAqm+g1VWWTLgiCPp+RzpIraq4wuocc5ggtwjdvxHUDrH+I7JKHTd5RFTVF0D/s1Jblou2baNj16W4gjjn8bZpaJT1CHxNcNy6ae2wdc/8bEhmpDYwR8aHS00azn5IVPadWqRegmfDz/SRcL9AmUY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=benjamin.gaignard@collabora.com;
	dmarc=pass header.from=<benjamin.gaignard@collabora.com>
DKIM-Signature: a=rsa-sha256; b=V4HufmaF49uEdfQt6gBYaIIOm6lIolpv33azjfgE8+TpbjNjQtXio1NcnT0t1hMC/8sd/K7ECGxyTMpUM4WluHkqB3BvuRbI+NY5vl7F3WxDhRpWqPTokln334FEiy56H9ydV/6fZBY5eu23vJqnwFnANvuZWB62S5CkuMxjcI4=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=5mZvvOYNfkpm96fJXKD+FV11Fy9f19bWz1NJTJ0Mcp0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796807207063256.1217252527555;
	Wed, 9 Dec 2026 01:06:47 -0800 (PST)
Message-ID: <3e61b292-8ec0-4b49-8c38-67122ae89bdc@collabora.com>
Date: Wed, 9 Dec 2026 10:06:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/4] media: verisilicon: g1: rework VP8 codec
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Frank Li <Frank.li@oss.nxp.com>
Cc: p.zabel@pengutronix.de, mchehab@kernel.org, Frank.Li@nxp.com,
 s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, kernel@collaboar.com
References: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
 <20261208165810.58657-2-benjamin.gaignard@collabora.com>
 <axhjzQESlCqvTVr-@SMW015318>
 <5d341fa23b85b653efff853f2d241285cfa2f86d.camel@collabora.com>
Content-Language: en-US
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
In-Reply-To: <5d341fa23b85b653efff853f2d241285cfa2f86d.camel@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010702_581263_5E9A448E 
X-CRM114-Status: GOOD (  14.82  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CkxlIDA4LzEyLzIwMjYgw6AgMjI6MTYsIE5pY29sYXMgRHVmcmVzbmUgYSDDqWNyaXTCoDoKPiBM
ZSBtYXJkaSAwOCBkw6ljZW1icmUgMjAyNiDDoCAxNDowOCAtMDYwMCwgRnJhbmsgTGkgYSDDqWNy
aXTCoDoKPj4gT24gVHVlLCBEZWMgMDgsIDIwMjYgYXQgMDU6NTg6MDdQTSArMDEwMCwgQmVuamFt
aW4gR2FpZ25hcmQgd3JvdGU6Cj4+PiBUaGUgY29kZWNzIGltcGxlbWVudGVkIGZvciBHMSBoYXJk
d2FyZSBkbyBub3QgdXNlIHRoZSBgaGFudHJvX3JlZ2AKPj4+IHN0cnVjdHVyZSB0byBkZXNjcmli
ZSByZWdpc3RlcnMgYml0ZmxpZWRzLCB1bmxpa2UgdGhlIGNvZGVjcwo+Pj4gZGV2ZWxvcGVkIGxh
dGVyIGZvciBHMi4KPj4gQW5kIGVtcHR5IGxpbmUgYmV0d2VlbiBwYXJhZ3JhcGgKPj4KPj4+IFRo
aXMgcGF0Y2ggY2hhbmdlcyBob3cgaGFyZHdhcmUgYml0ZmllbGRzIGFyZSBkZXNjcmliZWQgdG8g
dW5pZnkKPj4+IHRoZSBjb2Rpbmcgc3R5bGUgYWNyb3NzIHRoZSBWZXJpc2lsaWNvbiBkcml2ZXIu
Cj4+PiBJdCBhbHNvIGludHJvZHVjZXMgYSBuZXcgd2F5IG9mIHByb2dyYW1taW5nIHRoZSBoYXJk
d2FyZTogYWxsIHZhbHVlcwo+Pj4gYXJlIGZpcnN0IHdyaXR0ZW4gdG8gbWVtb3J5IGFuZCB0aGVu
IGNvcGllZCB0byB0aGUgaGFyZHdhcmUgaW4gYQo+Pj4gc2luZ2xlIG9wZXJhdGlvbi4KPj4gQXJl
IHlvdSBzdXJlIHRoYXQgdG9sZXJhdGUgZGlmZmVyZW5jZSB3cml0ZSBvcmRlciB0byByZWdpc3Rl
cj8KPiBUaGUgaXAgb25seSB0b2xlcmF0ZSByYXN0ZXIgb3JkZXIgZm9yIHRoZSByZWdpc3RlciB3
cml0aW5nLCB0aGlzIGhhcyBiZWVuIGEKPiBjb21tb24gc291cmNlIG9mIGJ1Zywgc2ltaWxhciB0
byBza2lwcGluZyBhIHJlZ2lzdGVyLCBldmVuIGlmIG5vdCB1c2VmdWwKPiBmb3IgdGhlIHNwZWNp
ZmljIGNvZGVjIHVzZWQgaW4gdGhlIGN1cnJlbnQgb3BlcmF0aW9uLgoKWWVzIGl0IHdvcmtzIHZl
cnkgd2VsbCBvbiB0aGUgaGFyZHdhcmUuCkkgaGF2ZSBmdWxseSB0ZXN0IGl0IG9uIGlteDhtcS4K
CkJlbmphbWluCgo+Cj4+PiBUaGlzIG5ldyBhcHByb2FjaCB3aWxsIGJlIHVzZWQgaW4gdGhlIG5l
eHQgZ2VuZXJhdGlvbiBvZiBoYXJkd2FyZQo+Pj4gdG8gaW1wcm92ZSBwZXJmb3JtYW5jZS4KPj4g
d2h5PyBJIHN1cHBvc2Ugc2hvdWxkIGJlIHNpbWlsYXIgaWYgdXNlIHdyaXRlbF9yZWxheGVkKCku
Cj4gSSBndWVzcyB3ZSBkb24ndCBrbm93IHdoYXQgd2UgYXJlIGRvaW5nLCBhbmQgdGhlIGRvYyBz
YXlzIHVzZSB0aGF0IG9ubHkgaWYKPiB5b3Uga25vdyB3aGF0IHlvdSBhcmUgZG9pbmcuIEJ1dCB0
byBiZSBmYWlyLCBmb3IgY29kZWMgd2UgcmVhbGx5IHdhbnQgdG8gZ28KPiB0aGUgc2hhZG93IGJ1
ZmZlciBkaXJlY3Rpb24gYXMgaXQgb3BlbiB1cCBidW5jaCBvZiBvcHRpbWl6YXRpb24sIGluY2x1
ZGluZwo+IHByb2dyYW1taW5nIHRoZSByZWdpc3RlciBpbiByYW0gYWhlYWQgb2YgdGhlIGNvbXBs
ZXRpb24gSVJRLgo+Cj4gTmljb2xhcwo+Cj4+IEZyYW5rCj4+Cj4+IF9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+IExpbnV4LXJvY2tjaGlwIG1haWxpbmcg
bGlzdAo+PiBMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCj4+IGh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1h
aWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
