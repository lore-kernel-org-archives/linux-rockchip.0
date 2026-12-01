Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0035606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 22:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JkD1pIqq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=itTgwShc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8j7OgRD6otovSr8d5XbI+bI5JF/nPpVbUg6Idx5nq4A=; b=JkD1pIqqZSGHXXhnuJ6d2eWqIX
	xOkCxP1LSN/zzvrb9X3+v8xtyugQ361W48tC9ncjAL+fyYuFnbXJc6FH/ZSfiytLuXodgKLBLREdE
	+D/O7o1hMfIi4RnlwyKedYhEV5EK6QSAnjHzEs8Gr4OAZJb9t5DMu44S+b94Lzg7Y1e/SUFbwvcrZ
	FFXZDtpSYiDVXwvkIDWCNY3VMCXouFHS9etYRhJVLMwHEQ32+2qy+7Usmxx34j5XrbJT/Pc/QZSTV
	XA7U69jZp/rV6/bF6js96sHR6+bavf+DjI2WuB6zu1jNOPoq6UZ3yPHUxT6xQgYDLlpIurVenArcO
	CPBa07wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWZ7-00000009Zha-1Kyn;
	Tue, 01 Dec 2026 22:43:13 +0000
Received: from mout-p-101.mailbox.org ([2001:67c:2050:0:465::101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWZ3-00000009Zgj-2c8z;
	Tue, 01 Dec 2026 22:43:11 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfGBF5gvtz8vQV;
	Tue, 01 Dec 2026 23:43:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timsurber.de;
	s=MBO0001; t=1796164981;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=907Ih+vsCAS1ABVWULwEE5Q+e23d05p0iE5yVc1rMCo=;
	b=itTgwShcpMvf2mfxw39qvFS+dIx5tKYSdObu+9FyA+nicbyv+oYZh2NH8fL08C4478Mmnb
	jT9REklA28X/LZJvAQPo2swp2DpKtEmjvxy20MjxcOFv9BMMal9C42r8EXW3FwlzS2WiB9
	ZpXVnxfUPsfMUDy5K0zQ8+a8vXqjsFIkzhmFAd0W+MmYkBjHxXKE4TUc7zAb7S8YO5SZlo
	7fUNwVskiQPEu6lJSLUV63YYGt4wNYgzlI/OYMUEbpIuETCYWhr1R/5A/M2tEkaI2iB1TM
	6Y0WfFU1D6JFkOgSHz/DBreXJudJHqVZfdKzed0FgT3uxEgCdwWLoIqTMNTnPg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of me@timsurber.de designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=me@timsurber.de
From: Tim Surber <me@timsurber.de>
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Reset the AXI master in vop2_enable()
Date: Tue,  1 Dec 2026 23:42:35 +0100
Message-ID: <20261201224240.28157-1-me@timsurber.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <4476d230-aad2-4514-88cc-77535b2e04b2@rock-chips.com>
References: <20261125204511.2867433-1-me@timsurber.de> <4476d230-aad2-4514-88cc-77535b2e04b2@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jfGBF5gvtz8vQV
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_144310_136417_07E4C4B6 
X-CRM114-Status: UNSURE (   7.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Cc: Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, Tim Surber <me@timsurber.de>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Andy Yan <andyshrk@163.com>, Daniel Stone <daniel@fooishbar.org>, Sandy Huang <hjc@rock-chips.com>, linux-rockchip@lists.infradead.org, Maxime Ripard <mripard@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, Andy Yan <andy.yan@rock-chips.com>, kernel@collabora.com, David Airlie <airlied@gmail.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

On 11/26/26 03:15, Chaoyi Chen wrote:
> On 11/26/2026 4:45 AM, Tim Surber wrote:
>>  static void vop2_disable(struct vop2 *vop2)
>>  {
>> -	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>> -
>>  	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
>
> This looks great. But what happens if you place
> vop2_reset_assert_deassert() after rockchip_drm_dma_detach_device()?

That works as well. 

Would you prefer it this way?

Best regards,
Tim

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
