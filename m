Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5418C606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ryksKkAp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=IB2DF8oC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4nxVkBM/WkyG8NCf7IqtMabDIr7foZhHLOT1uogx0Xw=; b=ryksKkAp01PDNa1E33wK0DwgxX
	2ovMDzqgfAOAWwD9z9IMD6LMcqwRIK9OJBukjQcgdeiGrYPkTyNu/a0VdRaouLwgS7HkOoNzlvk8x
	6dcA9eHByRf4jmu3Fy+tXO2GpFbLy//33AI5J6id8Zzcc6MqcqIulRz3dt4snhXwfMn8SYAbQ3f9h
	wBd8FWHIEC0nY20c9ISdfzQAtFz9FRsJhxafuisbx8zpPn0Uzxf7UgVfMziQCNckHryfRGqFdnTbt
	cicBcYYEU9WHrGxOvKrmChSdCqpQERaHS2d71Bp9+rxT6jaktM0HmtNcEMO7qQemS0czGSSqs2NOZ
	ahN9rSWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb8h-00000007nf9-3hgj;
	Mon, 21 Dec 2026 11:01:11 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb8f-00000007neP-0SFa
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:01:10 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5285789c88.1
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1797850868; x=1798455668; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
        b=IB2DF8oCij2JloYzkD2ouZRRbO3wiaVNwWco6pY5soVPeUOLu8HZGDZ4MklXL0QxnQ
         zYPFonMpTl8FZbzOE9KnwU/uT5DnJ6/0mkp780EcJPZYpeEg8OuIKflRWjaYN/gTjaE9
         reUdTikQPeOnLMPmxIjvazesr+zTB6BpQgQ90=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850868; x=1798455668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
        b=WZsrFYqiOeRXPo/KZWZz/OWFTpCC4jVBtI/fHXPaw/l10gaIoCZS1owssQUnZDtX1m
         nXzfITbRNyd8WHkU+ACUqO/EFjfV2XnwNOguKzcT24PaxgZC4MnI7g8GPi1JuigWvAPC
         fVX5yK9xPlo5neeXFHwq1vCPgO3REmY41CP3ZmzT1Qu34Dayh5VlDBoQ1XKP/GYf/f/3
         qxdWnNsVZupwtUWnjZ4WoDk6hPDTcG+W7qzekbqRs/4vKuYIhMn9SINS8TXwWqI6KeG7
         Hn4VqjD/QWZ4r9+c+Dy3gKffUWsu1PRvIrRpvjJ5fU+quOp/9hgic6UZA4SRE4pOokOh
         9OWA==
X-Forwarded-Encrypted: i=1; AL+hErEusdImu3RctEu0aCE9MzFlLktiHE3k/WA19LwJ6zK5job0vUQt0kt68mACX2j/jSpX76Io493D4An7RuQLlw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHvuZj0Xr3yHI7+W3GiVT+L4877V7Sqxti2KvCjpXpPyToSuEB0
	F4CDfi2iJKPxzmK0HBjPVl2nEEFN/V1QbeLfkIZkkyAlfVVohak1/FNm3c7r5OXIrUY=
X-Gm-Gg: AZFdTZe9AQRjhToSLiUZmRtymjZojlkQBKVpQZQgjtcslDoVA7/s7nsWYK5XY1ABgKk
	h/0bi+XUVVwhUFTHN4omJ6vDWtldKIFM9xVOwAOZ7rbJ6fu80ruASLekf0bQCBGd2i5q4BJUzX6
	drvHW9/TCcYfeHJlV8pELHE0mtdNUlJMUyrcgkjpRDv9Yp9dnZ6THL9lw7GpTFvHPyEBeIfXb8u
	FgyKajM+UVOuq6r/+wU+i0hOgbajlwUI2sxqKJ6oBKJcxi5TJXGyKYBEt9DVzcizKE1toZ6ku0/
	uVf0G3sHH+AG7QJAB0HGlVSYSh58fik/0uKUi3JLzOABpBfG8I6c2FRmuNn6c4jbDPEUBGTLvLn
	qAAfDis/IB2hnqLYzbTaxaRBqLoi5ja/Eh8qVuZg3yENAhhjWwE9UH82q4swTLG4OfCN3Hf28/T
	DUBi0s+88bnvPUV6QZ2ZcZfDfee6FqqqGyR0RPJfyTgHmHBQgCBvOQFB0z8SuD6fiRML0CwoSno
	TXGUW94qPcUBrF+w4NbsQvMNVgFnr8an1KxsE5Sd11g1eDHrH2Jp4myxrMl61uJ/cXS3+mKBK3i
	qBJkSrMH6m5J4uhBKIUpeUIlxMgSn+59Pd+2VDsXYYJgiyuLwODXB/y19AM1dW7q/kfg4XIuyFL
	JL0Uqzod2888ugU7m32SI+s51E/vmczcDLw==
X-Received: by 2002:a05:701a:8155:20b0:1bf:6d99:e6f7 with SMTP id a92af1059eb24-1c14ecb6114mr6581355c88.9.1797850867842;
        Mon, 21 Dec 2026 03:01:07 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm12909219c88.4.2026.12.21.03.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:01:07 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Midgy BALON <midgy971@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v9 00/13] RK3568 NPU support for the rocket accelerator
Date: Mon, 21 Dec 2026 20:00:33 +0900
Message-ID: <20261221110033.22844-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com> <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_030109_590435_CA1073D7 
X-CRM114-Status: GOOD (  11.49  )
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Midgy,

I tested the accel/rocket patches (05-12) on a ROCK 5B+ (RK3588), built
as a module for a 7.2 kernel and compared with the v7.4-rc4 driver built
the same way. Two problems showed up.

09/13: rocket_core_detach_vm() leaks a runtime PM reference.

	pm_held = pm_runtime_get_sync(core->dev) == 0;

pm_runtime_get_sync() returns 1 when the device is already active, and
it has taken a reference then too, so the put is skipped. After one
inference and close() the usage count stays at 1 on each core that had
the VM attached and those cores never suspend again; every further run
adds one. With pm_runtime_resume_and_get() in that line the count goes
back to 0 and the cores suspend.

11/13: the error path of rocket_ioctl_create_bo() oopses.

	err:
		rocket_vm_put(rkt_obj->vm);
		rkt_obj->vm = NULL;
		drm_gem_object_put(gem_obj);

drm_gem_object_put() now ends in rocket_gem_bo_free(), which
dereferences bo->vm and undoes a mapping that was never made. I hit it
through the -EAGAIN of 08/13, with a reset pending:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  pc : rocket_gem_bo_free+0x3c/0x140 [rocket]
  Call trace:
   rocket_gem_bo_free+0x3c/0x140 [rocket] (P)
   drm_gem_object_free+0x24/0x40
   rocket_ioctl_create_bo+0x2ec/0x398 [rocket]
   drm_ioctl_kernel+0xc8/0x138

The task dies with reset_lock held, so every later create_bo, BO free
and reset blocks until a reboot.

11/13 also does not apply as posted: the rocket_device.c hunk header
says "@@ -28,7 +29,7 @@" but the hunk adds two lines ("corrupt patch at
line 29").

The rest worked here. Recovery from 93 forced job timeouts is clean, the
iommu.c:157 WARNING that the v7.4-rc4 driver gives from rocket_reset()
when clients are killed in the middle of a job is gone, and 12/13
returns -EINVAL/-EFAULT for invalid jobs where v7.4-rc4 returns 0.

Thanks,
Sidong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
