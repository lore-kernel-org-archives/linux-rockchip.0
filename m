Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597E4606A329
	for <linux-rockchip@archiver.kernel.org>; Sun, 13 Dec 2026 14:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rz52rcf6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQBxc9Um
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l20wE0FWlt2zuonXMYp4f/hz4Ue7qIexomEjoqodVZ0=; b=Rz52rcf6xewW4/65PqxjVQb9q7
	SKYPIh2hqOaQXBPkeTKIP7EQmIZ6lsxVYyJ8rzbtp0rDkAoeL62nVupcGVsJDvBkOvsyK8alSG012
	bjZFfWpdkeJ1kkye+9CZrEoi3Xd/H4Hq99G5njzKaqJPMZ+AGH6bHw9zqnWOvOYGKesPs9w1JMe8/
	QqDJRMDqWgk1xHkte6N78yVpgEZ06F7pJrtLuAySJh+rCt9wijtFGgHh8Om5KEl/i1CMD5uzfY8nT
	xvQnTg0EMDPeMekFE4YilOqRXyNqobD1csAwCc/gSI1ze33TasHEJtSIIbjVwftfFp623chRncGxH
	lijD4row==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckqR-000000059Jk-1jYW;
	Sun, 13 Dec 2026 14:46:35 +0000
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckqO-000000059JP-2cAt
	for linux-rockchip@lists.infradead.org;
	Sun, 13 Dec 2026 14:46:33 +0000
Received: by mail-yx1-xb12e.google.com with SMTP id 956f58d0204a3-6806c12999fso545632d50.1
        for <linux-rockchip@lists.infradead.org>; Sun, 13 Dec 2026 06:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797173191; cv=none;
        d=google.com; s=arc-20260327;
        b=rXowRnjp0cEb00NrpOToyFMnkwgqF7pIjkS32isfHrQNAVBXT8RxW+nqCFQQ45kKjZ
         eUbW0mMIOrwiiFrZG25bOvNxmkPlcPjIaaX4gvYNKli1cXbTgbLkaUYWXQyAY7wUjFt+
         Gw0T2no0GKr7XmObe6EqSNzlB2ZU+mCI/KnWzQQQvi86DIRW4p4gLrAdsa1d6oFzsLNc
         jVT7mnT4ZlQyG1xlgU+HPbmh87SClgNWaXcN46ZKsriYazEkEmacSm5l+m1DtGennbZQ
         H2zz+NGhQeM6J/EdsV8QmPeRu54hCbEhFh/RoxlEquvKMc5uckOC8m5XDEYI0cLIpkM+
         t0cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U4birkmte7vv7QxrzBjPpeUYg4BZTFG6ZegS3WIAbbo=;
        fh=Wqxc5NaIY5uYYEuSs+uIaz5vEIhlxeCbsA+BtmlwNFk=;
        b=abbnvLVsGZmArMr3DwY4JM+YwZ/39M0jobXRnOWgEJXBS5w0WHUESQVdWK/Qg0FBha
         L//Dzcc7SFehnGQVse87kL4IN1A6BttiSKcb25hJWnU0CEHKkWPzGio/dnwzbms4mO/h
         ClQ+cAr4Z5gy/n8Ocq/YgIUF4CkisW/abeOF8bZZIn1k6J6vLTiXghTLDv9J1QoHrUHR
         VFjnhC+MpE0TVrHaXzZf7WK/P9cwZyV5osrHFGtxudqkW6GABTSf50QzMS0QIYmudD/g
         CEyFki4UP3QAtEKi4tn5TErSWyPGw13+WRRfXaCn8YYPR2Jm6lyRapvG3KOwJi117EMx
         GClQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173191; x=1797777991; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4birkmte7vv7QxrzBjPpeUYg4BZTFG6ZegS3WIAbbo=;
        b=JQBxc9Um1DJxbIkZSGl+WIfq4wMqSNBZ/YrSMxeVHyorRYlhnL9Oxeidf2j82rJtZc
         O6po84kfpedrwy68oYdDH6jMfTkXKEcvvXpK1L/9AwyVC/fYo9Jc5W/lkGdvptN4ij9p
         UrW0yvFOD7sJfnWndAb3piEbOTI6MCBHl449tXRFinGKvsesHjbmBTbVnSSrtG4gAfaV
         9NksGMkdPUlk8A+lnMHOrFfa/YbqbG8jp143oEXyeN1u5CU/ZB6rWij4UVXSczNgqeKb
         WhyHD9QoEPAbT8YIp9/WBEVZI7qjc/0NuewlEwV2doO9dXfdPUdXvBvgLxEFpmHcwaC6
         npqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173191; x=1797777991;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U4birkmte7vv7QxrzBjPpeUYg4BZTFG6ZegS3WIAbbo=;
        b=niJnNMMUNVwjncr6PQHTW8hrDbLIpZBDn6NEc8W1SIgpzDWbtUCRUPQiGYN3HiVs23
         TXYexSWdlsl8vHFH1avGwNOLgw3mYbrUXD4wWNbg+LhwHvuvOYFxq2Z0ejjWuWkH0u3v
         2uWdkGMmFtHS2mhVXlz3n1XAoE00kOtMS21XwovLWS7luswXzN17suQaiKQjP8YYk2JY
         ygCrfZIf1pRl02CVd8l6ALfiM1FQia+Ky1Cc9A2z8LlRDiXF0lksPWT9JM8V/y1jZTTo
         PuTi+/zcSXy2dRQ/x3fDQL8wmgW+tnlBTH4vQFnd+mlw9kTb4a6IF/hS8rPDe00AmU+d
         1o5A==
X-Forwarded-Encrypted: i=1; AL+hErHF5HHCBzDXs3jAu2Md6Bu3/1PFAviVq2JVduJCyC/5OEFKB99liJtXNOSoCijxR8M2zxGRJlV9H/rL1sleBw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGYCg90u92TPkU39e+cw8g0+sBkRKuWROxFY4J12gtPUawzV+Qh
	xK2/bBqZWTUavTFbKOymtvAmxLwxPEaviFqM/dzJco1qkOc0Zg6jpbdTojy/KVtiD7xwwuI2n3E
	REf9zaCfMS+bhDsWnV3DGTPwj8dRRf6U=
X-Gm-Gg: AZFdTZemVQOkU7Db01EYqCfVGYXKweRahC6+tj4gBE+uu4D++1Yb/yS4gEK5DfMSsdc
	oGtTz3f5wKyJFCBcTxX/7uveNgrh2W+yamKHxAMfWBVUaw5k1Fhr40otu9UkJt6O1QQ6n77DYr6
	LA2hf1fG5eHiOAzOwpjTATQaC7kD4SdNSUrf0gCSihrrvV2E/3tEps99rSnqep9Ad+uFW1ntIwS
	iNLoEZ/lBOR7ETDi5y3FWN/dJJhKfaE8cx6coFHSWkma9izJsizVDRFvEJsJTOtLXN/fJkbRiye
	Vbwi+MBGTPli6Y5ehTvIrWWn72ImBJlaE0caWS0nmyujhz9M6BFcJQrnyoNVs8pwND4fZViY8Xm
	ywuv8+fQBeERuQe151TAG5QgsPzEejc+gNqFrSTgX
X-Received: by 2002:a05:690e:b81:b0:67c:1dca:808 with SMTP id
 956f58d0204a3-680644c8836mr1633830d50.40.1797173191184; Sun, 13 Dec 2026
 06:46:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com>
In-Reply-To: <20261202100555.3122236-1-gye976@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 13 Dec 2026 23:46:20 +0900
X-Gm-Features: Aa3M54rD5eZdthg_2fQ0fAiEL2Ibh9h68roJ3hZwOQD5zpfAWkmAm2wThrhMoj8
Message-ID: <CAKbEznvVxLQ5Hh5RDaDPhnhc7ax=v_i-16wr8yoUbWK-kp71=g@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Philipp Stanner <phasta@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_064632_687215_30EA9045 
X-CRM114-Status: UNSURE (   5.56  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

Please ignore this patch series. It causes a performance regression
when multiple clients run concurrently.
Sorry for the noise.

-- 
Thanks,
Gyeyoung

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
