Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E055D606A336
	for <linux-rockchip@archiver.kernel.org>; Sat, 19 Dec 2026 16:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VFRhyU4A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDk9qlvI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cnHPNU6obg8t9ZTp5Wxy5ILZ4C8T4jkaW2rt1B5PedM=; b=VFRhyU4AW2N7lVEA5m6u/kL/s1
	+kWxYSKbr1HCUgxwvHWXRSRD2zmWX41DMMkG6stxfCP036+ECehWdMQonjPZiZIPqgAyZ71Wt/GrD
	dG4yT3u4Cc1xGHP8mAdwWDn/T5uEY1sqoBvcEGctKHwmp8rwpjqr68Ef93J8lVuV+YizLMwuJpFbh
	XAXQF+rgxO7p7k1d3PIJsLq6jXt2icXJM27nRMq8EHJUQzFiClSWCeeBwb1ZnYS0p7WjhJWB3OHQ1
	OjLRESlMXVrqdjXCYPtMGbbjB8MX2Yo7fYuVx4eiPNTS/ZS/q4+q8ejnOTym9z+idEf+oYTzhReXQ
	GN5liw2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewwv-000000056Kt-0gA9;
	Sat, 19 Dec 2026 16:06:21 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewws-000000056JI-2clb
	for linux-rockchip@lists.infradead.org;
	Sat, 19 Dec 2026 16:06:19 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso325283eec.1
        for <linux-rockchip@lists.infradead.org>; Sat, 19 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696376; x=1798301176; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=qDk9qlvIa02DpH/1T64VIiqHvRcIjwowymILUdTa9h/LUvjICjSL4BBuO/m3zt99Oy
         wGzgkBUxBzMLxjj7ELGc/4J1Qz10lWMIA1PbetrYo9oCa95Mc5sfHb6a2qTx0KPWHxoi
         FR8MVpEonw7eJNUO4XkpHLGAI3yeUo1vl7JWXViNRFcFHLOGieZ++HHM0AToAZ6R+dQd
         NlQLOEZeoUm2Vi92mRDFGSDp/CEy6TzgGiMOEPLptZ4M0EhOy1UPJKlT1uASyXXpp3+I
         LmbnsYoF6mpNwwWN/v+Lmubr+6C8PXmxlBu1k4lFBz1HhuuDf5Mty2hsbq/4Nt6XrDRk
         bU4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696376; x=1798301176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=SPVeuV0M8TZBxYFyWV981t/xITPIFtkmg7ec75kW876pScbpZKcsNJw5K3UBEQTTNd
         K6Q6l6AyLf5asykKjxnk6SnwS5aGD6jPD8y3pz6B4dQIu5llmLov7HgkdUQQCXgt2930
         irD5XaYjcawVyyPlwJguihT5a1rlQC7h/GcObNbxgiPfBOUL6D8kEO+6zrrvTPqAI0ae
         NEQJxlvwsBx0HXFAFs3cacP4s7aixItvpKnwFMWgzAnZyxEEVPO25QWglzoeXCkoYLpq
         1fslInNdhHq0UqKkMiarNCRQAqcxyFnLlT+586j6lTfAVDXMVvGvSOp3GU5zJa/C1ZoI
         /r6w==
X-Forwarded-Encrypted: i=1; AL+hErFIRved0ezUE3dVTIhTCgng1XKpsnIqKLGwbHCjcEALFhZUM2D52NkMJ328IiUNJUI1LMLV4sFpS+m4ts2CDw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHJAJA+FVL8vlhooOrSlp+ohGGB9W3/pYIiQfrWuAOrzl5Spm5O
	ISuDnEzbdFdzQETcEt6wF9L7w69zktm68xOVLOnkgDpNGYvC3Y5dBhVV
X-Gm-Gg: AZFdTZcGCY8VT6/loYngb/tXr5BBFAgOO5mssN3qbpy7fucJdFTsE1FIf2tJd5BM/Nk
	Zc6T8ygz8zPHHeXyLnuhAX1EKBKKSmWT08fBaGrXiFCEbHcpP5IpAPpD4I37yuxZIPPyHQAdmiy
	P1btniRFvFwm2GxCu9tulq1k55b0x4J1dcikgFztYYWBOoir5vGrlKqAWdU+n6kIuGqpUxPNaGH
	/CSBB+45IMZMQ/vis39MjpbtZWNyJlBGqM0WA9dTdfqo5hS+HmCM5TZIqU/J4MM9E2+C1/RxeA5
	ZTAFWREpoMRHv0kBo+Czka16j70qlWL1oddI/9kPtIBfrHnDk2XhYHroaQ6jOYHJUJ00MeY32xZ
	GBPs/jJIUset+dhVtF4qkkIgY6mQGmDrzrUQiiNJ9Ol10gnhqryiYDSanHVI5RVi4LJhuyz2aMh
	ekdtM+uPjLAGGILyM4F9jgujnzRuj3ITKW3ty/uv4RaPuWuS/+xqRW6ElXXb5onBtlCDeDSGKVf
	oVFQIHhd7rZEslrj2Ky95WBcUTclvtBZJf1lEb9FrKFAtgDqxuSV4WsvsNKwHh9rQuZs6hfDBjI
	Eo4ZOhwNwhT1Ecr856zFxjyaXZR8Hi3/T+uKqxW8JpgTRU6pjejDfiFztxXc8Q5IAE8MskpE/bJ
	djZXyPl/QzH/9hEm678ww
X-Received: by 2002:a05:7300:1495:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-38a9a516990mr2840175eec.25.1797696375889;
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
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
Subject: Re: [PATCH 2/4] mfd: rk8xx-core: keep the PMIC interrupt disabled during system suspend
Date: Sat, 19 Dec 2026 16:05:46 +0000
Message-ID: <20261219160550.2496966-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_080618_733035_F181495D 
X-CRM114-Status: UNSURE (   8.06  )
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
> Disable the interrupt at the end of rk8xx_suspend() and re-enable it at
> the start of rk8xx_resume().

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
