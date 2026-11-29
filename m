Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974133;
	b=WmoQU0m6Io4VZ89wsDcTtE+ZiR35pC2cCMolYEwWuzE+xhsO8txEQXsT29c1nJVzPpfI
	 /cYQsVTlFQTwOOk4/zeYBX/ZVgDVwouhEXmjsmeZsQ2PlvcvgZMyFBaTjjdB36C9HYufP
	 YvUR/4EKyAZRM00ZHrOuqTtgltSXsXe19XKHbhZPJkL/6bb88wcQVG758MnDoJOJKAi+z
	 tTBAoYZeQfAKfbHMe2g1BhQZoSaZu5E6d0+bV7t6iGGi7zLBL+YJ3DhDmroIKRReDoDt+
	 SbfGZQiSL3R+LNFpna2uFOPJ0bBLXVCPuNzKSvd4gJJY18VdJgt+Pr6ApBLmSVmVIcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974133;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=Q3t8HprQrpyBNIOP2x3E8vobvkpEHlkLgSBlUnLdH/c=;
	b=2V4vGJPlnF2etf1DlrQoRSPGLqpUcIf+qqkDHl9Y6mtsr1vbDaFH3LCuFs2Ya08EdADK
	 TpQokZGOIb8Gx8RZf/Jj+GaAIhSOev1gJvQFAH/piu/b+WLzgz8+F8ngHwgQqG+6/Wl38
	 z3u6vCwpnoir4a/Ha8cr17Zom3EE32uFYSXkWYfpYAyE/HH5KSuC92WBP4Ly0UKbln5Ty
	 ftkB3vrTQ8EkZF1INKykvoXziI/eYySwUz6gwleL5Z7fQQUb+B2VTRP6ZB8Td36F82vKd
	 5+U9Vf9/sXMUr99TKe8RubzTJgWrQUdSo/YFb2v1O3TRhY37x1WEQwljmJcz1jPBQRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=bwwz5Ifv;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4634606A31C;
	Sun, 29 Nov 2026 17:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4634606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=bwwz5Ifv
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jcvc05M71zMlGg;
	Sun, 29 Nov 2026 18:42:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795974128;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Q3t8HprQrpyBNIOP2x3E8vobvkpEHlkLgSBlUnLdH/c=;
	b=bwwz5IfvzdrZuweJGyfCzoRLaXscaME7oBvsdwn/zULblDQxbZM6GmaVW4X7ecN6YihtSn
	SGn+5bUNd0gtLOhlBqZQ/QQViNf1X7bTFFVweA2XIrco6LVEISwS51mBOVrzpoTrV6vDkR
	q029f//9hIOdM44GZMDkGzvqOR7iot+ue9tvmSJaAHGMZGYKvrnPVTdA7USkEprpC+RjmY
	56uIvHv1n1atQFX/2VSLbafTWvoXXDtjSkn35laMg/ZEnSTbyQNY5Km3+jj7oXSfzP7Eql
	7b4qtcmrFlWK7ZAfRQGGpuuJvSrxvTFM6FqkfdMKePLsOBUWNPKXSJ2csgX22g==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-usb@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	MyungJoo Ham <myungjoo.ham@samsung.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: extcon: ptn5150: Document CON_DET enable
Date: Sun, 29 Nov 2026 18:41:59 +0100
Message-ID: <20261129174205.292359-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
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
X-MBO-RS-ID: add32982ffd0c169fe2
X-MBO-RS-META: 78sfqktenap3ee9gyw88dara9cm9j4pe

Document boolean property "nxp,con-det-enable", which selects whether the
CON_DET signal is output on Pin 5 of the chip. Chip default is disabled,
which is also the behavior when the property is not present.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Chanwoo Choi <cw00.choi@samsung.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: MyungJoo Ham <myungjoo.ham@samsung.com>
Cc: Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
V2: No change
---
 Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml b/Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
index 79f88b5f4e5cc..dc7af415e4dee 100644
--- a/Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
+++ b/Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
@@ -45,6 +45,11 @@ properties:
   connector:
     $ref: /schemas/connector/usb-connector.yaml#
 
+  nxp,con-det-enable:
+    type: boolean
+    description:
+      Enable CON_DET output on pin 5.
+
 required:
   - compatible
   - interrupts
-- 
2.53.0

