Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C13606A334
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 12:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oV+OwDYp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=ewdlVaLt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mnojLztN0XJKga1sFGcNzy3qnNaqG/InhD+zPlPeRSk=; b=oV+OwDYpkTQZKHts6Fnm5F6u8z
	brhRYhUVLhAzn1U0hM08nmMavdcwSdyQPjI0POkCBY2Y0e5N7Eu5QylGoD79xGj7f9ahCGABUXBjJ
	0pK5k5hbzNNy2R96cQMo+qAPH9UUQCtAvn/Jhz73NYA0Ldr6dsON1h40TRR4Qozpab+oTI0baGMpI
	MMjowxVmBmWvnvaShEtWUtR7EanGBAYDvqCm0Nk+KBaSuNlh1cGvh07UkQ6Ur4pFGnWfVNfm9v9TM
	qI519nerUvtHkTqmW4iksoXYnz5EdZqCvEkb9eQykTU4XuwTXw/t2URIG5AhJ8hlzCIASZt6L374s
	9S+7GABg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGbP-0000000BxkT-2pcb;
	Wed, 09 Dec 2026 12:16:55 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGbL-0000000BxiC-3WgP
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 12:16:53 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1615199c88.0
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 04:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818611; x=1797423411; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
        b=ewdlVaLtLyGFBVhMUM6kHJX9BsFXDXa1sR3+7i2i8q5jiFWfyQM1A9KY0SmYxcaBib
         i6l7Rob5MhUNtA50RmY2gMS8wW8YexI3G0Tvm8Y7hJshXFtJpY7wfrpbVdBhap7EETn4
         RSiVlcTazAR22uZOwJJ4HUqxmXK4foL28agSU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818611; x=1797423411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
        b=dB2Lw+tMEeQewTdf4bhx90Puf1DF7hmODK8iC9Rvb/zUCB54sA4MwNoO8HGUMp74nt
         KcvCP2nPxuXQh2SZgrS8FHnqjuhn6q0w2L9dsAbn8s4+1wNreq2bAsvcy7MH3jPK/k1k
         qZ21MLaf0DNtP/2XtuecsfdfCuuROm4IpQxQqbCvq+RHwjyzk4bF8c8OHlS0XiZncw7A
         Pf+fH6ppT/TT+H5f4JbSiXQpM0dAniqRpBC0afYUBbyfXHOaz2Psua+bUxuNaIuELmd4
         X/d+WZigwMnSfiiSpga/MBLpii3qwi7I7W2+i1Adgm2HNYxD+CfyG6IqsEw0/71AyWv9
         gXKg==
X-Forwarded-Encrypted: i=1; AL+hErFPlxSTakyThXaaOAbLvLd/LBjYVLBeiqk559W081klZF5EBRXEBMuf78Atg9sBXw0hFu+n/XduMpxPq8zeUA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/ySammS3oQWpfdF2einp36XMP+j/X+dEtSYzukZ61WR7GWNHKP
	uD/PepbF6jguzwQEWK3Xh6PBolKWwp5oBbtXf+/MoiLlNlYsnpYs4AGD1IxzM0M/8nc=
X-Gm-Gg: AZFdTZe/H1/zICK4AKU+NCZ5sAH+gP2+HsGsORpCz1LSihJuIScgQkmmWlSL5TVfUeL
	AxhQ1HgR0V2iAcwJ01naXuHQL/Hlx40tSKfHQVGefiFEGl1qGla5z2vVY6P3VLUZbj7WDXMIBFy
	zKPm6MDZQgbiFJfGLm6v4pM3sCLQHMc7ahs6fKM/kTBPIrnbUg9NPZ8hkk2enctkARxgO7yC0J9
	06Ks2r97J5UdanyMM9G5ix4PavIOMc+O57Pn9Ta8zufnJUu7BH6VEx5ZFHywErTIHkHTEfbhopg
	G96356cyPZ+IYz6s+6DfqUx2x08Dd2MCkirRoOIgCccoIXj25qWIbXwYrQwDYn0qUoDq1Y7NPqt
	Fd2nm+Z4x9esAJiHxyxXCMSCkq2cyXafK2Dw6m1g3gLVRgOLhQ1sXr3E0bbrzEQQYawpqQjbtLX
	nWECA4GHn4fCIgWnHDXAiZkX7N7myRKwgce+6ERM2zaKMtuYhzKTWkYptLQPfYaHYP8cB8wv4sU
	vNnaT9t4Kc4L5fIkB98v6lRLijsn5i8PMHLLUGsOdCoi2oq/tpxOcI7CK27kS4aWLNb1PWRmhd0
	BqUc5xFPS0pk8u82PfNroYgXeQ2dahkB7jr1fJUq4OPEPXNt5YBNLGw5+gr5wfvwiOwAXKvOi/d
	m7eMknwsyRGxxPtt8aQJ61oP8eMH3xa//nw==
X-Received: by 2002:a05:701b:4343:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5fe86585bmr2255793c88.31.1796818610794;
        Wed, 09 Dec 2026 04:16:50 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:50 -0800 (PST)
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
Subject: Re: [PATCH v4 3/7] accel/rocket: Stop the scheduler before releasing the IOMMU group
Date: Wed,  9 Dec 2026 21:16:18 +0900
Message-ID: <20261209121618.432800-3-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_041651_882791_7C4A032E 
X-CRM114-Status: UNSURE (   7.03  )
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

On Sun, Dec 06, 2026 at 07:17:14AM +0000, Arun Iyengar wrote:
> A job that times out in between runs
> rocket_reset(), which detaches a NULL group and drops a runtime PM
> reference of a disabled device.

Nit: iommu_detach_group() takes group->mutex, so this is a NULL pointer
dereference rather than a detach. The cover letter says so, the commit
message could too.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>

Thanks,
Sidong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
