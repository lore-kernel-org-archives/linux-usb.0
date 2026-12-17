Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467404;
	b=1Fu+YMnukpvw/A3iauxqfxgFmdNFm2+kps6yPD2h+x7Avqmm27uF6Di0j2RiRXe/Vnfg
	 u4tzTUiVxmqJ6mOKy9q+qOi5qMSpkilMEPKtYtNYCRrbqxy/Lh4R+Kayn0jMpJxAKAred
	 wTDB3THFQgSsQPqwzV1PSbCC2e0uFr5nQ076TZ255aau6jX49FJu/33JjNchothS+mja3
	 4RllamAelMeOX+vGATut2SNxqwRZAh6cdipBbLpuzsu8ATr7ipJ6ikQw2SNG6z5yFco0E
	 UPnR7gJft+efliimEQB0RAG7x3ZHNyUNcmbSthD2vwgqU1qKjTcYk23mjSbsrSRWjmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
	b=uCV96oqGfkaxPcw0BwGyDMFFp0dA57bmgvkCaNpFjOI1GxDc6wjPbMCG4jfs2iFGRm1k
	 WTURVh87nq3oEELOTqWxXz1C/UUNBmJNS2RZigDdP2Ase3hZdEu7qrficCROK4h66bXgI
	 AaVC6Kq6vvUn59An2SFkywttGB1LT2kTVNrF9F8fficvITVF4wYucyZpL8AA5ExMcOsGz
	 Knv3p1O9hDHsEAVGQb3wLz731EBlHAglNj0Pjc0IBGXRczkL+6wNDBoVSlCB6A9QJQ3UI
	 RldM/OzEMP+4cEL6GOzh6b33tzwHzIabBuSK9OuPXNAr88YxuogZXahO7dP7ynSbY1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWkDVCC;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B595606A326
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 00:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B595606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWkDVCC
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc28257948so1666455e9.3
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 16:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467401; x=1798072201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=RnWkDVCCLkR9Q10KUbB8HwW/SbSHeq5/ev5ZTUTnvwpcQAz+iI9+enCLJHvYzokMKJ
         a57Q8sW/zZ9LucCsNkv/8k+Ur+oD5LeZf1zrpVKOLMR4eCgzZMUdKPaUzRe/y9llIrBO
         kT//4wOlQmcw/nhos7rpS7x+VqkUlBAXQqX582aUiB7WlWpw/0LYp6jZxzfT0b8lzmOQ
         J7ft5TnHLmparfV2LTIZAT6LCWD7u3ncmSaJAT+dofXt4wuTLmO/+IEVryn4eZ0Jlp9l
         kzQiH7viPyr6s+11Z6Hle4sy+cDgYcP/RGfo0+msJJvrOnmKOUXARIeviPCOu7ijNCzb
         YQ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467401; x=1798072201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=gIEwqUuwiqxwG5n2Saos/xHVmtmybvhNyyLfHhrxQS8CwyglFfpqDKyIjbrYpjVoZk
         N3jZeCQpUBX1Ez5bnPUUEDeyijfJJU4NuMIoV3x0yO9CWaDXHySN9RypnEFUbUnhrDzV
         0mUJgbyPwcwrMMBZUG0+iiVZ393v/cOroNORQiRLB4Qdt7VSSahjPf1/5G1RTEMRMo6w
         9RVf/tO9QFlwQirWo72Rq82MBLdQNJIhlflr4+/hQgy8imPIo/jd2tMyAVeL7lhJ6Cau
         1YiLLWdPQw2JokP29Q5WzTqnLCNJYUI5heW0nj6lE01SFCHOkib80sYEg/juPGy1fauF
         kdLA==
X-Forwarded-Encrypted: i=1; AL+hErEze8ykJtMsGqAf7QE40gOsu3Q7hQk674vzNDDu2zT0g9i1eKmyX2wC3NQ47eQTXMx9hHObS93R1KI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOrKeCK50UoXlIiDbJOAsg9YRhtJ7pGzo6yjgpeTFthnG7Wzvs
	vUsuX5ETpv/d2Z/cKdlrdryhdiyijCqOIDSKislt5j2KYzCFkpNfLGaV
X-Gm-Gg: AZFdTZdsE9rG78WqTSSyYmphse5PDWgPkENO9obAhRFT0TENvyoRv4zl4GJHdDYhet1
	yL5rakwN3DTzjriaJh84Pp6lAHjsf5wDiwVVnb8ZWdfxK2/aIV+Jp/JfQWAMLujeqPAsuQDJDsM
	BgfRFahE9fpPSudCJ1Lvv13xGIf7VAY0Xtpz/h3Km1n/7lVP4Wi4XMvqB/fkRPjXQmHmRTkG2v3
	cF4ovie80M17aHEy7xSnYJYvgw17QxeZU0Yfrllza2cJTcQpAXCaT0GiYxNbyr5g5cwCAMQEFLY
	8CnSr+ysmhff9sJSgx8JnBoiOpGGXJk6Szd9Mrf/PM2tksj78y66VSEUHmBeGvtq/b9U8V1dv+0
	dlHBUGGYcm9stn0Piz/GeqdcMan9wyLxVMtBJH4igHnsRvgPIB+wqwAL7WxQayPJfgMfcOcnw1Y
	F3w/j3wCPfD8uL5qqUiDAfJvKQNonyQWDjqQn4nL3XkMxcVy/EuefSD6dWfNom06+Z0TE69ejdW
	Bat4av1jkssNkveaprosXOLdueS8/889zqKGMRSMU2wXir7by1dNoNnqlsfd89+DBth2Zm4FTZq
	8VTPTnqptHCvggMgRkuSkGprKDtQMHWZ8fEzQvQspCKN6SJGc04f4qyotO5G5D+M31KKOujQKQI
	nj64werk+kM1KR+fcW86/F89tzomx1sLf400z8CJc5f20yFcVZ6uoI6rR
X-Received: by 2002:a05:600c:4f4d:b0:4bd:9129:6750 with SMTP id 5b1f17b1804b1-4bd9e0dbf05mr2570655e9.23.1797467401494;
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm234991625e9.4.2026.12.16.16.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Virag <virag.david003@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v5] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:29:41 +0100
Message-ID: <20261217002944.2283070-1-virag.david003@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
existing Exynos glue layer. It is also compatible with the Exynos850
variant. Document Exynos7885 compatible.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
This patch is split from a set consisting of DWC3, PHY, and DT patches
to support USB on the Exynos7885 SoC [1].

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

Changes in v2:
 - Use samsung,exynos850-dwusb3 fallback compatible

Changes in v3:
 - Use an enum with the exynos990 entry to keep the exynos850-compatible
   entries together and keep code clean.

Changes in v4:
 - Split DWC3 patch out of the set
 - Add Reviewed-by tag

Changes in v5:
 - Fix the accidental reversion of v3 change

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..25536859e5dd 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -25,7 +25,9 @@ properties:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
       - items:
-          - const: samsung,exynos990-dwusb3
+          - enum:
+              - samsung,exynos7885-dwusb3
+              - samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
 
   '#address-cells':
-- 
2.56.1

