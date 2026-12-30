Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93B5606A684
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 10:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kLN2/MZG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bOOC+lfL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cVdpvomr8Gbwl1dqQPaVnyLnj0/fJ9qBLc/tiaqIcuY=; b=kLN2/MZG8HFGzHw5Qvqi3XMPhg
	1Yxq01EjoGSx6wyRnk40P+1c8dxl50jCa9xn9sqeN9Z0p0YT4dRNTZMyrSdi9LLZGREvX7HY2nwg3
	OW9iCHfvOKaBjyogLG3LVJUTvojQuRy5UNhBfKFLEpKErd138Rjp/f8AK5iF4HaG44aL8WWANRZC+
	mQg5DsitS9PrpwzQASK6O5a3jHLqLHh4XdTORgPPhMZ87omE2ObYuzf7WJQRqzUlynaQZuxtXiud8
	4Pm8RvwuGXqd/mjPnY2kOHyZ5QCz0ZEmI7mZx9jvUt1B/zVPEl8cmSD1gazfEPVrc0Iog9pL8gfay
	35nHpoog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9N-00000005QoG-0vfi;
	Wed, 30 Dec 2026 10:43:21 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9J-00000005QkZ-1H11
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 10:43:19 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so408098166b.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 02:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627395; x=1799232195; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9xWOjMNUsAUZFUge0jSdqMEX1lM3gK7cm/wf2s2M+00=;
        b=bOOC+lfLKbPJ8Og+TSc6LVaCfgtvSMeVWXWAlTZHmgJobYy44s+CRoKaVoK26jsQpE
         HhKn9oSDPpFs6Kd3O+QKXH4E0Nj0GCCmdwdeH6C5kQ44ulKnuF2NFCs2wSv4Tn+cLllX
         l43PhHmpFxtSD5kT8GJFqIDy5Drs/6zbB9txdM4ZGiAsO5YuHUKHOE7DUL+0Gvu+oX9A
         hvgoF06J21VSvi2pqey4eelLXlUcDy/9aglZKgev6Vk9OivNvMkr45gAJGfqBKQrxpXy
         QllgQO6mneKFqQJBPqmuQAcJfHLhntDj4PlTISomFCVGmyIEwc/LqMmLvRmq0tlUGwls
         9+bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627395; x=1799232195;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9xWOjMNUsAUZFUge0jSdqMEX1lM3gK7cm/wf2s2M+00=;
        b=q9aKU+HAonIYftg5Sh+WxHonA9C1KHHMyJKrR7ZmWabJ6QhYJ8Afrgi7MWn0HA0dtG
         4ULw4JrliaRg/5vd+2MtB+2Grt86MLOMtRL3HpEwmCfVv99Zm5ZesH52Mn3NMm07hBZo
         ltYXkWVqAixqFjcmHlQgdvmVHAoP5kyCJNyl3ViOrWkcY8iKPndu61gQxjZ2J+wotg3/
         8xWPpB7J4cbUNz5BOqahfqy44eF0w790KnH3XQlvEXe/zKVfOhnSxVIhEQCPU8LB+LF8
         iMtoDhQCRulSx8sKxyWF/0xZMcjO5Sg2+W6/W46PYMsYXGRZFgGwplSGYsN/73PDsdKN
         KQcg==
X-Forwarded-Encrypted: i=1; AL+hErEuosmjqXAlJqPLnorsSCgPKelbEggF4iVuQizjidYSS9lJc+iZCrqTY0DGZmPNAyaqMMXd+S2G4tRQDp+fAA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHqSzP4KGqS7A3UG8f9EPzC4s+KCW43fuOmrqilrRT6tpN974As
	VdE+b9W1AHECCsc3ugtEc8GBfJR2TjdkDnoT1zN8o77TSHB8F9YQwiBWm+z75us/JGI=
X-Gm-Gg: AZFdTZfk5LYW99l4T2LRlQnhoe5bmBI5RfoxXLtHQR9EQIna0Vxb9gZ0eKwlpYkyFwP
	UUQcZqhFlEa0/IPfdEpD2UtKrZSsv4mKMJdPxX4LlYXGZSLetZEznMp/55t7L7cww/HYSMTNL46
	9nPrRB8gTVLfnwXqqtGhy5glg8CWlILV9stEZUgZnXSp+2H3Xk2liShCqsdbOYxT/4qOZKihZtj
	mg8qeYxHQd/Y9q9WBaNhItc6IzlDO77NI0c8KV9O6wOIVWo8cIuhGKoJ99aTnGlO3FukJQx27S9
	981Go8nFskETvipKt0bB0uMyW1lOszMs5pXcVT+tzrjjNEbiUkwjhuW8N9W7CnKbjzlNbLCKSXr
	c9VVg3UtSYIllezhLSRXQKfmSrYtzGJE/dSp/RFrBiRm3cIxMABKeJIUk87lrU+CXiF8IpMPlM4
	JIY0/WW0fFXgB2FGeTjUmjWwEcbgq0ip15edEe9ZJ2SI1YmSSpJ8l2JdLsLCN71PPDgimP266gk
	vDRtRdATxeIA32pwXPKOZEKquf8R/PpmNE5AczOkk0/MnoMQiHIBT6hfhtmasj7fd25gqLoLMe6
	nPC/3CfS1nQketEHz8XeEkCdhdDYWFqR6FSKihA51VBBmfnfyI6eok4oUWySNyttYFPoB8DlaRW
	Z4mTHNkgvbo8vkWBf6mVmoQpoMexyHrADRlwdppc=
X-Received: by 2002:a17:906:730e:b0:c56:7aa7:b4ba with SMTP id a640c23a62f3a-c59ea5fda49mr1353039366b.6.1798627394965;
        Wed, 30 Dec 2026 02:43:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 00/15] scsi: ufs: add Tensor G5 (Laguna) UFS support
Date: Wed, 30 Dec 2026 10:43:05 +0000
Message-Id: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADrgNGsC/02Py27DIBBFf8ViXSoGBpN61f+osuAxJEiJScGx2
 kb+91LcRTYj3ZHmzLkPVqkkqmwaHqzQmmrKcwvyZWD+bOcT8RRaZlLIEdrg7mJ/qPB7rNzLqLx
 SAoKSrB3cCsX01WEfxz0X+rw35rIvmbOVuM/Xa1qmwaB0XrsIHmRAbw9jIBVQx8ZEYw6glAxBI
 3t2aWrdRCrucLfIhXj/y98woiATQEQzrZL9SZxTXXL57gVX6Bb/hPG5ywpcNKIARA0iaP1+SbM
 t+TWXEztu2/YLpaEJmCoBAAA=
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
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, Konstantin Vyshetsky <vkon@google.com>, 
 Bart Van Assche <bvanassche@google.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024317_380854_050900E8 
X-CRM114-Status: GOOD (  11.73  )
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
aXNpdGVzOgotICJzY3NpOiB1ZnM6IGNvcmU6IGZpeCBmb3VyIGNsb2NrLCBNQ1EgYWJvcnQsIGFu
ZCBFSCBidWdzIgogIChjaGFuZ2UtaWQ6IDIwMjYxMjIzLWI0LXVmcy1jb3JlLWZpeGVzLTk0ZjQw
ZTdkMTBmNzp2MikuIFRoaXMgc2VyaWVzCiAgaXMgc3RhY2tlZCBvbiBpdCB0byBhdm9pZCBtZXJn
ZSBjb25mbGljdHMgaW4gdWZzaGNkX21jcV9zcWVfc2VhcmNoKCkKICAoUGF0Y2ggOCkgYW5kIGJl
Y2F1c2UgUGF0Y2ggNiAoVUZTSENEX1FVSVJLX1NFVF9JSURfVE9fT05FKSBidWlsZHMgb24KICBh
bmQgZnVuY3Rpb25hbGx5IG5lZWRzIHBhdGNoIDMgb2YgdGhhdCBzZXJpZXMgKGxyYnAtPmlpZCBp
biBSRUdfU1FDVEkpCiAgb24gdGhlIGFib3J0IHBhdGguCgpUZXN0aW5nOgotIEJvb3QtdGVzdGVk
IG9uIFBpeGVsIDEwIChGcmFua2VsKSBhbmQgUGl4ZWwgMTAgUHJvIChCbGF6ZXIpIHdpdGggdGhl
CiAgY29tcGFuaW9uIERUUyBwYXRjaGVzLgotIFZlcmlmaWVkIHdpdGggY2hlY2twYXRjaC5wbCAt
LXN0cmljdCwgVz0xIGJ1aWxkcywgQz0yIHNwYXJzZSwgYW5kCiAgZHRfYmluZGluZ19jaGVjay4K
ClNpZ25lZC1vZmYtYnk6IEFuZHLDqSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+
Ci0tLQpDaGFuZ2VzIGluIHYyOgotIENvbGxlY3QgUmV2aWV3ZWQtYnkgdGFncyBvbiBwYXRjaGVz
IDEgKEtyenlzenRvZikgYW5kIDMsIDQsIGFuZCAxNQogIChCYXJ0KQotIFBhdGNoZXMgMSwgNTog
bW92ZSBwZXItcGF0Y2ggQ2MgdHJhaWxlcnMgYmVsb3cgLS0tIChLcnp5c3p0b2YpCi0gUGF0Y2gg
MjogY29uc3RyYWluIGxpbWl0LWhzLWdlYXIgKG1heGltdW0gNSkgYW5kIGxpbWl0LWdlYXItcmF0
ZQogIChyYXRlLWIpIGluIGdvb2dsZSxsZ2EtdWZzLnlhbWwKLSBQYXRjaCA2OiBhZGQgQ28tZGV2
ZWxvcGVkLWJ5L1NpZ25lZC1vZmYtYnkgZm9yIEtvbnN0YW50aW4gVnlzaGV0c2t5CiAgYW5kIGRy
b3AgcmVkdW5kYW50IHBhcmVudGhlc2VzIGluIHVmc2hjZF91cGl1X2lpZCgpIChCYXJ0KQotIFBh
dGNoIDc6IGNyZWRpdCBCYXJ0IFZhbiBBc3NjaGUgYXMgYXV0aG9yIGFuZCByZWJhc2Ugb250byB0
aGUgdXBkYXRlZAogIHByZXJlcXVpc2l0ZSBzZXJpZXMgKEJhcnQpCi0gUGF0Y2ggODogaG9sZCBh
aGl0X211dGV4IGFjcm9zcyBkaXNhYmxpbmcgSENFIGluIHVmc2hjZF9oYmFfc3RvcCgpLAogIHNl
dCBhaGl0X3NraXBfcmVzdG9yZSBiZWZvcmUgdW5sb2NraW5nLCBjbGVhciBpdCB1bmNvbmRpdGlv
bmFsbHkgaW4KICBfX3Vmc2hjZF9jb25maWd1cmVfYXV0b19oaWJlcm44KCksIHJlYmFzZSBvbnRv
IHVwZGF0ZWQKICB1ZnNoY2RfbWNxX3NxZV9zZWFyY2goKSwgYW5kIENjIEtvbnN0YW50aW4gKEJh
cnQsIFNhc2hpa28pCi0gUGF0Y2ggOTogZG9jdW1lbnQgY29uY3VycmVudCBjb3JlIGNhbGxzIHRv
IG1jcV9zZXRfaXJxX3N0YXRlKCkgc28KICBob3N0IGRyaXZlcnMgc2VyaWFsaXplIHRoZW0gKFNh
c2hpa28pCi0gUGF0Y2ggMTE6IGhvbm9yIGxhbmVzX3Blcl9kaXJlY3Rpb24gYW5kIERUIGdlYXIg
bGltaXRzIHZpYQogIHVmc2hjZF9wYXJzZV9nZWFyX2xpbWl0cygpIGNhcHBlZCBhdCBVRlNfSFNf
RzUsIGFuZCB3YXJuIG9uY2Ugb24KICBSYXRlIEEgKEJhcnQpCi0gUGF0Y2ggMTI6IGhvbm9yIGFo
aXRfc2tpcF9yZXN0b3JlIGluIHVmc19kd2NfZ29vZ2xlX2FoOF91bnBhdXNlKCkgYW5kCiAgbW92
ZSBsaW5rLXN0YXJ0dXAgdW5wYXVzZSBhZnRlciBSRUdfQlVTVEhSVEwgKFNhc2hpa28pCi0gUGF0
Y2ggMTM6IGtlZXAgYXV4IGNsb2NrIGVuYWJsZWQgb24gcmVzdW1lIGZhaWx1cmUgc28gZXJyb3Ig
cmVjb3ZlcnkKICBjYW5ub3QgZW5hYmxlIHRoZSBzaGFyZWQgSVJRIHdoaWxlIGF1eCBpcyBnYXRl
ZCAoU2FzaGlrbykKLSBQYXRjaCAxNDogcmVnaXN0ZXIgYSBDUFUgaG90cGx1ZyBvbmxpbmUgY2Fs
bGJhY2sgdG8gcmVzdG9yZSBwZXItcXVldWUKICBJUlEgYWZmaW5pdHkgYWNyb3NzIHN5c3RlbSBz
dXNwZW5kIGFuZCBDUFUgaG90cGx1ZyAoU2FzaGlrbykKLSBMaW5rIHRvIHYxOiBodHRwczovL3Bh
dGNoLm1zZ2lkLmxpbmsvMjAyNjEyMjYtYmxhemVyLXVmcy12MS0wLWI0MDE0NDUxMGQ1NUBsaW5h
cm8ub3JnCgotLS0KQW5kcsOpIERyYXN6aWsgKDE0KToKICAgICAgc2NzaTogdWZzOiBkdC1iaW5k
aW5nczogYWxsb3cgbXVsdGlwbGUgaW50ZXJydXB0cwogICAgICBzY3NpOiB1ZnM6IGR0LWJpbmRp
bmdzOiBhZGQgZ29vZ2xlLGxnYS11ZnMKICAgICAgc2NzaTogdWZzOiBjb3JlOiBtYXNrIE1DUSBJ
QUcgaW50ZXJydXB0IHdpdGggcXVpcmsKICAgICAgc2NzaTogdWZzOiBjb3JlOiBleHBvcnQgTUNR
IElBRyByZWdpc3RlciBoZWxwZXJzCiAgICAgIHNjc2k6IHVmczogY29yZTogYWxsb3cgbW9yZSBo
b3N0IHF1aXJrcwogICAgICBzY3NpOiB1ZnM6IGNvcmU6IGFkZCBVRlNIQ0RfUVVJUktfU0VUX0lJ
RF9UT19PTkUKICAgICAgc2NzaTogdWZzOiBjb3JlOiBhZGQgVUZTSENEX1FVSVJLX0FIOF9CUkVB
S1NfU1FfQUJPUlQKICAgICAgc2NzaTogdWZzOiBjb3JlOiBhZGQgbWNxX3NldF9pcnFfc3RhdGUg
dmFyaWFudCBvcAogICAgICBzY3NpOiB1ZnM6IGR3YzogZXhwb3J0IENQb3J0IGNvbm5lY3Rpb24g
c2V0dXAKICAgICAgc2NzaTogdWZzOiBkd2MtZ29vZ2xlOiBhZGQgVGVuc29yIEc1IGdsdWUgZHJp
dmVyCiAgICAgIHNjc2k6IHVmczogZHdjLWdvb2dsZTogZW5hYmxlIEF1dG8tSGliZXJuOAogICAg
ICBzY3NpOiB1ZnM6IGR3Yy1nb29nbGU6IGVuYWJsZSBydW50aW1lIFBNCiAgICAgIHNjc2k6IHVm
czogZHdjLWdvb2dsZTogZW5hYmxlIHBlci1xdWV1ZSBNQ1EgSVJRcwogICAgICBzY3NpOiB1ZnM6
IGR3Yy1nb29nbGU6IGVuYWJsZSBBSDggY29udHJvbGxlciBwb3dlciBnYXRpbmcKCkJhcnQgVmFu
IEFzc2NoZSAoMSk6CiAgICAgIHNjc2k6IHVmczogY29yZTogYWRkIFVGU0hDRF9RVUlSS19BSDhf
QlJFQUtTX0RNRQoKIC4uLi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9hbWQsdmVyc2FsMi11ZnMu
eWFtbCAgIHwgICAgMyArCiAuLi4vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvY2Rucyx1ZnNoYy55
YW1sICAgICAgICB8ICAgIDMgKwogLi4uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL2dvb2dsZSxs
Z2EtdWZzLnlhbWwgICAgfCAgMTg3ICsrKysKIC4uLi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9o
aXNpbGljb24sdWZzLnlhbWwgICAgIHwgICAgMyArCiAuLi4vZGV2aWNldHJlZS9iaW5kaW5ncy91
ZnMvbWVkaWF0ZWssdWZzLnlhbWwgICAgICB8ICAgIDMgKwogLi4uL2RldmljZXRyZWUvYmluZGlu
Z3MvdWZzL3Fjb20sdWZzLWNvbW1vbi55YW1sICAgfCAgICAzICsKIC4uLi9kZXZpY2V0cmVlL2Jp
bmRpbmdzL3Vmcy9yZW5lc2FzLHVmcy55YW1sICAgICAgIHwgICAgMyArCiAuLi4vYmluZGluZ3Mv
dWZzL3JvY2tjaGlwLHJrMzU3Ni11ZnNoYy55YW1sICAgICAgICB8ICAgIDMgKwogLi4uL2JpbmRp
bmdzL3Vmcy9zYW1zdW5nLGV4eW5vcy11ZnMueWFtbCAgICAgICAgICAgfCAgICAzICsKIC4uLi9k
ZXZpY2V0cmVlL2JpbmRpbmdzL3Vmcy9zbnBzLHRjLWR3Yy1nMjEwLnlhbWwgIHwgICAgMyArCiAu
Li4vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvc3ByZCx1bXM5NjIwLXVmcy55YW1sICB8ICAgIDMg
KwogLi4uL2RldmljZXRyZWUvYmluZGluZ3MvdWZzL3Vmcy1jb21tb24ueWFtbCAgICAgICAgfCAg
ICA2ICstCiBNQUlOVEFJTkVSUyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICB8ICAgIDIgKwogZHJpdmVycy91ZnMvY29yZS91ZnMtbWNxLmMgICAgICAgICAgICAgICAgICAg
ICAgICAgfCAgIDgwICstCiBkcml2ZXJzL3Vmcy9jb3JlL3Vmc2hjZC1wcml2LmggICAgICAgICAg
ICAgICAgICAgICB8ICAgMTQgKy0KIGRyaXZlcnMvdWZzL2NvcmUvdWZzaGNkLmMgICAgICAgICAg
ICAgICAgICAgICAgICAgIHwgIDEwNSArLQogZHJpdmVycy91ZnMvaG9zdC9LY29uZmlnICAgICAg
ICAgICAgICAgICAgICAgICAgICAgfCAgIDEyICsKIGRyaXZlcnMvdWZzL2hvc3QvTWFrZWZpbGUg
ICAgICAgICAgICAgICAgICAgICAgICAgIHwgICAgMSArCiBkcml2ZXJzL3Vmcy9ob3N0L3Vmcy1k
d2MtZ29vZ2xlLmMgICAgICAgICAgICAgICAgICB8IDEwMTMgKysrKysrKysrKysrKysrKysrKysK
IGRyaXZlcnMvdWZzL2hvc3QvdWZzLWV4eW5vcy5oICAgICAgICAgICAgICAgICAgICAgIHwgICAg
MiArLQogZHJpdmVycy91ZnMvaG9zdC91ZnMtcWNvbS5oICAgICAgICAgICAgICAgICAgICAgICAg
fCAgICAyICstCiBkcml2ZXJzL3Vmcy9ob3N0L3Vmc2hjZC1kd2MuYyAgICAgICAgICAgICAgICAg
ICAgICB8ICAgNTQgKy0KIGRyaXZlcnMvdWZzL2hvc3QvdWZzaGNkLWR3Yy5oICAgICAgICAgICAg
ICAgICAgICAgIHwgICAgMSArCiBkcml2ZXJzL3Vmcy9ob3N0L3Vmc2hjaS1kd2MuaCAgICAgICAg
ICAgICAgICAgICAgICB8ICAgIDUgKwogaW5jbHVkZS91ZnMvdWZzaGNkLmggICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgfCAgMTE3ICsrLQogaW5jbHVkZS91ZnMvdWZzaGNpLmggICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgfCAgICA2ICsKIDI2IGZpbGVzIGNoYW5nZWQsIDE1NDcg
aW5zZXJ0aW9ucygrKSwgOTAgZGVsZXRpb25zKC0pCi0tLQpiYXNlLWNvbW1pdDogNzQyYmM1YmYx
YzEyZDRjYTg2ZGUzZDQ1ZmMzMzQ3NzgxMzMyZGQ1NApjaGFuZ2UtaWQ6IDIwMjYxMjAyLWJsYXpl
ci11ZnMtYzJmM2MzMzAxZDMyCnByZXJlcXVpc2l0ZS1jaGFuZ2UtaWQ6IDIwMjYxMjIzLWI0LXVm
cy1jb3JlLWZpeGVzLTk0ZjQwZTdkMTBmNzp2MgpwcmVyZXF1aXNpdGUtcGF0Y2gtaWQ6IGNhZDUw
YmUxYjUyNGU1YjZmNWMzYzE5ODUyOWRhMDNlNzZkMDUyMmQKcHJlcmVxdWlzaXRlLXBhdGNoLWlk
OiAyYmE3MGM3YmYzNDNlZWVlNDEyYzBkZjAyNjNiMDNkN2JhNDBiYmNlCnByZXJlcXVpc2l0ZS1w
YXRjaC1pZDogOWUxMTYxZTY5YTg0Y2U1NGE1OGNiM2IxMDE2NDRlYTJlZjM0NmQ4OApwcmVyZXF1
aXNpdGUtcGF0Y2gtaWQ6IGY0YzE5YjlhZTM3NGJmYTg4ZDU4ZmNhMGQ1NjU3YzlmZGZkMTRmOWQK
CkJlc3QgcmVnYXJkcywKLS0gIApBbmRyw6kgRHJhc3ppayA8YW5kcmUuZHJhc3ppa0BsaW5hcm8u
b3JnPgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxp
bnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9j
a2NoaXAK
