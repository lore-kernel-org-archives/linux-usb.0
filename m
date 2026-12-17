Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466190;
	b=4dqwTCthe0MQp10yilJ6bSLSzk2R293m0bBIPskbXRYxF2A1LB/MYOGEEJg/JiIfu/e3
	 w51tnJ9p72c5sC0rshLTP4IDSUiaz1TUobN9zxDffFjLG10NywScLR/z2SvgoG/S+S6En
	 1Bs6wmCx4APxRuSQuxCuqXWv7usk76oB2FxiLkQPE6DmlfgHZ3yvrv2Vpf53ceBGKt6uG
	 RVfhwgm5f6BrjzvAuHJ/32TGUEFfEZiLsSlJFPTF6iMyDYAdn4yn7a9DP85TBqzVDclGc
	 cE9NEHlxdD1D0cnx8OQL5i7cIV7j4VGvnw5UDhMhnlLSmspLVtGuFeftnbalDNUmdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
	b=S4T6Hwh8AZ8slFGsDmM167TvnWEEDdv5kmr9haqFbDBddIAgdsKqXif3ZngkD71uOsCG
	 tR7a8Dq3hYaR2LHKoVBjbC+4Y8k8rsqn2/3Ns5juw/uYbXIm4Svz/VXXUICHFGdgEsJ7R
	 gj67TqiUXL3B13V7pEl+3sUbxjSz419avq7mIHZ6laZ0n1xKtSpiG109pRiELjHnRc3Wa
	 Ctzol47T6zXckK+oNKfqs7n9Dc5Qrxf6NO+F6Q++gEPqvGWmfxma6rL3R4e3zhHV34NLP
	 z1BZEX+zqkYX7robzutdzgk1BwBpEeeGFlHdtD7jU2ilKudl+k4nt4Hi+IjADCIz08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebrqinVB;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDF460A2631
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 00:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDF460A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebrqinVB
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so876245e9.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466183; x=1798070983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=ebrqinVB+D3pR6bISKFRDzkCVsUBGelvQe/4FmpdDAL0HnsJ50XOpTZu1et0JER4Gy
         sMbMPFSgQ2YWqRtH588roQqRkr8/cMiPprzhFwnOBpUYgfqPAGt2Ne7dbuK7sA1/iETy
         EV11iwvnynDHq/8MPtUcxtNXHf6Ap1X5EEcChCzFV8+d0X65JNTbFBCpZhEHBOYk9ZqH
         XQhkCUFtxCUlymzy9zTY5D4luM47DT3ezwjJqOek8o5vRRWOk4rU/8HtxOKifnv1EK5I
         LfzccuI/7/ZnIqyAvtjJd7ZPrOcvIELZH0LoCd6Lc413oJXYRoH1pOydtesnEtj7/VQ1
         +wBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466183; x=1798070983;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=dV3kOIdR+/TPx1DiMIn09DOW/yZNfVBO2Lb9qrGNuGgKCero/gAJQuW4ndmavEpv98
         wRTyCWt58HDaYEK1JHnd3ix7Rvd4AOggIbJ4MNnShFSzhFHxha7od1xDwlYSfO4DPOwO
         mTMhyoufE7vLHE4nq2Ky2wsjIwYNTJ+INel7F4ENBYJga8iqW3Xel58OtuATq39jUZ5+
         eiituj5qE0tXqeKwLzuCTVMus2O+dyVVxvmB1bjI8Isw/sL8R0V9raned9AdDZODqsJK
         JmQb0PnCV2RPs7dOw0kDwBqfrndyrkmuJ9OjmCZhCtHIhS/0ZksNE3clk6GyjZHp29Zd
         XRwQ==
X-Forwarded-Encrypted: i=1; AL+hErH6FfhFzCcxKG8hBWbM1qAhfIOC8sLZUgOgxL6gJZi6vXkUZfeS13dVLk+hkrltAb0gBC8GBU6jYYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYJlFjk2fu1FlD/2UcceamXuEmxf2I7XDFozPkIVl/gFfBqRx/
	LWzovI0QnlxyrFwcQhmaSdmYxupGYu6NiI2gZtCZGKeyD20MweILTlkH
X-Gm-Gg: AZFdTZfqT7kotThzfs9URhAn2fzy2PWOL04J+9AZ8UMvAEifh7nWjNH0SItYlNskyQA
	I355PFePOHZbKwPHWRGwqrZknQPny2Aeh4ob8ME8eZ5a0f7qdwCFj3AOsz/g3BNnRPx+32LSSj9
	6Bm4rdCTRA1lY+iwTD0XFsS8qGQh6IbFyC1l6aVK3mBJCY6TXkMha/+ks3tsCOZFiwPQ1EZvBRC
	BQuHbI3J8H2cg6pNGbn+Dnq8lz1QsffaJhKLqzT3GqsMraKZbZTelayW7sNuFxEEcUHV5N/zLTD
	IqtM1z0K5RBO7JnWI0rDJIywS8yZxYCDX6iQhPs02rUmmXV6vsztw+56uSkdur0T1HOvtbefBYD
	2CrXfBmc7bc848kUNrwavaDR1jyYjVHC5S5ifYgzNzjf9HKaEAixRcxceNdcJWmxSAsRzDR8Zdw
	h6/zC2VPHKMmD2dqXNhmbQ0cL9kiUvTUVXF1goP/xMTZBgT7IZw3mwiXaIqWa0QFmXKZzvhHdJN
	L/ddxyOSkSd9PlVKJfYL8wlzeBKMmbN8BfW3HquJdQOsPyhkBCJwXuo2oHryMPnSa2mSHvvQzEV
	1KzvrzjO+I4LE9clmEXfP/ydT01zkjvpeVuHQczp5C1/ohKrj8heukYFEisAU2jxcThcByaa+6H
	UEkRNsc6gAiRzvUi2vZ+zH8A0xGQXvVuWRL3vGDZHQGJjWfCqZjwdA2g=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr2623555e9.3.1797466182747;
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd928130efsm69272545e9.0.2026.12.16.16.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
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
Subject: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:09:24 +0100
Message-ID: <20261217000926.2255516-1-virag.david003@gmail.com>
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

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..f62e3ed82257 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -24,6 +24,9 @@ properties:
       - items:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
+      - items:
+          - const: samsung,exynos7885-dwusb3
+          - const: samsung,exynos850-dwusb3
       - items:
           - const: samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
-- 
2.56.1

