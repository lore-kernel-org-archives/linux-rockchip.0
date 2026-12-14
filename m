Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD70606A33F
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 12:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o799jGDg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dq67v+6m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YVDR4ryYMBZkUSVIW+kIlzUsccjaHayGNft8xA4kXMo=; b=o799jGDgflx7d2hMMPki+Pq4tm
	r5rKA9zkBjRhpYtSxKACuovXS64kD84zFG+3rq3zJw7E7hx3z20V0vydpIeuCyMUdSRxRYPSuZACl
	BE2Sv8JsEnwYnyAlAWWVUK/1b9JJGenHm7HzDvylaSuvX5WhUNewtRNNZa0bBFsdlyyblVzxYDjm2
	E2a9pFydoPKj4l5MKUgIgsCbmJx26kkiUCqlznQKMQBkOGC0Vma0+ZrxCpllQQpVQ8xLiqgpXfopM
	mnOpgHyR5GW74AhJ7AN8RuUztSQ96c3L4fYJXFyM0xOJAIlK1qy1Ed/rTc8dNfLnfiNphCbQzTvKr
	BqxWe6kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Dm-00000007Tzq-494i;
	Mon, 14 Dec 2026 12:32:02 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Dj-00000007Tyv-3ARN
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:01 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2687841c88.0
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 04:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251519; x=1797856319; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=Dq67v+6m5uph98MeH7u+3RH0vY/aZwbbsIrUjNigcc8z+IqbnsOLv7R+FxzxhJw3OG
         M6i7RneieDd46wTabdLI9CQ3QSKeWmY2dJvWjff/f3wvXdYfHS0z8PjW7Me/CQ7sQ4J4
         oz8QwPQzZ0yl1ZzW7sIgv9YAWI9wSzKyA2o9OMJx7cF1icQpVuIJEtCcPn1vzla03/Za
         UNQCaR3qsvZ8Qn1RL5VdI/bZOzFOqbjZlcdJHmWHyCCWulMR3p37ezBoHv6as4jSyMSP
         6kJqFz33wsbNWtLEixlDVAOkjX5CEiCd4ztNqklUU0koqkAicr7R3WKtzQLO+dVAC3Zz
         z7qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251519; x=1797856319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=bTBu6yXbX4fkxcTXUNXeXSn3J/7fDVn7JE0JgYoRKbsS3C/KJk+o4dI7914UFeaNIr
         OuCvvD6OJ8+IfJGnw+1S9pUXR4PeFUii+c01xqRPbj2tGA7FZrFQIYeBki18wHKGIMiA
         yCV7j+2HeMi80VcI+xRarsB3zAse/eyeTR1oALkC7fXM223ytvPkUjGW0XNLUmb2nTU1
         3BS6MMhLctmztN6V0XByFwkgIKHQHR428MvZhinc7xXCwwsubzpP8FmBMhig0VKXPpEV
         JXd1EefVmLe5TJU0BnFF3TOotptdg7HOOHZdKnR9GX4RUYDzYfo4qTaEzmBBtWeHn28F
         e3bg==
X-Forwarded-Encrypted: i=1; AL+hErE4wFDqETtU927yneH3pvh1rrCxT7dW0OT5bv2ft4KP8AJxuzUrsNob++QDbQG0j09eT7mBNh2c0kjgQpo+OA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+IHPNnqE0YirygWB7WJ8CSgy7o7F1j7q5wfV3vQZc+Ne6DvYDu
	ZpEDmWpVCVtU4dibgxkMyYa48LdPFLYdAXTjgW3apTW9EMjujEGgPdOE
X-Gm-Gg: AZFdTZfKAMsn1H/HrYLSakUtlszCCiJzwnma0PNZRiB8s667QD26ItbZfgISYmgQLwy
	AV5Q62wPyh1pQrEd/nouXiDgXPHPdnOBq4ITRDCg2LDl4mncvrlMwEKvrLbJD8m/X8PDSpRCsUt
	qnsviV2C4l4XYiraFMW3KVPWoMyMBhPuspQeuhik5wuKVxUXti41Yq3h/f2aOBSHAAp85f1v7sY
	vA/2LQmkNZ0YYjXrtjBX5mdT5fNfmGMKf+D8LDnAzUOQFf5jawrUQ+kad02qOLKrsPHVocF0mjS
	bmb9zrf1mqo84zOAL7Lxdg9p6OAZXJgR1CLN7apAmOEkNQnhuUmpmN9HI2n5mPJmjlriN2uStzt
	MARU6KZp6+RBXJdj/6wGVDEXpXY8aix/AFAAyfODT096W1WtkUrzLZ370OxhDA8exBjz/3noCh4
	hCXKKwBBGDbGUr84zha+T8b3OOS7yjOAi+qA7VbNJh7n43kpGNUdrljpIBKFbHe44bFw2w/JYx5
	W8Ysvi3WNa2m6tO1RLMOIju/UiS9LeGH57HipsP+l6p4uAkhvRWMW+Hk+4eRK/ibt3NDilZIugn
	VwJDCFxRMLi6Ar7uoU41FIOzTZd2yJ6VPxCTXDx903RXTGWqES6bOy9Bf/EfdtXogewLyhq3MgA
	=
X-Received: by 2002:a05:701b:2415:b0:1b6:1656:5104 with SMTP id a92af1059eb24-1b621b93687mr4792979c88.41.1797251518650;
        Mon, 14 Dec 2026 04:31:58 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:58 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before releasing the file's BOs
Date: Mon, 14 Dec 2026 12:31:22 +0000
Message-ID: <20261214123125.1896111-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043159_868943_B2CA2F07 
X-CRM114-Status: UNSURE (   4.87  )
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

Hi Arun,

SIGKILL during MobileNetV1 inference on an RK3588 laptop, v7.4-rc6
with the whole series: 40 kills with no job timeout, no IOMMU stall and
no iommu.c:157 warning (without the series: 8 timeouts and 7 warnings
in 10 kills). Details in my reply to the cover.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SIGKILL during inference

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
