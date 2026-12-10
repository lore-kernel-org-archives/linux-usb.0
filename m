Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871416;
	b=PgC5/a51H2N3qxcQRx8NMkUpAfPIiWSbtRh1VFUDPedNRi/X9y/b6URhaNummJULjvGe
	 sL4cJByeFIcdG8D6MG1Xq2BrPxsXlNAybgvZ/6vDxxBj++mgVnl8U9ajgJH/XJ4L7Bfvl
	 qJijr+pXBEUojVcxPKhM8IVPWEHrAY5aAV/njVsM8gGKyvva/RQhJkCY/CkopvLY3HU+W
	 AhEv8M0fx5Tcc4fS1Bve7ZLQLLvME67PKXHNc75qpJkD4o9pmjosBcKeikTI8f3NcRMNX
	 morRaIdZhmt9IZgP2ThCAHsHIm7H8obdueExs2Z14xbcnaLpJezeFNHTteh22RX1JkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
	b=IjH6L9rfiX+XN8zELJi+OVwVRISPRVoMd0HguRYbJTYBYkejr29rFd16Fl/ul7jS2Rhj
	 Llsd8Dyow4TVBllDqUVwjFx3k/E1COO4Wtfq73llGqLzP2jRxmpLyeckVGaiixC/CFctw
	 BmJGFfkv44aeed8KU/+SQnWlPlmrzS0OiQQ/y3j9h/zO3sIDSobwoE5yxxHy9mbVu8/+A
	 YBrsVpv+9O8vPaCH6l/gEOMaLl8y8K9idamESRgo+3UcwnaVJe/A6ZrQpP7Q9EQd+L6px
	 L+JRjx0se1kTDZp/vFby7gKooQMFZqnYX+5H1EbNxUF5Fo8jElk8jMPMG5DWmHPyjGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM9Yq3CO;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7C8606A327
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 02:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7C8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM9Yq3CO
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b812ca755cso223165a91.3
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 18:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871415; x=1797476215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
        b=LM9Yq3COC2yZxsiruV+gyDEHFtgx0bDCKF7oYln56DBGvoJq+NUW/dEY/TKQfWoeL5
         A/9+W3uG1Iosgsllr+gMVCvT5aXgUBgdKhaqYN+ykyXDd5JbUq9bNLe4efJlFQEtHwep
         IfaCenCBXJc7qPai94hC11iavf2gWJECEyoy1FzJVqvdL7h/peF5U7vXQQkEAdIVH9l3
         Y9jAuWe9xuzKauH4Fa5j/mJLVrEPzs1vVX8JYHe9VVWNtsSdZAaNGDDU7tQEM0hc3ABu
         AgxByUTVXHveFzAxDUeTS5Di3ir11KFw8lpYU2o+p8YioQX2z25VKuGGbZR9lPXTQidu
         /2hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871415; x=1797476215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
        b=DR0LAKg1V2GrkdJbXlf917ZpJCUWrFzRbydPPj86VNWK/BwIaIQGIoJTgoeCADfHB4
         8J4zM7klwJK9J5VUrG46mlVZvZJ/S+Xa8ETfhbG2VBFe/6ZKUkUBdj4a1luLgaN6/wHG
         FMSsUToWKcFr6oWgHpiOsk8pLoxOAn8zVfXSb1PQuH2vgVULm8mZb5EgpEmGgdSo8Di0
         0RsMWTWwFXk0u58Ke/ZJGY48cnGw6VbUgmgH3uKx+VHok2n8lBI9VDBj2oE3lFN4KSjb
         TRBK+FYLy4IJ5SYwKFr+cF3pf3nUgtYVr0aMbjrFKaXTcK2t0GU0xG3TXwmx8o9KcKlq
         go9Q==
X-Forwarded-Encrypted: i=1; AL+hErGpTULo3ttScwq5mZsIRCpBVvdNRkjGFyZurn1k1fOko0y9ZLz3D+3YWEAEHJ+Cxs/b4Y9t1BVHtrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmW8a3+M1Ssd6CkJycwm0nfw660bp1ScN+CsHOKuZx+BZtRAG3
	PPc5YOZmLCrIVW0+1ygpA75z1wrK0IELsWQKuKEnXSR/+p90XXkxtrlm
X-Gm-Gg: AZFdTZeAqOiE5oLVXHIuZo6u1bokYgTDaZww6GGMFJk46hAo81jtK+yHHM45YLu9Ipu
	2Lfe087rq0VGNRwyhPlyJpA0pFMy4tijTLyn5C1tHHBhT6HpePnhShYAt8cRNqiV+AeHomOhLzx
	uzH6IWo/1n9mCPkG5vcT2Qn+MdyCOMH3x0fEFqQZ6RcOFfA4i3OdDdHJxPXHQ0U5lgRxpatg9lf
	We/KcvJgehUUWQhY0Wk/X0P7GyM+Ss9nLa6IHF7jb5wMDFsYjqQGBDnY1S82hIwaiy4Z6W7cHWE
	67Q5gl6K18DCuttsrIkQ4q29ts3AafhC/+fR/2bjrdbCY9cpYCg72vHEyt1ZrNK4QV2j0t3KBQz
	PR65f1ZzqZW1hyJ+ec2ES/ITGM/cvJ49ki9SOX/Ixlwec8DsZHFpv3FO3xDPLWK287+vC5Sng8O
	1v6mdTdCrHsUWoOTZUqdAjOun+5K7rmwP1/fA5bC/MNJJaBcwca0eTdnFBnTLVTB48M92vamOKR
	n9lKlgUpIOO3c36JMGfT0mLv16wxC6Fz//JVai4wG2qXdPzuWT5CzeDHcgFFKPxwx4/XmrW3GuY
	dXm1bD7mbbHgbDbDFzRZoJLQsGB5o/T/
X-Received: by 2002:a17:90a:c2d0:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b88144af01mr4755365a91.6.1796871414944;
        Wed, 09 Dec 2026 18:56:54 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:56:54 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
Date: Thu, 10 Dec 2026 10:56:09 +0800
Message-ID: <20261210025628.3190701-2-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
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

The Xiaomi Mi Pad 5 Pro connects its detachable keyboard cover through
a WN8031F MCU hard wired to a USB host port. The generic USB device
binding describes the port but does not define the MCU's supplies or
board signals.

Add a binding for usb3206,3ffc that documents the two supplies, the
default pin state for AP_SOC_SLEEP_N and the optional notification
interrupt.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

diff --git a/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
new file mode 100644
index 0000000000000..9d675197f2887
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/xiaomi,elish-keyboard-mcu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Xiaomi Elish keyboard MCU
+
+maintainers:
+  - Jianfeng Liu <liujianfeng1994@gmail.com>
+
+description:
+  The WN8031F MCU on the Xiaomi Mi Pad 5 Pro is hard wired to a USB host
+  port and connects the detachable keyboard cover to the host.
+
+allOf:
+  - $ref: usb-device.yaml#
+
+properties:
+  compatible:
+    const: usb3206,3ffc
+
+  reg: true
+
+  vddh-supply:
+    description: 3.3 V supply connected to the VDDH pin.
+
+  dvddh-supply:
+    description: Switched 1.8 V supply connected to the DVDDH_BE1 pin.
+
+  pinctrl-names:
+    const: default
+
+  pinctrl-0:
+    description: Default state that pulls up the AP_SOC_SLEEP_N signal.
+
+  interrupts:
+    maxItems: 1
+    description: MCU notification on KB_AP_I2C_INT_N.
+
+required:
+  - compatible
+  - reg
+  - vddh-supply
+  - dvddh-supply
+  - pinctrl-names
+  - pinctrl-0
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        keyboard@1 {
+            compatible = "usb3206,3ffc";
+            reg = <1>;
+            interrupt-parent = <&tlmm>;
+            interrupts = <83 IRQ_TYPE_EDGE_RISING>;
+            vddh-supply = <&vreg_kb_3p3>;
+            dvddh-supply = <&vreg_s4a_1p8_mcu>;
+            pinctrl-0 = <&keyboard_mcu_default>;
+            pinctrl-names = "default";
+        };
+    };
-- 
2.47.3

