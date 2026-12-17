Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDE7606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 16:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zWtECp65;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCMUKPt8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5a1FBXWGplzD1pnpNFYIH70ZzBweiYHL0SCbBFUz80Q=; b=zWtECp657pqQVB/KKwMA7rBlhr
	vzvW2/eJYfSwATZA5TkVs25NPX1HzHwnHWJjP6ZxqP/2jHou036ZyYbZe1a7J6Y6X/O/4snj3/2V+
	oySEIFH6aeS1yErQojnJ6GJMc0EMDwfqCR+1qqJkisDZ8dm/OkQZ1cp8JRLmP1PzzHoiYEzw7ppGX
	fmJ3nP0IW2WBgT9nkD6MD0T5NXteoBm9wL2HpdDFczdeZLB1yxVCk3d5F6Q97MrXJI7blxuFPTsbi
	6l9maXr5Pw09LGV214cFG8f5PUHwWPQ3LZWvZI7CltrlcVYAaQA5o3ZGKlxS69IHFJXnY715m29do
	pjaBq2wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEie-0000000HRxM-3zgA;
	Thu, 17 Dec 2026 16:52:40 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEib-0000000HRwu-2gEE
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 16:52:39 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-33fb4680717so11936eec.1
        for <linux-rockchip@lists.infradead.org>; Thu, 17 Dec 2026 08:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526356; x=1798131156; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
        b=NCMUKPt89shaQFbNa3bQdqBnpuY7kGueax4CbC++O64cYuwJmViNJHBGJRWh9YoY+q
         3UCPSQt4nHbdZzCxqfhWYBx6PnLbgm7U80ZvvPT1LIHRGcESCxtfXBE5aE5TbnR25fTA
         VBeOc/iYSNmk5RSsXnmI56aMk/aPRoYFqDhXGdgfPP/0cffYepP2qz1T3ZK0c+LLL/nE
         nqfZIr1zcOF9DPO1V9zOAdyg8jZsD9vj3f1bv5isi21/IEiWokmXEP/pq/yQTtFGtr/m
         wi88o/GiDWu170OOusNWv0jsyqZPNxUwxPkkYLNOi+IMoEZehxVCKOaijsV6j9kVQQ4X
         snZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526356; x=1798131156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
        b=ik3jVxaH07OPUkdm/QZRaP4Y0VGMSgWzMI4rN4X4vGO4Q82gqNFDif9dzcHGGLaOz6
         0q3ju08OiS0pClHXvjLGqMaYAV3D6thU/cavVaHy0RnT1YQ8EW/jRgI0BjjbMvWsqqjk
         tFO2YKd8FZjTPKgSIK4UO7AMI724NWnvJTGJvI/mYjwUQI9RMACEUAwm6Ed1tcH2oSVx
         lWjsUtnHf82CtoCUsvFWvmLUEt2wu1txPAiHKluLwUfCsfdlg7ATCLah6BfB29r2wX3q
         aPUSSpQGFd5efa+9PVOYNMPSJ78WCpB2HIBJ9RpdK79Dj7PhSJwE3ZPvp7SjJMN9uJ7O
         3Nsg==
X-Forwarded-Encrypted: i=1; AL+hErFBsolud5GYpOTJRphcX/YlIjEkKiw5xv1T9CPw4jmpSHh5k0QC/Seaw9+VLdXiKTDOyrCPlLNE5EDJuWNYDw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH0ZO3Jr8r3aGsts8Lzf/SIvk1jBlfdpZMR8/LbX2QCSXMIYdFm
	cw/39nmLCcyepqOP6NJpgvQ6Db4W720v98PXWXvmth5OxIsNA2ssgioF
X-Gm-Gg: AZFdTZeVfSZIpw84tZnTzWGH7ABPzuQKulJn2TIyYY1Ja4WOkSquogz/1nicvTaycAP
	69BymGNfdaNn65fonmDGzb1UWqAbssYyJfglRawpoOkNUltSVngmN9NnKTmws4ireDKZECfrATr
	kUUfUugmO8PUrw/Q5eMGIF3niYVLpDDD//K7H7nQBQmPS8t21zmhda49L0PcmhEm5iHZn6r8z4u
	OTy32LFtUIBbT8nYItm87DUSbcxvMkzNw2gKDNcVchdx1eLWckWbWNsc45G/iEr62ROFa70T7ln
	A/IWgsGq+5sBa7Nvuzm+tfq9PIx7tJ9K1w2Fb0+WWEKWvIoIXrkEo0i20NaD0AoX9jJq35incmn
	ttOhodyBa9dAR9w94/7HO+IBdevjZTiRyZpWQKocVZUmat+f7SA7/qhhLMKWUI+kgL55vDgNhpj
	TT/rRLY4N+6Kx/aglY+cOGALWpQNl51XvX//oQtjYPv1kVCXXf9do6VA9ziWHdDl7qJcHTGV+5W
	/1xJTK7g3dGedgZwaHB75SnkMqh8wJt7U81Izqn43p+tN12Q5Rh4ORPMWCNt05WZnEpE1DB+C79
	Jfvr9ttsK48Zz6Gn7kU27OGnXYWYyPqlqdPViVcheS5QoBj69tvDMhUIELWyfOsuDxkW5XD89KT
	un3Maqho7TjXq45LxYec4
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr3159413eec.17.1797526356499;
        Thu, 17 Dec 2026 08:52:36 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm22408543eec.10.2026.12.17.08.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:35 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	linux-bluetooth@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2] dt-bindings: bluetooth: brcm: Add BCM43752
Date: Thu, 17 Dec 2026 16:51:57 +0000
Message-ID: <20261217165157.2284544-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085237_707809_04BBA6D2 
X-CRM114-Status: GOOD (  13.09  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Bluetooth part of the BCM43752, as found in the AP6275S
module. It needs no driver data of its own, so allow it with
brcm,bcm4329-bt as the fallback, like infineon,cyw43439-bt.

This takes over an earlier posting that added the compatible to the
driver and the binding: the review asked for a binding that permits a
fallback instead, which makes the driver change unnecessary.

Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.nl/
Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/
Cc: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- sent on its own, out of the YourLand CodeBook series (Heiko: some
  trees apply a series whole or not at all)
- subject prefix as the file's latest commit; no change to the patch
- Link to v1: https://lore.kernel.org/r/20261216135757.2179563-4-weihong.guan@gmail.com

Sashiko noted on v1 that with brcm,bcm4329-bt as the fallback, the
allOf rule on reset-gpios doesn't reach this compatible; the same holds
for the existing infineon,cyw43439-bt. Tightening that is a separate
change.

The patch was written with the help of an AI coding assistant (Claude);
I reviewed it, ran dt_binding_check on it, and the board runs
Bluetooth with this compatible (on the fallback's driver data).

 .../devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
index 5c44d84591..82890f5fc7 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
@@ -17,6 +17,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - brcm,bcm43752-bt
               - infineon,cyw43439-bt
           - const: brcm,bcm4329-bt
       - enum:

base-commit: e3671e6b14eca4a112a8f4ea8bc6e43b31f5131a
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
