Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278AC606A32D
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 14:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kTKEkH9v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rsAT9O2Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ztMlJDTwxXfaMtUwhPtAVUC3Jz0Kn/qHOyP9PZLn8aY=; b=kTKEkH9v/mUYCTWqaAiOCT1FVY
	GFpYP/kMDQAPygRU8JGcLV46dHkpZ7RaphlSy0AzK4DisYRv6rm8jDpHWMo6isq4ERnKL0YM5+y5R
	SewTBfCHGd4AXa9qCTxzUFDrNu1yalMDlwoWGxhbe3zLM01/aNiu0sVFq/lse7RJNmx2+M8CxN7CE
	4R7qLeAEsAAEcbunCcf2lRYAmsY1Uczs63IWAcWyHNjXdwqiHtWQfIuP0vg29C/QDH4qIrVQ9g3ri
	2JKI5QSgCehCZ1br2uQSRQUS+1wYZuaoKZPaKAp8GwjqfYFVh0D9cRRn6jqhpXD+kqoyliT7um2dP
	2no5ZDlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6lt-00000007mPg-2Exu;
	Mon, 14 Dec 2026 14:11:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6ls-00000007mPL-2LxP;
	Mon, 14 Dec 2026 14:11:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF0CF415BF;
	Mon, 14 Dec 2026 14:11:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E52BA1F01564;
	Mon, 14 Dec 2026 14:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797257479;
	bh=vkXheD+MLabEOyuxW/kZjRY77s/c4shKHDBXG1UN0CQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rsAT9O2YIdrTkmj8b4C0eC0lI6k9E+t0eZTDXLrkhSVAfaNOXp8Ya6RglIBWamm25
	 85T0xtJCEBo3S5fKK5HPSmDfQpBVAuTRXj8iP9WzKgiLbYlBG18k4iDnbx2S0iW1ye
	 EOXuzADtawPzL5lqR/B23ZKlxgs0Fs4CP7K8JbKk=
Date: Mon, 14 Dec 2026 15:04:32 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Heiko Stuebner <heiko@sntech.de>,
	Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-samsung-soc@vger.kernel.org" <linux-samsung-soc@vger.kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	"linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Neal Gompa <neal@gompa.dev>, Xu Yang <xu.yang_2@nxp.com>,
	"asahi@lists.linux.dev" <asahi@lists.linux.dev>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	Fabio Estevam <festevam@gmail.com>
Subject: Re: [PATCH v3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Message-ID: <2026121416-glazing-reprint-87d0@gregkh>
References: <a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com>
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBEZWMgMTIsIDIwMjYgYXQgMDI6MTA6MzZBTSArMDAwMCwgVGhpbmggTmd1eWVuIHdy
b3RlOgo+IHN0cnVjdCBkd2MzX3Byb3BlcnRpZXMgaG9sZHMgYWxsIGdsdWUtb3ZlcnJpZGFibGUg
cHJvcGVydGllcywgYnV0IGdsdWUKPiBkcml2ZXJzIGNhbiBvbmx5IHNldCBuZWVkc19mdWxsX3Jl
aW5pdCBhbmQgZ3NidXNjZmcwX3JlcWluZm8uCj4gCj4gUmVwbGFjZSB0aGUgcHJvcGVydGllcyB2
YWx1ZSBpbiBzdHJ1Y3QgZHdjM19wcm9iZV9kYXRhIHdpdGggYQo+IGZpeHVwX3Byb3BlcnRpZXMo
KSBob29rLiBUaGUgY29yZSBjYWxscyBpdCBhZnRlciByZWFkaW5nIHRoZSBEVAo+IHByb3BlcnRp
ZXMsIHNvIGdsdWUgZHJpdmVycyBjYW4gc2V0IHByb3BlcnRpZXMgdGhhdCBEVCBkb2VzIG5vdAo+
IHByb3ZpZGUsIG9yIG92ZXJyaWRlIERUIHZhbHVlcywgaW5jbHVkaW5nIGNsZWFyaW5nIHRoZW0s
IHRvIGNvcnJlY3QKPiBicm9rZW4gU29DIHNldHRpbmdzLiBDb252ZXJ0IGlteCwgbHMxMDI4YSBh
bmQgcWNvbSB0byB0aGUgaG9vay4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBUaGluaCBOZ3V5ZW4gPFRo
aW5oLk5ndXllbkBzeW5vcHN5cy5jb20+Cj4gVGVzdGVkLWJ5OiBYdSBZYW5nIDx4dS55YW5nXzJA
bnhwLmNvbT4gIyBkd2MzLWlteC5jCj4gUmV2aWV3ZWQtYnk6IEZyYW5rIExpIDxGcmFuay5MaUBu
eHAuY29tPgo+IEFja2VkLWJ5OiBTdmVuIFBldGVyIDxzdmVuQGtlcm5lbC5vcmc+Cj4gVGVzdGVk
LWJ5OiBLcmlzaG5hIEt1cmFwYXRpIDxrcmlzaG5hLmt1cmFwYXRpQG9zcy5xdWFsY29tbS5jb20+
Cj4gUmV2aWV3ZWQtYnk6IEFuZHLDqSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+
Cj4gLS0tCj4gIENoYW5nZXMgaW4gdjM6Cj4gIC0gUmViYXNlIG9uIEdyZWcncyB1c2ItdGVzdGlu
ZyBicmFuY2gsIHdoaWNoIGhhcyBwYXRjaGVzIDEtMiBvZiB2Mgo+ICAtIFJlbW92ZSBEV0MzX0RF
RkFVTFRfUFJPUEVSVElFUyBmcm9tIHRoZSBuZXcgZHdjMy1yb2NrY2hpcCBnbHVlCj4gIC0gTGlu
ayB0byB2MjogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtdXNiL2NvdmVyLjE3OTY0MDYw
NzQuZ2l0LlRoaW5oLk5ndXllbkBzeW5vcHN5cy5jb20vCgpJIGdldCB0aGUgZm9sbG93aW5nIGJ1
aWxkIGVycm9yIHdpdGggdGhpcyBhcHBsaWVkOgoKICBDQyBbTV0gIGRyaXZlcnMvdXNiL2R3YzMv
ZHdjMy1nZW5lcmljLXBsYXQubwpkcml2ZXJzL3VzYi9kd2MzL2R3YzMtZ2VuZXJpYy1wbGF0LmM6
MjgwOjEwOiBlcnJvcjog4oCYY29uc3Qgc3RydWN0IGR3YzNfZ2VuZXJpY19jb25maWfigJkgaGFz
IG5vIG1lbWJlciBuYW1lZCDigJhwcm9wZXJ0aWVz4oCZOyBkaWQgeW91IG1lYW4g4oCYZml4dXBf
cHJvcGVydGllc+KAmT8KICAyODAgfCAgICAgICAgIC5wcm9wZXJ0aWVzID0gRFdDM19ERUZBVUxU
X1BST1BFUlRJRVMsCiAgICAgIHwgICAgICAgICAgXn5+fn5+fn5+fgogICAgICB8ICAgICAgICAg
IGZpeHVwX3Byb3BlcnRpZXMKZHJpdmVycy91c2IvZHdjMy9kd2MzLWdlbmVyaWMtcGxhdC5jOjI4
MDoyMzogZXJyb3I6IOKAmERXQzNfREVGQVVMVF9QUk9QRVJUSUVT4oCZIHVuZGVjbGFyZWQgaGVy
ZSAobm90IGluIGEgZnVuY3Rpb24pCiAgMjgwIHwgICAgICAgICAucHJvcGVydGllcyA9IERXQzNf
REVGQVVMVF9QUk9QRVJUSUVTLAogICAgICB8ICAgICAgICAgICAgICAgICAgICAgICBefn5+fn5+
fn5+fn5+fn5+fn5+fn5+fgoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXJvY2tjaGlwCg==
