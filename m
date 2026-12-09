Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813A9606A33B
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 16:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R5OPH7gl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6dQtNXe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=up6ojJa84331/b2rv6DTU3+0FRd6Mp1aQR1oaD2GgsU=; b=R5OPH7gl+h656ASzeSjmLHlajt
	mIxBsOgVJLqPyjuExyxsi42tCxu1V5ErtvGKLhyKZxzjKQsY7M4l1+y9rSZyhXlWeMnQIBg9Mahdh
	oeeWzt6MW58lJ4QbKWBiKnQ8tdjq53VWL0wMePmFLfcINqRu8HD8xEGIdBdntDlqdHvXs9t2OzZf4
	uNWNrN1hc4ojHRtjmu3XCwVM4RwaZH4MKApAvCel+UrfKN/8pRBSUWmT3m5Fpt8zrqAqArryH4UtT
	Si/sRqW8CWKQdLK3boPfJztlI/HvNscddNsa5WacBk29pJ1ILDml3/UVqgUH9pSHYysvHFf1zyDeb
	GknZFbXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKSW-0000000CcFs-2F8S;
	Wed, 09 Dec 2026 16:24:00 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKSS-0000000CcEG-3oAd
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 16:23:58 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b6fc6923f7so15198617b3.3
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 08:23:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796833435; cv=none;
        d=google.com; s=arc-20260327;
        b=qx46ZRBOK4Sm8BHzeS/hPVM+u7G+BCF/kLk2NL380KHvVV+R4lAAfF/p4jsSJGs1ZF
         OfBO2ho+sgNyrMbcFNwLc4TbwT5S0dJR3b5OpftD5s+oO1QUfv+05TW7Q81Yy8hlpbCT
         +FNqhSC5yVOUGR79w/3sGPLQ4dln5lzpb1G7AAD8hTpvU0KOcNhnCPrSOCKqKNFhagds
         W8ADXnpOtqRh/2W4L9sTaJc5dfGxEGkx514uWev8ikqCVgVSCh6uIAcanElFm4mefugC
         SgxQ6T7YB0+4rcOp+oSlmnGdbbm9G+7EUh983w0jIV5FN++jWsd9FjfYYs+P10zszpVd
         Pe2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uz/Jfm5Mx5rj6Z5AHuMGjTs+H76mdjHOcYxlxAWu13A=;
        fh=njnR4oyTpOlJCR4AE+llTqkx6O0FiCKtBe00OyKwWFo=;
        b=BavLHKCbjfVSiQZaxjjAiIJ5w+rxaEhfogtuANmpisBdYeLjSu15ehv7wFICiK/0hc
         kecqg51FTckhVS0t7ZAQOM/yDDM4lnMRZV/m0fibtew9UVUFJv6vbNZ6UrekPMucF5wY
         neNOUZjoL5+cBLdUfZt9saQPR62CmUyjcjFUrxE3McuHcQvRmJErgMxCTqpsZ0fKEC28
         6+J8EmtBYirhwzTZwhLceQKT/O1FiQPTMEf+WX4lfM21tQFYGT2PKhp5rXM6QdKXJlxY
         atRT3maIplX8R//G6Hj2+oNdBrRLThcGLOAVv2h6L8strHon3/ZPM9fXnbeuo4I2ls0S
         TfqA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833435; x=1797438235; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uz/Jfm5Mx5rj6Z5AHuMGjTs+H76mdjHOcYxlxAWu13A=;
        b=G6dQtNXerF4AcZ2xoHzxlPN7A45ZgY/yzXcVxWu8zsUiiuaGkjbwVQ8y4mME+x9n3k
         GRR9FaNkKTOTNGt/BOE9/gdrCFC7MTjFM4tPGIi9WZgwFH+Q3+vW2Ngz0p6Wg3SeA4Ac
         uApLo5czSEcTSxzENzIoGfyDOPmHOUnTfAX9AjRfSMIYeQ/n1gNPxeaCz3x1WdE0TLDr
         kHY75fY+pLsv1wIbgqc3ZNNXCs96PQ2coDsAz2TO0pX3sUhOIIdyQ9hKS1S1v++y+B52
         AhbINY1cpskkS5tL5noVECZQVHGrjllGn+DWU4jkaZ3cpE6juBWY1MpRN61hnqZfS2zo
         ZFfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833435; x=1797438235;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uz/Jfm5Mx5rj6Z5AHuMGjTs+H76mdjHOcYxlxAWu13A=;
        b=y48qWSuNZOnjRy7kHflCmL/TkigNzDlRlinzkI//EDpht4EsWQx4pqDjTizldGKwHo
         MboCY9Sfwm9S3O6gACtOrklS4CU0WQkZ7rOmKqnVNxZoaeMcHgFnVfC0GZ4z0ujeSOgD
         FUmE2Ih8KIrgso5HHsj8lH8gnSByvTTuo6tAGg/1yfK7VamrPExaO+xO8qaCyXX28Xcg
         K2emQJB4+UguEXOjtW+B3QpKPFqjuA5TnO4ai4uXdclLStT38fAvXQZ6korNEqxQm3PZ
         fAo6XFmsD1QOZR6ceQeHDBaYoDWYJH5MVV316RNhrV6qfcxWN1IA+1MgbWu4gNb1wRrE
         OgwA==
X-Forwarded-Encrypted: i=1; AL+hErHoceG8cfmU/1i2FJ7zIiC1c82BFUs6Uq7hyXG/6Yx13PikDgMpJb8M4VGWSNqiqxSYayVhFd64/c6Ov5x+Ig==@lists.infradead.org
X-Gm-Message-State: APuU4Z8IxnNPlRc3E8NfUIR1FnI7gupuvReXCuK0p7UJwuGkU0ttNliQ
	X4a6eoQD2nz8xLcZgQuUJ4VYXjhO1SWMn97YBXoogqodXQa9YU5Mgsyde8XJL3AHWdGYEY4JaHt
	p/UhUvdfS+saOaZFiLtx7jPb8Is6gXgc=
X-Gm-Gg: AZFdTZcpDylu4M2CRGqFGZ8G+Cbjv6tt8mTRs3NNsqkqqnwSjnhmJXlVg6A7QNODJHL
	lhj3N5DERvACdoxmLFQ0Dr5R0yFAzl2gsO3seiGsQ5eMhWfc7uIqJi9f57XUMQowzfu+fsCmk0H
	J4QIb0RZMp6RHBX0Obo74SjWOoD6XH13dz3y0qqJ6+oZP66WHK5aeXIyLinLrozAl2pcKQxvg6C
	Xxrvysj85CgQ9azuLORdEu+4ZwHm2QC12Wl1cuJBzp/aZKAmJS/9E/mJ4zr6PxBH+BQJldg14tT
	9tLkK1TnEkmy5eykcqkd/dcJoAQnKDc28ceVGc+m2WVa3wLbwK8xsoZHV/6R15PWpKLcgCVkzGu
	W+PVSiincdYKon2BitkQNjaNpr8qFcnpk1R3ehe4=
X-Received: by 2002:a05:690e:a49:b0:67d:ad09:ba96 with SMTP id
 956f58d0204a3-6802dad8701mr1220341d50.19.1796833434940; Wed, 09 Dec 2026
 08:23:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com> <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net> <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
 <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
 <CAKbEznuUBefS+dB5ZjaDMZYTm+YGz405TX36vDGY5wBtvo1CtA@mail.gmail.com> <102a2bbe-f55c-4a6a-9ab8-24b9756cc925@ursulin.net>
In-Reply-To: <102a2bbe-f55c-4a6a-9ab8-24b9756cc925@ursulin.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Thu, 10 Dec 2026 01:23:43 +0900
X-Gm-Features: Aa3M54pUBstzlk8CFn7ujm2Cu1l_WM2SgBGqnDxdF0rRpo5ofKZiyKP5cBJavOc
Message-ID: <CAKbEzntitHCETT9cnN_if7wmmbO1Xq6TiiBQ+6BHJycBAS==sg@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: phasta@kernel.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
	Oded Gabbay <ogabbay@kernel.org>, Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_082356_964263_EECC8525 
X-CRM114-Status: GOOD (  49.31  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tvrtko,

Thank you very much for the detailed explanation and the pointers,
I really appreciate it.

On Mon, Dec 7, 2026 at 11:26 PM Tvrtko Ursulin <tursulin@ursulin.net> wrote:
>
>
> On 06/12/2026 08:34, Gyeyoung Baek wrote:
> > Hi Philipp, Tvrtko,
> >
> >
> > Before answering inline, here is how I see the problem. Please correct
> > me where I'm wrong.
> >
> > In short: the entity-to-scheduler step has drm_sched_pick_best(),
> > and I think the job-to-entity step needs the same kind of selection.
> >
> > 1. Why this need is new
> >
> > - GPUs so far: the hardware spreads the workload of one job over its
> >    cores, or firmware assigns the jobs. So the software abstraction
> >    could be as simple as one FIFO per client (the entity) feeding one
> >    scheduler.
>
> > - NPUs like rocket: there are N cores and nothing in front of them
> >    that distributes jobs. One job runs on one core. So software has to
> >    spread the jobs of one client over the N cores, and one FIFO can't
> >    do that.
>
> Some GPU have engines which behave the same. For example video decode
> engines.
>
> Different GPUs solve it in different ways but all cases I know the
> essential part is that there are multiple entities.

Right. "New" was wrong, I take that back.

As far as I understand, the only difference seems to be who decides
which entity a job goes to:
- amdgpu, v3d (the ones I looked at): contexts or queues are exposed in
  the uAPI, so userspace seems to decide.
- rocket: no queue in the uAPI, so the driver decides for each job.

Adding a queue to the uAPI would also be an option, but uAPI can't be
removed once added. So starting in the driver, where it can still be
undone, seemed better to me.


> >
> > Tvrtko, you suggested giving all schedulers to all entities and letting
> > drm_sched_pick_best() spread them.
> > The above is why I kept them fixed instead.
>
> Right, but I don't think we have any disagreement? I did not mean
> drm_sched_pick_best will solve all your problems, just that you could
> use it just as well. Or you think it would interfere with something?

No disagreement. Nothing interferes, and it should work. Why I still kept
it 1:1 is below.

> Lets see.. and keep in mind I don't know rocket and have no time to dig
> into it so maybe you could quickly explain what wouldn't work, or work
> as well, if you gave all cores to all entities?
>
> Presumably buffer object dma-resv are already tracking the job fences
> correctly?

Yes, they are.

> For illustration purposes let say you do a stupidest implementation and
> round-robin the entities.
>
> In your patch you had jobs P, [B1 | B2 | B3]. I assume B* have a read
> dependency on P and that is.
>
> * Job P goes to entity 0. BOs marked as "write". Core 0 picked.
> * Job B1 goes to entity 1. Read dependency to BOs from P. Core 1 picked.
> * B2 goes to entity 2, same deps as B1. Core 2 picked.
> * B3 goes to entity 0, same deps as B1 and B2. Core 0 picked since all
> three have the same score by now.
> * Now P is executing, Bs are blocked.
> * P completes and releases all Bs.
> * And now all Bs are executable simultaneously on separate entities and
> separate cores.
>
> At least with N parallel jobs = N cores it seems to work. Perhaps a
> problem is that if a client submits more work before the previous one
> had completed the entity to core assignments are stuck due the DRM
> scheduler implementation. Keeping in mind you round-robin entities on
> the rocket side maybe that would cause bubbles. In which case it could
> indeed be better if you handled entities and core assignments 1:1.

Right. rocket queues several jobs in one submit, and the entities
can't change cores during that time. So picking the entity without
looking at the load, like round-robin, causes the bubbles you describe.

To avoid them, the entity of a job has to be picked by load. But then:
- the core selection of the entity-to-core step moves up to the
  job-to-entity step,
- picking again at the entity-to-core step duplicates that selection.

So I fixed the entities to the cores 1:1. This is what I meant by "the
job-to-entity step needs the same kind of selection" in my previous
mail.

> For the DRM scheduler addition, I am not sure how that would work. But I
> would be interested to read your RFC if it is not too much time to
> sketch one. Probably from the code it would be easiest to figure out
> what is the idea.

Agreed. I'll show it with a small RFC.

> And as I said above, this submission model is not new. Many years ago I
> was looking at same and similar submission patterns which were common in
> media transcoding. I even wrote a workload simulator to evaluate which
> balancing strategies work best.
>
> For example synthetic workload descriptors such as:
> https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/benchmarks/wsim/media_mfe4_480p.wsim?ref_type=heads
>
> Or:
> https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/benchmarks/wsim/frame-split-60fps.wsim?ref_type=heads
>
> I don't expect you to "grok" the syntax but it is essentially exactly
> the same problem space of a multi-step computation stream which has to
> fan out and in between narrower and wider set of GPU engines, from start
> to completion.
>
> And then we would load N parallel instances of each such client and see
> which balancing strategy achieves the highest occupation rate, or
> highest overall throughput.

I didn't know about this, thank you for telling me. I'll look into wsim.

>  From memory, what tended to work the best is to look at the engine
> busyness. And since we are considering to export
> drm_sched_entity_get_runtime_ns() for driver usage (including rocket
> fdinfo!) perhaps that is one thing you could try. So have your 1:1
> entity to core setup and on each job submission pick the entity with
> smallest usage. Either total or based on some sliding window period.

Thank you for the suggestion, I'll measure it along with the other
strategies.

One thing I'd expect: the runtime is updated when a job finishes, while
rocket queues several jobs in one submit. Those jobs would all see the
same value, so with the runtime alone they might all end up on one
entity. It probably needs to be combined with another metric, such as
the queued load.

I also agree on the measurement tooling from your follow-up. The RFC
will include the per-core occupancy along with the inference time.

--
Thanks,
Gyeyoung

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
