Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C28606A323
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ne9OA0nr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kNa20kOa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=un6OJGyDb7ShK/MzDLoGqBmWWwGdq3nG0urhYTV7quc=; b=ne9OA0nr00A7tmV+yy0A8fMcF6
	OCm0OPfy06KUsTeRvxZdLcgftWzFlInkpzIiJ2bYDKH8JRj2KsprLfKxXPpJv4TshinVGmQvDM21p
	9Nw24hH5wQJsayoa0BY537Y9Hrcaztz140G6KNoGvXEIarEPlyaDx1pSj/J0iwqZ2MSSj0KACb1eZ
	tIg1OseSVhQUu2Y+gAs+oOFp100mWEXJkDNJn5jJe/+o2cdLyIhqSZVQEftMCzXTB9CakmsDYs06X
	VGGu+8q6kaTSHTi4kyBY/lmbp5DpaDLEQuV6lLFF1WcK6Afs2hBfhduAXAPCpy9EByKZvL4KKKhs/
	IBlO6Ahg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzp-0000000H9Fc-1EhD;
	Sat, 26 Dec 2026 08:19:21 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzg-0000000H99V-48JN
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:15 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso6774340a12.1
        for <linux-rockchip@lists.infradead.org>; Sat, 26 Dec 2026 00:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273151; x=1798877951; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=;
        b=kNa20kOaH5BSm6raTa8n2CoYeWSC2EJpxNS4dBsIleUNv+gYZSZe3KloE4UG7MO/9N
         5MIXcEBN2PhgWAQZSCwcjWWndZLQanEAD+bO2xPUURLslV40YZ9Eax+tyuQfkx5qjIwb
         GjdFQjQ27ss/EAJk7jExv7qsB/feLs9kJ8k9EHf438r6dY4VKfghJwkeZJ8CA6llV7Hz
         NtUBgseRdmSIWUfVeyO1Pl8nTqVQ2FguFagizPFSJ6nv0ozk4XizqbbPWvWUa4m7EUoa
         OzfYVdpP7nYjHw8L6gTTY0tL+qtTtggskAZvEzlvmtMso8pDNEljGn4KztXflzlrpmxJ
         lxbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273151; x=1798877951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=;
        b=LpikbrNLMy1SBv/FmJCgMo9O5iu2UTQ+K+1Zz5P+aWYg1ky3jAdCo7irTz7msUqwFl
         7BLnxh5yxW2iTtLVQOQ8xX5jcjTcd2THs5ZM3jlellL57gGI9NPvtfUghj/pVFtVsO2G
         xDxzggeIq1kGrGieRuciqpLvUQFvLILrwsXZ1BICzaBQTZTRBCPz7SLO5SB16hW3anwj
         jOWyb47s9fmbJUBZ2YInFrxheG+M0TnDZ9pnGWQLdAoCQ/4Vg0CqZCsKwmWBfPblq6xn
         tg2/tm2GBxb7Y616vare0ospcuRW4vZmad9whNOF1x8ybTH3Cc1975ItYPxIKwpkHCkm
         lK8g==
X-Forwarded-Encrypted: i=1; AL+hErGVj2Bv7w32qHDn46Q1wbiOoCdmKmTo+Mxj7JhOBaG8rL227ASGb+DkaYk+4+2vNW4R24AphKVdK625uo2tyA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEZnDY1CcjDjHhho06+shtQgtOxlKc7hrkf/wKzumBYZkBPWFeb
	tUQpHqBNPHBCcZo9IiuprYBHwcYXN+CEypo9l+79lXz33yt2nP0YxNs9nxgepvJbGj4=
X-Gm-Gg: AZFdTZdGnC5+1gVzQlCMxL9sNH4i0YqV2ox8UTaagR6sZSQO6Gx2imhyk8ejghi8TUI
	Cd/fgwLfNT/BKPm28v4BybDeASh07LBykMFvfwIBqPrBYWuMUAKcyPM8Yat8EfKq10Fz2EL+K3/
	SrPyQyBY4MbooppYpVB+ixKbZIiwEubO5V2xcrfpH+Pf6NAq7IRAKgXLb+oQh5FjFaU+SDHWuuy
	Op7l8qjElE4+dQZZ2NAsOF6K8l0Wp3IiAkjvzOPoQZa6ZgPKdnZak0lix5YM/y8yWdsWZPf+w4e
	88oFVC7cFeK8TysUUGjqa8GnQiPWxJhRAGFhZZkAtkt8nqC4PrV2nZelxG05VoWlRtgUKC//rTo
	Fu1LrwikRHyBkSeh5PlpJc7oNqcrRT9MTkVINfxEZslg5I453iLOJfrc5aX0YybraBNUHfhN0j2
	IQfWoRVFhjOcOCiPptKOyBTgoASKksohKoqlf21ZycJ7mFh6eDEgzfqL2L07QixkY+OckYBZuLH
	DZBmukF0DLRcg6yyAHgMkBkgerV0NlCZtRcbbY8nlP78KnY9TdthhXW+mgig1Yy0yD5ScecF+gi
	N449nh3UnsqDemaPpLILENsh1ca5imwBTR6W2Bxidcv6C5tk+t8vOG8jAj6tu0Y+kVhoH9lAHHX
	Dq0aA1lW8U46d7deN7j2H1p4F0OAvnwA/fwwOs4c=
X-Received: by 2002:a05:6402:4056:10b0:6bd:73e8:e040 with SMTP id 4fb4d7f45d1cf-6d268092417mr6184997a12.20.1798273151034;
        Sat, 26 Dec 2026 00:19:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:10 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:18:59 +0000
Subject: [PATCH 01/15] scsi: ufs: dt-bindings: allow multiple interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261226-blazer-ufs-v1-1-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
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
X-CRM114-CacheID: sfid-20261226_001913_156308_6F1FB98B 
X-CRM114-Status: UNSURE (   9.85  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
YW5nZWQuCgpDYzogU2FpIEtyaXNobmEgUG90dGh1cmkgPHNhaS5rcmlzaG5hLnBvdHRodXJpQGFt
ZC5jb20+CkNjOiBBamF5IE5lZWxpIDxhamF5Lm5lZWxpQGFtZC5jb20+CkNjOiBIZWlrbyBTdHVl
Ym5lciA8aGVpa29Ac250ZWNoLmRlPgpDYzogT3Jzb24gWmhhaSA8b3Jzb256aGFpQGdtYWlsLmNv
bT4KQ2M6IEJhb2xpbiBXYW5nIDxiYW9saW4ud2FuZ0BsaW51eC5hbGliYWJhLmNvbT4KQ2M6IENo
dW55YW4gWmhhbmcgPHpoYW5nLmx5cmFAZ21haWwuY29tPgpDYzogSmFuIEtvdGFzIDxqYW5rQGNh
ZGVuY2UuY29tPgpDYzogTGkgV2VpIDxsaXdlaTIxM0BodWF3ZWkuY29tPgpDYzogUGV0ZXIgV2Fu
ZyA8cGV0ZXIud2FuZ0BtZWRpYXRlay5jb20+CkNjOiBDaGFvdGlhbiBKaW5nIDxjaGFvdGlhbi5q
aW5nQG1lZGlhdGVrLmNvbT4KQ2M6IEJqb3JuIEFuZGVyc3NvbiA8YW5kZXJzc29uQGtlcm5lbC5v
cmc+CkNjOiBZb3NoaWhpcm8gU2hpbW9kYSA8eW9zaGloaXJvLnNoaW1vZGEudWhAcmVuZXNhcy5j
b20+CkNjOiBTaGF3biBMaW4gPHNoYXduLmxpbkByb2NrLWNoaXBzLmNvbT4KQ2M6IFpoZSBXYW5n
IDx6aGUud2FuZzFAdW5pc29jLmNvbT4KQ2M6IEF2cmkgQWx0bWFuIDxhdnJpLmFsdG1hbkBzYW5k
aXNrLmNvbT4KQ2M6IGxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKQ2M6IE1hbml2
YW5uYW4gU2FkaGFzaXZhbSA8bWFuaUBrZXJuZWwub3JnPgpDYzogbGludXgtYXJtLW1zbUB2Z2Vy
Lmtlcm5lbC5vcmcKU2lnbmVkLW9mZi1ieTogQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtA
bGluYXJvLm9yZz4KLS0tCiBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL2Ft
ZCx2ZXJzYWwyLXVmcy55YW1sICAgICAgIHwgMyArKysKIERvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy91ZnMvY2Rucyx1ZnNoYy55YW1sICAgICAgICAgICAgfCAzICsrKwogRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9oaXNpbGljb24sdWZzLnlhbWwgICAgICAg
ICB8IDMgKysrCiBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL21lZGlhdGVr
LHVmcy55YW1sICAgICAgICAgIHwgMyArKysKIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy91ZnMvcWNvbSx1ZnMtY29tbW9uLnlhbWwgICAgICAgfCAzICsrKwogRG9jdW1lbnRhdGlv
bi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9yZW5lc2FzLHVmcy55YW1sICAgICAgICAgICB8IDMg
KysrCiBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3JvY2tjaGlwLHJrMzU3
Ni11ZnNoYy55YW1sIHwgMyArKysKIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91
ZnMvc2Ftc3VuZyxleHlub3MtdWZzLnlhbWwgICAgfCAzICsrKwogRG9jdW1lbnRhdGlvbi9kZXZp
Y2V0cmVlL2JpbmRpbmdzL3Vmcy9zbnBzLHRjLWR3Yy1nMjEwLnlhbWwgICAgICB8IDMgKysrCiBE
b2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3NwcmQsdW1zOTYyMC11ZnMueWFt
bCAgICAgIHwgMyArKysKIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvdWZz
LWNvbW1vbi55YW1sICAgICAgICAgICAgfCA2ICsrKysrLQogMTEgZmlsZXMgY2hhbmdlZCwgMzUg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvYW1kLHZlcnNhbDItdWZzLnlhbWwgYi9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL2FtZCx2ZXJzYWwyLXVmcy55YW1sCmluZGV4IDY1
NWNkN2ZhMjg3YS4uMTk0Y2M0N2Q3ZTdiIDEwMDY0NAotLS0gYS9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvdWZzL2FtZCx2ZXJzYWwyLXVmcy55YW1sCisrKyBiL0RvY3VtZW50YXRp
b24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvYW1kLHZlcnNhbDItdWZzLnlhbWwKQEAgLTMxLDYg
KzMxLDkgQEAgcHJvcGVydGllczoKICAgICAgIC0gY29uc3Q6IGNvcmUKICAgICAgIC0gY29uc3Q6
IHJlZgogCisgIGludGVycnVwdHM6CisgICAgbWF4SXRlbXM6IDEKKwogICBwb3dlci1kb21haW5z
OgogICAgIG1heEl0ZW1zOiAxCiAKZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy91ZnMvY2Rucyx1ZnNoYy55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3Vmcy9jZG5zLHVmc2hjLnlhbWwKaW5kZXggODM1ZTE3MjY5ZDJkLi5kZjQ2YjEw
OWM4N2EgMTAwNjQ0Ci0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMv
Y2Rucyx1ZnNoYy55YW1sCisrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91
ZnMvY2Rucyx1ZnNoYy55YW1sCkBAIC00Myw2ICs0Myw5IEBAIHByb3BlcnRpZXM6CiAgICAgICAt
IGNvbnN0OiBwaHlfY2xrCiAgICAgICAtIGNvbnN0OiByZWZfY2xrCiAKKyAgaW50ZXJydXB0czoK
KyAgICBtYXhJdGVtczogMQorCiAgIHBvd2VyLWRvbWFpbnM6CiAgICAgbWF4SXRlbXM6IDEKIApk
aWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9oaXNpbGlj
b24sdWZzLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL2hpc2ls
aWNvbix1ZnMueWFtbAppbmRleCA0NDMyYmZhMGNiYzcuLjc3ZDcxMDM1NGJiOSAxMDA2NDQKLS0t
IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9oaXNpbGljb24sdWZzLnlh
bWwKKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9oaXNpbGljb24s
dWZzLnlhbWwKQEAgLTQ4LDYgKzQ4LDkgQEAgcHJvcGVydGllczoKICAgICAgIC0gZGVzY3JpcHRp
b246IFVGUyByZWdpc3RlciBhZGRyZXNzIHNwYWNlCiAgICAgICAtIGRlc2NyaXB0aW9uOiBVRlMg
U1lTIENUUkwgcmVnaXN0ZXIgYWRkcmVzcyBzcGFjZQogCisgIGludGVycnVwdHM6CisgICAgbWF4
SXRlbXM6IDEKKwogICByZXNldHM6CiAgICAgbWF4SXRlbXM6IDEKIApkaWZmIC0tZ2l0IGEvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9tZWRpYXRlayx1ZnMueWFtbCBiL0Rv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvbWVkaWF0ZWssdWZzLnlhbWwKaW5k
ZXggMTVjMzQ3ZjVlNjYwLi41YzdkODliYmRiMDUgMTAwNjQ0Ci0tLSBhL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvbWVkaWF0ZWssdWZzLnlhbWwKKysrIGIvRG9jdW1lbnRh
dGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9tZWRpYXRlayx1ZnMueWFtbApAQCAtMzEsNiAr
MzEsOSBAQCBwcm9wZXJ0aWVzOgogICByZWc6CiAgICAgbWF4SXRlbXM6IDEKIAorICBpbnRlcnJ1
cHRzOgorICAgIG1heEl0ZW1zOiAxCisKICAgdmNjLXN1cHBseTogdHJ1ZQogCiAgIG1lZGlhdGVr
LHVmcy1kaXNhYmxlLW1jcToKZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy91ZnMvcWNvbSx1ZnMtY29tbW9uLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvdWZzL3Fjb20sdWZzLWNvbW1vbi55YW1sCmluZGV4IDk2MmRmZmNkMjhiNC4u
MThiYzY4NjdiOWY3IDEwMDY0NAotLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGlu
Z3MvdWZzL3Fjb20sdWZzLWNvbW1vbi55YW1sCisrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy91ZnMvcWNvbSx1ZnMtY29tbW9uLnlhbWwKQEAgLTI5LDYgKzI5LDkgQEAgcHJv
cGVydGllczoKICAgICAgIC0gY29uc3Q6IHVmcy1kZHIKICAgICAgIC0gY29uc3Q6IGNwdS11ZnMK
IAorICBpbnRlcnJ1cHRzOgorICAgIG1heEl0ZW1zOiAxCisKICAgaW9tbXVzOgogICAgIG1pbkl0
ZW1zOiAxCiAgICAgbWF4SXRlbXM6IDIKZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy91ZnMvcmVuZXNhcyx1ZnMueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy91ZnMvcmVuZXNhcyx1ZnMueWFtbAppbmRleCBhYzExYWM3ZDFkMTIuLmU0
NmU1ZDA4ZWMxYSAxMDA2NDQKLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L3Vmcy9yZW5lc2FzLHVmcy55YW1sCisrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy91ZnMvcmVuZXNhcyx1ZnMueWFtbApAQCAtMjcsNiArMjcsOSBAQCBwcm9wZXJ0aWVzOgog
ICAgICAgLSBjb25zdDogZmNrCiAgICAgICAtIGNvbnN0OiByZWZfY2xrCiAKKyAgaW50ZXJydXB0
czoKKyAgICBtYXhJdGVtczogMQorCiAgIHBvd2VyLWRvbWFpbnM6CiAgICAgbWF4SXRlbXM6IDEK
IApkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9yb2Nr
Y2hpcCxyazM1NzYtdWZzaGMueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5n
cy91ZnMvcm9ja2NoaXAscmszNTc2LXVmc2hjLnlhbWwKaW5kZXggZTczODE1M2EzMDljLi40Njk3
ODFiNWUyOWIgMTAwNjQ0Ci0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91
ZnMvcm9ja2NoaXAscmszNTc2LXVmc2hjLnlhbWwKKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL3Vmcy9yb2NrY2hpcCxyazM1NzYtdWZzaGMueWFtbApAQCAtMzcsNiArMzcs
OSBAQCBwcm9wZXJ0aWVzOgogICAgICAgLSBjb25zdDogcGNsa19tcGh5CiAgICAgICAtIGNvbnN0
OiByZWZfb3V0CiAKKyAgaW50ZXJydXB0czoKKyAgICBtYXhJdGVtczogMQorCiAgIHBvd2VyLWRv
bWFpbnM6CiAgICAgbWF4SXRlbXM6IDEKIApkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZp
Y2V0cmVlL2JpbmRpbmdzL3Vmcy9zYW1zdW5nLGV4eW5vcy11ZnMueWFtbCBiL0RvY3VtZW50YXRp
b24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvc2Ftc3VuZyxleHlub3MtdWZzLnlhbWwKaW5kZXgg
NzEwY2U0OTNmM2I2Li4zOGFmOGIzNGM2NzYgMTAwNjQ0Ci0tLSBhL0RvY3VtZW50YXRpb24vZGV2
aWNldHJlZS9iaW5kaW5ncy91ZnMvc2Ftc3VuZyxleHlub3MtdWZzLnlhbWwKKysrIGIvRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9zYW1zdW5nLGV4eW5vcy11ZnMueWFtbApA
QCAtNTYsNiArNTYsOSBAQCBwcm9wZXJ0aWVzOgogICAgICAgLSBjb25zdDogcGNsawogICAgICAg
LSBjb25zdDogc3lzcmVnCiAKKyAgaW50ZXJydXB0czoKKyAgICBtYXhJdGVtczogMQorCiAgIHBo
eXM6CiAgICAgbWF4SXRlbXM6IDEKIApkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL3Vmcy9zbnBzLHRjLWR3Yy1nMjEwLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvdWZzL3NucHMsdGMtZHdjLWcyMTAueWFtbAppbmRleCA2NzFhNzBk
OTUxMzguLjU2MTkxNTQzYTI2ZiAxMDA2NDQKLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3Vmcy9zbnBzLHRjLWR3Yy1nMjEwLnlhbWwKKysrIGIvRG9jdW1lbnRhdGlvbi9k
ZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9zbnBzLHRjLWR3Yy1nMjEwLnlhbWwKQEAgLTM0LDYgKzM0
LDkgQEAgcHJvcGVydGllczoKICAgcmVnOgogICAgIG1heEl0ZW1zOiAxCiAKKyAgaW50ZXJydXB0
czoKKyAgICBtYXhJdGVtczogMQorCiByZXF1aXJlZDoKICAgLSBjb21wYXRpYmxlCiAgIC0gcmVn
CmRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3NwcmQs
dW1zOTYyMC11ZnMueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMv
c3ByZCx1bXM5NjIwLXVmcy55YW1sCmluZGV4IDM2YThhZTc3OTQ5Zi4uN2M4ZmU3NjNjNjVmIDEw
MDY0NAotLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3NwcmQsdW1z
OTYyMC11ZnMueWFtbAorKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZz
L3NwcmQsdW1zOTYyMC11ZnMueWFtbApAQCAtMjgsNiArMjgsOSBAQCBwcm9wZXJ0aWVzOgogICAg
ICAgLSBjb25zdDogY2ZnX2ViCiAgICAgICAtIGNvbnN0OiBjb3JlCiAKKyAgaW50ZXJydXB0czoK
KyAgICBtYXhJdGVtczogMQorCiAgIHJlc2V0czoKICAgICBtYXhJdGVtczogMgogCmRpZmYgLS1n
aXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3Vmcy1jb21tb24ueWFt
bCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvdWZzLWNvbW1vbi55YW1s
CmluZGV4IGNjMzJlMTE4OWQ1MC4uYzg3MTM2NDBlODZlIDEwMDY0NAotLS0gYS9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3Vmcy1jb21tb24ueWFtbAorKysgYi9Eb2N1bWVu
dGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3Vmcy1jb21tb24ueWFtbApAQCAtNDEsNyAr
NDEsMTEgQEAgcHJvcGVydGllczoKICAgICB0eXBlOiBvYmplY3QKIAogICBpbnRlcnJ1cHRzOgot
ICAgIG1heEl0ZW1zOiAxCisgICAgZGVzY3JpcHRpb246CisgICAgICBNYWluIFVGU0hDSSBpbnRl
cnJ1cHQgbGluZSwgb3B0aW9uYWxseSBmb2xsb3dlZCBieSBwZXItcXVldWUgTUNRCisgICAgICBj
b21wbGV0aW9uIGludGVycnVwdHMuCisgICAgbWluSXRlbXM6IDEKKyAgICBtYXhJdGVtczogMzMK
IAogICBsYW5lcy1wZXItZGlyZWN0aW9uOgogICAgICRyZWY6IC9zY2hlbWFzL3R5cGVzLnlhbWwj
L2RlZmluaXRpb25zL3VpbnQzMgoKLS0gCjIuOTguMC5yYzIuMzA3LmcyNDRiNTZkYmE4LWdvb2cK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1y
b2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlw
Cg==
