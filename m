Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF6E606A320
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 11:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CmRgvJ7s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OY+a1xhU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IVIteye9Q27Z2SvI2HyLXlU2Qaoxnmbxi9c3UjhtprA=; b=CmRgvJ7sVgiv5NLM9dghP4WYek
	a6hNS8zoGVuCeHULMwVLcDpJlgthFUAbMVPus2eLP/jVNB6dA62bIh0elRU5/k2BYm435fTT9XjDW
	ieleIEfv4B82mrDI9vKnAIbTUDnQeTs8sNBqPaHOFAtG8qgBBpDm8Lx+4FFsEsmZ+Lvph11D+QdZ3
	x5iGu+J2L1rzgsr2wrFYAO927XJ2eGjGk52OF+sIoxu4fQMVVNYUD6nOWcRMMMke8GzOXBf3bJYTD
	dmfcC3e7FRnnM35KKo2z/4ahVbdr6uOQwFf4ecK8Im8HuSff9WuMiiaxblIJ9GmrbRf2QmulIbkb9
	PFIXZWjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLw8-00000007Xmv-13zx;
	Tue, 01 Dec 2026 11:22:16 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLw1-00000007XhP-2e3b
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 11:22:15 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5163953f8f.2
        for <linux-rockchip@lists.infradead.org>; Tue, 01 Dec 2026 03:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124127; x=1796728927; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=;
        b=OY+a1xhUiXb731bmjE1e0AcGzoOJ7DQh9ThbsZVrjKsRqBbxhDRDXOtkiAc3GgRa3b
         EsSALhsn65fu6uqQnBvjfrDMY3YFjJ2ZYscL6QGkZYcZ3DGMYJtRnMo2gjviHE5tiE0a
         qUQTeq+NCSPg2dowOQzVh6kN5OqKAyIyMHV9mp/ZvXHYO0ni3z/yAw4x8DufBPIrHTBT
         k8sHwnRDeJUvs2wZeU1VxTqvW9KqAljqtJRVdh8Uv/yL5J5+WR8mpkEgRdX0YKxjvENS
         7OIPrnp04qmGtxF4tyjQ2T1F7KRvv+VeyEh8yUh0lQufruRjw/mWpnhsTxVYCLE2QhLD
         MibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124127; x=1796728927;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=;
        b=YJsbupA1GFADbPJH7HP0v8UCLy+vv9ZFS3zrm8s1La6/rhQP6DWxGuxmf/V6+f5hSS
         /9Slkh9fOiHw0kiCCmO/MuLgy8LVj+kpYSjiWKe6WRmdLHHxSiqx1UaIS2Xscpg4uxAX
         vCWAUYxQYX+mPHoaeUHrKcFdys0lg3nm1c4D7di8ROXn6Q+KZI2695OxUGpLYE9E7AFT
         bYinWTGL7OA8DxIvw+562dw5PSX1o76+HrtuyfTN+ES1+Ctc5BHd8wOWEZUmDPlbEQCx
         gINqFc0+U9gjjLjHFYjFUMbal9O6K9sL3FEehM76NzQA47HnMsO/hRJdu3PG3fuu+sA3
         Silg==
X-Forwarded-Encrypted: i=1; AL+hErFL/odCYSBQOo0fH10LKwIoEjM2tRk0/pSszLgkjyTm/VaybeBGgQvgoConSRHTBhP7JhAX5NjINNPl/lt6Ow==@lists.infradead.org
X-Gm-Message-State: APuU4Z9UTXh1E4DuKM6ntARSpbxeikExBWIbiieCeHHClVoAhDWDh42s
	VC2mPyBm1j9NoIjRK8k/AcqLCIqXbeHlJDDpOj3KQIJ/B54ZaezNV9je
X-Gm-Gg: AZFdTZdT3+ZYyKY/kaV2ZZJWRP52ropoQRF/LSXB+7kLqHZr7U5eQ+RbnUFUKbUlkY2
	kUH58E7zPyAXQTP7Kgcci2wVENKT2rUWX6EhcgXPEzxfhlIc3lbNKfzDDKSSvV03aDkN2PezmGJ
	7Jvc+ma885QdVsAFbRkRy4CAcqDzrTFWuINoxsCcWwSNN88FHSK/2f09HxSpFYrByrMR7nQZwSb
	mGMW11MgKdhlzY2Fmjb83eJqyHUhp7dHLRx+yRpPNLidhT+2QsW4RVehblbBw2K31CClk6cJxQT
	r3SAOwN8JPvPNuD4aD2/BMDBSxvDDbjpFGW2XVvOcdWSNN1KZWd2JQ8K1pU6j2ujj6ebu+1klgA
	cMyT5V7HvYkZIICTvyDTy0cXRIgyQq6uwMJ7XpRAW2vrEECQkvXBTCc0+qWVLWXTnWfCrGhdCHJ
	WfVRjZNz+u4tU/q5H75f+ucAu4cJPzTuJcDjrq+XYnCaGpl8ijqTS2k0cFG0UOeNxsJJGC3Ac91
	Mvxn6kbH36eGSv8bnt+I+mZzVx8rpGNYxkL2iXpMdT4l1CuaqQCs1rQMEUhJhtNpFnyGJKOGLYw
	7ucz7+0bH4YEYhZ3kvyoFcLOU96tcYH5E1drPvRXjxpf3Ik=
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bb88811c82mr694942795e9.12.1796124126739;
        Tue, 01 Dec 2026 03:22:06 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm72545503f8f.8.2026.12.01.03.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:06 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ye Zhang <ye.zhang@rock-chips.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH] pinctrl: rockchip: Check the error of the pmu syscon lookup
Date: Tue,  1 Dec 2026 11:33:49 +0000
Message-ID: <20261201113351.342509-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032209_718138_19F73109 
X-CRM114-Status: GOOD (  13.17  )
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. Before commit dbd2317d7b9f ("pinctrl:
rockchip: Add rk3506 pinctrl support") the probe returned the error
of the "rockchip,pmu" lookup. Now it stores the error pointer in
info->regmap_pmu. The pin configuration code then uses an error
pointer as a regmap, which leads to an oops.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Return the error from the
probe, so that it is retried.

Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
Suggested-by: Bjorn Helgaas <bhelgaas@google.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---

It's one of three related changes, but for different trees.
See https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/

This is based on the for-next branch of
git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git
and applies to its fixes branch too.

 drivers/pinctrl/pinctrl-rockchip.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rockchip.c b/drivers/pinctrl/pinctrl-rockchip.c
index cad602fa41ae..76e6ce2d52bc 100644
--- a/drivers/pinctrl/pinctrl-rockchip.c
+++ b/drivers/pinctrl/pinctrl-rockchip.c
@@ -5022,6 +5022,9 @@ static int rockchip_pinctrl_probe(struct platform_device *pdev)
 
 	/* try to find the optional reference to the pmu syscon */
 	info->regmap_pmu = syscon_regmap_lookup_by_phandle_optional(np, "rockchip,pmu");
+	if (IS_ERR(info->regmap_pmu))
+		return dev_err_probe(dev, PTR_ERR(info->regmap_pmu),
+				     "failed to look up pmu syscon\n");
 
 	if (ctrl->type == RK3308) {
 		ret = rk3308_soc_data_init(info);

base-commit: 948b743d6ce070e3d6a31806b8aab4f151e69178

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
