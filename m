Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A1B606A6A1
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 14:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1FGpNVda;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfOnCpxv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j4fdDGGn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5VZwSd2aM/XC0hGdh5wWxEo1pC+JfhKMSYgBtnIDJQA=; b=1FGpNVdaAYBrdwcbmfuvKoeKXR
	HJz+2wgomO1gZ2flrYKnt1SAK+KdT0acoP0/jOikX9v5isBWlL37uOdZ7bBypSoLXaKTCEJdc9G2U
	iB4m3Iyr1nCZ0m3UU3lYHjVnBt7sMiLEW70UpeDAUOzu47FEWKg8hQ8iC2+/5xXYaHc8hhVkS9wZS
	L+a2HbnrznAhHVjtnauIUZ130f6PLt+rHeDqv3bVppAtlj9J3nPES4U1nLVZvsjaDRYUokajQFLxD
	qmggJCa43lH57fj5FuVbMxWQfmFqayHoAtfqnEFewnuyO5e9XPjXd4VbwqwwvTsUGjacScEFKHDIp
	bMkDdyJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYaT-00000002ife-1pqF;
	Fri, 18 Dec 2026 14:05:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYaK-00000002iXf-3dmQ
	for linux-rockchip@lists.infradead.org;
	Fri, 18 Dec 2026 14:05:32 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1NW1084117
	for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 14:05:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=; b=lfOnCpxveATakqeJ
	h+zJkWSnbz8BB8jwHeZsZxDReHLPJ1gRer/Z/kAvp9Pw2OYBHX8KHISwCI19vPOg
	E17BMv63ez/oeEf/bllaYEBs2+g6qsI7W6ulphjD7D+0ZS0TVOSyTH3+KDOMwlV5
	RSc7iOihWm/axpmiPjJKqPB5aSNGztVYrmqjIjDoi6WAk+bc6FWqbV1qYy2nruKl
	g1OyjXhGOi9YrxUKh68XsGvT0QiSGBoO4BvAnjiZr+0/Hvv408S7fgqshhRtadz5
	bLmxiU961k6AtrtsDM/axGrPAbJ5JUg+JNJXRVe71jeE9BEgYeUgrtW1g+hDSrz9
	ky4pdA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hc21r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 14:05:23 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db2b6d1803so1530998137.1
        for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 06:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602723; x=1798207523; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=;
        b=j4fdDGGnqdeNLGpWvU3BtvCYa//vfF5MdoKHrAfSMTaACrcxNdSNDk1/7zM1FJLMM/
         9QyCCYCt+/BVNiEZtXszpFivVjrc07aiyAL7L9EoIELlIAlTz1ntLP18s1YNPGfQW+8M
         j75UG8YtlFAwz27NPB+vu8o7DKodRM7sJfBdnHDy8iOOS9t+mOtqtUnvHSqE+JQlcnyt
         8jqwWYQVusK/Ig54p0ByrE32/k3QzJODixtoA7Onk3/iLq/nU8DOWNArMtkJag94a+qB
         Kfmu/8wukRTnsSELW3FuOK/VeckwJOkwDX0CJrr9MNrd9v8h+fLjeuAQ02eXqytwTQK1
         1vLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602723; x=1798207523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=;
        b=KmMkHkFVh/ZezXeO7IedobTDzBJiKVLGKANez9rycwjhtBa2T8XHAWreGs9St3F6nw
         bB/yMPbhCHcY/1QzdD0w2JuzTiTz81N/klMoJiwK+mzlxeBIYfJRuFbPBPvDdQTvMUDR
         rjkxqL+2XuZbFhgWyOqJNb09GY19dpNn0ABGmwqlyqxUmaqYww9norZSMFqpAwz0/hyc
         PVIMy+xC3Hk6n+wGJaBJwSnJ2d4tzeToDo39red2lPblB+cgWOlvT9v0FBC3pBl72gbV
         kz1Yjwn7nWoBHuinIQ6MuHlhmQpBTfnHsMTZEs5mrcbTydYa/vYL9RObRO2doSIxUc+Q
         N46A==
X-Forwarded-Encrypted: i=1; AL+hErGhjIUmMd+xK3OxoPa/6NsPFfkcjRF9GT58yn185/V2JSn5mSDgBFl/hNJz1ZSRd3nsams2rZugwzVFAoYmng==@lists.infradead.org
X-Gm-Message-State: AB4q+uG/E3Utn/FcHUjjWfUwuyhF3a0hg8JW+WANWjw6+ZeOMLg2bv8T
	O6RLjkX++/sWm4m4H1nV5ZpOi+75YVrU0pf9YOyB4hk4HKBoo6PodtIGDL9hz5UCw6yu7n+Bts0
	7PXdbpjp7zCIKuiJgHXuRWRMOTsEXJ4GqyC5cX7iRN6BNeL+b4cSFhRw8qEV6evtEVYytEHZmX2
	A=
X-Gm-Gg: AZFdTZfSSJQXQURoMYeRI7/g9tZHO7OqCR/loAMyolNI9h0oWaKJzn1URtnnGRi0kNt
	TIourSVwHoIbSvbgmvEr2Ow4CuBhOgIuQoWjEg53jaWbL9njO49vn6XpnXzzSE4qBowAwmMdxQj
	kS+LetQD7I5Jk8UHmiGghgFakE0wfYgX9gmqNKYfyLa8kZ3jjdjgs00WRbVC3a0DLMh2e5ndQa/
	ntC8N8gAJPmbjGRqrcxdEbUs5KbN9W9K2OVMK9vsYpdgZzx/UF9rgX7EVm03j0lsJigcvP2Y5yP
	VJjWG5Li9Ij7s/wsEGQ0dGijPjcPZLj2H/h7NwmERfkr+D2lgIJvF07aZPpdNbGheoHLt4HfADm
	vw5O/iS6zn78PWW585MwmZpcd5KGIEpQKAijH3CNXoduFCQTj77Al150kurxMYfWaT2dXF14vc+
	N8EWlx0yG8mcxP/SP6vPzj3l/CnxGvnS2h9T1HkoJUS+C8jHUUHj+EluPEqdx8DAumGnYfp/4v
X-Received: by 2002:a05:6102:f9a:b0:7db:bdd9:4ad2 with SMTP id ada2fe7eead31-7dd7d21b522mr745846137.30.1797602722971;
        Fri, 18 Dec 2026 06:05:22 -0800 (PST)
X-Received: by 2002:a05:6102:f9a:b0:7db:bdd9:4ad2 with SMTP id ada2fe7eead31-7dd7d21b522mr745769137.30.1797602722395;
        Fri, 18 Dec 2026 06:05:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:49 +0200
Subject: [PATCH 2/8] Documentation: media: document the V4L2 decoder CI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-media-ci-base-v1-2-61d2f4bc3964@oss.qualcomm.com>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6687;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ixhk/6Bj/YCJ4c2iI0jGpn7tnA85Q2CiTVB1T3tk4VM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJT2VngK7/xPU2yLp2w1Fhqm+C8WieVQ1VXHrW
 r6WccUCV4iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayU9lQAKCRCLPIo+Aiko
 1YPDB/4zaBRRgpZ3CKip2xAhjWDGwotG0gaP1pB0hSuVkqXLI1tt0EVF1uv5txT440ITXpRJxcS
 PFlh461z2LPekgQD8gHoNFIEgnn46pzbcVhohB9dAVPvqP8kmio9G03O+XJwI5ZkqSfRPsdFHFv
 s8jjgFLZixaMWN7sN5dnDIsm/R5KKCYoY5wTTyB1gFSuA2TkpSzLa0wLN1hbXF4xn/Cx858q0gQ
 jkWI/+vck9dZb9ZlZGzDP08+fcDf8v7Q6KQI2eR2axHC/CggOusDEtUR9ksgll7/dqgwouoBtYN
 9Gc1YtG5gPpCQUnkXbgOSJEYXmPtRi/Ko7HqktoloLDS5lQo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX0FJOdOpOIdwo
 Rzno5WAv22gQ6oa9hALF6W6ADTK7Zc5a+LWSSsQltle3/M/EE0f3rugtJqaTUjvO02WiOHFbGE9
 vGLLz0ZIm94vy8awqhezuIQl9+Ugdy8782RlngtZnwIfLznE3vxftOliO3pXUGnPWlV69DVzPwU
 aCKQsoG6jkNeYkxDPKUjBnxmi5ccUkLibiehN5HYBjtRdr9xOh/X6HecyJa17e/UaBAn1SL68uE
 DSbRj09vUzUzzFP0KzlcwXh29tRVFnKP77HaihUr8NV0EvEKNYpYjV/hDoqyJJR1MaLd8FcufbS
 gZipbobSQpYCk6xUJiZCFVT3g3R0gATUQWQgdUo1pZrSJ4UfJ9U0Rp86aMyHgRidv/X11APd7Wr
 zbirzTLey/4aVh8R5PUWYBvn29yna3bg8AAFxfZXB6CADPqHxDIAmK6YoL2pEofFZ6SlrpTwf95
 SsBCR80NttZI/S5WTQA==
X-Proofpoint-ORIG-GUID: qzONO0lBjRNec42siZClf7rkoOxUA2Ql
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b253da3 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=NEAV23lmAAAA:8
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=xq3W2uTSAAAA:8
 a=TcuGbvVUjcgKqz927sIA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
 a=Vxmtnl_E_bksehYqCbjh:22 a=P5L7wpMTXyg1GfFA3Gwx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX+ibIHzH0DMRg
 EKNPX+ItSdqVi67SK3lEsgvxM4r5bM9y2SCoDPVAkBLtqZrvMUZxGlpLAC2p4nttcJbMLc37E/p
 mMqp32cI8UK4Zry0bOSaYLd99KB/CDE=
X-Proofpoint-GUID: qzONO0lBjRNec42siZClf7rkoOxUA2Ql
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060525_319262_5772E131 
X-CRM114-Status: GOOD (  30.76  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-23.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe how drivers/media/ci is laid out, what the expectation files
mean and when a vector may be skipped, why FFmpeg is the MPEG-2 and
MPEG-4 reference decoder, and how to enable the CI on a tree, update the
expectations and add a board.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../driver-api/media/automated-testing.rst         | 122 +++++++++++++++++++++
 Documentation/driver-api/media/index.rst           |   1 +
 MAINTAINERS                                        |   1 +
 3 files changed, 124 insertions(+)

diff --git a/Documentation/driver-api/media/automated-testing.rst b/Documentation/driver-api/media/automated-testing.rst
new file mode 100644
index 000000000000..ce777f8e538a
--- /dev/null
+++ b/Documentation/driver-api/media/automated-testing.rst
@@ -0,0 +1,122 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+==========================================
+Automated testing of V4L2 M2M video codecs
+==========================================
+
+Introduction
+============
+
+``drivers/media/ci/`` tests the kernel's V4L2 memory-to-memory video decoders
+on real boards, using the shared CI infrastructure of gitlab.freedesktop.org
+that Mesa and DRM CI also use (see Documentation/gpu/automated_testing.rst).
+
+Each pipeline builds the kernel under test, boots it on the boards and decodes
+conformance bitstreams with fluster_ through GStreamer and FFmpeg. deqp-runner_
+compares the results with the expectations kept in the tree.
+
+Relevant files
+==============
+
+``gitlab-ci.yml``, ``image-tags.yml``
+    The pipeline, the Mesa CI version it uses and the container, firmware and
+    fluster versions.
+
+``arm64.config``, ``arm.config``, ``build.sh``
+    The kernel configurations and device trees. One kernel per architecture
+    serves all of its boards.
+
+``suites/fluster-<soc>.toml``
+    The decoders run on a SoC.
+
+``hooks/<driver>.sh``
+    Optional driver specifics: firmware preparation and the driver's crash
+    messages.
+
+``test.yml``
+    The board jobs. Stateful decoders are tested through GStreamer and
+    FFmpeg in separate jobs. An FFmpeg job whose results change too much
+    from run to run sets ``allow_failure``, so it does not fail the pipeline.
+    Stateless decoders are tested through GStreamer only.
+
+``xfails/<driver>-<core>-<soc>-{fails,flakes,skips}.txt``
+    The expectations for a board, see below.
+
+Expectations
+============
+
+Tests are named ``<decoder>@<vector>``, e.g.
+``GStreamer-H.264-V4L2@BA1_Sony_D``, so each backend has its own results.
+
+``*-fails.txt``
+    Known failures, kept sorted.
+
+``*-flakes.txt``
+    Tests with unreliable results. Each entry should say what goes wrong and
+    link to the bug report.
+
+``*-skips.txt``
+    Tests that are not run. Only for vectors that break the tests after them,
+    by crashing the firmware, causing an IOMMU fault or leaving the driver
+    unusable; a vector that just fails belongs in the fails file. The vector
+    that times out after a crash is often not the one that caused it, so
+    confirm a culprit by running it alone followed by a known-good vector.
+
+A job also fails if the kernel log shows a firmware crash or an IOMMU fault,
+and ends with a warning after a lockdep splat. Each vector is marked in the
+kernel log, so on the console a crash appears next to the vector that caused
+it.
+
+Reference decoders
+==================
+
+The MPEG-2 and MPEG-4 Part 2 suites carry no checksums. Fluster decodes each
+vector a second time with the codec's reference decoder and compares the
+frames, allowing a difference of 2 per sample.
+
+We use FFmpeg's software decoders as that reference, not the ISO reference
+decoders fluster defaults to. The ISO reference software is published under
+ISO's licence agreement and cannot be shipped with the CI. FFmpeg is a weaker
+reference: on 10 of the 43 MPEG-2 main profile vectors it differs from the
+ISO decoder by more than the tolerance. A conformant decoder can therefore
+fail vectors that it decodes correctly. Such results are a regression
+baseline rather than proof of conformance, which is still better than not
+testing these codecs at all.
+
+How to enable automated testing on your tree
+============================================
+
+1. Fork the kernel on gitlab.freedesktop.org.
+
+2. In the CI/CD settings, set the configuration file to
+   ``drivers/media/ci/gitlab-ci.yml``.
+
+3. Push a branch and start the board jobs from the pipeline page. Scheduled
+   pipelines run them automatically.
+
+How to update test expectations
+===============================
+
+If a change fixes tests, remove them from the fails file of each affected
+board, and from the flakes or skips file if they are now reliable.
+
+How to add a board
+==================
+
+Add what the board needs to the kernel configuration and its device tree to
+``build.sh``, a suite file, a hook file if the driver needs one, and the
+jobs. Then run the jobs without expectations, skip the vectors that break
+later ones, and commit the failures of several runs as the fails file, moving
+tests that both failed and passed to the flakes file.
+
+Jobs are named ``<driver>:<core>-<soc>``, e.g. ``iris:vpu20-p4-sm8350``.
+``<core>`` names the codec core and its firmware. For venus it is the
+firmware version, e.g. ``v4.2`` for ``qcom/venus-4.2``, not the version
+of the core.
+
+The suite lists the decoders by hand. A job fails if the driver offers a
+codec which fluster can test with the job's backend but the suite does not
+list, so add the codec to the suite when a driver gains support for it.
+
+.. _fluster: https://github.com/fluendo/fluster
+.. _deqp-runner: https://gitlab.freedesktop.org/mesa/deqp-runner
diff --git a/Documentation/driver-api/media/index.rst b/Documentation/driver-api/media/index.rst
index 08fc2cfc07a3..aa4067ff528c 100644
--- a/Documentation/driver-api/media/index.rst
+++ b/Documentation/driver-api/media/index.rst
@@ -27,6 +27,7 @@ Documentation/userspace-api/media/index.rst
 
     maintainer-entry-profile
     media-committers
+    automated-testing
 
     v4l2-core
     dtv-core
diff --git a/MAINTAINERS b/MAINTAINERS
index edeaf76858f4..206cd22743e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16720,6 +16720,7 @@ M:	Dmitry Baryshkov <lumag@kernel.org>
 L:	linux-media@vger.kernel.org
 S:	Maintained
 T:	git git://linuxtv.org/media.git
+F:	Documentation/driver-api/media/automated-testing.rst
 F:	drivers/media/ci/
 
 MEDIA CONTROLLER FRAMEWORK

-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
