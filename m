Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188A8606A335
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 19:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OpRB1XHa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lMnX5ETf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rAoYyz9BtN2+a3Fj1mvLiIy7/0sFXi/gyxvJO4ycVJs=; b=OpRB1XHaLFOjTQuGdEheIqDYZo
	k51AufYvCCVeJOQoVW2dbbJOOWjenHcvPfBE3eU7DG02hWZeE6FNIbbOW5ruQ9sfMSZRCgL4Rd9zm
	3ZhQIOD3i5pzpXqiUf+ykJy4kivWDb2yg5OWBvshAyuh1savcIhMVor57FaRoQ95KTjRSPhSwLB+R
	12Zpo9DDHcfo8bOdBEGgZeeg9MadQpCH2jp6uHaGb7uLedZgOEFykdxCKM/qtRo2XRswrZDwlXQw7
	EJeK4BbpB7piOP7ClPo0YcJ/l4h6T6fxTXbWinwUcsEVCYx39J+D9IKZM9us8yNDq+gC6y7j+av9o
	/6y4jvgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGKG-00000002lTr-25wc;
	Mon, 28 Dec 2026 19:24:08 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGKC-00000002lT0-2DoZ
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 19:24:07 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b8f6f6b224so49597807b3.1
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 11:24:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798485843; cv=none;
        d=google.com; s=arc-20260327;
        b=nJq1tpF+eZsjlDB2ng1Q7k/VQTSpjwatjEhANRc0p+nZ/rQRJFjiwzIwWMC0fbAU5W
         B7/apCOsfCASMo/7Y8QdzSISlc/2UagloddgXDv+nVM+rDhCmeL+KSAp1CZ+Mz2o2rPH
         N10gZpF1TjDHskyJqaAB4UQz05VnB9q9XK+kCynXPAD9ezuYSZN5AfEwHpofbTj13JYL
         GBXvrK6/d3Lxeqm1XCL4TCG353flLZ8KTS1FN6jV6w1kV0k3K+jrc7H47qP+sH4xJSae
         TvucDKSjsI8QlYiq9m5my30L9UY0x6/wKtIiX2DPlsldlFtou00zxjYOzMUHiqLwm9xu
         dYag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        fh=HawbhsrKrrdSxqawEbvHenobx9ym6QNhzuPs6MoOm34=;
        b=eHJflalIQO4lgHa0SDUe2yP01sBvdPzI6ulumKpXmNkpss+JO5Qb1jLDu1Iqxc7wOf
         uRw9ZOooNaZ9UGUkX6CXxQu2K1GEho89SbEk4sh6DNG7cf+gdeecb3G6aZ4mS+Snu4kG
         bEAG0HYSwlOPGJIOqFcD9ts9M41pY7yhRW/jdVpt4HgREFsrS8dyxkqJt5pvcbv5gLyd
         Ub2FR4INVqD4AHeMS3WeNxL8pj6qWNszdHIAtV9rNdOZn4uELMxvcCsT2/+7g1N12U6I
         wIx+L6aJL7AQsslKSNvqiLUgNYPmybBALuaIvtBBTWSQ4D3XJDZPqwXCxkkdc4HjQdhI
         c+7w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798485843; x=1799090643; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        b=lMnX5ETfcnR6ElJvVJRUTmd6hv7hgK7JhLU5zkOagzfV2X5vs5pL4HZFJaIxKEPh/r
         nYx94Ng8rOt8nPbiD3g0dTDSjb73TLenRdtkauRMgKoZH34q7IKU3UhTZrVsWQf/SnfX
         Ty+fcooQ4MMXVcThyNcQ+2jW3FDGDJA82CZ3niOlil73/m2BZrhguXNqZjiuy2NBI1oN
         CnLeHCOlYqP/XBTo8+tUyNPT3qkHYuxQW+55vFek6BtA+Y0DQhuQUh53ftPHgOKG5svQ
         cx9qk616vp4N7P9z0auaQUjE92IAXUJgvz+7yy4Fb9Usyn+8CjpOHtq4ZT2+O4cyzuIN
         hfJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485843; x=1799090643;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        b=vTGq0GPFcchGPK8f8nYf2sXkTLAUQWHwiAcYsb2f/xHCPfM/j44TEXN7MAxx0DuMkl
         SvDcGb77+rCnKdQf1BkCH8hqWNNm9Tg/7FoeJaFVuqiJ2yZjTSgmi3/O9WOd2+u5bjeq
         AUO4Hnedov5tTTj9v+KxiCjP8+JIGo0HGH5DyC9eNxokWfyReBjWrbehRnaalhQTR5f9
         bDNKzVpB68cpLEX6nbnpPX0Ew6YfGUAZtOt8uHZH+rtd7MZumVD3xLlc9dVbNmnS+AOP
         esYgu5XI7MrUsasz908K7Kotv3duRdLSAf2NUJoTdDAw45ieV5gYZWQW/wppI+lI9u7/
         tyEg==
X-Forwarded-Encrypted: i=1; AL+hErHX1oUKbIY/5pwi2ReaktBCgLEP2LUMAVXdteg4NqHqsghpCH4JJnJNmc+WrXsI2O5tGbln+16vj4tmRobkhg==@lists.infradead.org
X-Gm-Message-State: AB4q+uE3qAl8PFtNR6LICe3ADnWQeupUJWPG1ikUSfh0zSvVWewKJH2L
	PaDpQqhEInHRpfJMuF7zenP4n+boY8QWK7MPdsLFWaNRIetWnq84PEIvgNR3AIEXyHlSbIQSQaw
	WuGx6MbrdGkxizAiLkrURpR2/vR4It2NQ+/VGMqaQxQ==
X-Gm-Gg: AZFdTZcd6hd/JE+Vg+RFp5O59z2j1zoz1vbUGoVHIWXOAtNkf+zl/Eyp7EPCvn2fBmm
	rRuCz1tsUmdS0KVyrTP0cykkMsqjfCwBAVZDZyFO9V+ubu7VwrOpDGBdMiu4xm8ZdSr3uNEfN0a
	HrneKTuxi5Ow6cNVBZ637GZ0OMRNvWE2dyxlPhlI+D+qKLeALFdne97CuWzrtVPBY7cEPjBJs/X
	gO9ZKsh5BHfEbiHAarJEZlbsRbP5HRD9z+DJR2+Lv5dmj5bEUjgbZYAMVShVCFyGHP4EDXoIjd3
	y47hrePqaLWeyxecOVZ8zai4D3aPuwz69LLXh9Stmb2Gb6DrMHuFugCdOFdiwXF8pKiRJn26+PR
	YxnWiljIB9Y73/Nql/CIkWvN4FAdfeBfCvGzelImSNdfKK2D4/JA26hCtIiIZU4ZR3Rhb4Sj1JW
	6ka8iWoGxpYfayb8twgI50YxxV1uZxsB54lDuF
X-Received: by 2002:a05:690c:ec8:b0:8b9:d6f:7344 with SMTP id
 00721157ae682-8b9193bc6e6mr47513937b3.100.1798485842804; Mon, 28 Dec 2026
 11:24:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com> <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:23:26 -0400
X-Gm-Features: Aa3M54rzL2pOmHXShGbMzJwD5WjOLSeVWrDuLs2EEKX2UFh11H9uKoMT09W3h80
Message-ID: <CAPGwodqfA6Mszidym2qnpsL-BYqKJmaBkomLjZ-md4oNU-E+=w@mail.gmail.com>
Subject: Re: [PATCH v19 5/7] accel/rocket: add RK3576 NPU (RKNN) support
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_112404_579923_DD30E51F 
X-CRM114-Status: UNSURE (   8.57  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
> Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> Chaoyi Chen confirmed:
>
>   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock-chips.com/
>
> Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> registers.xml, and use it on the RK3576. Count the cores in rocket_drv.c
> against the match table, not only the RK3588 compatible.
>
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Assuming Tomeu is happy with the register being defined in this way
(will have to agree with Mesa):

Reviewed-by: Daniel Drake <ddrake@baylibre.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
