Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB20606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 10:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tcLAuMdA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ItZX4BEd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XYFB3mU3vtqfqLIWiFMpw2G7JROWGms07w5B5TSnvI8=; b=tcLAuMdAz/mbKsje0/5cfMc1DX
	yFEBXM/3gEGmoYFpAG5CcUKejoxMB3gSyVdri7simF3Z+6h/gPHlI+m3IKc2zMl62Lk0bSoGDz9bW
	RiAz8erSQgBN0aDRFVVztidOG0dj3ogPOOacfRzZY7hUUrI8l+jPEzRJoUFXOWZ0VSTFC/EZb7OJe
	lW5u2BzTmDsFZTLiOfzzx5OMNNISv6214S52MPveIrjt8cvNMYqkocx83sHMjm4YpPdrIzqD7nmG5
	tA6SKQp5a+Cj6NSkWS+k3obWKXNhP20CJM/eoKMwVTvUizuZhuBIsRmRJ5V5f4iKsZukPIpF5/ocF
	50TBjuXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9X-00000005QvU-2J5O;
	Wed, 30 Dec 2026 10:43:31 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9J-00000005Qkd-2jvI
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 10:43:20 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c598f0c533fso995976766b.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 02:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627396; x=1799232196; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FfTNBOZ+kZGkQcPOzFt26Rr5ZTMXYteTTRqTbRo1nB4=;
        b=ItZX4BEdj0aLVsdNk7ec1mg747ZV8pDSuTlp7sk9Cr5tRmiF2gq/C39Pt0HvyiW0w8
         eNGUfV1IsAqLvUOgyWMeLs92i5hDLYMMUPbiHop/9L3CRYBdn19DsZDCZDvBngAwQRAX
         jV5F1W63WrVexK4U2R3kwbRIehoDusViQmKBDkAJPpnNrzLDWqD82eU71f+UMPXYG38k
         jzuaik6aezhPEoaRtUMhUNKDZgkbsHHuCgAek36UYPxFSdmEpcqDOJDg2BgunxW+nfoM
         gSSyIaWuLSTGCePJj9vTYjuxyWlYyosM1lkkxk+7exbYFu3PVLHJtWCND6/UN5xprzP0
         nsAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627396; x=1799232196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FfTNBOZ+kZGkQcPOzFt26Rr5ZTMXYteTTRqTbRo1nB4=;
        b=rOlsupOT5lrP0EVQ1d5UIdFCo9YFliF8i2iRroEy38J2IBtXMZsXiRSGfSLxD5CU9G
         HTP8/UcoRgwqlk5wh2KQ0NZTveaWHv3D1t9vrVZNe7PtP7GXF/9k+HSipodJPHiIwFjw
         WCXCQd0zkOer6mutgUfCKTNrShnTrFyDNn6az/o3hKLMg4Nzogm1+yceCVVLqcYXphMM
         4a2ChoJAfSz9mciD9i44Z8PgFxCvyrhW8w/5GrmzWffrTGVsOOXg2RcDIoYcaujo1Syx
         a6PjPtLNwuYY4RkN6U//C9QgTVbmzAKJn169xA4K9h2oo1DX9U3zMnjmkJeqyBllRH9f
         k+qQ==
X-Forwarded-Encrypted: i=1; AL+hErFB5q495sPWTxKOyubC/htRUDkeCmYVLbhimjOf3AlTkhdEhvBefSuj7DsMMe5NekZsdyTqEUvAtXvnLG5D5w==@lists.infradead.org
X-Gm-Message-State: AB4q+uEsyKdI4ebTmu6XhTmp/ocR5nZMLSLsM/LExdUVMo7zctQxFgph
	CyaySER4svznmw3SAhAW6R3q2UdpodYQqbhrVoT9sMO729S4K5QP5VAIgyjOZvbZGi0=
X-Gm-Gg: AZFdTZcu9xsk0X+mdeo0/Rs0Ew0vBje4WxI0Q8sVoyczMNGGdcI9ysy2SP8ka+2UszZ
	+NQZsyrVe2eEWNpXIxYnvW+jQMr1BmVw3cRQ2tPlfx4JMnzveIcsnwwchK4fN2P/9xmu8SeKu9Z
	sJDVAggZDorGCen3Qrka5LbeYuD5wh6/QkP09ohaep0wrj/ddqg7/NNH0P7/ya3hNbCV2B4GgI4
	ySZgMZ27PwadzYKpc9kxvBnS8qlIU9C8W4lGOI+EO5Fr5O0QIeHvRg/v0hSk3aBsZbHMpoR/2Xo
	P36w2rimRYGfeVTkf957BRTOSGym4PA1HOkxi7apxCXo1EV8KCDnqziB4/lxlEQiB+TDd5DnEFT
	BD1/sB4V+Amw2gqXyl9E4guW7jHDcVW4wrYLytns++OyToz6HCUfhO5dk7UUEQ9B9jTo01ncGK/
	y0twNz0kHP7yEnQFs8knAfKNKcZKE6Gn3peoTeKgoJNKtq6xNmdY/j74aulR3ulK2bEHD3XZDTp
	XOcZ5B2OjGeodKT9q8Uli8ObCwCe1eFYQE/S2ehSMbCT4OZgjGfM1dHPWZZy5pbjDW8CMGtYokT
	4xsIH4Nqv+pWapWatyKMZdlFe5ebPrm17qOQ9QTVMTj7ivWw0q4Wr2B5fkuWYGcgz//kNjteDzh
	YNwCCSx2OZz6qMEjDDL7KndpCs7w4y24FmAz9hB7NmJ2sh+y2MXCZxaHIVqm4
X-Received: by 2002:a17:906:4788:b0:c52:7251:15ed with SMTP id a640c23a62f3a-c59ea8278d2mr1650026166b.32.1798627395507;
        Wed, 30 Dec 2026 02:43:15 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:06 +0000
Subject: [PATCH v2 01/15] scsi: ufs: dt-bindings: allow multiple interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-blazer-ufs-v2-1-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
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
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024317_778487_98B7BAD1 
X-CRM114-Status: GOOD (  10.29  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dWZzLWNvbW1vbi55YW1sIGNhcHMgaW50ZXJydXB0cyBhdCBtYXhJdGVtczogMSwgd2hpY2ggcmVq
ZWN0cyBVRlMgNC4wCmNvbnRyb2xsZXJzIHRoYXQgd2lyZSBkZWRpY2F0ZWQgcGVyLXF1ZXVlIE1D
USBjb21wbGV0aW9uIGludGVycnVwdCBsaW5lcwppbiBhZGRpdGlvbiB0byB0aGUgbWFpbiBVRlNI
Q0kgaW50ZXJydXB0LgoKUmVsYXggaW50ZXJydXB0cyBpbiB1ZnMtY29tbW9uLnlhbWwgdG8gbWlu
SXRlbXM6IDEgYW5kIG1heEl0ZW1zOiAzMwoob25lIG1haW4gVUZTSENJIGludGVycnVwdCBwbHVz
IHVwIHRvIDMyIE1DUSBpbnRlcnJ1cHQgYWdncmVnYXRpb24gZ3JvdXAKbGluZXMsIG1hdGNoaW5n
IHRoZSA1LWJpdCBDUXhDRkcuSUFHIGZpZWxkKS4gQWRkIGV4cGxpY2l0IGludGVycnVwdHM6Cm1h
eEl0ZW1zOiAxIGNvbnN0cmFpbnRzIHRvIHRoZSBleGlzdGluZyBVRlMgYmluZGluZ3MgdGhhdCBy
ZWxpZWQgb24KdWZzLWNvbW1vbi55YW1sIHNvIHRoZWlyIHZhbGlkYXRpb24gcmVtYWlucyB1bmNo
YW5nZWQuCgpSZXZpZXdlZC1ieTogS3J6eXN6dG9mIEtvemxvd3NraSA8a3J6eXN6dG9mLmtvemxv
d3NraUBvc3MucXVhbGNvbW0uY29tPgpTaWduZWQtb2ZmLWJ5OiBBbmRyw6kgRHJhc3ppayA8YW5k
cmUuZHJhc3ppa0BsaW5hcm8ub3JnPgotLS0KQ2M6IFNhaSBLcmlzaG5hIFBvdHRodXJpIDxzYWku
a3Jpc2huYS5wb3R0aHVyaUBhbWQuY29tPgpDYzogQWpheSBOZWVsaSA8YWpheS5uZWVsaUBhbWQu
Y29tPgpDYzogSGVpa28gU3R1ZWJuZXIgPGhlaWtvQHNudGVjaC5kZT4KQ2M6IE9yc29uIFpoYWkg
PG9yc29uemhhaUBnbWFpbC5jb20+CkNjOiBCYW9saW4gV2FuZyA8YmFvbGluLndhbmdAbGludXgu
YWxpYmFiYS5jb20+CkNjOiBDaHVueWFuIFpoYW5nIDx6aGFuZy5seXJhQGdtYWlsLmNvbT4KQ2M6
IEphbiBLb3RhcyA8amFua0BjYWRlbmNlLmNvbT4KQ2M6IExpIFdlaSA8bGl3ZWkyMTNAaHVhd2Vp
LmNvbT4KQ2M6IFBldGVyIFdhbmcgPHBldGVyLndhbmdAbWVkaWF0ZWsuY29tPgpDYzogQ2hhb3Rp
YW4gSmluZyA8Y2hhb3RpYW4uamluZ0BtZWRpYXRlay5jb20+CkNjOiBCam9ybiBBbmRlcnNzb24g
PGFuZGVyc3NvbkBrZXJuZWwub3JnPgpDYzogWW9zaGloaXJvIFNoaW1vZGEgPHlvc2hpaGlyby5z
aGltb2RhLnVoQHJlbmVzYXMuY29tPgpDYzogU2hhd24gTGluIDxzaGF3bi5saW5Acm9jay1jaGlw
cy5jb20+CkNjOiBaaGUgV2FuZyA8emhlLndhbmcxQHVuaXNvYy5jb20+CkNjOiBBdnJpIEFsdG1h
biA8YXZyaS5hbHRtYW5Ac2FuZGlzay5jb20+CkNjOiBsaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZy
YWRlYWQub3JnCkNjOiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbmlAa2VybmVsLm9yZz4KQ2M6
IGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnCi0tLQogRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL3Vmcy9hbWQsdmVyc2FsMi11ZnMueWFtbCAgICAgICB8IDMgKysrCiBEb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL2NkbnMsdWZzaGMueWFtbCAgICAgICAg
ICAgIHwgMyArKysKIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvaGlzaWxp
Y29uLHVmcy55YW1sICAgICAgICAgfCAzICsrKwogRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2Jp
bmRpbmdzL3Vmcy9tZWRpYXRlayx1ZnMueWFtbCAgICAgICAgICB8IDMgKysrCiBEb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3Fjb20sdWZzLWNvbW1vbi55YW1sICAgICAgIHwg
MyArKysKIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvcmVuZXNhcyx1ZnMu
eWFtbCAgICAgICAgICAgfCAzICsrKwogRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L3Vmcy9yb2NrY2hpcCxyazM1NzYtdWZzaGMueWFtbCB8IDMgKysrCiBEb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvdWZzL3NhbXN1bmcsZXh5bm9zLXVmcy55YW1sICAgIHwgMyArKysK
IERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvc25wcyx0Yy1kd2MtZzIxMC55
YW1sICAgICAgfCAzICsrKwogRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9z
cHJkLHVtczk2MjAtdWZzLnlhbWwgICAgICB8IDMgKysrCiBEb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvdWZzL3Vmcy1jb21tb24ueWFtbCAgICAgICAgICAgIHwgNiArKysrKy0KIDEx
IGZpbGVzIGNoYW5nZWQsIDM1IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1n
aXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL2FtZCx2ZXJzYWwyLXVm
cy55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9hbWQsdmVyc2Fs
Mi11ZnMueWFtbAppbmRleCA2NTVjZDdmYTI4N2EuLjE5NGNjNDdkN2U3YiAxMDA2NDQKLS0tIGEv
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9hbWQsdmVyc2FsMi11ZnMueWFt
bAorKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL2FtZCx2ZXJzYWwy
LXVmcy55YW1sCkBAIC0zMSw2ICszMSw5IEBAIHByb3BlcnRpZXM6CiAgICAgICAtIGNvbnN0OiBj
b3JlCiAgICAgICAtIGNvbnN0OiByZWYKIAorICBpbnRlcnJ1cHRzOgorICAgIG1heEl0ZW1zOiAx
CisKICAgcG93ZXItZG9tYWluczoKICAgICBtYXhJdGVtczogMQogCmRpZmYgLS1naXQgYS9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL2NkbnMsdWZzaGMueWFtbCBiL0RvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvY2Rucyx1ZnNoYy55YW1sCmluZGV4IDgz
NWUxNzI2OWQyZC4uZGY0NmIxMDljODdhIDEwMDY0NAotLS0gYS9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvdWZzL2NkbnMsdWZzaGMueWFtbAorKysgYi9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvdWZzL2NkbnMsdWZzaGMueWFtbApAQCAtNDMsNiArNDMsOSBAQCBw
cm9wZXJ0aWVzOgogICAgICAgLSBjb25zdDogcGh5X2NsawogICAgICAgLSBjb25zdDogcmVmX2Ns
awogCisgIGludGVycnVwdHM6CisgICAgbWF4SXRlbXM6IDEKKwogICBwb3dlci1kb21haW5zOgog
ICAgIG1heEl0ZW1zOiAxCiAKZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy91ZnMvaGlzaWxpY29uLHVmcy55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3Vmcy9oaXNpbGljb24sdWZzLnlhbWwKaW5kZXggNDQzMmJmYTBjYmM3Li43N2Q3
MTAzNTRiYjkgMTAwNjQ0Ci0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91
ZnMvaGlzaWxpY29uLHVmcy55YW1sCisrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy91ZnMvaGlzaWxpY29uLHVmcy55YW1sCkBAIC00OCw2ICs0OCw5IEBAIHByb3BlcnRpZXM6
CiAgICAgICAtIGRlc2NyaXB0aW9uOiBVRlMgcmVnaXN0ZXIgYWRkcmVzcyBzcGFjZQogICAgICAg
LSBkZXNjcmlwdGlvbjogVUZTIFNZUyBDVFJMIHJlZ2lzdGVyIGFkZHJlc3Mgc3BhY2UKIAorICBp
bnRlcnJ1cHRzOgorICAgIG1heEl0ZW1zOiAxCisKICAgcmVzZXRzOgogICAgIG1heEl0ZW1zOiAx
CiAKZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvbWVk
aWF0ZWssdWZzLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL21l
ZGlhdGVrLHVmcy55YW1sCmluZGV4IDE1YzM0N2Y1ZTY2MC4uNWM3ZDg5YmJkYjA1IDEwMDY0NAot
LS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL21lZGlhdGVrLHVmcy55
YW1sCisrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvbWVkaWF0ZWss
dWZzLnlhbWwKQEAgLTMxLDYgKzMxLDkgQEAgcHJvcGVydGllczoKICAgcmVnOgogICAgIG1heEl0
ZW1zOiAxCiAKKyAgaW50ZXJydXB0czoKKyAgICBtYXhJdGVtczogMQorCiAgIHZjYy1zdXBwbHk6
IHRydWUKIAogICBtZWRpYXRlayx1ZnMtZGlzYWJsZS1tY3E6CmRpZmYgLS1naXQgYS9Eb2N1bWVu
dGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3Fjb20sdWZzLWNvbW1vbi55YW1sIGIvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9xY29tLHVmcy1jb21tb24ueWFtbApp
bmRleCA5NjJkZmZjZDI4YjQuLjE4YmM2ODY3YjlmNyAxMDA2NDQKLS0tIGEvRG9jdW1lbnRhdGlv
bi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9xY29tLHVmcy1jb21tb24ueWFtbAorKysgYi9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3Fjb20sdWZzLWNvbW1vbi55YW1sCkBA
IC0yOSw2ICsyOSw5IEBAIHByb3BlcnRpZXM6CiAgICAgICAtIGNvbnN0OiB1ZnMtZGRyCiAgICAg
ICAtIGNvbnN0OiBjcHUtdWZzCiAKKyAgaW50ZXJydXB0czoKKyAgICBtYXhJdGVtczogMQorCiAg
IGlvbW11czoKICAgICBtaW5JdGVtczogMQogICAgIG1heEl0ZW1zOiAyCmRpZmYgLS1naXQgYS9E
b2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3JlbmVzYXMsdWZzLnlhbWwgYi9E
b2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3JlbmVzYXMsdWZzLnlhbWwKaW5k
ZXggYWMxMWFjN2QxZDEyLi5lNDZlNWQwOGVjMWEgMTAwNjQ0Ci0tLSBhL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvcmVuZXNhcyx1ZnMueWFtbAorKysgYi9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3JlbmVzYXMsdWZzLnlhbWwKQEAgLTI3LDYgKzI3
LDkgQEAgcHJvcGVydGllczoKICAgICAgIC0gY29uc3Q6IGZjawogICAgICAgLSBjb25zdDogcmVm
X2NsawogCisgIGludGVycnVwdHM6CisgICAgbWF4SXRlbXM6IDEKKwogICBwb3dlci1kb21haW5z
OgogICAgIG1heEl0ZW1zOiAxCiAKZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy91ZnMvcm9ja2NoaXAscmszNTc2LXVmc2hjLnlhbWwgYi9Eb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3JvY2tjaGlwLHJrMzU3Ni11ZnNoYy55YW1sCmluZGV4
IGU3MzgxNTNhMzA5Yy4uNDY5NzgxYjVlMjliIDEwMDY0NAotLS0gYS9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvdWZzL3JvY2tjaGlwLHJrMzU3Ni11ZnNoYy55YW1sCisrKyBiL0Rv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvcm9ja2NoaXAscmszNTc2LXVmc2hj
LnlhbWwKQEAgLTM3LDYgKzM3LDkgQEAgcHJvcGVydGllczoKICAgICAgIC0gY29uc3Q6IHBjbGtf
bXBoeQogICAgICAgLSBjb25zdDogcmVmX291dAogCisgIGludGVycnVwdHM6CisgICAgbWF4SXRl
bXM6IDEKKwogICBwb3dlci1kb21haW5zOgogICAgIG1heEl0ZW1zOiAxCiAKZGlmZiAtLWdpdCBh
L0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvc2Ftc3VuZyxleHlub3MtdWZz
LnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3NhbXN1bmcsZXh5
bm9zLXVmcy55YW1sCmluZGV4IDcxMGNlNDkzZjNiNi4uMzhhZjhiMzRjNjc2IDEwMDY0NAotLS0g
YS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3NhbXN1bmcsZXh5bm9zLXVm
cy55YW1sCisrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvc2Ftc3Vu
ZyxleHlub3MtdWZzLnlhbWwKQEAgLTU2LDYgKzU2LDkgQEAgcHJvcGVydGllczoKICAgICAgIC0g
Y29uc3Q6IHBjbGsKICAgICAgIC0gY29uc3Q6IHN5c3JlZwogCisgIGludGVycnVwdHM6CisgICAg
bWF4SXRlbXM6IDEKKwogICBwaHlzOgogICAgIG1heEl0ZW1zOiAxCiAKZGlmZiAtLWdpdCBhL0Rv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvc25wcyx0Yy1kd2MtZzIxMC55YW1s
IGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9zbnBzLHRjLWR3Yy1nMjEw
LnlhbWwKaW5kZXggNjcxYTcwZDk1MTM4Li41NjE5MTU0M2EyNmYgMTAwNjQ0Ci0tLSBhL0RvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvc25wcyx0Yy1kd2MtZzIxMC55YW1sCisr
KyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvc25wcyx0Yy1kd2MtZzIx
MC55YW1sCkBAIC0zNCw2ICszNCw5IEBAIHByb3BlcnRpZXM6CiAgIHJlZzoKICAgICBtYXhJdGVt
czogMQogCisgIGludGVycnVwdHM6CisgICAgbWF4SXRlbXM6IDEKKwogcmVxdWlyZWQ6CiAgIC0g
Y29tcGF0aWJsZQogICAtIHJlZwpkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3Vmcy9zcHJkLHVtczk2MjAtdWZzLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvdWZzL3NwcmQsdW1zOTYyMC11ZnMueWFtbAppbmRleCAzNmE4YWU3Nzk0
OWYuLjdjOGZlNzYzYzY1ZiAxMDA2NDQKLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2Jp
bmRpbmdzL3Vmcy9zcHJkLHVtczk2MjAtdWZzLnlhbWwKKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZp
Y2V0cmVlL2JpbmRpbmdzL3Vmcy9zcHJkLHVtczk2MjAtdWZzLnlhbWwKQEAgLTI4LDYgKzI4LDkg
QEAgcHJvcGVydGllczoKICAgICAgIC0gY29uc3Q6IGNmZ19lYgogICAgICAgLSBjb25zdDogY29y
ZQogCisgIGludGVycnVwdHM6CisgICAgbWF4SXRlbXM6IDEKKwogICByZXNldHM6CiAgICAgbWF4
SXRlbXM6IDIKIApkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L3Vmcy91ZnMtY29tbW9uLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mv
dWZzL3Vmcy1jb21tb24ueWFtbAppbmRleCBjYzMyZTExODlkNTAuLmM4NzEzNjQwZTg2ZSAxMDA2
NDQKLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy91ZnMtY29tbW9u
LnlhbWwKKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy91ZnMtY29t
bW9uLnlhbWwKQEAgLTQxLDcgKzQxLDExIEBAIHByb3BlcnRpZXM6CiAgICAgdHlwZTogb2JqZWN0
CiAKICAgaW50ZXJydXB0czoKLSAgICBtYXhJdGVtczogMQorICAgIGRlc2NyaXB0aW9uOgorICAg
ICAgTWFpbiBVRlNIQ0kgaW50ZXJydXB0IGxpbmUsIG9wdGlvbmFsbHkgZm9sbG93ZWQgYnkgcGVy
LXF1ZXVlIE1DUQorICAgICAgY29tcGxldGlvbiBpbnRlcnJ1cHRzLgorICAgIG1pbkl0ZW1zOiAx
CisgICAgbWF4SXRlbXM6IDMzCiAKICAgbGFuZXMtcGVyLWRpcmVjdGlvbjoKICAgICAkcmVmOiAv
c2NoZW1hcy90eXBlcy55YW1sIy9kZWZpbml0aW9ucy91aW50MzIKCi0tIAoyLjk4LjAucmMyLjMw
Ny5nMjQ0YjU2ZGJhOC1nb29nCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1yb2NrY2hpcAo=
