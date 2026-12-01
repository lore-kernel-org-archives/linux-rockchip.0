Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD5A606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 04:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XDq03APM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=mWTmkuLK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aO/UU8f6mYDyNAMQhfSccFn+Ie5KCMBQtKEDzloGhCw=; b=XDq03APMlhA5qddE/g7mJHgoaD
	G8IXZQK09RrjvnHBvjYEHHL41f2QHRalo/Vb7W8soTjr+CFgZMSPRwz28kBgQImcwkoMKSkTFGhRD
	SMHWfvrYvAgwQajpAcjzDpL/fUTv3FiWSWf4HRTwLRzpKjy4Glgi6Pgyo/PESXLbuEdN0WjBW4gA6
	ZbLc2lvBzG2flTFbi/VZ0erapYl4fRb282gZ0vomY7GVTszWB2PDe83aXE/hekwjNx7hdu85g5oKU
	HXNiWpRQuYay6+skdmuH17nzjtt2Y6gylXZQn2YEFP+iDrMRFhCbhemoRE17GjLNXUG8hN/DJJ7N3
	P0rzm/BA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFSQ-00000006ZpO-3ckO;
	Tue, 01 Dec 2026 04:27:10 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFSI-00000006ZhQ-0bSa
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 04:27:08 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so7151240b3a.3
        for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 20:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1796099221; x=1796704021; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=mWTmkuLKrWHAYjVakiyF1TjFUv1gfgVXop28Q0UMyNhBpqsvZlRXaHESO/LSvO1A5N
         1vSokAIy4sJEkSevFc+16IGjl7JkkZhIM/AkGAr2JXjao6ymHbn+wZYX4WIo1iKrJvN6
         WAHhivEMhND4xYgImug7UCtHPe3o69e/1BIdkb6/MMQuRkulCcsPuhEFeuD0kQtyHJCh
         /Gp8fYfannDTXeCEoSXxDNCE16nfuZiFn+5rD0gn+EJHu4uiysExPoV/8Mgwk3Lx2Xj4
         mDV379lQ21VVvHsfAR4d1QnimyjR3Ve+DQxYkwptE7EqKbxLPIADhTFSOlD29EWAtDHX
         gvdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099221; x=1796704021;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=oThm3iQ89FQ0BnUDkBpWxmYB1vLJgwu9EOfpOtnIINRNcgthyMuSfsCjwIRf3isp/B
         mHVKTlwpyTwS/5LXPnILxcPDlNdITeld0u8QLzxHB3Jz6KSrQ1kbBy3peUgsJknvoHDn
         qka9dllN4jq9du7SHUzmraTFSzR3ykDdlMsCJdDdJPbWhwAahgKfbQFenyrLLY4Ve9Mx
         cJwX/e/+VZWNw4dVoPyexrk+WEC23eBqA8nFuBA9AsFGyCI40mYqBupBcQ4ov2POrUdR
         aGvfDhArKtgR3f+EDM6bxgQeLMEYRuYd1r8dEG46cDc2NaCOGX2Oed9gagDiAw57eq01
         dPZQ==
X-Forwarded-Encrypted: i=1; AL+hErH2/6JxTltuflJl+p8Ci9X+nLAQUgz3FYhgw31QwTTaeQFXm6vtPPHgJvN0ALpWX6Mfq9x3Ow+e/kNLN5UKkg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+PjBv2t12bcGV8BrK53IHi2cM23L6fwRQ4sXqPNxJxD1hOmkgU
	hboAHTkACGaBE8LVrZzo73DeC0hI2n26zNpE87+UZAS0bSqJB25nPGebbd7wVLErEDE=
X-Gm-Gg: AZFdTZdt6sNnO3qcsVtqbxJG5JlCMkwwWfrqHnHEg7bJBjT7ENWoS9Y87tweMyv7kan
	tM483m2wg1X7AMegeyhs0z0HenSyJjPfYvU/fJ2UwpB+jz/NoyQ4jYvqnK5W09Z1hRdF5F//QLC
	yx+TWIiv89XTr08e3Hnlqpe081ljajqUQEaPa5Oo0ALTwAJz9+ATZBDrmewekoEeA7//a1FAyFy
	ANI/KJe51YqZspfWIoa4DD2borKTnF6YmZ/hynKL9M2vld55FpZpSsEuawX/YwdCg/VhpoMQWpI
	efn9G80+gwRNSuXsp/9i45PqffETy8bL1lVrpNkRvuw/HRs3io3ov7dMjlpc1qspshFoavM1/29
	9G+FZrQiQ9Gap3Nuq2a8rOCsoz9VP2TBTUuCeOy/jypN1fI4FAUPo2znW+H4S2JDr9gxs3kcRfn
	Xhq+mefBau3YW4M91k3o1wP/WZU3yJDHmgIuL5GpsQC+HPCJu8yQx9frVb+IgMGh60St0pZLdlA
	9echxTn6U6rGN6zuvRQzY+/fp2LKYzZaYFTvvGkYBWPy2eh7o+RnmmPntWjMMrgiTxeZQJrf4VV
	pjv58/K76Nq2+NSPMNoQ7+Lol7wxox09shTjRl1ObnjhWIQeHweVgzoXymSz9Ut5Nc9h4Dk=
X-Received: by 2002:a05:6a20:430a:b0:3f9:bcb9:30f1 with SMTP id adf61e73a8af0-4014c3508ccmr41699107637.44.1796099221307;
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Received: from ?IPv6:2601:601:600:2b0:23b9:73f7:5a72:1c44? ([2601:601:600:2b0:23b9:73f7:5a72:1c44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm19222523a12.8.2026.11.30.20.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Message-ID: <bad938cae603f60b550f7efc1c5f37082cb5bab0.camel@null-ptr.net>
Subject: Re: [RFC PATCH 0/6] media: rockchip: RKVENC v1 H.264/HEVC encoder
 for the RV1126
From: Dustin Lundquist <dustin@null-ptr.net>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>,  Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner	 <heiko@sntech.de>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney	 <bmasney+clk@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Sakari
 Ailus <sakari.ailus@linux.intel.com>, Michael Riesch	
 <michael.riesch@collabora.com>, Mehdi Djait <mehdi.djait@linux.intel.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, Gerald Loacker
 <gerald.loacker@wolfvision.net>, Nicolas Dufresne	
 <nicolas.dufresne@collabora.com>, detlev.casanova@collabora.com, 
	paulk@sys-base.io, ezequiel@vanguardiasur.com.ar,
 linux-media@vger.kernel.org, 	linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, 	linux-clk@vger.kernel.org
Date: Mon, 30 Nov 2026 20:27:00 -0800
In-Reply-To: <cover.1794666330.git.daniel@makrotopia.org>
References: <cover.1794666330.git.daniel@makrotopia.org>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_202702_265861_7B17CB09 
X-CRM114-Status: UNSURE (   8.21  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

I tested this series on an RV1126 (GL.iNet Comet "RM1", RTL8211F) on top
of mainline master (v7.4-rc5), with a small out-of-tree carry to bring the
board up.

The H.264 encode path works. Via V4L2 M2M I encoded both v4l2-ctl's
internal pattern and real content (an MP4 decoded to NV12 1280x720,
120 frames), and the resulting bitstreams decode cleanly elsewhere:
H.264 High@4.0, correct GOP (IDR + P-frames), every frame valid. The
PD_VEPU clock tree (2/6), the encoder driver (3/6) and the RV1126 DT
nodes (5/6, 6/6) all behaved; no oopses or warnings during encode.

I did not exercise HEVC.

Tested-by: Dustin Lundquist <dustin@null-ptr.net>

Thanks for doing this work.

Dustin

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
