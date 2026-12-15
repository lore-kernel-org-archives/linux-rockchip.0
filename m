Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E8E606A31F
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qe04By3e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8gvUsiw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N0C8hfi0BLWsQ43soaRyN2SoGc6LcBxQ3T0GunLsuJU=; b=qe04By3eQEJlbhCwiBtLBaxUYU
	krwh1Nmd7DRv7imNBJgShO2RvzTPCxCZrNnxOAjj6JSoCncdcJ2r0/33bJeSlFgXBSdWkxhUzhwN+
	J0Rg88iUt3jTx4TKOUc00Sgchl4JNAHn3p3S8FlSQ5dQIY3GshfQb9RT6jvjzGWCyuHfar1XGOUGJ
	5g63N9vDaET37GKgFxnurnESkfyHMkXXqIpY4ubJVYThK6iTrXuGGvZPs7b6Pr/dwIADTZ19zzCJA
	AyiqLkKdR29Z206FBzJYOvDxRDl0/7zcETaAnMddctp3cnBdHI6jmOEuLpJxSK+q2DGc7wQIecNwM
	s1+HeRHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4d-0000000BEZS-1I7K;
	Tue, 15 Dec 2026 17:12:23 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW3X-0000000BEOE-0Icc
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:16 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1344289c88.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 09:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354670; x=1797959470; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=;
        b=K8gvUsiwMzFxq9GGzoF0+7s0qS2D6tQ/QOE5q4UiGJ37nvOWCWw8ArHalgtvf5bVXn
         sK/HaU112RrH/wtCO7zmZETeNexhQ1jloSBIPsktzth9FPrBNtjpPSMSOahj+VB3Pw3n
         MI5Q5ezndZ+8i15fCd006ZRoS96hzwvNN4mWBIX/GEyQJTZiI3YrL31q6dTZbaP66TvO
         jq9KqR6rPS0SQRZWjSBzp0fSlhlZIBj1q29wGb8T03KPI936KrtjuG9cT6QXCpcNMOye
         7Y+JrTK/PtfN5I9x9Mng5RBJkJ7O6iIdVFOpCY4PmQ76c3dWobtpJdeM4x/tRTbs+YD7
         cwWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354670; x=1797959470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=;
        b=0nhdYXtOvAnjzo7zgMp1pU7QWXVDUxeflHMO3zs/QHhkbpTVNHWdFxTomjy6iN/vnX
         IE+d8zPsFihu8+MhUEfJKnfbuEjnz2VfXq/8onbSMnBADMpvpq6tjveAFccsR1qEAjfx
         3NFu5UpRCCg1XIPLEaHcrDlxU9BtdOKhi74R4NoK6wWveGq/9piM9t444COTNIuXIfqC
         xtLNOyRX6UxNPTXqWWrjVLZ3lxnHQ5tBL8SxKUViQGl6Ll+8h/1/GUIJ5oub9PzFohGB
         5uNVJNfizSR5selkeNJq+rQ6heZ8dogb02Rpgzk0V7Lp+mIQ+Y6llkI1qXO6PXlQt0xp
         nlDQ==
X-Forwarded-Encrypted: i=1; AL+hErH4Ek1bVrxF2z/wMXrEILunMoUWu6TypwwUhGWwJbWfIZ6JLiiHjkP+J6husuxPfXAaTFUbY9bVnlX4nJzoYA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFEmMCvJ3vQZY8KmnbgqN4g3aXj1qgdKdDGow8spNRAG4y+bRUY
	EvNGyzThKEdwJB6D3VJ/0IikBsdrcUulBKB2HvJD1Sw5TrZrBkeFbskX
X-Gm-Gg: AZFdTZe/Yy5E89cuHzpK1Hj8ypu8GXolm1e3b0ie0RCX3vIooNMWg5RNL6dG6d48YyC
	Srexx5MU1/wiv9Qfh3Tgee3pV0nqA713UuuhojoKOB5c2Niokb1gak2BhDMLJwTMGOrYHHJO1sY
	u+uqXXmFyhHSoR/qZPi0lI26gPuOJ6CZGIcKgdY7JADz2rYX+NQ+qNmtyNmc5iurBetMI7mopqq
	0O0jjT4JHZMcIqaLtCAwatOV7MfyGDZGuo55IMLaSFBiOYlIbfjBqgBiSiQU103UImsYYvpucWn
	bXKjFuWREiBS5jnWW/M3SNYoUaYSTxrELGw0LzxEJpR3Fv+LLQEYLafvURiv5XRXQEaYUnFeinv
	OtvIN3RmIhoQeuRTZRPlIkCMNQIGhoPAcdNWs48nqErvRchPGExIA4WbxwX/Q8QPJntX4c+w2wL
	6Bx6IWR46T6qtDfQV2YrVMZBzyy0a5CXsgrTEmZjd16x55S5sZ4nQhjnHkq84HLwEotVeuBcCSY
	7HyJXqmSNhZELQJza2ERmRgvNxq6/Z10eM5K1+exBSPWCN2x//WmhE15BFBMReshL826vKwQX+w
	+JM8VlnxcWGjwXuOy0SAQMMWzs7yBYCvo9ZoVVJWcjzLVuTMZsTypYfn1eWZHivacklc7+GcZfs
	=
X-Received: by 2002:a05:7301:686:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38a40b4f8camr3811036eec.30.1797354669597;
        Tue, 15 Dec 2026 09:11:09 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:06 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 4/5] media: verisilicon: Restore the encoder raw format when its reset fails
Date: Tue, 15 Dec 2026 17:10:46 +0000
Message-ID: <20261215171051.2074901-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-4-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-4-07357d84a64b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091203_669634_992B5556 
X-CRM114-Status: UNSURE (   9.68  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 05:00:56PM +0000, Arun Iyengar wrote:
> hantro_reset_raw_fmt() sets ctx->vpu_src_fmt to the default raw format
> before hantro_set_fmt_out(), which fails while OUTPUT buffers exist. A
> CAPTURE S_FMT then leaves NM12 in ctx->src_fmt and YM12 in
> ctx->vpu_src_fmt, and the next job reads the third plane from IOVA 0
> (v4l2-ctl --stream-mmap).

Hi Arun,

This is what I hit on the RK3588's VEPU121 with stock v7.4-rc6: NM12 and
YUYV input faulted in the IOMMU near IOVA 0 on every job and timed out,
with the same v4l2-ctl --stream-mmap. With the series (v7.4-rc6 plus the
laptop's own patches, Sergei Khomenkov's stream-limit v3, then this
series), 1280x720 NM12 and YUYV encode good JPEGs: single frames and
10-frame runs of each, and a 50-frame NM12 run, with no IOMMU fault and
no timeout.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
