Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2E1606A339
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 12:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aRio6UJC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=pUIp7Kq7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9mgmREFNy2x5Rgn6Cjg3xxiK0AdUEFqlS1B8s1OFNGY=; b=aRio6UJC3TjjQo+IlFqL/iij9K
	lI43Le05NRlEfqLUHngtJpmf6H7TuiJ0snGQeCNCYvkP2/Cbg2EB5tRN6fKpyj1kXSaeKgoRppfKo
	QmOM9srTRUxuRn8mf0ux4rCX+98zGqGclxOrECA30uuSiSxUv2mFk04P10Mk5dmXSA1jkoTfoBzXz
	PgGb37Esv3SpThBx6rrQimOxBRuHx8e18goGaaPsL6OgbQOP35kc7akjr3Gc4uIBoceS/nFx9xQny
	gUHoccHz6aFQWR0U75StdeJm14wRfTMq4vHeKeeOBMwswtuF59wQuHkNx7jrp2qAKlP1VkTMC/bhZ
	HPmTtqAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGbI-0000000BxgY-1wP6;
	Wed, 09 Dec 2026 12:16:48 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGbF-0000000Bxg0-0vrG
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 12:16:46 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-387486ad5abso1610526eec.0
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 04:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818603; x=1797423403; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
        b=pUIp7Kq7GPZ39o/OkE3kA8jFZmBXFS33u7Ril2AdWP6FC7Sa9zoIoZHMkCByq3tjFt
         zinXMAEvZtXHEMySTDU8W/zU7P8Kt5IAHZrHi15hYtf7NHepX1yoyaT7L38qmldU38PL
         cVQ4fqpgCR/JsDYUzlkysnIA4qepcLZ6B4qr4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818603; x=1797423403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
        b=DLc54i+3QJOCQKTTZljLBVLJJz/sqqRGNAzEqgMKHKURzifYcvv9t85HH8f/Few7JN
         t43lbI075+OUv0jFiWVbQ8juFgwhMjSmXX/vQrLmy1pGVwnRYV2K3yCsOzJ5kV53vVeI
         adup8FyhUmsVOAB+fFv3VBgSS+Klf2Vr1xdMyTRbBHkO13HPueZuhaj0EvaU9XKKf+zk
         jyw/PeElKPTRBMIReeQzHJ5pVow3kpFCpKVs4880IjaIhHEtW55qWuVVBZx/nRMhksDe
         Ne5pavgHPSMRHjsRsn8ch7+p4SmDvLtSDrXhkGDI1EmTPTEkOCbYEu0FRDfPQib/bgeC
         s3/Q==
X-Forwarded-Encrypted: i=1; AL+hErEi9s6R1ELBjnjp4JqTuz1rd5gToH8N9RBBG36wriD/HkS2+/alqqFmFGTn79sjcGuRFcNF0VAbTTI5XLBfDA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHWZhHDeZGV00elEzQLRQD81c8iKGfkTERO9s444sKbjh95ou4e
	NzA5fV1TOPzgRcdfsF9Y3w/m11UhWlzT3O7Eui8VC8PLKi47gqc9Ifh5F0ie6A63Yb4=
X-Gm-Gg: AZFdTZdEKojqxxgSS4L7zDYIkclpoVy0XUkJ1tOFRtyt/lriO33LfPnwLxdYGZYcMEv
	A88aE3nRAXWfMo+LXdNhf+3vS5n0EVZVqkErLsNP/1Fwkf62839QR0mdfp5sWyrDz5KSgDFSNBt
	6vLOeZUhZXo4yKurR3XkiHMaj/iACnGariprJppgKZSYeo2ONCe+NOae3A2CEZ7BBIsNAMtkxUR
	8ZvlD1/kb9kvySREQwmDYubeLMpENrwb2HCoppA+KQbIeFR8LXNMip7a7utzNZS2J0O/yLdgTfZ
	TEU68Mnw1+SffDw46rK/XrjrsH0GcMhJ2W+vUGE31auNekx6HDCgFlbgJ/a8Y3NEPjh0gNo5XjB
	s+jpbYvhNysZ4ZUwF8AmSOkYPZ+0+2E9GM945F5t721DSq1rQEC4WRyoNNQpI6i+p1iRp7KoE/y
	XgCNw7j9OoC1VhpPVhqBcUKdoW9P1W91v1C6FD9VmDIz5ol6WdCnN/TkPRkfIq7nqbFCcswPQP0
	+H3ts1DNQkPB3q1ntdTutX8tscdHoOx7nwYCQZaBjgKZyjt38JMbn/oXBGP5GDfLZYnnPE48t7o
	/FGmdWTCCXj+14maWqJwgIt7BWuy2nVmyZjExf6xH/dfFEjPQzsGaAc8/tIJXIsLlqs/9IMSkrX
	I15e87qzg2nDW
X-Received: by 2002:a05:7300:c7cb:b0:387:4c27:ccf4 with SMTP id 5a478bee46e88-389bc42bb82mr2297823eec.4.1796818603276;
        Wed, 09 Dec 2026 04:16:43 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:42 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before releasing the file's BOs
Date: Wed,  9 Dec 2026 21:16:16 +0900
Message-ID: <20261209121618.432800-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_041645_276328_77014D29 
X-CRM114-Status: UNSURE (   8.12  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 07:17:12AM +0000, Arun Iyengar wrote:
> +static const struct file_operations rocket_accel_driver_fops = {
> +	.owner		= THIS_MODULE,
> +	.open		= accel_open,
> +	.release	= rocket_release,

This conflicts with the fdinfo patch [1], which adds .show_fdinfo to the
same fops. The resolution is trivial, whichever lands second can rebase.

> +	if (rocket_priv->last_job_fence) {
> +		dma_fence_wait(rocket_priv->last_job_fence, false);

run_job() cannot run for this entity once drm_sched_entity_destroy() has
returned, so reading last_job_fence without a lock is fine.

I also ran it on a ROCK 5B+ (RK3588), backported to 7.2: SIGKILL during
MobileNet inference gave 12 job timeouts in 10 kills before, and none in
30 kills with this patch.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

[1] https://lore.kernel.org/r/20261120141225.789350-3-sidong.yang@furiosa.ai

Thanks,
Sidong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
