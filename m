Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED3A606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 16:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mp9z1SWt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJnsbjhH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4d3n/QwLRRlnUJu7nAaIzfh/vLAmrj90Sijsn475E84=; b=mp9z1SWtasUKvNsXosiPqoRPeW
	woNafYEGdgB0TAx40+/ILkO/0ZNIu0+43X0zAqZAHW4Zugvq+ub7i+6avOAjoD3lbkcgM4P5A+nPP
	dAjOOifrFmkmyxvAzNPzu4rvGbvaEyZCJc59Nd3qCgHru9PQbTbztcihFrvEnxLEmfXO1VL5G5QMN
	n0vpSmS4P07Y6jx1Kfyk9Xw8qXXF78mv8eQs/xx089cMEzU/a3tt5DjJliWNA/333D63UpBbSX5B/
	dfePR1alRa7UcHOPTf+gpROUm0jmGf8vdPgvIh5+uwjuJGf3EzO3G3lt0S/z3rhvy342JqVBNCL4k
	3VRoCy0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEj9-0000000HSCs-3zcS;
	Thu, 17 Dec 2026 16:53:11 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEiq-0000000HS1S-4AbG
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 16:52:56 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1574042eec.0
        for <linux-rockchip@lists.infradead.org>; Thu, 17 Dec 2026 08:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526372; x=1798131172; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=;
        b=qJnsbjhH53gb18iSCiynfbiKodfcy0/vCRt8KMIPjr9iWJfgrEiJC6/JS/fjr8IplO
         9pDPhx2ROLgZyyzl9z+E237J2pQdkC9NiBG2X+sFdxQhD5ef8Z3JD+BWId0tgduCV4m1
         JrbD8XFBf37gJOKcFN+QlI1AoqcNZrCqz7OTDZZigdJKISHK2nVGosQCjSLD+g8gqRA0
         gVYFUraecPT5sIn0xFv4Wwlrp+6s5gb7Ayc1uK/A3aOsamvBpZyMrgufSvjOkSkDgc2Z
         KF5jDyrJv2t6R0x1i65yrf2WfL4KQ1RhWXbKlGBlr4P10FLy86n/IolqUr7SGmeR8BCO
         Jyzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526372; x=1798131172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=;
        b=fG+Gxp7frLGHY8RfwwAf0Hb2mk6uKzduXGgLqAcWdEipLL1DoNRMzg2RXMuVeic8bM
         /fGl+uzKnr2LoUfngoW4s5xmKER/T361TJ3WzysX7T/EQESKmtwMeGMmWTNFeuxup08/
         YUqyK4fowB9KksIR1M/MtbRxF5zi7KK1wFhxzmaNaGCAynrX+7VSAAqOOFmUGsaPNUYh
         zwhnoBhmoD073YQVKaBGVEo+Lp0MQMRYLjPe2zb0y7dFAyA7ELnxabZIp6hANhhV29V9
         vLfklQYa2vqtGsFcxFmqNXf3wBySo7yKN0XxGwFixfG4hquyxCJV2XdsglcpAEesx8mz
         /2VQ==
X-Forwarded-Encrypted: i=1; AL+hErGILVl2itUSUA9Mh94jaQ3S5o+QxRowXsdTOdvk3nrx9NPjf4wpPvzi4Iofdo8TVVauenQnO9SxVt9uUVMGEw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEvTTSQkMyuSLF5hy/ulfl/vfNS0R/K2EEAmS3qF/5fo4Rg0pB2
	i25es3D3O/ULyPmjtO9qF8wQQHbYgnIgIei3XPyTHC6YJ2XHs+yMLJ19
X-Gm-Gg: AZFdTZdT6REctpu/VeCN3OEzrnQR+nTDrj1nX59D8UAJ0GQpxPv0EIUGsBMo5mOA8GC
	/IUMK4VSJHwd+jMwgJhq5biCHGHHXIEPG4AbpsgP84HhNrihyzL/ytq1vVMgmvzVnGLW0RbNexe
	7iJD3w8KRSe9KhFjEX49rZOKeFVYBJpV7njnhTBRueB0f4c2yptz3L5lOwrj4StYyowW7P5cJ7B
	+joYwThsHvRMqVT+hoyEYn6l3LK04KznOxwDSJttucMVwXNVZuAPXKb/ByBHww3w9svt+VB+f54
	+vpON/FFNSUgG5M9PIOnmn3d8F/bFMTecaavJ51lK+3tCoA0RG5O1bVm1qur8lVC+cccNQvdmTD
	kT/on1D6F6WGXU8P52T4EaONp+fNi4mmXxx78V2SKhX57QfqaKwah+xvAyFrvdHNFF+PbKBXH8U
	anfOo+6JqSazq9/m4ASsFVXzH5HmgjXcqxGYOB2Xu3nBvEGaqnO9QL98rLFQmjFXaTlWy9Jhj/L
	jq2Nf6qZ2i26spmOFkUdRYZ+mC13zXYwGMcLfk/osSbJwewZGk+vB9CmFi13Dw5fJYpS9LOa+D/
	cFEC+L8+lxdxiH9BS9nEQeLq3OktP96jp4rWcz4cj0PVCaemd2Xzd8R5AaW19Lr0WX7LgNCaAdA
	Z+/EdMpOvkaQPQ9SaZMlSgA==
X-Received: by 2002:a05:693c:a795:20b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38a725f689amr2186801eec.5.1797526371939;
        Thu, 17 Dec 2026 08:52:51 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:51 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Gedu Information Technology
Date: Thu, 17 Dec 2026 16:52:42 +0000
Message-ID: <20261217165244.2284702-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217165244.2284702-1-weihong.guan@gmail.com>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085253_080220_41E05C33 
X-CRM114-Status: UNSURE (   9.01  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gedu Information Technology (Shanghai) Ltd. (https://www.nanocode.cn)
makes the YourLand CodeBook, a laptop built around the Rockchip RK3588.
The prefix follows its website, as YourLand is a brand name.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- nanocode (the website) for Gedu Information Technology (Shanghai)
  Ltd., instead of yourland, a brand (Conor)

 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319..8d3adc1dce 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1176,6 +1176,8 @@ patternProperties:
     description: Macronix International Co., Ltd.
   "^myir,.*":
     description: MYIR Tech Limited
+  "^nanocode,.*":
+    description: Gedu Information Technology (Shanghai) Ltd.
   "^national,.*":
     description: National Semiconductor
   "^neardi,.*":
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
