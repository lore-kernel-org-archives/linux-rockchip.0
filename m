Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468F6606A33C
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 12:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PSMf3QD2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyZ/Pd0q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kqf15cnS0CvlseNT0A9FsFU+nZuuED7pXw+mwqWHEPo=; b=PSMf3QD2h8uOUvobE9dZL8V07R
	7VzW/KSvWcbx7VV8LhgRU2JPLzaP4rDPQc1WMwjKFPtfI2zU+Qo9BDRneUoZ8aFbJDJG0+i5ZivhV
	URZJYRIucz347HviBpyj5e6tJRNWqGCVn4qGMT+jx3P1gR8mIpn/hZqqKeHVJQ+IILvL9n/zAW1gz
	0QVuDei54+VkpLBaGbRq97MtfMchRrMgruHP4HCJHN6g2Qd8IiP+xeKbb0RZawdnefvyhg6yhEkHO
	Xyy2ctaGx0xfo607xrO/3EZhLi2htCR3xkj3r20TRwhdGX6Cwv4rzFDWZ/Z6J8HdC96ewMFjOhc5Q
	FSohuTfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5rl-0000000EZVi-1HoC;
	Thu, 03 Dec 2026 12:24:49 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5ri-0000000EZSp-3qO5
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 12:24:48 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-385c497bf94so4769376eec.1
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 04:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300686; x=1796905486; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=seGvA9TcMyUIpDfQMFDJ4t0lNLAt7vKjYrs1NfM3/4U=;
        b=lyZ/Pd0qpsL9bqNgg9o47jhP+FGffCJikYkqlc7d9fKRExGXpYp9AKWg6GsqCf2oLb
         UY/BrO6NwXlT6NRfYqgVES41IJQWlDxquWQoo5Tk9cmjnCPEykV3+187oc1AEadAM8gv
         iHJ1nmRxa0A97ePDAcHJEzmWFPWERV1mn6TPNHKM9JKA5RxhV04MxuagTPxmSm1pSHXF
         2oVjiqUEBfSC6KL4099zBqtwcuYto4mcOB7loJ640902g+MVx3E/vq5XV/gIGZlYOVVL
         3L/mtSsUMDpaSdUBGJi3qHb3asxckhcgmdYfqHAdzxvPFVnYHzFJycqLdqBDYyOyrcVg
         q0nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300686; x=1796905486;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seGvA9TcMyUIpDfQMFDJ4t0lNLAt7vKjYrs1NfM3/4U=;
        b=mdsOsmB/8FlIzQM9vJa4TvdTZaaT2x147paVQz9Uh/h7HsukXlalS/pjpxLjWMAlwp
         BPOf7XDW9s7NOTGi0ulS6HuhKO63Cy41CghsdJwyF50tWvMBOK1DuwR/SyNyMq7jj2it
         vzIf5DYGdhaW+z0+pPgeWit2PSaNjtvadTzbwebDxnvEtCGU/vEsUjakyWbqvwPkTaQW
         EU7bM86VemIm1PAXUATybvxKBc9hzrguE52vvGxNVfWUsij1tYjuo+kuxbeToF/AkHog
         PXI0Zym7r98OtjYd3LgRR2gz8/tLwZ5GOt1MgL6kT4G0q42aN6/1e6IX8rl/fKslPCgK
         RKJQ==
X-Forwarded-Encrypted: i=1; AL+hErGiQsOWEyL0+Qey2J8dWlvL+TndcRELDL56iUPa2358NeOmrgmsjmr5LeSEYsTpwh1dqP5+avods9g3qiv5gA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9wWl+VS8wTMYsqFoDDxBVFzwyl8kndhi2fkejp4inf1z3mysiV
	kZgoXBlMr55id6DsUhLbd7/N1pwAbGZfVq47poLaXBpfGc0i6nevKlYp
X-Gm-Gg: AZFdTZe2L1Mgh8YsW/1oCtVSbd/w//dqG929Ynap/7A/+Re0nwtnzYI8P2zuGZuTeob
	DVB+ZPUDE+LUmmKlZQWxU5LHOe/DmvoJXxs3yD3s+vNE4ycH71vxhbXi0MEgB/fn2a7V1qN8i/r
	heSaFcL6s3FL5vd2ZrsvCfmnjdnmX1buKmR1C8jGgj8R/4X1qpfdJwuekclnjxijx54ZMrZOh4z
	CkAZ6MJ+eHkvnpN6r8RKmdVDVhXcSxvjFMqRHwCeEmfN8YhXPQ3C0zqdZ4qkWY7VYFG7caTesXS
	MQYdaGqCJzHPTZgLQ6PFBZqTvLi+akUDAAtnUj1C4TR7GbTRYeT6ak9/b5Vf8q6kz3AHpkka9s1
	OTPqV0Wrh3nxPU2VpCVRG3N7XpOdo1RWwoXBAE8l0ueNRYuRcAeKUfGl/eoK/FLWjv8yNxksyh+
	IXY3U09Nul7yIXUuBB9dxDedan10Vg2TLyhkAPPt+LaGrRTfl+YNwGPZdgmFVR+3uu2ApboAifB
	IQOaD6nPaqJlkDcVQmKYn58AThNEdxcllRK8wSYgf9O15aYR5Zl6amKDo2PDDGAX0bq0Cjktb0B
	c9zHiC6SgXsPEiHj6JjO3hsZh2YN63o45n1DyRD/lHwxm3RIxKZNq/vZzrYYAPgrfSjGWo3Lahc
	=
X-Received: by 2002:a05:7300:ce11:b0:381:a037:b060 with SMTP id 5a478bee46e88-3856e63b3dfmr44427406eec.9.1796300685606;
        Thu, 03 Dec 2026 04:24:45 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm108777099eec.25.2026.12.03.04.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:24:45 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 0/2] nvmem: rockchip-otp: Add support for the RV1106
Date: Thu,  3 Dec 2026 12:24:10 +0000
Message-ID: <20261203122416.682071-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_042446_959753_D1782B58 
X-CRM114-Status: UNSURE (   9.69  )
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RV1106, and the RV1103 which shares its blocks, has the RK3568's
OTP controller behind six clocks and six resets. These two patches add
the compatible to the binding and its data to the driver; the device
tree node can come with the RV1106/RV1103 dtsi, which is under review
(Simon Glass's series).

Tested on a Luckfox Pico Plus (RV1103) on 7.3.7 with an out-of-tree
RV1103 device tree that has the node as in the binding: the OTP's 0x80
bytes read the same as with the vendor's clock and reset names, the
board's dtb validates against the binding, and dt_binding_check passes.

The driver data matches Rockchip's own driver for the RV1106 (size,
read routine, clocks); Ondrej Jirman's port of it to 6.x was the start.
Written with the help of an AI assistant (Claude), as each patch's
Assisted-by says: the binding's rules and the commit messages, from our
out-of-tree patch; reviewed, built and tested on the board by me.

Weihong Guan (2):
  dt-bindings: nvmem: rockchip,otp: Add RV1106
  nvmem: rockchip-otp: Add support for RV1106

 .../bindings/nvmem/rockchip,otp.yaml          | 38 +++++++++++++++++--
 drivers/nvmem/rockchip-otp.c                  | 16 ++++++++
 2 files changed, 50 insertions(+), 4 deletions(-)


base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
