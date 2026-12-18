Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660BD606A32F
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 01:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ThE1NDpu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiWLlG78
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XJ8pECjYDoyKptjTRgBA413zrIfm7LYBI620XZ9s5kM=; b=ThE1NDpuAY+q4WxkTVW/G5Z7Kp
	SNA5+AE/wU115sO68QYB+YOoSDomrKtuO4o009Dl7LJO5ZYBmD7jhdOQ2Q4r2BlAaCZT8sjdEITtY
	EouwrZh/OVs/g1d0c9qatotnjugY6FuPXsznXHHEqtoa9IN4tKfVkOjdF5J3TGfPJvwLOIhkcHzE1
	nH4qbFOWEivQSm8NGDX4Q2ujiuYIQKlVmNXll8R2emjj7xv21Y4cZRdj1y93YEnE2RnQKMScYgY1D
	8pUV5SxiVHzjtvlTQInW1o9+wdeJV1b/Y2CKKvq3dt5vG9h0RoKYzxUEDrEDaF7nwaGVl6pgZ7XvU
	eXpGgfCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMfv-00000000wAv-17gq;
	Fri, 18 Dec 2026 01:22:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMfs-00000000wA4-3bLh;
	Fri, 18 Dec 2026 01:22:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46DC645A28;
	Fri, 18 Dec 2026 01:22:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797556940;
	b=W7jSsRoDZ5VKmKkIEHiiMf99tOSdE/DqM4UutnxDblOZ08p9xn1WVTR4nH2WLymhJ+AA
	 2d+IsvWas4FumxvSeUMfl+5+hoYkPI9Mhsh+MEflUAsuLX03EMX3CkpEHjY1q6yqWcwbY
	 eBmDc6qUzbMiRgOuW/DAAmM8Qf+wb2Knn5xspzzndc3B2JtejyZO8G8kHGQ7aD3p3U6by
	 u4IkgT4E50oVpfenQ7Tg+DLm3ctR46FPDtyjT1ytoTknbhKHcBV820Qb8WSnOPsag1rLf
	 Uju4ScEuHCwbtgJyo8eHVyVT25491FDp9V543auWnu9C3Jk/uWwA8hP2wE+gzLmskRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556940;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=S77pZyn8LZ982Wl7Ka8I7+uAwcQ8dvKoCuXMtF3PiSE=;
	b=iiH7tLoxxbOD+4FtAOe6ogbzQuzEMHt4v+/CdvfkKOEGlEf+4T54z8CsL3tqPkbiZ705
	 fpwSq7E8wzN1aSDRkGbbfzmn7Orrze1J/aQFc7q9oskFydQF3SijOdlyKhA9AT2Vjhl83
	 kY15wuVkIJQy2PAwQ9ubgNoQXfrjJsa4VQcpPuTCRv3sKa7FBlrbOEV/WDHMqmpafIOdH
	 cJCL6jJA11cNsxbInaruzywZGZTFC6RD+nBwPqW7BFLiJWq2TXGKYKwq4jh5M+NcUKYiX
	 73A/98b7KaewE9UPDhjq3RBNKSKsYF8NuZj0pjSV7jFlYgnqMCsoQqutgV0f2lABqkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F5781F000DA;
	Fri, 18 Dec 2026 01:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556940;
	bh=S77pZyn8LZ982Wl7Ka8I7+uAwcQ8dvKoCuXMtF3PiSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WiWLlG78NplGr73w4k2mVYitcBW8mbkLwHGbA9g2220lIH3wZnUke7FAWtE7MsKPc
	 KPepOlySVMMwFhBAcJpjDgLqetvjRrF+YsPOdB3c7g6LRUdMpDa8msWusc3hfBLkM2
	 PHzKM4TohpWSVI/8TfWBg5gizwpSvqz/M7f6lwxLTN65lJUwrPEIk9MyXoCk7FOEep
	 c9ca4BezJKhW8Q8H7VihbuU3rUJnVZOPG8aKokglElNWpxoKxJaLa4c3bAhu5zFSwA
	 44hoAR382IPel7jU4bzfDprwgJCNN08SzIylGJdlhbIZBbva0E7oH7nhkF42nPcteZ
	 a1+W2DoCTR5hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1E89C42258;
	Fri, 18 Dec 2026 01:22:19 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 17:22:18 -0800
Subject: [PATCH RESEND v2 1/2] arm64: dts: rockchip: Enable the EG25-G
 modem on the Pinephone Pro
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-ppp_connectivity-v2-1-4bcfd79647b2@gmail.com>
References: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
In-Reply-To: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Lee Jones <lee@kernel.org>, Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Rudraksha Gupta <guptarud@gmail.com>, linux-clk@vger.kernel.org, 
 mfd@lists.linux.dev, Martijn Braam <martijn@brixit.nl>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797556938; l=3686;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=Ocrtyf1wo3+NKV0p1GRWX4kkD5TalL6QNeZIyLQEiAo=;
 b=s/uWcgzMGh84DbsD0jNbuu0gKlvO4jG1mIS3HQ+Tr73OThhzzfNucBsQGWbnCB4rHFaie40CK
 Gp2zBfX1F7ODp1BufHR9aRoSIbnIfWqK8I5miXdKQtx5n+grw2iog6K
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: guptarud@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTWFydGlqbiBCcmFhbSA8bWFydGlqbkBicml4aXQubmw+CgpUaGUgUXVlY3RlbCBFRzI1
LUcgbW9kZW0gaXMgc29sZGVyZWQgdG8gdGhlIGJvYXJkLiBJdCBzaXRzIG9uIHRoZSBVU0IgMi4w
Cmhvc3QgY29udHJvbGxlciBiZWhpbmQgdTJwaHkxLCB3aXRoIHVhcnQzIGFzIGl0cyBBVCBjb21t
YW5kIHBvcnQsIGFuZApkcmF3cyBmcm9tIHR3byBzd2l0Y2hlZCByYWlsczogdmNjXzRnXzV2IG9m
ZiB0aGUgUks4MTggYm9vc3QsIGFuZCB2Y2NfNGcKb2ZmIHZjY19zeXMuCgpOZWl0aGVyIHJhaWwg
c3VwcGxpZXMgYW55dGhpbmcgYnV0IHRoZSBtb2RlbSwgd2hpY2ggaGFzIHRvIHN0YXkgcG93ZXJl
ZApmb3IgdGhlIGJvYXJkIHRvIHdvcmsgYXMgYSBwaG9uZSwgc28gYm90aCBhcmUgYWx3YXlzLW9u
LgoKVGhlIG1vZGVtIGl0c2VsZiBoYXMgbm8gYmluZGluZyBhbmQgbm8gaW4ta2VybmVsIGRyaXZl
ciwgc28gaXQgaXMgbm90CmRlc2NyaWJlZCBoZXJlOyBpdHMgY29udHJvbCBsaW5lcyBhcmUgZHJp
dmVuIGZyb20gdXNlcnNwYWNlLgoKQmFzZWQgb24gd29yayBieSBNYXJ0aWpuIEJyYWFtLCBLYW1p
bCBUcnpjacWEc2tpLCBPbmRyZWogSmlybWFuIGFuZCBEYW5nCkh1eW5oLgoKU2lnbmVkLW9mZi1i
eTogTWFydGlqbiBCcmFhbSA8bWFydGlqbkBicml4aXQubmw+ClNpZ25lZC1vZmYtYnk6IFJ1ZHJh
a3NoYSBHdXB0YSA8Z3VwdGFydWRAZ21haWwuY29tPgotLS0KIC4uLi9ib290L2R0cy9yb2NrY2hp
cC9yazMzOTktcGluZXBob25lLXByby5kdHMgICAgIHwgNjkgKysrKysrKysrKysrKysrKysrKysr
KwogMSBmaWxlIGNoYW5nZWQsIDY5IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9hcmNoL2Fy
bTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzM5OS1waW5lcGhvbmUtcHJvLmR0cyBiL2FyY2gvYXJt
NjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszMzk5LXBpbmVwaG9uZS1wcm8uZHRzCmluZGV4IDhkMjZi
ZDliNzUwMC4uOGQyYjZhNDZiMzlkIDEwMDY0NAotLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Jv
Y2tjaGlwL3JrMzM5OS1waW5lcGhvbmUtcHJvLmR0cworKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRz
L3JvY2tjaGlwL3JrMzM5OS1waW5lcGhvbmUtcHJvLmR0cwpAQCAtMTM0LDYgKzEzNCwzMiBAQCB2
Y2NhMXY4X3MzOiByZWd1bGF0b3ItdmNjMXY4LXMzIHsKIAkJcmVndWxhdG9yLWJvb3Qtb247CiAJ
fTsKIAorCXZjY180ZzogcmVndWxhdG9yLXZjYy00ZyB7CisJCWNvbXBhdGlibGUgPSAicmVndWxh
dG9yLWZpeGVkIjsKKwkJZW5hYmxlLWFjdGl2ZS1oaWdoOworCQlncGlvID0gPCZncGlvNCBSS19Q
QzcgR1BJT19BQ1RJVkVfSElHSD47CisJCXBpbmN0cmwtbmFtZXMgPSAiZGVmYXVsdCI7CisJCXBp
bmN0cmwtMCA9IDwmdmNjXzRnX2VuPjsKKwkJcmVndWxhdG9yLW5hbWUgPSAidmNjXzRnIjsKKwkJ
cmVndWxhdG9yLW1pbi1taWNyb3ZvbHQgPSA8MzgwMDAwMD47CisJCXJlZ3VsYXRvci1tYXgtbWlj
cm92b2x0ID0gPDM4MDAwMDA+OworCQl2aW4tc3VwcGx5ID0gPCZ2Y2Nfc3lzPjsKKwkJcmVndWxh
dG9yLWFsd2F5cy1vbjsKKwl9OworCisJdmNjXzRnXzV2OiByZWd1bGF0b3ItdmNjLTRnLTV2IHsK
KwkJY29tcGF0aWJsZSA9ICJyZWd1bGF0b3ItZml4ZWQiOworCQllbmFibGUtYWN0aXZlLWhpZ2g7
CisJCWdwaW8gPSA8JmdwaW8xIFJLX1BDNyBHUElPX0FDVElWRV9ISUdIPjsKKwkJcGluY3RybC1u
YW1lcyA9ICJkZWZhdWx0IjsKKwkJcGluY3RybC0wID0gPCZ2Y2NfNGdfNXZfZW4+OworCQlyZWd1
bGF0b3ItbmFtZSA9ICJ2Y2NfNGdfNXYiOworCQlyZWd1bGF0b3ItbWluLW1pY3Jvdm9sdCA9IDw1
MDAwMDAwPjsKKwkJcmVndWxhdG9yLW1heC1taWNyb3ZvbHQgPSA8NTAwMDAwMD47CisJCXZpbi1z
dXBwbHkgPSA8JnZjYzV2MF9zeXM+OworCQlyZWd1bGF0b3ItYWx3YXlzLW9uOworCX07CisKIAl2
Y2MxdjhfY29kZWM6IHJlZ3VsYXRvci12Y2MxdjgtY29kZWMgewogCQljb21wYXRpYmxlID0gInJl
Z3VsYXRvci1maXhlZCI7CiAJCWVuYWJsZS1hY3RpdmUtaGlnaDsKQEAgLTI2NCw2ICsyOTAsNyBA
QCByazgxODogcG1pY0AxYyB7CiAJCXN5c3RlbS1wb3dlci1jb250cm9sbGVyOwogCQl3YWtldXAt
c291cmNlOwogCisJCWJvb3N0LXN1cHBseSA9IDwmdmNjX3N5cz47CiAJCXZjYzEtc3VwcGx5ID0g
PCZ2Y2Nfc3lzPjsKIAkJdmNjMi1zdXBwbHkgPSA8JnZjY19zeXM+OwogCQl2Y2MzLXN1cHBseSA9
IDwmdmNjX3N5cz47CkBAIC0zMTgsNiArMzQ1LDE3IEBAIHJlZ3VsYXRvci1zdGF0ZS1tZW0gewog
CQkJCX07CiAJCQl9OwogCisJCQl2Y2M1djBfc3lzOiBEQ0RDX0JPT1NUIHsKKwkJCQlyZWd1bGF0
b3ItbmFtZSA9ICJ2Y2M1djBfc3lzIjsKKwkJCQlyZWd1bGF0b3ItYWx3YXlzLW9uOworCQkJCXJl
Z3VsYXRvci1ib290LW9uOworCQkJCXJlZ3VsYXRvci1taW4tbWljcm92b2x0ID0gPDUwMDAwMDA+
OworCQkJCXJlZ3VsYXRvci1tYXgtbWljcm92b2x0ID0gPDUwMDAwMDA+OworCQkJCXJlZ3VsYXRv
ci1zdGF0ZS1tZW0geworCQkJCQlyZWd1bGF0b3Itb24taW4tc3VzcGVuZDsKKwkJCQl9OworCQkJ
fTsKKwogCQkJdmNjYTN2MF9jb2RlYzogTERPX1JFRzEgewogCQkJCXJlZ3VsYXRvci1uYW1lID0g
InZjY2EzdjBfY29kZWMiOwogCQkJCXJlZ3VsYXRvci1taW4tbWljcm92b2x0ID0gPDMwMDAwMDA+
OwpAQCAtNzAyLDYgKzc0MCwxNiBAQCBibHVlX2xlZF9waW46IGJsdWUtbGVkLXBpbiB7CiAJCX07
CiAJfTsKIAorCW1vZGVtIHsKKwkJdmNjXzRnXzV2X2VuOiB2Y2MtNGctNXYtZW4tcGluIHsKKwkJ
CXJvY2tjaGlwLHBpbnMgPSA8MSBSS19QQzcgUktfRlVOQ19HUElPICZwY2ZnX3B1bGxfbm9uZT47
CisJCX07CisKKwkJdmNjXzRnX2VuOiB2Y2MtNGctZW4tcGluIHsKKwkJCXJvY2tjaGlwLHBpbnMg
PSA8NCBSS19QQzcgUktfRlVOQ19HUElPICZwY2ZnX3B1bGxfbm9uZT47CisJCX07CisJfTsKKwog
CXBtaWMgewogCQlwbWljX2ludF9sOiBwbWljLWludC1sIHsKIAkJCXJvY2tjaGlwLHBpbnMgPSA8
MSBSS19QQzUgUktfRlVOQ19HUElPICZwY2ZnX3B1bGxfdXA+OwpAQCAtODI3LDYgKzg3NSwxNSBA
QCAmdHNhZGMgewogCXN0YXR1cyA9ICJva2F5IjsKIH07CiAKKyZ1MnBoeTEgeworCXN0YXR1cyA9
ICJva2F5IjsKK307CisKKyZ1MnBoeTFfaG9zdCB7CisJcGh5LXN1cHBseSA9IDwmdmNjNXYwX3N5
cz47CisJc3RhdHVzID0gIm9rYXkiOworfTsKKwogJnVhcnQwIHsKIAlwaW5jdHJsLW5hbWVzID0g
ImRlZmF1bHQiOwogCXBpbmN0cmwtMCA9IDwmdWFydDBfeGZlciAmdWFydDBfY3RzICZ1YXJ0MF9y
dHM+OwpAQCAtODUyLDYgKzkwOSwxOCBAQCAmdWFydDIgewogCXN0YXR1cyA9ICJva2F5IjsKIH07
CiAKKyZ1YXJ0MyB7CisJc3RhdHVzID0gIm9rYXkiOworfTsKKworJnVzYl9ob3N0MV9laGNpIHsK
KwlzdGF0dXMgPSAib2theSI7Cit9OworCismdXNiX2hvc3QxX29oY2kgeworCXN0YXR1cyA9ICJv
a2F5IjsKK307CisKICZ2b3BiIHsKIAlzdGF0dXMgPSAib2theSI7CiAJYXNzaWduZWQtY2xvY2tz
ID0gPCZjcnUgRENMS19WT1AwX0RJVj4sIDwmY3J1IERDTEtfVk9QMD4sCgotLSAKMi41Ni4xCgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJv
Y2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
