Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CE3606A327
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 06:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aTs4a6GF;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm2 header.b=bdAM/Ez2;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VH96qTWZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2Pm1PPFqs7iPsoMYrmzS12sMzVBYGc2MFsTv21MbbXQ=; b=aTs4a6GFXvMZtlEZj9m3ozE/60
	0wNg6mf943izoC6/IayqSl9ubFb42ytDkCfyCOg8F3t8X2PmBsmJ6T1vI0m5quLtXsH9oKCiHGljc
	iSnvI72Uc4w4UwmPG/q9g4xg1W8d4LC0M97Ae0/ZCZFRtrK6PlEeOG6haIxVacdNYxMxmGrKmS8iJ
	UGy4KGIlP1gX7Sc3hsKoou91QeHJ1xS4GMEW2lrKBaBcj1xUVUAU2Z1oq9q/VFDIHjRKZn5UtA/rQ
	9U93ZkkO1zrpQJcMNaV79c2XgIWwiAk6dAP62QQ+thX4gkvcN15f0usamYpB3Rrsg0SMolETjYezP
	Psv5jKpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczog-00000006Mvh-0iCC;
	Mon, 14 Dec 2026 06:45:46 +0000
Received: from fhigh-b4-smtp.messagingengine.com ([202.12.124.155])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczod-00000006Mub-1JS7
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 06:45:45 +0000
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CA14C7A008E
	for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 01:45:38 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 01:45:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1797230738; x=
	1797317138; bh=jA4a/Dpf+hudXUFqCR1NCvO2Fk4sohyXXSNIqXBb7OY=; b=b
	dAM/Ez2/MIxlyCsV/X+SJLNMGns3x2Rk1fJ3rQREW2svwZ4TS8MCmfpNAWfUfkiU
	ZWEE5I9IfkhaG5Etp+ZfhKJoHSAHrhkPYWgXJIk+pJKh/FlR0C1m1Xo15U+Ftwxn
	d8Z8XtDMlfCoxcfVGetdNB0ePRS/4cugxEELmsslle2xVRcUhoL91qqryJi9EL41
	jD0iNGQxmKpk6XfeTcw1lWzVGOMcmFjeU16EAVkO5hQzdVY62Lh4Kb7CYvfza0FP
	bY7Ga0ZK6WcHEhMCr+Kyt0cMXQSGyQA/jxWPmrOx9a1EE2XztYGqkZP+jDDpubLp
	5r1vKLcIKi2WTafFWUT8g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797230738; x=1797317138; bh=j
	A4a/Dpf+hudXUFqCR1NCvO2Fk4sohyXXSNIqXBb7OY=; b=VH96qTWZApa+A34x5
	Qj3nSS7lx1dHa9aKcpJFqv5NP1KXz1DaRyCYkLeoTM9R6xZpSZw4bsCl0JqJ/2Yr
	Z3w+RRtSLqbPFdC10bZcDDrooxEI/r/PnetWblrhQeb6v8pAz6ySxyZrrcYwfAU7
	xQH1bwSrpGDlzXUoT2QdMwA0GrKV+L5kxIIGcmjf5ZJbYdkb8gmj8tODI2PEj7OM
	AQyhBmc9BvR4OCHJfTLr9Evc0r+0f/nxJIvpuwwz7Y4godEs7ABbHrkVrSleyIIw
	B8U+9lhN0nd+77bKcGumD45hxP/Ohkca/BNwzJsBRnv5VoYzQrNnkIMCL8rmloya
	y0lEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797230738; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm2:rsa-sha256:hpfbJzscbN2IYMsDV0a52A0NT9dxEtDNWRWKIvfTSCSkTxO
	GAzI4lYQfmXdCONmBsRjg9eBhWIG4KwMvIA5TbzFF+oOuX+rOjwaPJPqhQ+NPKxH
	AXbYIktEr5GFqz2r9ze2eMnFVTILuE54K5n85ljf7fIwvsOXtm0Z66tiiZWs+m8a
	Wc7jX8/FK3j65lib00rXHMzZ9lj8y8W1D6JZbCV4NuvTv/HpQPIm8i/sk5GhW5sC
	0CBoJKxkUa3X6/6VfH5qkMWEE6RdmuU1wq9/fFdLvNCdymbR4UUoE2T34kzxbLBD
	Rv/r2JIZhuPD9xjVxLHs6H1LTvt7KGU6rc9kIQg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IJpSxi1bsEpuyrCPUvDps0RMrU3ccdYk5AU7SGi+sms=:bvFwSmwSmAksjJDWOzUVw1xOj1wm7f3eYUWttzsxqHk=;
X-ME-Sender: <xms:kZAfazHmHZ6CSdSB1fNIe7URISa_cRfKXTdthPGFTHJ4BPffjMXKrw>
    <xme:kZAfa6UmoFd7f6GVwnsxRIpPVxbcE_0que0JefjuiO0jFBG8msVnplsGcx6MGHNcN
    _eq9JguoJdMCtWlNug5MSACGdUvfAkY-DuGmmt3-pdHnjVSy4uFuow>
X-ME-Received: <xmr:kZAfa7xAQxBj1vCJzw9VV_g8xO-xvWQNWCksy5q1bR3VXiwTvRlrCUMhHlJ-e1ycePiMHdQimpcxy8b2Xk6IMen7LqSbIdQS3nQDKI_MGA>
X-ME-Proxy-Cause: dmFkZTFTaRsPAh59cpI6RrRmqXZAJ3dHX9Hk7RnwTPXLD2JpEyz+kZZSVy8X1770jdhxCO
    V8I+5v4fo4h83jYNguERa00kCbe4w22n3hLuCxI5GM2rXgSvnvenzRmKMGPlbVi8WiBUI/
    EMzJUwvS/YC4QZLHv2l0/kgY+lxI7UDhOYDBgsN53fz8Qd6XaiypG3tUZKXtmJX02ioju2
    OG5YA6rEIJsWe7J+OZykNX1Soe3I1J9M4VA+weD+7zDfmOSFDG532Eh70cAOvkPgB9xQwX
    ZPxAEdfnD5ozLL0n51IKoFeMjwaD0o6n/egThOia8AkPCXRG6olx0suQIJjpdoZIkBw2jL
    2dz0VEMC4uBryLtv5tPgty8WFZYfsS6Z+yrnHVnk87u5zV803EPnihjMiONt+FV7NaF6vU
    YKlHbldesCNAGMhmtfpmOyltVce46MTVn1u4gIPXQ869Fk+bA9hqadKyT2PU5j9lYh6RRn
    Pc+1tyD4A2EQb3ElhrAaTZyWJyXQWeyR5FZqO5TtvyIk6Xr0LWDAd5qj71/m/tnkWjqLS2
    KQOraYJTvD9zh8pByggjsCcTHXM8e2kNwuRdR6UlJv+r9TfTufBQfec2NiCXChKE6o21N7
    Myr/acXYv8NBE1aO9tbZcZZHFqhUWWa6WZ185N7TcQ7/uDDBkjMjn+jsloDg
X-ME-Proxy: <xmx:kZAfa_R10-4aG-pPpxjgWyxq88GFg-erJUxlNKHDC5rzghIl-IXQYg>
    <xmx:kZAfa3jBtYNSPJDaPxTsFXG1kCx2KcvQQIvAa1W4JpIRdfincLciOw>
    <xmx:kZAfa2kQif05EqQtoC69QV8V5bGHOtzokYQPZ9p7zVvCtZuwE13tZg>
    <xmx:kZAfa6snBM5WPeLCyx0BwtS7fDE5frvuhTvf5qdmyq5GJSAw29tp-w>
    <xmx:kpAfa2-W5uyGGrbXPS6KO0XLaTK3bn333iiyNaMsVPAiqy8Yrko0HJcm>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 01:45:35 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Simon Xue <xxm@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	dri-devel@lists.freedesktop.org
Subject: Re: RK3568 NPU: what triggers the CNA weight-fetch DMA after the executer engages? (mainline rocket vs vendor rknpu)
Date: Mon, 14 Dec 2026 19:45:12 +1300
Message-ID: <20261214064506.reply-rk356x-amount@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261120112754.1400099-1-midgy971@gmail.com>
References: <20260721230746.175786-1-midgy971@gmail.com> <20261120112754.1400099-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_224543_644218_5A04AFB3 
X-CRM114-Status: UNSURE (   6.30  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Midgy,

It is PC_REGISTER_AMOUNTS. RK3588 and RK3576 count the command stream in
pairs of 64-bit entries, hence rocket's (n + 1) / 2 - 1. RK356x counts
single entries (vendor: pc_data_amount_scale = 1 on rk356x; its rk3566
tasks chain with 0x48 for 73 entries). With the pair count the PC fetches
half of each task, so CMAC/DPU/RDMA setup and the final OP_EN never
arrive and the CNA never fetches weights: your wt_rd = 0, dt_wr = 0.

On a TaishanPi 1M (RK3566, 2 GiB) with your v4, that change alone took
the vendor rk3566 1x1 conv from a 524 ms timeout to 0.6 ms, 2048/2048
correct, 20/20 repeats.

Correct values also need CMAC enabled: 0x81 = 0x1f as the vendor writes
it (Mesa's RK3588 0x1d gives wrong outputs) plus the CMAC writes at
0x2004/0x200c. That is Mesa's side.

I also dropped the probe-time SCMI kick to 1 GHz: the vendor rk356x OPP
table has 1 GHz disabled, and the NPU runs fine at the 200 MHz from
assigned-clocks.

With both changes and 12 Mesa commits, MobileNetV1 int8 runs through
Teflon: top-5 identical to the CPU, 20 ms vs 110 ms on the CPU, runtime
PM stable. Only tested on 2 GiB, so nothing about the >4 GiB MMU case.

The two patches follow as replies, on top of your v4. It is your series,
so I'd suggest folding them into v5 with

  Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
  Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>

I can test v5 on the 1M and send the Mesa side as a separate MR after.

Mesa branch (on top of your Mesa commits):
  https://github.com/gahingwoo/mesa-rk3576/tree/rk356x-teflon
Board logs, per-arm parameters and results:
  https://github.com/gahingwoo/linux-rockchip-npu/tree/main/board-logs/r525-tspi1m-rk356x-npu
  https://github.com/gahingwoo/linux-rockchip-npu/tree/main/board-logs/r527-tspi1m-rk356x-mobilenet

Jiaxing

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
