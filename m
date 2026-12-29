Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED65606A330
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 07:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d8NSpRDA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUNcsrf8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rhbnqqrmy4BBdsw5Cl7ZfU5IPyIiagwJgNzDcxs55y0=; b=d8NSpRDA3UYc1peq6OPpJWMaxV
	8pTGJvLCEv8YcJFBksIofwsfio8TzCt1LBLaEtn3i0ADMZwaxBdKhHp4HwXRwae5S14s7vYZWHrmx
	03ZcvpT6sKwXUc87OxoNHA+p6kzpET0jlXWjG4khy02WzV588IHPgUPvghMs/cxvacHWOJB2f+4iH
	kHYDTo7netokgV3Am+FnizNPPQZfdNpQQhbTDHEbc6WDdzU3YlGEwlJUO31ePtZvo+s6/zFlftHSb
	qbnOHzYyw7uXAmrvFAI9nkOx7c+cIAvfnoY9midGMQaHebn9PJvll5pRfCSn5LyDjIzgo6s2DTY/n
	hFO1Z/Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRsF-00000003YrM-05GE;
	Tue, 29 Dec 2026 07:43:59 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRsA-00000003Yqc-3esk
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 07:43:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798530234; x=1830066234;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bRw3bXtQKOcXv1YKcdhfpPWQintzyAhJpUAqnEB4nQ4=;
  b=jUNcsrf8j9zOWX2AmGWTwE/VI6xpDFIXvqo/Le6J7Ta2URY9KgKAbjJi
   KsY28FntDRx79QPbjbRWTEwXdqQOCvOoU6HSPnBC3WaRjZ1zqpPt9NF/R
   EB18m2yxNdIa6ARCpOZsdGtX+hWShzW4QOa9wOWC6TFBkxVvm5Ik2WHmG
   bSpXXfRwGQzZTh2znajgFgNzl+DA0oFKighnWlFHIiY5g/GS5RBeJGCP/
   tmc8Cx5ndSAug0rOZ/RLwJdDLP+wF1cUOjvt0LBMX3q3Y1vcIJpiySVRW
   6pLTg08PUcwXvLRKWbuiY1e1Zo4MuI3UweHO8wozX17Qp96IReSLyS8Li
   g==;
X-CSE-ConnectionGUID: atBe6QSwSl2J+BsPxv+LpQ==
X-CSE-MsgGUID: Mf1fVyppQOiL3+CqxNucRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7357719"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7357719"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 23:43:53 -0800
X-CSE-ConnectionGUID: pdzo1lsgREij9wzd3WOA2w==
X-CSE-MsgGUID: ADQCGuKbQsKbqvmE3KgrgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="21098445"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 28 Dec 2026 23:43:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiRs5-0000000047z-1337;
	Tue, 29 Dec 2026 07:43:49 +0000
Date: Tue, 29 Dec 2026 08:43:37 +0100
From: kernel test robot <lkp@intel.com>
To: Shawn Shao <shawnq1@163.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: oe-kbuild-all@lists.linux.dev,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] media: verisilicon: validate AV1 input tile ranges
Message-ID: <20261229084026.41S7g2xL-lkp@intel.com>
References: <20261224073554.1581766-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261224073554.1581766-1-shawnq1@163.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_234354_994494_F8741E6F 
X-CRM114-Status: GOOD (  10.29  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shawn,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on next-20261221]
[cannot apply to rockchip/for-next pza/reset/next pza/imx-drm/next v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shawn-Shao/media-verisilicon-validate-AV1-input-tile-ranges/20261224-073554
base:   linus/master
patch link:    https://lore.kernel.org/r/20261224073554.1581766-1-shawnq1%40163.com
patch subject: [PATCH] media: verisilicon: validate AV1 input tile ranges
config: riscv-randconfig-r2306-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229084026.41S7g2xL-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229084026.41S7g2xL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229084026.41S7g2xL-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: kunit_binary_assert_format
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced 19 more times
--
>> ld.lld: error: undefined symbol: __kunit_do_failed_assertion
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced 8 more times
--
>> ld.lld: error: undefined symbol: __kunit_abort
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
