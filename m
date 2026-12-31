Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AF9606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 03:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uX8zSL8r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSf+pS42
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kBTxqsPKyXHU+31e2L2KACdYf6QlHF91CFomkMsUfrM=; b=uX8zSL8rSjlqoCA5rtID6G9XIO
	Ne0Ulgb51CfGVwicJnkWruAmOsnz97B/IQIpV6sH8IsQjELaQfp/OzjrolXOUI/+Af5mZfRxCQxbo
	27ROXk4CqtHoQu3lc0qMbAxJwWrd51n6rE2+rQAawPh9r+lpX3RFAM2nZGWtcvu0941maYGx+HDXh
	sDTlbxa/5V4cUuX8Z5vQJKW+sYfzwAalYTisD9tkAhs09hNx0OYPnije0Ud6Kly+C8ewVQ/Y1fAmQ
	Cu0GfA59YMz+ZlzuKQfDO5TsX8V+f9M1F7okOKiQK/beO2UKvM/OC7MKNuoedaI7iSfkifsIsyOJH
	N7ZZQpcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6ga-00000006oiF-1omn;
	Thu, 31 Dec 2026 03:18:40 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gU-00000006oeB-09Lh
	for linux-rockchip@lists.infradead.org;
	Thu, 31 Dec 2026 03:18:35 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8f242854902so5409234b3a.1
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 19:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687113; x=1799291913; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=CSf+pS42IfHCJM3LSGU6FYAFy8yP3t/ArPeJgJRgsGGdWzi10soWq6efUcdoXkQfg7
         rrDzKTjMVtyDNK618/AbA4fARlzbCBmfCKtN7jctJOU9vy/+PnBLcx+LjRSuGIa+XElX
         PrbMUxxOlIIOS+vHv2ixVWcM/Uxibrp0FEJyHhBEXAboEK3m6S+x3dktfcvU7WQ+K/Mu
         9YNB3kCJBvZVIezamk4mH4BFsDLoMqtEmBHc9/gdqi5hgGBYOG6xC0AKi+ZN6kXYajW2
         cS3fMTj8HSTcP6ZI1C6AcH7lHQbdzOpMUpjmjkfqJUUJMOhrR+HBmaLKwcE4K3BNcsfn
         d0CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687113; x=1799291913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=ww23s8m9d3Do/3mHkM+q+GJJHGfxFkpdq8lfJ30PxECdWTQp7VxR7uVqT49I0Zoxyq
         72aIMC9AhNvXWQuSROz7RISglLJqXtiaDQ984RtKaL0+x8y1krgwXrDNyZlb3BZqwgd6
         xBs9mQm1lQA3MaBQ8Nw1GvCtAvIjgdPCKNZpXf1ZJVoI7uarSJUUS9GEizGGWBJnS57Q
         ffKKrkhP29clm6D9JZC0tK8mSGqqIWAr5FkOp72534ekqOL1qvtk0uCl81/XnsBK2PJP
         UEPd7dRTaCyEprbepUqcP8q4ecVMfPqYz3CiNgStRQPr1VDpd/anOQ1rnoYU+Vw7fLTQ
         Gl3A==
X-Forwarded-Encrypted: i=1; AL+hErHgLKuOeOie3Nlfr4POJo2KodSCkG6E5fYTBq9ZscLeSpsxtqzGVXzmL/XMC725pBLZYgwdrCCTM+QROK8tcg==@lists.infradead.org
X-Gm-Message-State: AB4q+uExa/BeEoAtO+yESHnE8X0iumaG9KzajYD2O7ZssHOI3SRSztc7
	IRIwMImkqJ8ytpxJMvepUzg2qDEC1NFRy2pZTI9HhotA+xUiH87xwAIy
X-Gm-Gg: AZFdTZcFgIinO2/RdM7EkAiqTTv9RWDlu1yD9zlDZIF+GLp2haWfaYKQFPcUCmg27ZY
	RqfUgB8eZ8RnHoyn2RK8O97QeXmuvqdPzYmoo932CHMLXb75b0Jnz4zEw1yVHULP8WsVX+Xp87O
	N+VpgLu7j0edCqtEZbiipLg9gX7EVhYxpcq2hu4o3ESMIhy4VMGaZQop9Bn/9Q5q3hgPCislCjg
	IcnFuj6IwExXtZi3+Eoj36rCPPvy84TDzGq1PGKKFp0pkwKu/m4SSiqCwsURtG/0l5t6yWQH53/
	aCvFZOxENDCbbiuShN4w/wvtzI+hJ4vKieTxM/4UGTN2637KzoxQWOwEIpOUuRvc1qTxMiBfy5J
	fTykeWlNE3Z0yYmfaZZoUT2bmYYgTfZVyvCf7bU4kn7UcHg60GYRAWK7HTo40vtFiCN/smrRtmZ
	tDKJDSIDWbdIX3Fijjlwnbi6+h56M5ybqeZNmRb5McN/y4+rfnSgf3XkJc3unH7rbBqw5ghs9wk
	G7j0+twtqrrOmsBuO3jim2GNyIzVfRXfJPI38gj/jyZXXjHekS/vf9gW+awOGCCodraB8jynZp8
	CyCOyAb+hDa9dvQP7FJqfJUknv4LUnlkmElQ+rnYCAR7JfoRUiCJsrmLpZ1UWMTPELwnR2BLqZV
	tqGmJrLfG+oBTnuC9UyQ0HIv8+heQi0oLao3Idh+JFTigDjgqzad2DVq3qfkVudZitMyNZ6wAis
	47TTfnAOeMTFU=
X-Received: by 2002:a17:90b:4c10:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3bbbb8e2bf4mr21460621a91.66.1798687113014;
        Wed, 30 Dec 2026 19:18:33 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:32 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Subject: [PATCH v2 2/2] arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
Date: Thu, 31 Dec 2026 10:17:05 +0700
Message-ID: <20261231031705.261930-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231031705.261930-1-phucduc.bui@gmail.com>
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_191834_070357_218D9C28 
X-CRM114-Status: GOOD (  12.32  )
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
Cc: Heiko Stuebner <heiko@sntech.de>, Shawn Lin <shawn.lin@rock-chips.com>, Liam Girdwood <lgirdwood@gmail.com>, Romain Perier <romain.perier@collabora.com>, Rob Herring <robh@kernel.org>, Binbin Zhou <zhoubinbin@loongson.cn>, John Keeping <john@keeping.me.uk>, Bob Hui <bg9oxa@163.com>, bui duc phuc <phucduc.bui@gmail.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, linux-rockchip@lists.infradead.org, Hsieh Hung-En <hungen3108@gmail.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org, Kees Cook <kees+treewide@kernel.org>, Jaroslav Kysela <perex@perex.cz>, linux-arm-kernel@lists.infradead.org, Takashi Iwai <tiwai@suse.com>, Chancel Liu <chancel.liu@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

The ES8388 MCLK on the Sige5 board is connected directly to the
SAI1_MCLK_M0 output, rather than to an external crystal or oscillator.
Its frequency can therefore be adjusted by the SAI1 controller
depending on the audio sample rate.

Currently, the device tree specifies system-clock-frequency as
12.288 MHz, which causes simple-card-utils to treat the clock as
fixed. Combined with mclk-fs = <256>, this adds a PCM constraint
that only allows a sample rate of 48 kHz.

Remove the system-clock-frequency property to avoid treating MCLK
as fixed and allow the clock frequency to be configured according
to the requested sample rate.

Fixes: f4a9c9fbf02c ("arm64: dts: rockchip: Add analog audio on RK3576 Sige5")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
index c5b2f22402f5..4308e6e712b6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -82,7 +82,6 @@ simple-audio-card,cpu {
 
 		simple-audio-card,codec {
 			sound-dai = <&es8388>;
-			system-clock-frequency = <12288000>;
 		};
 	};
 
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
