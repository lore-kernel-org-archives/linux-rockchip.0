Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D29A606A31F
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PoeZKkbb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T3itsZZH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=06RHdv+fqWax0VyqJa2AckIOGQngdAoQNtdyskjcJgE=; b=PoeZKkbbsw8SGqBXK2fxRQtE8Y
	iatoPgXEhpeF4lh1vYEBOM9RpRd1Oy1k6ZtYMWZplVNsc6Oj1G6Oq8w77gXtGNSSOqIK/g5ZtNbJ8
	rKoZGNzbLytgV9oWo2xhzTLwLEnmGI6P3i4O70cfJVLqwkZaUU600nnJ8kicXKJ7+Wr+5ym5tMkVU
	1LoJrZaN2m41KlY73bB8b2hhVc5OgGh8Din+MA5QCfs8Vp7XQfRrqoiGt7BNciM34X0KQmiQWDZhc
	77wzMDqMhzeUOPLPZHuwFOJ+dweIEF6cTbV7fF+k5pVB4TXeC9+PGuWi0lC3CS8e7vUVgDc8MuY4I
	1gvZ+gSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzk-0000000H9C5-37pW;
	Sat, 26 Dec 2026 08:19:16 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzg-0000000H99R-47aK
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:14 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so4972652a12.2
        for <linux-rockchip@lists.infradead.org>; Sat, 26 Dec 2026 00:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273150; x=1798877950; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=;
        b=T3itsZZHBJ89PsZ39REpo16dB4VN3KwFh+j/AHqh0ty6Yf/BLc8iQYSA8QKEu/9Mz1
         nthJWCTwOIe/F2Nk3fWG5n8zPfu0KMlc1FlW7s6eh5wgKEswikFObxNRRdATxvLJEYR9
         XP7ktPspPAmomDWUMBJ7cLMQYpgIPe3AOBtZjnAuvpibkv84PZ1Ci5mOTuLolaW52Bt/
         c1acyKuTD2O/aMw4brJkSgeppVdLXnRjLAJrVXQZGXDymc/f1+kJu3U4T2pMnvrWamuq
         oBGOy7AQ0piEqRIr4Bo/FMNb6oacYNefh/PSkdtyzhJzWXLea2xnDNHA1swz2IFyz/H1
         RAlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273150; x=1798877950;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=;
        b=Q9PWFIbRjAjTmLMT8fGrRVcHm+mhtg71159MOuKrm6GoonjkQoR00ZgCrgSLD8jZP0
         oYFykH+cZOC/MsSN5gu/Jf0MckC1YGrr1JlYTFprJEq8aX2Bee2EjZf+MhIEvWgjoZyy
         4ZeeqnVkFllmh3y0tu4IAcsqj+LLsrQArGQv6gepeleuOY1WOukMZtWW4faoSiVpOV2D
         njJEYXygntw2cSN2mM5JDb89wPq5ugK2tacad3wCw3VxXvzCCsB8ZuLe7iXwY4ohhoyA
         Oo4u2keMq/hgEzJgcMSd2mu3P9Fg5mTQgbGKjaacAhVOz3QYURzBgNce4mM6RG6IJKAN
         tS8A==
X-Forwarded-Encrypted: i=1; AL+hErGrO7wmkAeeHk3Uu6nCTWFBdkFRPj6OlzPGZ1y6+BdOuIQ2wq/lmOuHaLJtnQSEC7KgkBLaX9QQA+sx/Ch7Hw==@lists.infradead.org
X-Gm-Message-State: AB4q+uE30t3Oz9raJ5eV4/kjCQ2/udiImsCUgv1hIHIuIt0XvMycL/vh
	h93oYUW2nMiHx8GGKGxyPbmCfPbNyIVmHbB4U0QXDvR52PYwEwiRVI1T8Ah1I1MeFds=
X-Gm-Gg: AZFdTZec266ngMH5NJJ874THrMOX9zFVVT5XicEEVpNq7eGZkagsolqwnDGhwY/a4kr
	ZnLBApFUNG3trAMSZy5V1RgHJ+GtE1xNbz8XlCplH6vwQTN7geoIRqP5wQnugweYHqgwtkbB8Sp
	xFB+BsLkBiNrFs7klaCEgjZpRX4qwDK6V0KM7cfFPxyAsCRd/W2piMT9d8Kvo+VBms938GmT/Ms
	7TzlPCKdrSU+hTYOA1yw/IKNzbHHArblFzcmgJVeZ2EoLKLc3nD9huX9NaKYL8EUetzXQbgKZzf
	FrjXlFO1csU4FOGsAxnqUVktl9XCt50glbhKB0+nUgSuBss3lUW+7JwG044OxsUoHeDyZzS9W/D
	G61jVJfkOl4M73Uxwn8wXI5dN7lXo9c3V+u0z01wS4wVYXsizMoV9iZxLcmO3jK3hYXWDKl876Z
	7knmdDSFuBcgKGhqw9+Sjoye/mYwCBgnW592iKIabvU2LRtf9qAiSbbS4AMC8Qqv/ezjd6T1Ojj
	7lX605OObwM90xB1bpvY05Mqmn5EmwAdB1+UtmNqW/nDHWW70E1CFuYzX2M/30D64IlAGdpp85x
	SXehFbtzG14fegO9aKTSrrbTdPwkKK8ktNImSrS3P9avYzMraqsUaIJ05Dt6maF13Bnk+jb3twT
	3Kag95rWY1Pdbx4sJwztkRI3q2MFerR9hpad0OYqh
X-Received: by 2002:a05:6402:1d49:b0:6d2:5ae6:fad2 with SMTP id 4fb4d7f45d1cf-6d300745bd1mr6848786a12.35.1798273149240;
        Sat, 26 Dec 2026 00:19:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 00/15] scsi: ufs: add Tensor G5 (Laguna) UFS support
Date: Sat, 26 Dec 2026 08:18:58 +0000
Message-Id: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAHN4L2sC/02OSwqDMBBArxJm3UB+GutViot8Jm2gapuolIp3b
 zCbbgbewLx5O2RMETP0ZIeEW8xxngrwCwH3MNMdafSFQTDR8jKofZovJrqGTJ0I0knJuJcCysE
 rYYifU3YbKid8r8W51CVYk5G6eRzj0hOthHWNDdxx4ZUzXetRetWE4lRad1xK4X2j4L+lJ7VES
 GpVrZgT0vMvvaqgGGrPWdD9xmE4jh/uU54s4QAAAA==
X-Change-ID: 20261202-blazer-ufs-c2f3c3301d32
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
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001913_125916_31092CA7 
X-CRM114-Status: UNSURE (   9.01  )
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

QWRkIERUIGJpbmRpbmdzLCBVRlMgY29yZSBxdWlya3MgYW5kIE1DUSBoZWxwZXJzLCBhbmQgYSBE
ZXNpZ25XYXJlIFVGUwpnbHVlIGRyaXZlciBmb3IgdGhlIFVGUyA0LjAgaG9zdCBjb250cm9sbGVy
IG9uIEdvb2dsZSBUZW5zb3IgRzUgKExhZ3VuYQovIFBpeGVsIDEwIGZhbWlseSkuCgpPdmVydmll
dzoKLSBQYXRjaGVzIDEtMjogZXh0ZW5kIHVmcy1jb21tb24ueWFtbCBmb3IgcGVyLXF1ZXVlIGlu
dGVycnVwdHMgYW5kIGFkZAogIHRoZSBnb29nbGUsbGdhLXVmcyBiaW5kaW5nLgotIFBhdGNoIDM6
IGZpeCBVRlNIQ0RfUVVJUktfTUNRX0JST0tFTl9JTlRSIHRvIGFsc28gbWFzayBJQUdFUyBvbiB0
aGUKICBtYWluIGludGVycnVwdCBsaW5lLgotIFBhdGNoZXMgNC05OiBleHBvcnQgTUNRIElBRyBo
ZWxwZXJzLCB3aWRlbiBoYmEtPnF1aXJrcyB0byA2NCBiaXRzLCBhZGQKICBxdWlya3MgZm9yIElJ
RD0xLCBBSDgvRE1FIHNlcmlhbGl6YXRpb24sIGFuZCBBSDgvU1EtYWJvcnQsIGFuZCBhZGQgYW4K
ICBtY3Ffc2V0X2lycV9zdGF0ZSgpIHZhcmlhbnQgb3AgZm9yIGhvc3QtbWFuYWdlZCBNQ1EgSVJR
IHRlYXJkb3duLgotIFBhdGNoIDEwOiBleHBvcnQgYW5kIHBhcmFtZXRlcml6ZSB1ZnNoY2RfZHdj
X2Nvbm5lY3Rpb25fc2V0dXAoKS4KLSBQYXRjaGVzIDExLTE1OiBhZGQgdGhlIHVmcy1kd2MtZ29v
Z2xlIGdsdWUgZHJpdmVyLCBBdXRvLUhpYmVybjgsCiAgcnVudGltZSBQTSwgMTYgcGVyLXF1ZXVl
IHdpcmVkIE1DUSBJQUcgaW50ZXJydXB0cywgYW5kIEFIOCBjb250cm9sbGVyCiAgcG93ZXIgZ2F0
aW5nICh3aXRoIE0tUEhZIHBvd2VyIGdhdGluZyBsZWZ0IGRpc2FibGVkKS4KClRoZSBjb21wYW5p
b24gYXJtNjQgRFRTIHBhdGNoZXMgKGxnYS5kdHNpIGFuZCBsZ2EtcGl4ZWwtY29tbW9uLmR0c2kp
IGFyZQpzcGxpdCBpbnRvIGEgc2VwYXJhdGUgc2VyaWVzIGJlY2F1c2UgdGhleSBkZXBlbmQgb24g
dW5zdWJtaXR0ZWQgVGVuc29yCkc1IHBsYXRmb3JtIHBhdGNoZXMgKHBvd2VyIGRvbWFpbnMsIGNs
b2NrcywgaW50ZXJydXB0IGFnZ3JlZ2F0b3JzLApwaW5jdHJsLCBhbmQgUE1JQykuCgpQcmVyZXF1
aXNpdGVzOgotICJzY3NpOiB1ZnM6IGNvcmU6IGZpeCBmb3VyIGNvbmN1cnJlbmN5LCBjbG9jaywg
YW5kIE1DUSBhYm9ydCBidWdzIgogIGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MTIyNi1i
NC11ZnMtY29yZS1maXhlcy12MS0wLTQ4OWM1OTUxOWExZUBsaW5hcm8ub3JnCiAgKGNoYW5nZS1p
ZDogMjAyNjEyMjMtYjQtdWZzLWNvcmUtZml4ZXMtOTRmNDBlN2QxMGY3OnYxKS4gVGhpcyBzZXJp
ZXMKICBpcyBzdGFja2VkIG9uIGl0IHRvIGF2b2lkIG1lcmdlIGNvbmZsaWN0cyBpbgogIHVmc2hj
ZF9kaXNwYXRjaF91aWNfY21kKCkgYW5kIHVmc2hjZF9tY3Ffc3FlX3NlYXJjaCgpIGFuZCBiZWNh
dXNlCiAgUGF0Y2ggNiAoVUZTSENEX1FVSVJLX1NFVF9JSURfVE9fT05FKSBidWlsZHMgb24gYW5k
IGZ1bmN0aW9uYWxseQogIG5lZWRzIFBhdGNoIDQgKGxyYnAtPmlpZCBpbiBSRUdfU1FDVEkpIG9u
IHRoZSBhYm9ydCBwYXRoLgoKVGVzdGluZzoKLSBCb290LXRlc3RlZCBvbiBQaXhlbCAxMCAoRnJh
bmtlbCkgYW5kIFBpeGVsIDEwIFBybyAoQmxhemVyKSB3aXRoIHRoZQogIGNvbXBhbmlvbiBEVFMg
cGF0Y2hlcy4KLSBWZXJpZmllZCB3aXRoIGNoZWNrcGF0Y2gucGwgLS1zdHJpY3QsIFc9MSBidWls
ZHMsIEM9MiBzcGFyc2UsIGFuZAogIGR0X2JpbmRpbmdfY2hlY2suCgpTaWduZWQtb2ZmLWJ5OiBB
bmRyw6kgRHJhc3ppayA8YW5kcmUuZHJhc3ppa0BsaW5hcm8ub3JnPgotLS0KQW5kcsOpIERyYXN6
aWsgKDE1KToKICAgICAgc2NzaTogdWZzOiBkdC1iaW5kaW5nczogYWxsb3cgbXVsdGlwbGUgaW50
ZXJydXB0cwogICAgICBzY3NpOiB1ZnM6IGR0LWJpbmRpbmdzOiBhZGQgZ29vZ2xlLGxnYS11ZnMK
ICAgICAgc2NzaTogdWZzOiBjb3JlOiBtYXNrIE1DUSBJQUcgaW50ZXJydXB0IHdpdGggcXVpcmsK
ICAgICAgc2NzaTogdWZzOiBjb3JlOiBleHBvcnQgTUNRIElBRyByZWdpc3RlciBoZWxwZXJzCiAg
ICAgIHNjc2k6IHVmczogY29yZTogYWxsb3cgbW9yZSBob3N0IHF1aXJrcwogICAgICBzY3NpOiB1
ZnM6IGNvcmU6IGFkZCBVRlNIQ0RfUVVJUktfU0VUX0lJRF9UT19PTkUKICAgICAgc2NzaTogdWZz
OiBjb3JlOiBhZGQgVUZTSENEX1FVSVJLX0FIOF9CUkVBS1NfRE1FCiAgICAgIHNjc2k6IHVmczog
Y29yZTogYWRkIFVGU0hDRF9RVUlSS19BSDhfQlJFQUtTX1NRX0FCT1JUCiAgICAgIHNjc2k6IHVm
czogY29yZTogYWRkIG1jcV9zZXRfaXJxX3N0YXRlIHZhcmlhbnQgb3AKICAgICAgc2NzaTogdWZz
OiBkd2M6IGV4cG9ydCBDUG9ydCBjb25uZWN0aW9uIHNldHVwCiAgICAgIHNjc2k6IHVmczogZHdj
LWdvb2dsZTogYWRkIFRlbnNvciBHNSBnbHVlIGRyaXZlcgogICAgICBzY3NpOiB1ZnM6IGR3Yy1n
b29nbGU6IGVuYWJsZSBBdXRvLUhpYmVybjgKICAgICAgc2NzaTogdWZzOiBkd2MtZ29vZ2xlOiBl
bmFibGUgcnVudGltZSBQTQogICAgICBzY3NpOiB1ZnM6IGR3Yy1nb29nbGU6IGVuYWJsZSBwZXIt
cXVldWUgTUNRIElSUXMKICAgICAgc2NzaTogdWZzOiBkd2MtZ29vZ2xlOiBlbmFibGUgQUg4IGNv
bnRyb2xsZXIgcG93ZXIgZ2F0aW5nCgogLi4uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL2FtZCx2
ZXJzYWwyLXVmcy55YW1sICAgfCAgIDMgKwogLi4uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL2Nk
bnMsdWZzaGMueWFtbCAgICAgICAgfCAgIDMgKwogLi4uL2RldmljZXRyZWUvYmluZGluZ3MvdWZz
L2dvb2dsZSxsZ2EtdWZzLnlhbWwgICAgfCAxODEgKysrKwogLi4uL2RldmljZXRyZWUvYmluZGlu
Z3MvdWZzL2hpc2lsaWNvbix1ZnMueWFtbCAgICAgfCAgIDMgKwogLi4uL2RldmljZXRyZWUvYmlu
ZGluZ3MvdWZzL21lZGlhdGVrLHVmcy55YW1sICAgICAgfCAgIDMgKwogLi4uL2RldmljZXRyZWUv
YmluZGluZ3MvdWZzL3Fjb20sdWZzLWNvbW1vbi55YW1sICAgfCAgIDMgKwogLi4uL2RldmljZXRy
ZWUvYmluZGluZ3MvdWZzL3JlbmVzYXMsdWZzLnlhbWwgICAgICAgfCAgIDMgKwogLi4uL2JpbmRp
bmdzL3Vmcy9yb2NrY2hpcCxyazM1NzYtdWZzaGMueWFtbCAgICAgICAgfCAgIDMgKwogLi4uL2Jp
bmRpbmdzL3Vmcy9zYW1zdW5nLGV4eW5vcy11ZnMueWFtbCAgICAgICAgICAgfCAgIDMgKwogLi4u
L2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3NucHMsdGMtZHdjLWcyMTAueWFtbCAgfCAgIDMgKwog
Li4uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3NwcmQsdW1zOTYyMC11ZnMueWFtbCAgfCAgIDMg
KwogLi4uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3Vmcy1jb21tb24ueWFtbCAgICAgICAgfCAg
IDYgKy0KIE1BSU5UQUlORVJTICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IHwgICAyICsKIGRyaXZlcnMvdWZzL2NvcmUvdWZzLW1jcS5jICAgICAgICAgICAgICAgICAgICAg
ICAgIHwgIDgzICstCiBkcml2ZXJzL3Vmcy9jb3JlL3Vmc2hjZC1wcml2LmggICAgICAgICAgICAg
ICAgICAgICB8ICAxNCArLQogZHJpdmVycy91ZnMvY29yZS91ZnNoY2QuYyAgICAgICAgICAgICAg
ICAgICAgICAgICAgfCAgOTQgKystCiBkcml2ZXJzL3Vmcy9ob3N0L0tjb25maWcgICAgICAgICAg
ICAgICAgICAgICAgICAgICB8ICAxMiArCiBkcml2ZXJzL3Vmcy9ob3N0L01ha2VmaWxlICAgICAg
ICAgICAgICAgICAgICAgICAgICB8ICAgMSArCiBkcml2ZXJzL3Vmcy9ob3N0L3Vmcy1kd2MtZ29v
Z2xlLmMgICAgICAgICAgICAgICAgICB8IDkxNiArKysrKysrKysrKysrKysrKysrKysKIGRyaXZl
cnMvdWZzL2hvc3QvdWZzLWV4eW5vcy5oICAgICAgICAgICAgICAgICAgICAgIHwgICAyICstCiBk
cml2ZXJzL3Vmcy9ob3N0L3Vmcy1xY29tLmggICAgICAgICAgICAgICAgICAgICAgICB8ICAgMiAr
LQogZHJpdmVycy91ZnMvaG9zdC91ZnNoY2QtZHdjLmMgICAgICAgICAgICAgICAgICAgICAgfCAg
NTQgKy0KIGRyaXZlcnMvdWZzL2hvc3QvdWZzaGNkLWR3Yy5oICAgICAgICAgICAgICAgICAgICAg
IHwgICAxICsKIGRyaXZlcnMvdWZzL2hvc3QvdWZzaGNpLWR3Yy5oICAgICAgICAgICAgICAgICAg
ICAgIHwgICA1ICsKIGluY2x1ZGUvdWZzL3Vmc2hjZC5oICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHwgMTEyICsrLQogaW5jbHVkZS91ZnMvdWZzaGNpLmggICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgfCAgIDYgKwogMjYgZmlsZXMgY2hhbmdlZCwgMTQzNCBpbnNlcnRpb25zKCsp
LCA4NyBkZWxldGlvbnMoLSkKLS0tCmJhc2UtY29tbWl0OiA3NDJiYzViZjFjMTJkNGNhODZkZTNk
NDVmYzMzNDc3ODEzMzJkZDU0CmNoYW5nZS1pZDogMjAyNjEyMDItYmxhemVyLXVmcy1jMmYzYzMz
MDFkMzIKcHJlcmVxdWlzaXRlLWNoYW5nZS1pZDogMjAyNjEyMjMtYjQtdWZzLWNvcmUtZml4ZXMt
OTRmNDBlN2QxMGY3OnYxCnByZXJlcXVpc2l0ZS1wYXRjaC1pZDogZWY2ZmU0NzUzZDFiMmZhMzUw
NGQxZmY1ZTI1NDk3YjEzMWM4OTk4NwpwcmVyZXF1aXNpdGUtcGF0Y2gtaWQ6IGNhZDUwYmUxYjUy
NGU1YjZmNWMzYzE5ODUyOWRhMDNlNzZkMDUyMmQKcHJlcmVxdWlzaXRlLXBhdGNoLWlkOiA0MGRh
MDU1N2FkODM4MDI2MjFhNDhiOWVjZjY4M2Y2MTI5ZGY0NTJhCnByZXJlcXVpc2l0ZS1wYXRjaC1p
ZDogNGUwZGI4YjdkNmFjYmM5YzlkNTBjYjM2ODJkMmIyMjZmM2MyMzY1NwoKQmVzdCByZWdhcmRz
LAotLSAgCkFuZHLDqSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+CgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAg
bWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
