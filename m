Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0FE606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 14:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xslFFuIX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=d+oEVJkX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vd/zzogJCDsg+eyUu5FRiylbFa5nBtI18RexWP0IOmc=; b=xslFFuIXC5v0CmXpKhbTqKh3ny
	KaNyg8a/HBzHC9qqEo5WDn9Nn4dyQxAWZyWJfTN/qt5Q6+yrk1h0hpLN/DT1KIlO2c71748h0jN/h
	aTGNxuUlvZFlr2fj9qlZkCw/KI5z80tQggt+ma3n5Xj8qmgzSEGb+iUejpY2EqBnPh7xiaCBeZ8z3
	Koc/hM7DmOlaS9xSAMHtR46Na8Wy49zVGSAeKhPuhz81T9zYTCV2k/5A9pLpdK/IBqb3JxABohe1x
	q0MM1e+7pWBBeqgFS9Q/4iI4oJ07+x9x2QVJHYH8g+b5pt3rxph+W4dN0s8/VE6jOKXN825bLmS/A
	t+ZhOdfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUOm-00000000dRR-35Fx;
	Fri, 04 Dec 2026 14:36:32 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUOe-00000000dQA-45hP
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 14:36:31 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-71ae5389c00so570429eaf.2
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 06:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796394982; x=1796999782; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
        b=d+oEVJkXp9Zrc7xozSokTC0XnPn3RkSRT1FcRLB5BkHLGoMdUpPq1zzQz9JT1EYr1u
         hjBc2dDN1CTJR03jAtQhqg55CZdcYGq7xvGBurARYvyuPRz9HOqCJUSMbkhSDhwU6qoB
         c9gTXJeJhu7ejja/MXMe9HmbdpN3ewte9GFiQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394982; x=1796999782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
        b=PLEnlhSkkU8hNPLmuUjug41K71jPLqtHa4394QXUGgi9AQgali5AmDurkAfdx6ghP/
         7mzJrQisjpCmG5gD3esrTvIg/37PqAUx2fHeM8x5T3DgqvFYF74CikUWtsVDXAIEewbn
         vaZ7Ij+qp9EHbbkjXMKSCcRMaLGzmyA99q/4Z16eoxJUczpJ/rL0XygkGTwy5BrARt5M
         OaJuDrpv4kT0RDpzC9rLDf0VYprXZLH1uFyA+1rFDZMyuqcmu17Ey7jnhniCcASSPRLa
         PWP27MwCrgkaXBuZERZ1LwrHYml+DiYOmZ4yJ2IswfJPV3q3eSVCr/zX4pqvNXoN0YEG
         rkaA==
X-Forwarded-Encrypted: i=1; AL+hErGQsWUFrNbBWaVF51C5DY+/fkApfOgbg4P8z+t1vJoCuIntUsIy0Mcr663hbFj6Gd7IwpgsUoyG3F02Zbhe0A==@lists.infradead.org
X-Gm-Message-State: APuU4Z970bYbhN6LD3CpJkoxrlMocW/SUbK/GL2KSboH/t3fi6T1migM
	apBBFZLd91gzCsbzge1ZfOEo5BlPkXd5yNhn53JGGYgpkGuvSxM7r8nliJ65juZ/ViI=
X-Gm-Gg: AZFdTZd556M6ZKxkOTpBAv7TyhSHUtjPnNVn0s5LSP8tbXMB6nRStijxeW4qvIHaJ/S
	obHAoxJyXytwhy1EcRMWE/Qf/RaP2VCXBIAKs4SiPawja9rxDmxL4HrfpKd6MujlHIpYQDD25ot
	xnUfbR6U1GxRVlKT1NplRLKyPuPzHLSqL8FuYoGFt0J31i9brlIWsn60KE+BlTJLCh7bXNS09Xc
	K8o4RGouhz9JktKQHBNtyrV4ovf7zuX7HqxyJ1DO1wPFo1EaYgpfSLx4xjif88gBwhSi0ZjH7kO
	hddL/g6c12h8l5rIh8NY8k5Ae4LDNyMzXusboWd5jDte5+y0PwRTAFcGuuceU9sMlqdYVAwkl95
	EyKn4SViL5SQiAcAojwTucZ9ujDC9ZPLa3uKS5TRxshCL2AeKaiPiuANmmVZl++LLQ3ahzWG4uH
	XeyUFiOZEYgGipzKpnEPCHQ2II1lgRt9sVm1+QAmhKXnTMhbzAqACNfo5GZw0AcbAte4qpSBtM6
	HA7VzUVHpGYxTQQFga3OS2WTq6d47NqzDw5wo8eqMd7ugp3ZsJSz2usXYIriF9XqwviuhM+VEqR
	TgwjBSR1J0khEkNkWDeSd9H+Ib22tGDqf1n8X1mDKrR2hXD477fImd4109nm+is7qT9YpxK9z51
	xxabKIcLKfnSw
X-Received: by 2002:a05:6820:5711:10b0:71b:cfa4:c1c0 with SMTP id 006d021491bc7-71bf208a789mr1314021eaf.46.1796394982139;
        Fri, 04 Dec 2026 06:36:22 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef14b2b4sm2708684eaf.13.2026.12.04.06.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:36:21 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com,
	ddrake@baylibre.com,
	royalnet026@gmail.com,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 0/8] accel/rocket: RK3576 NPU (RKNN) enablement
Date: Fri,  4 Dec 2026 23:35:36 +0900
Message-ID: <20261204143550.252679-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795478392.git.gahing@gahingwoo.com>
References: <cover.1795478392.git.gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_063627_104877_16A03031 
X-CRM114-Status: UNSURE (   8.17  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 01:01:35PM +1300, Jiaxing Hu wrote:
> Sidong, could you test this again on the RK3588? The reset and recovery
> path after a job timeout matters most, since the deassert order has
> changed.

I tested the accel/rocket patches again on a ROCK 5B+ (RK3588). Recovery
from 474 forced job timeouts, 381 of them with 6 concurrent clients,
MobileNet inference, runtime PM cycling, core unbind/rebind and
GET_PARAM (returns 1) all pass, with no warnings.

For patches 4-6:

Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
