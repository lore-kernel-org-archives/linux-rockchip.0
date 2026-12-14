Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D71606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 12:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xLYjRYfk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVZMNf0d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WtwTzlaHcKEZv4I8d9V6PoY7+tfL4KYMS3o+xZ8dazA=; b=xLYjRYfk3S6E6WJMSoCLic6hYn
	+9MuZpJJZXEtVJouPwwnV6khfF9ADZxEyVpBieuceSogrZQzSHyjElZJw3a509yCziVQnBmJeuHlG
	xaNLIVIg7LxafQo3uM0SlYH30Vlta81bb3A75f00F8sPFk/+DOI22laUNug9sZC1yWV7AcAceN9gj
	QViE7D/6gB+w9xrzkb3Cu/hExUzGeMuW1ClIPzWMPtdWtZ6S5nyCbaJBoRsT+0Ov9jFNKh7hqBVow
	VJ9pJ2taGRR8rSOo2fjfzMzcmHOmmS+KlRYI5uP1ThaelgHf+XddkJ+tLbQsV+bcGQD/OMkSZDZiT
	wY+Cf4wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Ej-00000007UN5-1GyA;
	Mon, 14 Dec 2026 12:33:01 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5EV-00000007UCG-0ZcF
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:48 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8551929eec.0
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 04:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251566; x=1797856366; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
        b=TVZMNf0d99b+v+cDMd1ZGj6LE08Mesu4bG6Q9yU+6b9M/Y6sc5CJGQEmEaVrJuDGoz
         WLb6c2fSatFE+KGbeGhlwx3H+0VJt/JZnsIuJ4jxwPO1p/0M8/W6Y8dawu5oT7kcjb5D
         vroPIjIRvSVzncFtv36bPM43l7YLdsc+4piIwgnirTwfl0Jz1WcOk2HWsq/TFwqXtmX9
         Dfy24FJeKze2SzYN9qhIdie8+YvBUT3pw1Fwdqyvt7aDhtfC1KXaQsUqZHm3y4Bje7Wi
         dud+0goj9ZU6WG+aqM0aEdV9hee3kbTgkf1GN4igvWOuwlZHdQJowQ8NdbLYW5wjVZb0
         rX8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251566; x=1797856366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
        b=rdbtZvDAMx8RPD84hnvA11GR0f/wG+DpYb1ytFjJsUYjRTjPsOJrGO67Z80yQiuowM
         80B97XOiLMA2cdHVK36e5ZL93l2o+R3A+OHq/U9NUhU7KJFcHUOjHX15T2jiUeU3su7l
         v4Px5r6ex4bVt9Vu0Vdwi1Z9Qgc/mxTZ09vs8OAVgB/7VCViD6uvXyk8vDpdHTLIohpw
         S3pzCfqwhFTlHSDiS2nThgu4lxnsqwvvHPvcBCXuZglzRlyxxcrkCgsVKsmVR4mHcGjm
         JrzeU9yXVxdGsATkpS7bjpEe7pL9mUJPVEjYyL0dkUQgW0g50pNWD6tmgQOnZ8dJSSGJ
         +CmQ==
X-Forwarded-Encrypted: i=1; AL+hErF//ggTFNlMnDLQpBGjKJyDZZKjZ0xOCPFzXwU7cJryqJWzSH5yqiVMjJ0sz8H+pGFbE3xujMTShLZBAVL5FQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGWH7ga56njlAVgLEWx6uhk/udi9BWy/ay6Ceead5McAYhzEqaZ
	j0ur/57qvrnzLIdyrXxQjnmaLc1voNU9iUd5Wx6hJxUcI+fjWRmgEdi0
X-Gm-Gg: AZFdTZdbuMiHyTW/iBl9osF7G9g1j6jA0iQz3ywL1nQj+4MCk3QW/E6rf8xCzB1b1sg
	yb2/MPX/mIoX6kck11TmFwGawZQf8VuiD2TueWfpMvZO8/9XmOPl606TxVmFuJPawU2FtlI48n/
	dLAohEKbajCaGYgxXJNx+HVonqBbZi2wGXT+j2TSbqoauI7/rGdqtVNUNBaxDa6yP6ndKO3nVrn
	U79pNMA81uhqgbdC/61SFoxIS4sm7jN5lFfK5BHKHmCqZDlYaFCek3L52lRsweRw/MBBYKsISQr
	d3s1KmzO328pVGA1NvFJLepiTkOhK9hZ6izK/dU0YvsqQ55Kmknh5y1BJ6aRIXpGPnYQJH+SV8Z
	7NYqwwDt1C2wc4UP+cTGywGhCqUaN41cStdgdoSrTK3TbZ1lIR0Uvl+U+DoRzQ4GmyKhwVD/oKA
	7/K8+rDAMq1zHPC0eB1TR18cgu7QD58+CvZleTiqPtvF7aOCLACGnPPr9hUAj3fapgHi7JknHEn
	6HQ8g1Lie19KkLPso70LTPxJDOLEcslQRlulgkdD1WH+SOIm5rg2CGuBGrrfZnEeUJDyPX93r2u
	QzbkqUfhYjyVX+zZet34o2InRlUKvJmyhxKAb+SqHCVcgd2YbSq2n1rjgcJ0GUKWif6gm1+AcH8
	=
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389fc90905dmr7844822eec.13.1797251566201;
        Mon, 14 Dec 2026 04:32:46 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:45 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/11] accel/rocket: add devfreq support
Date: Mon, 14 Dec 2026 12:32:28 +0000
Message-ID: <20261214123230.1896182-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-10-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-10-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043247_182220_C184C154 
X-CRM114-Status: UNSURE (   7.22  )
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

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0, on v7.4-rc6 with the
series (two hunks of this one moved by hand, see my reply to the
cover): userspace OPPs 200 to 800 MHz, MobileNetV1 13.46 -> 6.79 ms,
the CRU selector on the PVTPLL above 200 MHz, the same output at every
OPP; simple_ondemand up and down with three processes, no reset. With
one process it stayed at 200 MHz (the default 50/10 thresholds; on
your Q2 in the cover reply). I know v3 will change this patch
(Sidong's point on the init error); your call whether the tag carries.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, up to 800 MHz

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
