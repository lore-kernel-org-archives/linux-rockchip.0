Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9255C606A683
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 07:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cu9t2wp+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbAQxXJZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5Q3G/K4tTVsAYmuSqQBH87xf7GtPZ/0MAXzUdY/R1rY=; b=Cu9t2wp+NZOL0SW5UaPrOm/E8x
	BsWJFm9oVRQyhvUOXdQM/6frQwnrkldyfPTc6a7V+4quK4xhHC++1FvhOYd3Nhn2qxsUnqsZjh+qs
	acnTmyJg30F2n8RMzN/QX+ZKF7KL+hIeCn3skBt942IjR3XWIQ43mEGJKMxoWUupuUr2b5bBVvmLW
	2kAFFdGMhCFXf6b0+ol8XDHh/JmXFTCG5h9tywZoP9IKPR7BjG9HzwX0yr9J07rtpOmBSuK/seqSM
	Mseg60/IGwBQo8eQRvPwNVQWVojebtHNUK/d3g0lLZhUtM1u//Z7eP7QdPqk38XnK4U/RqwOPV/iM
	Mn8wmeNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Vo-00000001nDG-3XUi;
	Mon, 28 Dec 2026 07:51:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Vn-00000001nCw-2JpW;
	Mon, 28 Dec 2026 07:51:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E09234124A;
	Mon, 28 Dec 2026 07:51:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C326B1F000D9;
	Mon, 28 Dec 2026 07:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444278;
	bh=uOnDNlo7T+OxlTHLB+RPEV/1iv5XdqbW3SbeR40D+iU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KbAQxXJZjhCZ8bdtF6kzZ2QRwDO+4o3Lk0k8pHP1QoCAK30MfrnWNWN8Vr8gIfBod
	 4AR4dqes1iziDirV8/OF5I+r8HbmGzFM1272XIQXsNn/iw50v9ZIIGZlGeL2rQ+6la
	 mVOtGZeYPXcj/WGOYODvP3BqzD42FTQlF9P0qMdjP2gugbLICPLfRzX8I+BLiN+xJa
	 DdUTh72L7/oGFC93I2iaevBLWmNHdbhfY30BtAJIUnIrNek+Wn/p6GTHt2LDrIOYAJ
	 lTlpnG95uIlMBd2Ro7awF9NxK6p9QL1mGQtLKzgtXBVA3wgzMOuUR9T/MsgPskxoi0
	 G5TRycN8AJ72w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 01/15] scsi: ufs: dt-bindings: allow multiple
 interrupts
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261226-blazer-ufs-v1-1-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-1-b40144510d55@linaro.org>
Date: Mon, 28 Dec 2026 08:51:13 +0100
Message-Id: <179844427352.57310.7410286736607132891.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMi0yNiAwODoxOCArMDAwMCwgQW5kcsOpIERyYXN6aWsgd3JvdGU6Cj4gdWZzLWNv
bW1vbi55YW1sIGNhcHMgaW50ZXJydXB0cyBhdCBtYXhJdGVtczogMSwgd2hpY2ggcmVqZWN0cyBV
RlMgNC4wCj4gY29udHJvbGxlcnMgdGhhdCB3aXJlIGRlZGljYXRlZCBwZXItcXVldWUgTUNRIGNv
bXBsZXRpb24gaW50ZXJydXB0IGxpbmVzCj4gaW4gYWRkaXRpb24gdG8gdGhlIG1haW4gVUZTSENJ
IGludGVycnVwdC4KPiAKPiBSZWxheCBpbnRlcnJ1cHRzIGluIHVmcy1jb21tb24ueWFtbCB0byBt
aW5JdGVtczogMSBhbmQgbWF4SXRlbXM6IDMzCj4gKG9uZSBtYWluIFVGU0hDSSBpbnRlcnJ1cHQg
cGx1cyB1cCB0byAzMiBNQ1EgaW50ZXJydXB0IGFnZ3JlZ2F0aW9uIGdyb3VwCj4gbGluZXMsIG1h
dGNoaW5nIHRoZSA1LWJpdCBDUXhDRkcuSUFHIGZpZWxkKS4gQWRkIGV4cGxpY2l0IGludGVycnVw
dHM6Cj4gbWF4SXRlbXM6IDEgY29uc3RyYWludHMgdG8gdGhlIGV4aXN0aW5nIFVGUyBiaW5kaW5n
cyB0aGF0IHJlbGllZCBvbgo+IHVmcy1jb21tb24ueWFtbCBzbyB0aGVpciB2YWxpZGF0aW9uIHJl
bWFpbnMgdW5jaGFuZ2VkLgo+IAo+IENjOiBTYWkgS3Jpc2huYSBQb3R0aHVyaSA8c2FpLmtyaXNo
bmEucG90dGh1cmlAYW1kLmNvbT4KPiBDYzogQWpheSBOZWVsaSA8YWpheS5uZWVsaUBhbWQuY29t
Pgo+IENjOiBIZWlrbyBTdHVlYm5lciA8aGVpa29Ac250ZWNoLmRlPgo+IENjOiBPcnNvbiBaaGFp
IDxvcnNvbnpoYWlAZ21haWwuY29tPgo+IENjOiBCYW9saW4gV2FuZyA8YmFvbGluLndhbmdAbGlu
dXguYWxpYmFiYS5jb20+Cj4gQ2M6IENodW55YW4gWmhhbmcgPHpoYW5nLmx5cmFAZ21haWwuY29t
Pgo+IENjOiBKYW4gS290YXMgPGphbmtAY2FkZW5jZS5jb20+Cj4gQ2M6IExpIFdlaSA8bGl3ZWky
MTNAaHVhd2VpLmNvbT4KPiBDYzogUGV0ZXIgV2FuZyA8cGV0ZXIud2FuZ0BtZWRpYXRlay5jb20+
Cj4gQ2M6IENoYW90aWFuIEppbmcgPGNoYW90aWFuLmppbmdAbWVkaWF0ZWsuY29tPgo+IENjOiBC
am9ybiBBbmRlcnNzb24gPGFuZGVyc3NvbkBrZXJuZWwub3JnPgo+IENjOiBZb3NoaWhpcm8gU2hp
bW9kYSA8eW9zaGloaXJvLnNoaW1vZGEudWhAcmVuZXNhcy5jb20+Cj4gQ2M6IFNoYXduIExpbiA8
c2hhd24ubGluQHJvY2stY2hpcHMuY29tPgo+IENjOiBaaGUgV2FuZyA8emhlLndhbmcxQHVuaXNv
Yy5jb20+Cj4gQ2M6IEF2cmkgQWx0bWFuIDxhdnJpLmFsdG1hbkBzYW5kaXNrLmNvbT4KPiBDYzog
bGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IENjOiBNYW5pdmFubmFuIFNhZGhh
c2l2YW0gPG1hbmlAa2VybmVsLm9yZz4KPiBDYzogbGludXgtYXJtLW1zbUB2Z2VyLmtlcm5lbC5v
cmcKClBsZWFzZSBkcm9wIHRoZSBhdXRvZ2VuZXJhdGVkIHNjcmlwdHMvZ2V0X21haW50YWluZXIu
cGwgQ0MtZW50cmllcyBmcm9tCmNvbW1pdCBtc2cuIFRoZXJlIGlzIG5vIHNpbmdsZSBuZWVkIHRv
IHN0b3JlIGF1dG9tYXRlZCBvdXRwdXQgb2YKZ2V0X21haW50YWluZXJzLnBsIGluIHRoZSBnaXQg
bG9nLiBJdCBjYW4gYmUgZWFzaWx5IHJlLWNyZWF0ZWQgYXQgYW55CmdpdmVuIHRpbWUsIHRodXMg
aXRzIHByZXNlbmNlIGluIHRoZSBnaXQgaGlzdG9yeSBpcyByZWR1bmRhbnQgYW5kCm9iZnVzY2F0
ZXMgdGhlIGxvZy4KCklmIHlvdSBuZWVkIGl0IGZvciB5b3VyIG93biBwYXRjaCBtYW5hZ2VtZW50
IHB1cnBvc2VzLCBrZWVwIGl0IHVuZGVyIHRoZQotLS0gc2VwYXJhdG9yLgoKUmV2aWV3ZWQtYnk6
IEtyenlzenRvZiBLb3psb3dza2kgPGtyenlzenRvZi5rb3psb3dza2lAb3NzLnF1YWxjb21tLmNv
bT4KCkJlc3QgcmVnYXJkcywKS3J6eXN6dG9mCgotLSAKS3J6eXN6dG9mIEtvemxvd3NraSA8a3J6
a0BrZXJuZWwub3JnPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1yb2NrY2hpcAo=
