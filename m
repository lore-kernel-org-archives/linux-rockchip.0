Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C140606A32F
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 15:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=COoUbPXy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LWoAARBK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbJxCdmk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SLtiAC0UP7alcJsAQP5E/nEmLQ+xXqRpVvGvLu50mFs=; b=COoUbPXyzmJBKEgMdT0WVZnWCM
	A7YXaYSMPKJBfotGnNX+izEVXx1sSji1gxERyLo02CWu/BCOlgJQ9m/ZLco8xPMgmnZJJ9eSgKfmM
	glwsUg9vyRQNJEnOlYWXQuJ3mzoyQfztk6+aBPbrmwHzs543eQqLW2jKgB7K86CU6oz+4hL+NXG/E
	XCUpPctuYBOrkw28bFZOMeDCc4qXgJoDBMuhX5lNwP8w+eII/s9RujsWxWrdByEBzhcsy8/ryjCCM
	1vFqhhvXxSXLoqJqLiZidM0TdRc7hKWqwx+HCCnKIlH5M9sXTTG3a5ChchBz/fb6HwRSpW2yZ1vrt
	Yu+D5ySQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVIL-00000000lyJ-3DwS;
	Fri, 04 Dec 2026 15:33:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVHA-00000000ldf-30fE
	for linux-rockchip@bombadil.infradead.org;
	Fri, 04 Dec 2026 15:33:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=; b=LWoAARBKQhBYUxQtoO5+QA8qym
	HLu88C/qED3BDEdu+myDWgqrDUsbaQy2RAFdjqQytH6bNczezILSo0d0K98udlMMhls86Be6R4+sX
	F+6pOnqF598qaHlkEmwnhmUfY7dHhXXKnCmyw10ctpMRHQ1gArxiOrIk0HSyT8XGvYo2UeiMF0wxd
	BWap+nCdX7NdPb/8CjqpjSY3pEiTz3c1C/Ptn2hXEoiODj2a5wh/6UaJA55h+EBxx3aCem/AWCfis
	kuER+sifLXezDRr5dSboSjRv7DQYZqh5r3PeGMs8VW9BfIJWFiXCjswGVJzE8nef7DVJHEtTX7WO9
	whnaa6Ew==;
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVH5-0000000EX3V-1uo5
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 15:32:43 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4b467581b98so8835875e9.0
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 07:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398357; x=1797003157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
        b=nbJxCdmkcrSOuE1GOg/DOdVZEhgPYd63K4Cg24vMaYFADaPCPyjyciJtvP430t+4Yq
         sOgF8ozYizR6RZQT0ENEO3P16EHWqCUcm8RadAhshCiVwhwlb0foeCKemI1JQLz6K0UO
         poYODbXTLGP39OzedSztf6phyzDQB9mQ4LbgZiDkeACyJW0oTUtnlV70Ov45EYEyGAjA
         ZSK1CiHUSb3D6ZNS49gWBbFCzrAoIBMAJWd1Em76rwHn/WV/7spVnzhbzJJO6Ibfs4VF
         uPwrhXjsFRboU7iSVRSFUfPX2NyhS6xJKUNitESEhlm6TU1EVcQ9gaTo2PUTzNQMw/HF
         aFPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398357; x=1797003157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
        b=DnBMi+TKiAsxDHfK9UUN6lYtVj2lGWBTDYlZ76GV8Fkv7eHStg0lQSW8IHWX/chO5k
         yR9SJKxhNiurXpLLilxVx5UOcb+33ixAuM4n/RL3ovOHaQTL1+bqbrXE15ykml+SVkAV
         IbcX3BZeOSfvoZhmWojAI43btQpBzF+9OuDSUfP0TS38UjMwJlWfWFTGWRjVkATXqAEJ
         VouIwc00f63cHmGDrvBV0P8LcnG8rmTRbm7IN8waEDeeuAQQ/M7io3g5+1Uu5eBF/s9j
         JNwhasaFb+M/yBf34wnpf9QL6bEESLFWyZimuldTkwJn0AriiBu+zlppcQasXM+++jAV
         4LXA==
X-Forwarded-Encrypted: i=1; AL+hErH6guT+6XsItUC8WUb6ncYbWgbh/3r+7u+s06rlPXogwXuRDkj/CalhtATU/vFdHDIY+X60tqVNijUebXwplA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZQFOPBNpjDtJMwBBDZZgpnXXna07PiW2w7SXFq5OccrFqmlmf
	zictLVVxEPM/RpWxxpoQy1sg880O5W3HgYAhhBWbTCuqK7qM5nAPCaU=
X-Gm-Gg: AZFdTZcjxW4tdShrgXHOB7iIjtnqbF1vB49Vz7mVv692VWds0tq2+41R+G5ujyYgaAZ
	UihQyA4UQ+x8mGJpAQjo4kPWFMUoKAymSBjDq/ehlylyrZKjrR1PCBHSRj4jfWdl3FkmlSi7MSZ
	WpJIixksrGp8CEKhoYuy5D7dB4JOO0fg+Hy6MRnVDCJvp44HtqAs8i6y5+rv9NXKK7+Ccf2YvGH
	USuzNcUK2FkGyb1K0yPGLImy63dxJd3frUvxNTmPfYhQwF8sXrnYCaLYm5aXu/aRmN14KST6Lyn
	NrP5Guxydbol4HXe/Im2AxcVFCKxGs8ys9lO/u3M960zZOQTlrAzL2i8iAxxXrkRDaLpAnlV5rC
	aCyewJnSPvyyTPXrZpHWJxlnBlIHQO21p33GitceYUdK/KMGYncopAE0ROpgIjEmKwOwrnu82Fc
	+zUkiy1wBhqx7+cm1gvPgK7cYGrLfD3zQpShjzdIoJHTICJlYzJZY/h67J3QOziNfanMnEZ5G17
	hYlcHCPfQC+UpZ5le2mNMVSnB2g/OgZ2vwo+9eIL7BU1t+GpsoUX0BXhg+0tUn23wkO6eS9ocXm
	WxvU5UdLEcHlrIKa21//4RYpEB8O50Ci/My5qVpfgFSpfxizGrDUrqkY1fonl54ETGm1cuqe1IB
	pUH+fsZrI7JIazMsW
X-Received: by 2002:a05:600c:4595:b0:4bb:6a5a:783d with SMTP id 5b1f17b1804b1-4bbeb8e9c5emr42962115e9.18.1796398357232;
        Fri, 04 Dec 2026 07:32:37 -0800 (PST)
Received: from localhost.localdomain ([151.57.49.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm65722055e9.14.2026.12.04.07.32.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:32:36 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH v2 3/3] drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain
Date: Fri,  4 Dec 2026 16:32:26 +0100
Message-ID: <20261204153227.7794-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
References: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_153239_575604_4C5D6DF7 
X-CRM114-Status: GOOD (  12.22  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Robin,

On 2026-12-04 12:00, Robin Murphy wrote:
> If you reach the point of creating private abstractions of entire
> IOMMU API concepts inside a DRM driver, you should probably stop and
> think "Why aren't other drivers doing this?"

Thank you. That was blunt, and it was right. I went and looked: no
driver outside drivers/iommu walks the reserved regions the way my
patch does.

I am withdrawing the series.

The driver already does the standard takeover. I think the real gap
is smaller: the VOP2 is not stopped before it is attached to the
IOMMU domain, while the older VOP driver resets itself first. I will
look at that instead, and only send something if it removes the
faults on my board.

Thanks,
Francesco

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
