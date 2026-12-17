Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495756;
	b=Nga2BRuc5w4zGw3ADGVKI163JyyyGPcHf6SaOU+sAKQ4oN1RGrhJRYZj1YYPIiC1r7dB
	 UIH3fckE9PKcwvyn42TZ5fkfKL9U7DL+2k90SZsbTV2l4y2GnGQZi1X2XW6qocRHbttu4
	 1HYIMQTi1x314Bt8R26Lz5Lltm52JXt3jn0R99les9eeBra1Q8vozUW2YRQwzz9TsMLA8
	 uop+0fO6ZRAzxe9Ov5ujYgHxZHM3WDsIgNb/QFQoo0gXxfsyyQ1BfuQp6iWfRy8Qs2VTW
	 qBhgDK8deVYSzxrLDw6Q0CQFCk0P6gRchkRGQ27OgwAfB7DaFaTaAfq75E6tucuhobA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Fzx0Qk0UC/dHxG9qELZ5WiADHzh4ICZy/XCqwOVhHo=;
	b=UeHMOjD27ZNx2TKt1YdSC3j7PFbA7awzruTb59Sow3fcInUotJIa7kHSlLAMZkNNmO8Z
	 F1QADE9jJf2QqV++qsqk0PlcNf2JJKGBz/aPB7dfSGVFeibJBy5pkeilYlSUA0rW2vMKU
	 CDZVP/mSw5/XX5WvsK0OTKgTAFhwJmGlMwhWJ6d/3drBIwbeNZv7B7xDXjkvjPxvfZid/
	 gRit9Mo7EPxcB3wLMEPBhcxPdJNJlz+bz+A3wCdm6L2dEKUmUhQSw2HiG5s/FGQbzvi0T
	 m5GDgEjVyS3IfTgrpdaHJQIIAfCOeJRCmvAcpaDUwegXIrRcoZUTPkw9CiPIHj09LAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyPoogHJ;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60918606A32E
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 08:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60918606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyPoogHJ
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so66619a91.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 00:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495756; x=1798100556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Fzx0Qk0UC/dHxG9qELZ5WiADHzh4ICZy/XCqwOVhHo=;
        b=zyPoogHJgx5Ap58kclBepD+1TOXpnhIs1+sMO9zxDzJCHaqC5wDKHKy5XUQaSEXPEQ
         uLER7jc8B+uQZstPDoioUyE8/t4Plf7UsLeB3yVDQHSBRBIot4ijq5qNyX150KcAFZ0p
         0k6LbI1mjVCX8IfTfW6piyYEEiQv+A5NP/uS9PMUsYTrMYrnD43dp7xIZysvUgHvfxIv
         axtmRk4vBeWSCdpVF93s5twyt0ruOYKyEdttMGMbZESCWYreMjo/pSYQ3Zsff4+YkD7I
         WQ83pikhKCUU730bqJfToIZcvsc3zqvBXOZuWiT+gTbuLJyv8nAP4uUu5A+U/KyGSqTR
         qZQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495756; x=1798100556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Fzx0Qk0UC/dHxG9qELZ5WiADHzh4ICZy/XCqwOVhHo=;
        b=C7DlLrBhO8pVOcl9oSwk3Hnfsyzd+qLtpTU02vwXOBdOr191wdzyWQKmAqV+Z+eRzm
         czArb9ZT5PMYmUof8Ejxl1gjIX8QC1lg9ykwgMqBlg//ooONToEZ4WRJQW2wULT6++a4
         oDumUGPMg9XKYzN5BQFDUZfiyAEFQaqp7tmT7jhCv+Vu+taWXTiFkbmgDz4DMngsYSZH
         yFgaFpjf10wVaX0rKDFFW0PCMY0Ee6YesgfnDPaT1nxtcHTFnrNgXaBM1qEmg4ysHvQz
         oXP/cTlZOj0C8rOTQZXyrCTKwg+6VZruf7fHgToF0gCFhCuBpf7cu6wnC9KB1wyYQTmq
         ln+g==
X-Gm-Message-State: AB4q+uFhQ3fg8yukITeXZV54uSgm8W418JOmqYVTWg/457OYR5T763Rh
	ksSqrRS46lWHwi6i8YQkJQ2QYvrgtccoMyOAOgE4xMoF1iO8TCfIwo7lkUWiiYBiLkU=
X-Gm-Gg: AZFdTZeltvdjw8YmLM6x0P/0XQzZeMZ/QBiM9EVTrmEJpavzF563/6aufiysBaJRU5I
	d3deqNkz2RcsukAy/L9XmVIFb/NossQsWFj9jq6G3I2xfpYlzii7q+GzjBImb6NNzD4ssXsC/Oy
	gZ7WyI2+1oz5oVY123NmbTuXfAlielbUWu3PnjffP1jOhufbPO2l/qAt0vV848gEx2SJgBbCQ1S
	vGd3hkLpCoaDlEYjQ5dWaJENFapcwBLxyjZCmmh3raqtq2lmBa03gl8ub35OCeUDEt8KXQFrAjK
	HG1dZvMOGQBzFfI0q57ZP+WmIv4E7TXNnMTEKCcOna4ry1unPs5q+kA0nA2XjLXchBg08poa+5i
	o4anZq5mviVZhY5SHco4ECOFlyRN0Qmil/ppwfXKyd55Vfs2nKXeJ9mhwfoEXh72lPZ3FReKm1h
	hxJuh6IGnMsGMeDMyFJUSrukMMqqXvUtjg4PDmbivgyj2/uqjHwc43DZEf7GfdWB8lSac1KDzZP
	ZeCoveJV5rIV1TpTQF6dvtxB3B/QDdU+jljEkWItGdDsTfL/aeVVu2ECPpUmwXClB1qkAEhjTha
	CBfsnuPeAogO0E/tpxoEF5qp24GR/SHDoTBjaRaePoE1eJJ7D8CiNw==
X-Received: by 2002:a05:6a00:c2c2:10b0:8a0:8863:4427 with SMTP id d2e1a72fcca58-8f210f2d2d6mr1007013b3a.3.1797495755563;
        Thu, 17 Dec 2026 00:22:35 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7417094b3a.11.2026.12.17.00.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:22:35 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	fshao@chromium.org,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
Date: Thu, 17 Dec 2026 16:21:56 +0800
Message-ID: <20261217082218.451648-2-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217082218.451648-1-liujianfeng1994@gmail.com>
References: <20261217082218.451648-1-liujianfeng1994@gmail.com>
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
a Nanosic WN8031F MCU hard wired to a USB host port. The MCU firmware
enumerates as 3206:3ffc.

Describe its 3.3 V and 1.8 V supplies and optional notification
interrupt. Use the common pinctrl properties for board pin states.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

Changes in v2:
- Identify the Nanosic WN8031F MCU.
- Use common pinctrl properties, order interrupts after reg, and simplify
  the example.

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

diff --git a/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
new file mode 100644
index 0000000000000..081270f488ec5
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
@@ -0,0 +1,55 @@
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
+  The Nanosic WN8031F MCU on the Xiaomi Mi Pad 5 Pro is hard wired to a USB
+  host port and connects the detachable keyboard cover to the host.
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
+  interrupts:
+    maxItems: 1
+    description: MCU notification on KB_AP_I2C_INT_N.
+
+  dvddh-supply:
+    description: Switched 1.8 V supply connected to the DVDDH_BE1 pin.
+
+  vddh-supply:
+    description: 3.3 V supply connected to the VDDH pin.
+
+required:
+  - compatible
+  - reg
+  - dvddh-supply
+  - vddh-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        keyboard@1 {
+            compatible = "usb3206,3ffc";
+            reg = <1>;
+            dvddh-supply = <&vreg_s4a_1p8_mcu>;
+            vddh-supply = <&vreg_kb_3p3>;
+        };
+    };
-- 
2.47.3

