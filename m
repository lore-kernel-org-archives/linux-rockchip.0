Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC6A606A32F
	for <linux-rockchip@archiver.kernel.org>; Sat, 19 Dec 2026 16:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j65jIkR7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vyem5oBG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LpJwAqonJuTIABVI0SWYnxahi+CwjTMTe3svsU76Ohw=; b=j65jIkR7jbqvKRFjo1yHNORzQb
	FmPJ5UDIZ91bbxyNI4M0SPQDVmduZtZjKJkHEVkQjjc3Pn+PKy9uzgIt/5erCzj4zTZvgnos7ySIk
	5vc8/fz3O6tcl3xCtbPalV6JkDPm8WN+nHIgkkwFvS8O1SZGLdobDdkAXOcAFYlCnHgCErOq+8Dt8
	LQ5opLvlj6jYzaD6/rXw84Fx6ZLPnkh67ypX0UpnVw5B1eJpBgiOwdbmsZXjwYgmzw46/medbpLI4
	EgcsIyeHhkbp382FepqQy3fFddNjX6hIdGtw4q8C5y+uATRd3KiOTIa8/R1QoJtzUsnMXdgFWvs0B
	xzI/fSHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewx1-000000056N4-0VDe;
	Sat, 19 Dec 2026 16:06:27 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewws-000000056JK-2cjm
	for linux-rockchip@lists.infradead.org;
	Sat, 19 Dec 2026 16:06:21 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso4421032eec.1
        for <linux-rockchip@lists.infradead.org>; Sat, 19 Dec 2026 08:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696377; x=1798301177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=Vyem5oBGoYlbN1s7UVW/nebpRe2W8JMheRI3Kk25Dlcm8nnigAmRiaNXh3LUxbi/LE
         sjBhKEcG4Ao+KecW7Zjd9S64CHOTJLxAC6er6gza0ejR7BysuLTZ3a7kXgsi7+7oYVIl
         fg+otvzvXtJ9z2/bY0PM3vineRMVT6tbKwiXjYysgjvKiTJpjvkcHx2LwFhbBuavJuE9
         YDr8uUjKqIIRT7ETV2HZoTjraJfNimzuVT8XFdPkjOZDy5i60TUyCvT33d+kAljNUMHq
         QIzAu+IfOYlgQBkDwBj+3P1Xq29Z7aeXA0md6PEfPl8x1CcSuRUJleB3eaZxM/1EJHs3
         +dqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696377; x=1798301177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=OeGmNFBgQJR4EdrW+dh3HBxnChHxe4VM/kWAt3ROOuuuLprCB5ROIfq8gF91O4WE2H
         LuB6xtyi69JXlIpvW5FC9iz3dUl6pxNkE6GE0wT1JZKqA/mBYGjnolw9OCCsyNj94+E+
         iwrRWmwI7J859mTPKjx65I3tzLZypg5lCu29kQ/UbQUL+uXd3rjjSbf+DhNxnA6Y66tw
         WCPvsS4a+A+FuzTUYzZChAvNHn+OH6nRhG0ttJLnKjOAm7N9NSlcrNliwpzPlKVe+QvT
         stlt4e1dBgWqElLetqjTvTbxWCbo75M/IPColWHkXNqhAGT37NfK5NX08qAxK8gJ+Vpx
         H0xA==
X-Forwarded-Encrypted: i=1; AL+hErHFGLT5RlgLzg/Y2zZLv2shL7bNtx6iSTvwWdjh9No7W9QnHdIdq9aZgaze2WfhM7rml/fn+k/JZVpJTKcFYQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHutmQjwBj7de2/TrmyutZK9KA8124vZV+hjgg9/bxqDhMdvzmE
	IUc+BQcGIxKPb/fGviwzTkmPvTIgBUOXDNx5mps9PXyB7oZDh8UgTPQu
X-Gm-Gg: AZFdTZc5aJvJSvYuNHNuL7ehqZRPBOdNWlvUtVURuTf/JmFOFDEoqlGCXxqj65ALMWB
	S2MHj9zd5TE7V1T7/t34MLFScfYNABYdQcR2Cb+E814VYHbCkEJfxUl/GVHSB9UNZJagPq41Tzw
	BTM8/MIABhUFO8ezses54qeMKY7W2L5ewIn7ZiRqKa/Hgp/Vim8mC4pDXObVqOPYFlFbW3T6GOs
	XkoBCerBzTXNUC22x6xR3UjqOg+qpu8ag558FAouGY0ndteSS4SzCTj3RaXMzsqfeb3s1cYJsbz
	DWkJ4fqjBru9Hd6m1pzzkEj8Dcdq91Xw6k73TqcnW3rl0r3IsxciwWA0mqbNnNQyItF+YTiWtNF
	nBzBJJ+Crp9DY14hc9P2a+cbpXipFQjIh0H/Ni7u9Ozz5wvkjdKyS/aaYBt0C55kt3mA9fLJIOA
	anWhgcD+NkPOixQXpLB4Xq/KprsegJeomDz94gVyr6FmIIhxz3czSuAduSZNQD5KQqaHDbsl6jN
	mZAQU3MVlZSyvSUHaLBp62yVIpxAVAlR7iko2fACemr8PulJCs9BJzDZ/ngIPMNTdiRb3WZKQXJ
	JFZIpDJs259R8OnfqAhqIw5HWljARifCJk9pHWNwT8nbnn2Vx2s/kjifMlD4wfLAzFuS1/JCAE3
	2tahKT/zbbP6Ga0ica8D6
X-Received: by 2002:a05:693c:890d:20b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a9d091e05mr1747139eec.28.1797696377073;
        Sat, 19 Dec 2026 08:06:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:16 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] mfd: rk8xx-spi: add system sleep PM ops
Date: Sat, 19 Dec 2026 16:05:47 +0000
Message-ID: <20261219160550.2496966-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_080618_737276_517F8743 
X-CRM114-Status: UNSURE (   6.47  )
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

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Add the same PM ops as rk8xx-i2c.

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
