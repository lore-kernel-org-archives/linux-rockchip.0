Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B814606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 09:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NxptGEsd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=ee5oqLeF;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wCt+AzRT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=17Aff+X6hO6eV40FhGmbNxoq03E2VFVNZcf1zOnavnc=; b=NxptGEsdAApjJGRLVa7Aa6k4hI
	+h0pnqTpGewlFZ06wZK0B9CnQk/1/9IP1IBckU/vAdZy16tZ0c3kH4yf5kuWEvriJt+5Ke/Ebra4s
	aN3T3yS4KV9ofScMTR9zXTFRwqyZQehnRRNw52Q5N2kydpmn5R3ipo/RPg7fezBM0V0IWJnzxOikB
	FSLdgUKQgVu48OoLdqBGOCPAOS5BdV+++Qg9U/9f8yauAWufbzpmlB7qcjl4I6avu5GByQgynxOfs
	FBwUSwfRjYOqCYmTqdwSnuVypTmAoy77lDKXLJPYE/bx5MgYSCpL/+DQz4GsGw0UIeDdc0CJX4pSp
	amsfUbiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIbJ-0000000Ct3b-1r5o;
	Wed, 23 Dec 2026 09:25:37 +0000
Received: from fout-b3-smtp.messagingengine.com ([202.12.124.146])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIb7-0000000Ct1x-296V
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 09:25:36 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id CE2AE1D00305
	for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 04:25:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 23 Dec 2026 04:25:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1798017920; x=
	1798104320; bh=ca2yDvpf6l/vnPZwUSpegeF499iQjK1DL0/zcmGdFZY=; b=e
	e5oqLeFLvFDvV5VxIOAqL3hcA/jcSDUTWwpcLUJ5WU11eiJL5xbdG27bhT0gqhsg
	taTL5b0Q2xzUpYFp5/v8YVs72bLI9VcyWghDPpu1fWwa67KJyghr/+KDJNluF9qP
	dR/V6LHzx2UpZFIVoststmbifJx9g5zWDceQ7T47g+lxQse5bsSMg03+752DbHIJ
	XNoZYE3hYJGmNwAQrjWbe6TIKh9oTY8f9Qx/QXppQUYgOUheICAGhw2ggrV69ni6
	dHFP/+rqw+V52sOn60N8f2EdpdR/WYr6Kgj23Koom1l2zRF4UJ5xDiM+DRTJPap5
	Zrf0KmrItwQ4BV//rIxFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798017920; x=1798104320; bh=c
	a2yDvpf6l/vnPZwUSpegeF499iQjK1DL0/zcmGdFZY=; b=wCt+AzRTpSWpsNKEV
	sUsnmkuUe25qHvapBF6J1o4cQtBGpKQRxkvA985smAiyTV7Ar6nxdU0V3gUOhNcA
	M8rQmxMlPAMEXUiEjTNBtoiCm5Ndxa856dYEi4o3aNJ6kNGg1NZY6qKcX3AQem8e
	L65E5veUdjXxx3Mq8+Ui6mLDs+YwXZ6XqwGNn2B2tbKcaxNnc8uFFgD/J+n2clLS
	zyl0vqMADXMKZCQ/YcE3rD+iR1DRliOhFgzi0S0/iDB1JxwUR8pKyV7HMy/KoYXo
	sxHWpnRWFmj8Wu23uW3bwTz8ARKUgyuz7+kSynjV0DyG6nDeuiS0y34Qh9iIHeGp
	2aBeg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798017920; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:AZie8DnK8+r+LvMnzE5hNB9A/o1Gos9TjwDIcW2BXLbBcDR
	aebKLZjVJsr/wejpl3lr/kGvpIJOOnvm3jE+yII7ofE254a8VyKgJl31Wp02N1AE
	IaXlCkNZCY2MQj38r3kvE4NJlK+KHHhsF73oghzK/e/QKePm7dZFV1ddj4/K09Uq
	8EUlA6pWMN6qeoYV11klHzlwWHx9qSVwMkzLU1BI++2hOQ/y3s6Z5WJ1LLKaMc8S
	KC90fxbd4sjvsrMuo5/i3sUAEPErpXHIeZyQVdVVMie2bpjs6Um5MO3TjSCRMzpI
	srPiYcVb31yUw4skG+BobVS+dYkYtRD88JE7fwg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZxyLhL7fyMjfnRFMoppk2+GUHBn1pT/PfncA4lvTY90=:ca2yDvpf6l/vnPZwUSpegeF499iQjK1DL0/zcmGdFZY=;
X-ME-Sender: <xms:f5Mra2euPJpZK1h2D84lEJDXrF9TPflZY8Dxw-n9PzyeS5g38mx82w>
    <xme:f5Mra8KKv5L_1E1Xr_1BXMpaRT1hePyXKA7z2HbJ3mooZwRSOw_shzLf78RKsz_AA
    DOuKSocs4XEZuadgYe732hFlTcRWoACxFNfJaSNle-2zJv-LmsmdJh7>
X-ME-Received: <xmr:f5Mra9r88XsJwxS7eK-Fjm7PixyNA_B7i_QGSL3IxoagXhL_vzKrNuvFug5Hftb86CTrOYXkSKC88iUoEZhNVRxo6LvDTsRapPwRg2SECg>
X-ME-Proxy-Cause: dmFkZTE5GaQ6vofPyY9/gsit4/e9DGSusOUwad6DxCBA8UCeFgFKTXNjPl67dbVELaP0lL
    j9a4WXXcaxFWaFi/eLAufX5SVeaDBJ46CU3eHf58023LnlvovPideSx+FZqIABnKGLwuDy
    JTobohpG+VN6B1zKJAlZCtz9Yb/QykWoZP52Mj7VCLmoojFRmMwwGFEEF0L5p7jvfpIBMV
    3SLxUuVPsxL+GxLg2Fnj0c9NSjsnR2ndEerS/NPGxHST7E3KCMo2xRcvNNPTcDtClhFD21
    tX0OKejQ9PRtzSM2ZUuRFY4y8mkLp/h/wivSIIGnL5EKMG4YZcF3roErfToXIGdqfyu0ke
    LMHLwjCJ4oFznUO2oMctSqsLlnoLcKXIrb3qJkRDCEKiW20cOtUJ7fQP4cv3QrEj91OUkB
    vufsFgftAc/oKyGMg8ezgpxW4HgEZCtAc4sn5PmMMSFZpzsHjrnMJ6qsfnr2mB0zcnirfM
    T9PBq0fBQDXrzN6Zs9X+v6947E/nbAV4Y+MP05Zvk7mW9VOKxbIYD14BB4cHDRK+VLpf+i
    Y2InbZrP+KxEIpwe6USPf/D5HaquZv02HwXQ8yKhdFvN39JZW/ZvXYw1iTvncZq8agdBd0
    MsrNMp79rz8sFr8w7Mc1hrBQ6W9bz1bAbB4asJsSJPjlm0Hfn3SqhwwDW7RA
X-ME-Proxy: <xmx:f5Mra6Vd0na-cHhSYeTXousS9LPcWvO1MpEHR8ZHd9oz5bRR3FwpPg>
    <xmx:f5Mraw3Qjw5VzcpKnzZyR7O_V4Mdoe_qEO5ZA0L2-xAJoViefB-EDA>
    <xmx:f5Mraz3fSxc8Tvt2OZhVvGJeFC7_7GTg0HKeurTDfguE3yuOq-twSg>
    <xmx:f5Mra3n6uRJ16CNf1_opwkd9WOxMpD7E-PO0kNL1PDUWHxSTBZxs6w>
    <xmx:gJMra6Fgaf5lmFeLvHFhlEb5_hzDsER6FuQEbKn1l2O0j-bj9t674phG>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 04:25:15 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
	Dragan Simic <dsimic@manjaro.org>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>
Subject: Re: [PATCH v13 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Wed, 23 Dec 2026 22:24:52 +1300
Message-ID: <20261223.reply-v13-dt02-rk3566@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222134443.120120-3-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com> <20261222134443.120120-3-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_012525_661678_BF6AA64B 
X-CRM114-Status: UNSURE (   8.20  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Midgy,

On Tue, Dec 22, 2026, Midgy BALON wrote:
> The RK3566 has an NPU too and works with this driver (verified by
> Jiaxing Hu on a TaishanPi 1M), but its MMU is a v2 revision using the
> generic rockchip,rk3568-iommu compatible

My test does not show that. I only said which compatible the board uses.
It has 2 GiB of RAM, and below 4 GiB the v1 and v2 page table entries
are the same, so it cannot tell the two revisions apart.

Unless someone at Rockchip says the RK3566 NPU MMU is different, please
drop that sentence and the "must not move to the shared
rk356x-base.dtsi" comment. As it stands, the RK3566 gets no NPU node.

Jiaxing

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
