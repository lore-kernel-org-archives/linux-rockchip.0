Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0330B606A33A
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 10:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vl8vJuCW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t7x4BRBeFpwx8lbaLnTBUF6Pq8OCIyAhGLRRIVcp6BU=; b=Vl8vJuCW6mWbm8jQBoEwtFJ9v/
	TnnH4QL8q4sSkvF7tKcReeiCcxSB4NoZuEd0tEmM9OlUQYHLiDqbnS+qG3uElNNaBRLk6RtIY5url
	HdqiX23nITg8oxAL5jE9rx8xtmGbMZR356TM7F7X/jRcsFTrvUckqRSE5StyZogUndOABG7PE4LMJ
	kCeO4BsjTtkMTZknh23qFNpESO50QtrP6hHk39QvB49c7+6RZ0QGMDB6mfvvf/SZyBlkTg048+W2c
	eBQoKb2vba5T1DjO7Qmm6u+b1vsC6Yx7JBY3BSGFzF4Y2BT4gqKWjs9ghnvUH2THho82b5okfVYn+
	qYujzYzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwx8-0000000ANBy-1G27;
	Tue, 22 Dec 2026 10:18:42 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwx3-0000000AN9J-48gM
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 10:18:39 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so5159405e9.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 02:18:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934716; x=1798539516;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYGdhteVNkpy/OPkmJ+negu335EaPaPSjxitKJFNtuE=;
        b=ZkHQLEtDcnWlClxanko+vP2kg7/gHHKufSm++gt9uXVS6M8t/PJTOGKK9Qq0ZxL35U
         MXBfvaQdLdqydhYWQhFnyzMgyADGnA3dCQMRA2wtXyGHRtYDcFz76C9GOV6oKTnRAukb
         X9fA7cFAso2hP+z8DnugnFKy2kSYZhM1YmTSEVwArh2u4TlhZCmbRSRJPLAE+cBv7LG8
         fQA32oU23IMqQ4w+X/SyOlk9mwRVAz0ECoIpL4Q6AOotijrZ+EbNlPuj0a6YaaIRsdji
         +o9GYMHWpGEXkVYREZTdqjaQNjnQ5my9buWAuh9fvQWnw8zZS6V3sAQtoMpwMSzI8toZ
         tcfw==
X-Forwarded-Encrypted: i=1; AL+hErE9GKpmRM8Be8VCuIawfNklfOtL/o8lYGDvzsJKJlsC/BIRbjWlLV1WmAqOIkzV08NpQU4OqRHrYQ20eNs/1g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHGJLi4yTk79GbbwR5x+xsq0xtYq+KxRZhEiGwOH6Yb1sFzjDiZ
	C/E2uV8lrxhY9crbA8NQb0J9eMY1j3h526qw9LAZuEhT2d8zqmj/vtwn
X-Gm-Gg: AZFdTZcXx/NdgVha5NPurC2rdQcjgpcjf6p/MW53TktE+VhnqviqnawMIgwlET6aBA4
	jDfLY8UMhkkZmzsV45an8AVJdKxdSfjgx8Vj7Nff2t2FD9I6FkbIL13oXuAS40sXKV/FiphlgRG
	M9ZH9ZIKQmUmEb2AeQmQ9+6m3fP7y3i3wA/4ItiPc+58pkQnziswO4pqwme+OZSL8zKK3F+/p5D
	JGTLxoEeiQrxjb0yCssYGu8bqe48UE6l79cjxlQgzhc09TnPw3bGKkBO/a+OjAbX9CWkbMNYT+0
	QNtsKWT6/7ojuRyQxEPewihg9IGvgMx1zjLl/po5YlBArj2VPuMhIISveO5XBKERCwccnLH44ZP
	TM33EsfsxchGvJYFjWK03LAEXFI/FqcmpdCVvk6ajzVZIilS3QcqOoi0mj1ztMp+dDF4sRzzyn2
	hUoBIW/x0292B7urv7ndzxjHxUugmoem6sXKUsQ/2ipq4/oXghOA83Rv1jFtU77ZdIqlkfD9XgN
	44MuYKcbijQL0dR9yT2ZXRf+PoPAv6sjAZe7srCg9XuAs/NgkpnZi2QKfPhxBPhTv3Erd8z7yQu
	bdImDJcM9RgWmAqYOqDI8YrjqP6Mm4Xq4eW4OyvbAwTt+Bh4LfCOUv2HMzRVgXjR1R+DX/4Fx/U
	pHylKMmWjrxT0z9SfksY7lbC2U9XCyZdnj7oCMarNv/VvJg==
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bdcf8f8c55mr29308755e9.35.1797934715910;
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm5663068f8f.33.2026.12.22.02.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hanjie Lin <hanjie.lin@amlogic.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: dwc: meson: Raise N_FTS and advertise the matching L0s exit latency
Date: Tue, 22 Dec 2026 10:18:33 +0000
Message-ID: <20261222101833.543058-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
References: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_021838_028345_5012C725 
X-CRM114-Status: GOOD (  10.44  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On 22/12/26 05:04, Igor Velkov wrote:
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this series.

I tested v3 on a Khadas VIM4 (Amlogic T7), with the T7 PCIe support I
am preparing and a Samsung PM951 NVMe at 5 GT/s x1. The PM951 supports
only ASPM L1, so this does not cover the L0s case, but I see no
regression:

- PORT_AFR reads 0x1b2cff00 and GEN2_CTRL 0x000001ff. As on your SM1,
  the common clock N_FTS field (bits 23:16) stays at 44.
- The Root Port advertises an L0s exit latency of more than 4 us.
- Link up at Gen2 x1 with ASPM L1. 427 random reads with pauses, a
  1 GiB sequential read, 10 NVMe rebinds and 3 suspend cycles
  (pm_test=platform) give no error, and the AER counters stay at 0.
  Read speed is the same as before the series.

The T7 support needs its own match data, so I will rebase it on your
series and give the T7 entry the same N_FTS and latency values.

Tested-by: Lucas Tanure <tanure@linux.com> # T7 (VIM4), NVMe, ASPM L1 only

Thanks,
Lucas

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
