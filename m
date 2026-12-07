Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094AD606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 14:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CHiH1Bmj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=O38Uh7xC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:Message-ID:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5pqcsEQwcT4d8uMmM9tc3m0cBtt7GGv5P59yRuV8C00=; b=CHiH1Bmjolqbpv8xBuOSyykMIs
	tc5ytXM9HttoATM75YkaJgWdyNqqA1Y2Skw091NGHfiZhSN501qrwUo/3BH4WKODPi/4VQyp5Pxnj
	1JEfvjfFUJi+mMxV46j8VSCfhWpAfuZayv9PYPipJn31pIHN/65uG1nsjAw0r1se+8RQRJ+UBV9b1
	LQDQNAhqroGUupbIgx7sRH2c8ZxsHvXEdeL8izCjkJly4ZjptmcISLOHZpiGZS6487N+Sgu/qpzis
	Ku6FPPoS6V/06koFMXTK/e8HGrAgS9rlbxEIcb/yG7M2zZ0ff4pNPNyRwIONztPLZktVSswom4V72
	Q8ySgITw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZyT-000000062ql-1Sz5;
	Mon, 07 Dec 2026 14:45:53 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZyR-000000062pE-1Pc7
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 14:45:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cu4HqiQTmscErC2bPQjPkBZ6bKO5pOY6x1/vzlp4E3R5wpQiweZE6o0tZaSjQYJ1evUbTzgf+BN5v2PRTxvUCXDut/H6dGcVzAoHIcCsn6LZmiUhpi16H8h12+RT7t8aqhtZjIY0Zy2DK3KoX2HElO6C0bpH7UI1Js9yQpi61ifgJbcmIzGxe7IpNENDQUVp/woaKHaXBtBNWAxu6X3+IWHwUS/Q2vO25Lnj/WxcC6vpUzNyhcgkBosSGAxksCP3T9LSdTknhV1ojuuX5nvJ3iGdI0NCUwjQa/gXZ+kcql1DiylcupvrzVgrLYlPy6aHoxLETZx2CpXu4VEWkM0puA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AurhaDzi0hKDdSKTG2hA7Gl1YAuawHdVf9RfEOnqZI8=;
 b=uzc21MTL5GMSQulECCrs0YgGL4wKoT6Zea7nybN4aEXlvINlWYNU85c/kkHTLyYBJMacGA38oYKDUlAWCme2hV23E9DYj3wvUOF9CNkLMMx6ERZ2qxcNoRLxxq5HhmlO0KPq0mSZV4VpOqmaxndLVlGhrP6amvhvhljDnGGusdsjRgrya1ZsUOldQaoeeIHvvfztOLOf82Qm2sRDENB7gyRUdL/x6w65WVwiZcKMyBO7ouXKyS6jGj10Mps/qHAKUKTSv1lCQWc07dYHsVa/mkC6cCX+u9nOU/vHAAwXb/RE4qE8XE5lU9YcvT1px7PaEwKGc2mQB+jA5fYCax/5cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=collabora.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AurhaDzi0hKDdSKTG2hA7Gl1YAuawHdVf9RfEOnqZI8=;
 b=O38Uh7xC+b9+UKzwtXozB27Ej3wJkBaeQf3vIrDt/FyvmXq/d5KAKHXdJTdwLQLaTfZaSMMLhJlJC4l+Z4fYGUvuqsr0hjFFtIM/d5C+IJPcRvVM+zwNnJXkzJFcN13Sw50dnO73gt4QIzcBo8QVqVnAXhyxeUW8CB6kFBX+PvzLG9uaz0BT5zbLtTNgCKWk6SEsiWvhkGxzI4ElrOubFQ79dbei2eYlJG1VIlV0dkF5xsRuS6/z/kmy57Tm3mxu48wp/9nYkSoXyB8G9bJjIk+thommDCcVQcPF8RLOpoGy78xrmRgUhSkUpIgouTWu7yCCh+y8BOf5AvRoFtIjaQ==
Received: from ZR0P278CA0122.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:20::19)
 by GV1PR10MB8774.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1d7::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 14:45:42 +0000
Received: from ZR1PEPF0000E6AE.eurprd05.prod.outlook.com
 (2603:10a6:910:20:cafe::9) by ZR0P278CA0122.outlook.office365.com
 (2603:10a6:910:20::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 14:45:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 ZR1PEPF0000E6AE.mail.protection.outlook.com (10.167.241.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 14:45:42 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 15:47:04 +0100
Received: from localhost (10.48.86.207) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 15:45:41 +0100
From: Hugues Fruchet <hugues.fruchet@foss.st.com>
Date: Mon, 7 Dec 2026 15:44:48 +0100
Subject: [PATCH] media: verisilicon: fix remove against PM runtime
 suspending
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261207-media-next-v1-1-7bdd43b8e93d@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAF/GFmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3dzUlMxE3bzUihJdg5QUC4vEpFQLEwMjJaCGgqLUtMwKsGHRsbW
 1ANtqGsRcAAAA
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Philipp Zabel
	<p.zabel@pengutronix.de>, Benjamin Gaignard
	<benjamin.gaignard@collabora.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>
CC: <linux-rockchip@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-media@vger.kernel.org>, Tharit Tangkijwanichakul
	<tharitt97@gmail.com>, Hugues Fruchet <hugues.fruchet@foss.st.com>
X-Mailer: b4 0.13.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6AE:EE_|GV1PR10MB8774:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f0536bf-792e-4b1c-76bc-08df5470c4aa
X-LD-Processed: 75e027c9-20d5-47d5-b82f-77d7cd041e8f,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|56012099006|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 14Lo7OVsSErQodOrVOQMz9SebVGnjWUGwDUXQlXdrCPSOUlA4vKagiCMFHei7lL/lksOn9cUh8avnZR5ShGQdyWAK7sWbw+sRyxc/Vm6m+FcsbvVTOM3tw5/qnMSYbPNjQd8vk1FRqM2F6oVtB5erN9UGet3lTPTBsOdbogG6LFwXXAfMT6rJkzUSX+HrYlm43oks/HfPcPdUGppJSE8G1+abuFxbtO+y7XNnUaKE0haraZjPj0GciyffCDrzR2+Gb4AJNZCDvoVGBkBXNKWH9R7FQicZ9npqZSVSOvxcaKy/2ty4ctnscocWd/cFDyLeJ2UOXWwPvSZsIIIRhCfLL3nyrgFP7QKnhAcORKemAF11smjxzQ2A/WdyhrY7gQs5wez34hMzaQfbMP5L3qmQxXaGJm9uR9fOEE7DJko8RyiDii3muRvqm0waB5K1bjHAtIi0F/exshri/Tw0rLvLaqttxw8TRdoZkK4PeAiLzfmXgPF561mbEuOa9rU77cyNuQqxNydR0ipHTkpsdGguOcs7NpdBMxgbSa1kdADqsVzFHfNW86i13sPTtGdtv4W2Pd4TjFdg6AQ1884eFzlQqVFzxAtce38zpWAECt2UZtCpsTMRTCgNKrJZzRU1ev+RHaun4PABoYlmyIhZAmU9aZXsH/rXsu8/ybhl2/sMqGvDM+unqO5bD4/fzEuHfRAePXfkR+wVuZWHuqOheRDXw==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UsBR0CUgHE8AapjhagHEv2gU7IbPWlhHzLJfB/g/3nkhuZ97XVQ2VQrmV+CXIH6RBVIWLF8gKMwIJHyn4OJXi9DPpPkaBMVF0Gd58yxZW87YT7jPb4lZ6nsUZUIclqCZ0VIFHDVkgDEZzu0cnxXuwqh/bNkxFgp5Q1k3F4tDSSPpU/sBb4bccB9NlyGE0U1AN2oP0JnPTPhyVyn78QMKtvbhEJEKqN6/T2Wv3QWj7b3CWWgKFRdOaQ2g0doDsQw5MC6pC10su7FHpofaF5/IkFRlq80tvf9lqf57sp/c4aFmqjKl3GgeVCWpn7rh5XoN6qA5MHwkQfsQ4805de4mP/uJpKeTQLxMsfAiGaWuOrMgryQSJIiw0ZhiTa+PFivmT/4Sh/cFsA7Gelzv/pjj+pufU4fysQ7Vdq16oUHvZLcbJ6cuf2vKNbfrVYYh5Yka
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:45:42.2095
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f0536bf-792e-4b1c-76bc-08df5470c4aa
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6AE.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8774
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_064551_490843_56140756 
X-CRM114-Status: GOOD (  10.21  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Runtime PM owns clock enable/disable through suspend/resume callbacks.
During remove, pm_runtime_dont_use_autosuspend() can trigger runtime
suspend, so runtime PM must be called before v4l2_device_unregister()
to keep drvdata valid for PM callbacks and before clk_bulk_unprepare()
to keep clocks valid.
Also guard runtime PM callbacks against NULL drvdata to avoid crashes.

Fixes: 556ab0b2741d ("media: hantro: release runtime resources when device_run fails")

Signed-off-by: Hugues Fruchet <hugues.fruchet@foss.st.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 26e5d5547466..afb1a53017e2 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -1286,10 +1286,10 @@ static void hantro_remove(struct platform_device *pdev)
 	hantro_remove_enc_func(vpu);
 	media_device_cleanup(&vpu->mdev);
 	v4l2_m2m_put(vpu->m2m_dev);
-	v4l2_device_unregister(&vpu->v4l2_dev);
-	clk_bulk_unprepare(vpu->variant->num_clocks, vpu->clocks);
 	pm_runtime_dont_use_autosuspend(vpu->dev);
 	pm_runtime_disable(vpu->dev);
+	v4l2_device_unregister(&vpu->v4l2_dev);
+	clk_bulk_unprepare(vpu->variant->num_clocks, vpu->clocks);
 	reset_control_assert(vpu->resets);
 }
 
@@ -1298,6 +1298,9 @@ static int hantro_runtime_resume(struct device *dev)
 	struct hantro_dev *vpu = dev_get_drvdata(dev);
 	int ret;
 
+	if (!vpu)
+		return 0;
+
 	ret = clk_bulk_enable(vpu->variant->num_clocks, vpu->clocks);
 	if (ret)
 		return ret;
@@ -1319,6 +1322,9 @@ static int hantro_runtime_suspend(struct device *dev)
 {
 	struct hantro_dev *vpu = dev_get_drvdata(dev);
 
+	if (!vpu)
+		return 0;
+
 	clk_bulk_disable(vpu->variant->num_clocks, vpu->clocks);
 	return 0;
 }

---
base-commit: b4e3c4b6a36fd76f57bf3e48638f68ddecc54ba4
change-id: 20261203-media-next-0dd88abe8402

Best regards,
-- 
Hugues Fruchet <hugues.fruchet@foss.st.com>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
