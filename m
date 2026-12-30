Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0831F606A686
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 04:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T6QWIvlC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=d/t5PKKU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+99Nw/epnDfyK+ETGbn8qzDc+fcVpd6vsHydUYDxhZc=; b=T6QWIvlCdIna+hClCh5wOabdnU
	x6hMK8hffCr/Eqbz5X907ItPlVw6uxD+ZIDA0sOTQjfEYhXgotsf3mpJFR4d+syLLvuUMTxbpDCHl
	MO24B4gsZr4/J3V4EHsGLbqTa0EAL+9uguUM4gSrdchoXmKUQrM0sm8ukdorkIXamy1A3JL+53lC9
	t4AcZpvWlrivQetgQvnnxUTBxXBPLZibKO/SGPTl93BMi1voHq1hyAlN6Pmx8sEy0cZ/vWe73PsOR
	X4YME2pTmsshTqPlUNJgz2814KpNfyGlt8jTi0RZvJi/NhFRqM0yWX0jWgGnccZjDeK0Sno1QNDMs
	yJ3h3oIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xilH4-000000052QE-3Kb3;
	Wed, 30 Dec 2026 04:26:54 +0000
Received: from sender-pp-f111.zoho.eu ([136.143.169.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xilH2-000000052Pd-1kV4;
	Wed, 30 Dec 2026 04:26:53 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1798604803; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=JM8LOKd8WShgnwJehSJIQiz6B5YliQlJw6Yrh21sZRLW3wn5twe+Yir9Ciyfp0rl+AqIwMrAr18X5Kcl/ClZgRed6Ta68ASKGGuw8XhN2y2Xcu7exlBG1gUvtWpf1gwHMZOVaQQJRLXP0m0Tb4zmrKJqvpZpxevfS07l92lVaiU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798604803; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=GG5uJyi2PsvOB65KJxnuab0qoKpz5UE6KaZL2VkWzQk=; 
	b=eaz28imtqp/+DBGiywSDbTo+HJ3F8jBPYmnHq7527OI8siBi1JPHRa5L8lFuU5obdIk8MCg2/PZ7AKEdRfNuB6JwVxW8P5K8x3ilwt1+w5HR0LdKV7AyoLhOcrXU+yHQ706JCO7j3/2DVF4ZMfevk2u+egcZGWucbPaifong1mU=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=d/t5PKKUm5u9Dt4SGPRyBhVOLvvFeoocFGAAcRgIC+BvbXMavQvNuVsx1XghRBgga+wRylk9K6K0sXS8mcEYr5D/mlPwpzAIL5PWXNMrbUJzdttT4KfGTzdvxkk+F/uKJm4D+zwn/yvRaYYbDvu3OfeZq3S1dUQKbs0ylwLbaCA=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=GG5uJyi2PsvOB65KJxnuab0qoKpz5UE6KaZL2VkWzQk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798604801800911.5579633221145;
	Wed, 30 Dec 2026 05:26:41 +0100 (CET)
Date: Wed, 30 Dec 2026 06:26:40 +0200
From: Igor Velkov <iav@iav.lv>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, Igor Velkov <iav@iav.lv>, Detlev Casanova <detlev.casanova@collabora.com>, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, Hans Verkuil <hverkuil+cisco@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Diederik de Haas <diederik@cknow-tech.com>, Jonas Karlman <jonas@kwiboo.se>, Francesco Saverio Pavone <pavone.lawyer@gmail.com>, linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from probe
Message-ID: <20261230-062009-re-ef6aebf6@iav.lv>
In-Reply-To: <20261230041724.3140293-1-gahing@gahingwoo.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv> <179606297701.348956.13811482124364500509.b4-ty@collabora.com> <20261230041724.3140293-1-gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_202652_727586_04BFB050 
X-CRM114-Status: UNSURE (   8.47  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
> The patch itself is fine, but it uncovers a missing clock: vdec_mmu in
> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.

Thanks for tracking this down. Please send the DTS and binding change, and
mark the DTS part for stable too.

> Since this is marked for stable,
> could you hold it until that is in, or keep the clocks on from probe for
> the RK3576?

Holding it is fine with me: it should not reach a release or stable before
the DTS change.

Igor

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
