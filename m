Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92892606A333
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l8u3/IsD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg/Oq0J0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mHvqbk7DawMnPJsoP0CVea7ZuyqJGR01TZFmY1bUNkA=; b=l8u3/IsDWByvRdh58htPQsono1
	9Vk3MmXAkPwV1ZDB136UWTIKu0zDFtcnPoMlE6o94pZhNUh8VRpTHdyREozxNPF+3le5Nz/1Q7uez
	MuzRCofhbn807XrgBD/bjKHwIZvKese9otwx56eN3prQO2LipyXt9a3gftfjjIE16A2urymnpnMwc
	3IB4o4ps4vrGyNwS8v8WGUEklZ/poPuzaabThfQnWb+9wFRwZXHpvyGJT/K2eC1tEhLl9K74Fl4SU
	O/5dEj2yLpk7uvzfnXmZrrt6i5imQ60acY8OlwgXdVigmCfb6ZJgtYW2DrV/N7pbYP+zpY+ET7kgo
	iBrW0X4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLBU-0000000D6yt-2WVr;
	Wed, 23 Dec 2026 12:11:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLBS-0000000D6yW-1pjc;
	Wed, 23 Dec 2026 12:11:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 06A6641448;
	Wed, 23 Dec 2026 12:11:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571631F000DA;
	Wed, 23 Dec 2026 12:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027865;
	bh=cK4BELJjYDp8r/2HWGt91jhbosnsLbzAOySGIZ3Dq2E=;
	h=From:To:Cc:Subject:Date;
	b=Fg/Oq0J0zm978G0g3sCvhM7xbP6aYeCVtL+Qg0QRZuBygdWB7ip46dcTfVcsMqqEj
	 CDpms+6xVOQ2nOHhavkVYKKXLZ/6brYs6LmZr9BDMVuJl7zA4PC84ty+ru58uFEtgu
	 t+Wu+mHfOKhT6fznPQaPFqLIMaHgpxV5SuwmTEYxTARG9x4aUKuQVJ7sLi2tZgSLPH
	 OiewXoTKWy3JJx8ryoO/V0nKNbY/Or3J4Yoe9cjgEA5Ir+oE0/VkH+HEaYmsNvfyz4
	 qcKmEVYmVKtoRvAVnuv3n+wrn6KH3wR/L05asbBbXGn1Jvl4PoZ04KhQmZNRggvjiJ
	 4280SkCOKJVSA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	imx@lists.linux.dev,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Jon Mason <jdmason@kudzu.us>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Koichiro Den <den@valinux.co.jp>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	ntb@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Roy Zang <roy.zang@nxp.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Ye Bin <yebin10@huawei.com>
Subject: [PATCH v3 0/4] PCI: Fix endpoint lifecycle, scratchpad bounds, TPH, and layerscape bugs
Date: Wed, 23 Dec 2026 12:10:15 +0000
Message-ID: <20261223121058.1406652-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlc2UgaXNzdWVzIHdlcmUgcmVwb3J0ZWQgYnkgU2FzaGlrby4KClRoaXMgc2VyaWVzIHJlc29s
dmVzIHRoZSBmb3VyIHJlbWFpbmluZyBpc3N1ZXMgYWNyb3NzIFBDSSBlbmRwb2ludCBOVEIKZHJp
dmVycywgUENJL1RQSCwgYW5kIFBDSS9sYXllcnNjYXBlIGFmdGVyIHRoZSBvdGhlciBzZXZlbiBw
YXRjaGVzIGZyb20KdjIgd2VyZSBhcHBsaWVkLgoKdjIgPT4gdjM6CiAtIFJlYmFzZSBvbnRvIGxh
dGVzdCBsaW51eC1uZXh0CiAtIERyb3AgdGhlIHNldmVuIHBhdGNoZXMgYWxyZWFkeSBhcHBsaWVk
IGZyb20gdjIgKHBjaS1lcGYtdm50YgogICBwY2lfZXBmX2FsbG9jX3NwYWNlKCksIHBjaS1lcGYt
bnRiIG1lbW9yeSB3aW5kb3cgb3ZlcmZsb3csIFBDSTogaHYsCiAgIFBDSTogYXJtYWRhOGssIFBD
STogYXBwbGUsIFBDSTogbW9iaXZlaWwsIGFuZCBQQ0k6IGJyY21zdGIpCiAtIHBjaS1lcGYtdm50
YiAocGF0Y2ggMSk6IGFsc28gY2FjaGUgaW1tdXRhYmxlIHJlZ19zcGFkX2NvdW50IGluCiAgIHN0
cnVjdCBlcGZfbnRiIGFsb25nc2lkZSBzcGFkX29mZnNldCB0byBhdm9pZCByYWNpbmcgd2l0aCBj
b25jdXJyZW50CiAgIGNvbmZpZ2ZzIHdyaXRlcyB0byBudGItPnNwYWRfY291bnQKIC0gUENJOiBs
YXllcnNjYXBlIChwYXRjaCA0KTogY29sbGVjdCBSZXZpZXdlZC1ieSB0YWcgZnJvbSBGcmFuayBM
aQoKdjEgPT4gdjI6CiAtIFJlYmFzZSBvbnRvIGxhdGVzdCBsaW51eC1uZXh0CiAtIERyb3AgcGNp
ZS1kdy1yb2NrY2hpcCBwYXRjaCAoYWxyZWFkeSBmaXhlZCB1cHN0cmVhbSBpbiBjb21taXQKICAg
Y2M3NDRhYTgyOWZhICgiUENJOiByb2NrY2hpcC1kdzogRml4IHBvdGVudGlhbCBzdGFsZSBJTlR4
IGhhbmRsZXIgb24KICAgcHJvYmUgZmFpbHVyZSIpKQogLSBwY2ktZXBmLW50YiAocGF0Y2ggMyk6
IHJlbW92ZSByZWR1bmRhbnQgY2FuY2VsX2RlbGF5ZWRfd29ya19zeW5jKCkgaW4KICAgZXBmX250
Yl9lcGNfY2xlYW51cF9pbnRlcmZhY2UoKSBhbmQgdXBkYXRlIHN0YWxlIGtlcm5lbC1kb2Mgb24K
ICAgZXBmX250Yl9lcGNfaW5pdF9pbnRlcmZhY2UoKQogLSBQQ0k6IGh2IChwYXRjaCA1KTogZm9s
ZCBSZXZpZXdlZC1ieSBhbmQgVGVzdGVkLWJ5IGZyb20gTWljaGFlbCBLZWxsZXkKIC0gcGNpZS1h
cHBsZSAocGF0Y2ggOSk6IHN0b3JlIG1zaV9kb21haW4gaW4gc3RydWN0IGFwcGxlX3BjaWUgYW5k
IGNhbGwKICAgaXJxX2RvbWFpbl9yZW1vdmUoKSBleHBsaWNpdGx5IG9ubHkgb24gcGNpX2hvc3Rf
Y29tbW9uX2luaXQoKSBmYWlsdXJlCiAgIHJhdGhlciB0aGFuIHZpYSBkZXZtLCBrZWVwaW5nIG9s
ZGVyIFN0YWJsZSB0cmVlcyBzYWZlIGZyb20gdW5sb2FkIFVBRgoKQ2M6ICJLcnp5c3p0b2YgV2ls
Y3p5xYRza2kiIDxrd2lsY3p5bnNraUBrZXJuZWwub3JnPgpDYzogQWppdCBLaGFwYXJkZSA8YWpp
dC5raGFwYXJkZUBicm9hZGNvbS5jb20+CkNjOiBBbGxlbiBIdWJiZSA8YWxsZW5iaEBnbWFpbC5j
b20+CkNjOiBBbmR5IEdvc3BvZGFyZWsgPGFuZHJldy5nb3Nwb2RhcmVrQGJyb2FkY29tLmNvbT4K
Q2M6IEJqb3JuIEhlbGdhYXMgPGJoZWxnYWFzQGdvb2dsZS5jb20+CkNjOiBEYXZlIEppYW5nIDxk
YXZlLmppYW5nQGludGVsLmNvbT4KQ2M6IEZyYW5rIExpIDxGcmFuay5MaUBrZXJuZWwub3JnPgpD
YzogR2VlcnQgVXl0dGVyaG9ldmVuIDxnZWVydCtyZW5lc2FzQGdsaWRlci5iZT4KQ2M6IGlteEBs
aXN0cy5saW51eC5kZXYKQ2M6IElvYW5hIENpb3JuZWkgPGlvYW5hLmNpb3JuZWlAbnhwLmNvbT4K
Q2M6IEpvbiBNYXNvbiA8amRtYXNvbkBrdWR6dS51cz4KQ2M6IEtpc2hvbiBWaWpheSBBYnJhaGFt
IEkgPGtpc2hvbkBrZXJuZWwub3JnPgpDYzogS29pY2hpcm8gRGVuIDxkZW5AdmFsaW51eC5jby5q
cD4KQ2M6IEtyenlzenRvZiBLb3psb3dza2kgPGtyemtAa2VybmVsLm9yZz4KQ2M6IGxpbnV4LWFy
bS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZwpDYzogbGludXgtcGNpQHZnZXIua2VybmVsLm9y
ZwpDYzogbGludXhwcGMtZGV2QGxpc3RzLm96bGFicy5vcmcKQ2M6IExvcmVuem8gUGllcmFsaXNp
IDxscGllcmFsaXNpQGtlcm5lbC5vcmc+CkNjOiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbmlA
a2VybmVsLm9yZz4KQ2M6IE1pbmdodWFuIExpYW4gPG1pbmdodWFuLkxpYW5AbnhwLmNvbT4KQ2M6
IE1pbmdrYWkgSHUgPG1pbmdrYWkuaHVAbnhwLmNvbT4KQ2M6IG50YkBsaXN0cy5saW51eC5kZXYK
Q2M6IFJvYiBIZXJyaW5nIDxyb2JoQGtlcm5lbC5vcmc+CkNjOiBSb3kgWmFuZyA8cm95LnphbmdA
bnhwLmNvbT4KQ2M6IFNvbW5hdGggS290dXIgPHNvbW5hdGgua290dXJAYnJvYWRjb20uY29tPgpD
YzogVmFuIFRhc3NlbGwgPEVyaWMuVmFuVGFzc2VsbEBhbWQuY29tPgpDYzogV2VpIEh1YW5nIDx3
ZWkuaHVhbmcyQGFtZC5jb20+CkNjOiBZZSBCaW4gPHllYmluMTBAaHVhd2VpLmNvbT4KCkxlZSBK
b25lcyAoNCk6CiAgUENJOiBlbmRwb2ludDogcGNpLWVwZi12bnRiOiBDYWNoZSBzcGFkX29mZnNl
dCBpbiBlcGZfbnRiIGFuZAogICAgYm91bmRzLWNoZWNrIHNjcmF0Y2hwYWQgaW5kZXgKICBQQ0k6
IGVuZHBvaW50OiBwY2ktZXBmLW50YjogT3JkZXIgY21kX2hhbmRsZXIgc3RhcnQgYW5kIHN0b3Ag
YWNyb3NzCiAgICBib3RoIEVQQyBpbnRlcmZhY2VzCiAgUENJL1RQSDogVXNlIHVuc2lnbmVkIGlu
ZGV4IGluIHdyaXRlX3RhZ190b19zdF90YWJsZSgpCiAgUENJOiBsYXllcnNjYXBlOiBSZWFkIHBv
cHVsYXRlZCBwaGFuZGxlIGFyZ3VtZW50IGluc3RlYWQgb2YKICAgIHVuaW5pdGlhbGlzZWQgc3Rh
Y2sgc2xvdAoKIGRyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaS1sYXllcnNjYXBlLmMgICB8
ICA2ICstLQogZHJpdmVycy9wY2kvZW5kcG9pbnQvZnVuY3Rpb25zL3BjaS1lcGYtbnRiLmMgIHwg
MTUgKysrKy0tLQogZHJpdmVycy9wY2kvZW5kcG9pbnQvZnVuY3Rpb25zL3BjaS1lcGYtdm50Yi5j
IHwgMzkgKysrKysrKysrKysrLS0tLS0tLQogZHJpdmVycy9wY2kvdHBoLmMgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHwgIDUgKystCiA0IGZpbGVzIGNoYW5nZWQsIDQyIGluc2VydGlvbnMo
KyksIDIzIGRlbGV0aW9ucygtKQoKLS0gCjIuOTguMC5yYzIuMzA3LmcyNDRiNTZkYmE4LWdvb2cK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1y
b2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlw
Cg==
