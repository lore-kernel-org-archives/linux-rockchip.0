Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6A6606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NDVu5jnF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CM9jRbVO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XGyWz6/zb/fK+DbHcex2HvbTkIGJL1RXCw3eynmKhb0=; b=NDVu5jnFNE/FWiseA0v87CqUbm
	CRqEYMX1lihUYsqZSJy2/q3uI/Lt8+5w9LefjHMlLU/PE3rQ+8naJjVeIMFDwe/SAKrYcaA28UjpI
	PLmekwI9FXZrPKqu0Mqijx3WKELonwqG9Lvs5eEpzmnWt1GZKlsLPeEdT9UDBmw4W2/oxzokcCY9Q
	RuqU/+7MLNqhmVhKSjEBvWXQmUF8ZAaiTaYKKbZbUH5A1SBRVI+dI88680hyWnIrJIkLpLqLq0j/4
	b++d91dWiPDGIFTKWgb0nJtwufIESM3ezo5L03QJu080cVx93A5+752mCvR7dDZhTBLHEjKoG9/3q
	MR/6enBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4e-0000000BEbi-0J8M;
	Tue, 15 Dec 2026 17:12:24 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4L-0000000BEOa-1wL3
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:18 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1119507c88.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 09:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354678; x=1797959478; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
        b=CM9jRbVOFQj3RMuh9F7fZ6Kkg+n5b00hPcSOj7cXIYUjpo2JZ3TIW5hkK7+UQ4tTyX
         6Hf26vd+PcfDinxeq3hznMWI1I53RPkYtIughPWp0Xpkhmabc4uGAA6h6MalyWL+Hox2
         5Fwg78M161Uha3QxqVWGBnwDGc+Knkl3xmybx8kIYf5na6+fByuNJqDd75vQqpeaHHKl
         H8sbmJJMXKjw008jJHTsrG0nkkzzYe3QnlitIz/NiUgVbTKLyulEyYY0BG6EWCAqHvgZ
         sR6CYGnwcjM8weTlpiszCpbQ6sULOBeFRFwsAqqPV47rWRsO9hTiNkZg7SIhDenmDAUJ
         ctag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354678; x=1797959478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
        b=mzNT8vrJUbDRU/MzwbZbdCDJQtXNuxb/1Nw6Uskl3v8I0NKA/VJUFWSCgkK5mw5BUU
         tRegoLHUbe9Br/T/xDIEl9cxXs8PacwMITsTXSYI4eSJr4+F3LQ6R/I8d89Ez4DWLps+
         ixNop+wLeMLCWPFyIXioEXnzQ1WojWCSqGN8cmwSdnuMOw8VqwrZ3nxyCiLKD9mrCP2v
         ObLENeWZsxcRVwWw9Ds4f/mVkxr4x3BJgZs8ttHc9AvrlkO74hD15I4777nej59WagDX
         0KQylicew6Ow/cmbWz3kkJ+EG/CoTKykSa1V4HoRWZM+5tpp9/nxO5CxRVnkQMgOjXPq
         tdfw==
X-Forwarded-Encrypted: i=1; AL+hErGKmKN6zpWpKwRcYaxmGBqIxF4GK0ZGZvjJ3PaX+AmR6lWZscyO1AZKzx5iQ/Et8nwSq2aQF+anA94gdaB87g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHbDVir/m8CcSfyAZcddKc+pKodi+bjSnijRli1CKq/21/BvoEM
	yZFHB2EOJ+9pwySdLSXI/WGW0zHLSdV5B8jRIoOePMVBx0KCHYC2P3GY
X-Gm-Gg: AZFdTZduA+3S3ha8UhEP2hEWiEr2a5YUtNKDasvpKDM6gYwx0WImYo9iXNDF00aIOEN
	oxaRC3D8tCQ1oS5/5FPMwfJ4YPfTmwdcbV4tYLu4sLuF6BYJNBW8xT0CEhRprPv1sppYiHnOOfS
	D0Q/xQchDj+rU2AHSb4D8YSoSwzocRpyOB8TZyptqkC66o57txkn6eZooKFVS+yD5u/TxP1uVo4
	8VRxQ0uZOP+cSpLsk6oqR4nwxlLQEVfZGKreOPVWF6mwZbaqYqh1LzMObsQmXKkKYmxxAQNoLiP
	PNia8WlHskzGuyJmQuLZCEKS8qWYp+Yv+Ae5yNIaPC+p2UyoNIPD0VdnUsnBSTFhq8bQTwr4AC5
	joj8hFfOSjt6CZJn4AiY8iDN5wYP6JWD7hQSbctianXmAU57RTlcu/Cb2WfAU97eytujCxplFvX
	0gBiGJ6SLu1031Skb0kMvppKd9K8lMKk3FoUTiWnXVcusV0zKMCaw4qrxsQlEBhkRlKdpEnsm+E
	T2iT74NcBTWB/J5WBpCazc2VNjFFOZpSdfMGV+j7I9YonHoZCJR+t3O8rUtQgsW6orn0xOAfgFa
	MZvVNcVXmOEumo8OtpfFL1t7fy4QlDMtKOY95eLRdpRohpf1kT4tMTPCaykTssSe62JznRHRFHg
	=
X-Received: by 2002:a05:7300:80d6:b0:366:83dd:46f7 with SMTP id 5a478bee46e88-389fc94be6bmr12701346eec.17.1797354678004;
        Tue, 15 Dec 2026 09:11:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:12 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sergei Khomenkov <shomenkow@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/3] media: verisilicon: program the JPEG encoder stream limit in 64-bit words
Date: Tue, 15 Dec 2026 17:10:48 +0000
Message-ID: <20261215171051.2074901-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-hantro-buflimit-v3-2-780903970ca0@gmail.com>
References: <20261124-hantro-buflimit-v3-0-780903970ca0@gmail.com> <20261124-hantro-buflimit-v3-2-780903970ca0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091205_563236_8169BC9E 
X-CRM114-Status: GOOD (  10.64  )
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

On Tue, Nov 24, 2026 at 04:40:18PM +0300, Sergei Khomenkov wrote:
> it write up to 56 bytes past it. rockchip_vpu2_jpeg_enc_set_buffers()
> has the same bug with VEPU_REG_STR_BUF_LIMIT, which
> rockchip_vpu2_jpeg_enc_done() reads back as a bit count; give the VEPU2
> the same limit.

Hi Sergei,

The VEPU2 side, which your cover says you couldn't test: an RK3588
laptop (VEPU121, the VEPU2 JPEG code), v7.4-rc6 plus the laptop's own
patches, then your v3 and Arun Iyengar's "Fix the JPEG encoder format
handling" v3.

Without the series, a second YM12 job once faulted in the IOMMU with a
write past its CAPTURE buffer.

With it, a quality 100 noise frame (1.85 MB when it fits) into 1 MB,
100 kB and 8 kB planes ends with an empty buffer, no IOMMU fault and no
timeout. 35 jobs into the default 6768-byte plane ended the same way,
and the encodes that followed in the same boot were good (1, 10 and
50-frame runs). So on the VEPU121 the unchanged VEPU2 interrupt handler
seems to need no stop like 1/3's: the next job doesn't time out.

1/3 is VEPU1 only and the RK3588 has none, so no tag there.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
