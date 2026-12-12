Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75DA606A325
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 08:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ShrxuR7g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJZssycq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9xJ00s7h1M0kW8j2A1hs7JnZACXNJUIyGiVkfDjbhOg=; b=ShrxuR7gkuXPZYyCt+N5Cyijoa
	0dLC8jpI2pi1u2eVxkwshB9lEGbQUf33zA0nO4l6bI/VMEXaZc/+U/eagTJstJCS5V1LbfDtwXUfH
	7YfYJpzuHWZIzlRF1SSBBJp0915qqSPQlTTbEatMYhLUIdrAtWcgjdjJcRcvoT1mGPkbIdk+NJTag
	zhCguOWvzQRuhCItcqACMFWUX1qLPoDiqCnwI58gsh2RIAOeY38FgG1lZvoLcX1QbcE+zrJ+D4fu3
	FrdUt7Y1be3SdhukTCNpJ2MNLr26+T6ShOsX7DTBBQ/aODYBpopRbmlgSjmX+rVHfGM0GmNHqQHZ8
	o4LrqEYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRL-00000002gw2-4ACg;
	Sat, 12 Dec 2026 08:26:47 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRF-00000002gs9-47jc
	for linux-rockchip@lists.infradead.org;
	Sat, 12 Dec 2026 08:26:43 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1142670a91.1
        for <linux-rockchip@lists.infradead.org>; Sat, 12 Dec 2026 00:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064001; x=1797668801; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=CJZssycqi3R5L5OR4gEL45lqzzFcRgXNNVW+KGSJMl8fj4BUgup405hdBcA2v9gXdP
         5PYa6WjBDLh+lyl0oM5IZONZks24KYGK9QK4Se8UbAnu4wXSHi+IOzhHfYUPASD8lg/S
         HHhy9rH0rt4zYGk8BBRS9YuqJ7JawXTocefPWB+H6UnAyTZbDxd3guLpFQn8FCXmtfhN
         EpbLWb+sXRej3oyfTHgyOzcR61mueE2LBA01E9QJfNHyHTJZj3455kmIfC4PHOGPAfA2
         4AYqQ0zNlT0ouM3A9wVVwMyDrmdK3aIpYXZn5wda5nGPU4Dn6holzol+gYpkWAz400Is
         exKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064001; x=1797668801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=lVLrGCGRcmPDkcQqBClNjAsHtmgTSVbthvImcjWU8QpfSj0XIvoT38Op0oLgY8+FQa
         X+XwJCtaLWE7vHdd53BQUxI6eceXhEsSIdl01geTex28/+l81wX5wvUfvztnCOqXgPvH
         FJzpps2o5/6aSOd6939O0ETng0hdBNL83+Oas0uEtcEYLf7H62+6XeiOBD8+ZONAPNAD
         GgpH1HDCequ2jmQRpvaOF76o1OGiAgrQ73CFGkxyxyVKyL/PI2bhXjc33OmSXKMfF+Dm
         beFA5a053wq8MS2QAVmBsfl8b57miE6woGoHrtHan2LIu1OfdMIVyc5uPBaS3SMdYv8L
         XQxg==
X-Forwarded-Encrypted: i=1; AL+hErHjbzp9QMigO6UfR3DyxWyI2YM/qWAbTE8iL0dCcIXFa8nnWMn0As9rPqDoabTB2vgigdJ9duzkEVql0PA9Rw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEPRoENtbu99+9k9wmi7uMDLr7MGuVeDlVt5Zbr2YV9RNPqPZot
	c+gjio2crB+jQDEPjGMjpQv69hv2yVtfKqCY+orTqHILEeNSvoT78jG9
X-Gm-Gg: AZFdTZehH/2k0TQ6NRWgxmuYcbfiON1eXGwsrFSFLCl/Csvyx9dJ4QAR8TUgRC+8v8E
	D4z1QzSOm4Zo6jgXZGPGh/Sh0yp4J5yTg1fpDNsjazamCtTdaEBgL804yeEp54E/cNGmjKki854
	2k04ds16a284LML8gLi0hMxmNYa0UOpOcENqywS9G00dpBmZOvugo6V3Q3y61wHXGc7fNrVuu0M
	5bcsBv9PN07arJw4P2DnwE2LyobrlnK/hsWdkci9NxB0/JqFKoM3JLUjtkKXdL6Dvz0UysJUU6w
	xD/I00tsQfFg2myMBCh4pyThHaX8dhCUYxm1nIXf34UJzAet95cfv7q09t904iJ1glF+bAmCzvH
	+z8TZ2FG6YB2peWrDClY7B7eBEvHTNhEBGdjdxgBqzsnI72bG8pobYAIrXz3b+ddzf4qk8Qt+e9
	YGqIkqGYboCk8N6QckMbCvJus3yiJc8eHKFWnCiFXjzyZUa4ZQR+DhRzaNrfVfHYDmJ9KoaYMTo
	XElLttpz96cHwTNjYPwB3m1ED0g7Gjy/0RlyLCpSLBxIN318/D+8BnPg4tuAGX85UeKeqv1VvLX
	9jtLt4MZ8eC2NtfyoJVhUlj6nuTlh9p0XvX/UPR6AfUumpwguaB13ARx8aD7cVwgqc3+7Ud3WWK
	6rikjYlyMs9idV3YEy622S99zYO/l55CUgxtPcIlK
X-Received: by 2002:a17:90b:5246:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b8ea018310mr189344a91.37.1797064001084;
        Sat, 12 Dec 2026 00:26:41 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:40 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v5 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sat, 12 Dec 2026 16:26:27 +0800
Message-ID: <20261212082629.81478-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212082629.81478-1-jerrysteve1101@gmail.com>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_002642_047627_2F4F825B 
X-CRM114-Status: UNSURE (   7.22  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
