Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071461;
	b=Gosxk/CqwFfQo25RP3EEypvVd/0goFpgSddVUt8PSX/KhfK1vB+4xdz7X6Tj7hIJg5EG
	 QG8PQNF3KOur0x4QCsQ4A5Gu2yLTZLrdMntN7L/DJMK7mW634Xy1xG53CnoC8QyDS3+Zg
	 dOj5SXAdmLJ1G2e2CmEIQRBLFjG7Cy9QuZCAtpj4y7GtYtztoifhXKq4Sjs3H5oWi56Fk
	 fYbLvLdOb7Umz+hPv4F6Nkv78bQZMuJ4Denk7rQfaGzXtYG2mqabGh3SwqW7VrsqXDiLi
	 3PPLeW2WC8mrYJZZcOA3tUdlKXio7dtpHAAQLFMq1dzg2XUQ9/neBxxnbAojKhFgOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071461;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
	b=4hy0m4JCbN5RVGCQX7yY+YmVGISi6BHkYtEEzVLKDY+XlBhjdjmZ5LB4DqkijyVtdqPG
	 4BMzZYKOKFEDcmIP7CR5bm+c039ZtlhgvKe7UrGo3sbR+bTs94ElA/xQ4Lml6LzJprDgL
	 FxtrB91aUWEjjMLB+Tr0uclEljqxKgYAM5QPWIoZk8vuSiIm7CUWOlSxOqZCfjORgHIJS
	 fBpth4yUWnnMMHXbfJbDz/7jUlWhfLh/LEG5QYncrebU7HwxTOMAldgL8sQpv9BRcCYeK
	 yvVcwnpaPLbYUOWiK/siKRyBvP7R0mKHV8VjpuGmpveCT2rMLCKz49e06QoQAOvKVmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAB6606A339
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAB6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso14556105e9.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:31:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071459; x=1797676259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=xRmUjlgr5IQhWufzuCNXBjkPeGeFQNnZFN7oYOPJjfO31rTDZinRyH4Ikd/hxqei9y
         5ZqDlRkCXRGy7x8rvC8KeTizFVQfzJMXqMNzs0lGcnKCuKLjFDnUhSSiDakUWM1eSLd9
         7Bewp3Db8LtbcQ1kf7rKXGhx8RNbccanHfYTAiiY6enGbmSHJxV3i26ooVRvn23sXzy8
         VQIsGzfqt/UFiEJ4Tqjm2QO77b6vOFKxQJOQVEZBbXssyaIMxxBHzXs6zJpq54uAokw3
         6IWb0KRf3iiM6Bgdoz88+/cryU81869YBHL9kxMLj23UKCUjFvXb1mcAI4EuZYrgfDOo
         BIQQ==
X-Forwarded-Encrypted: i=1; AL+hErGzxxkJ0gAhYGfDNk6aj0bxUa+UutrghyLInJua6ZaI6kqby60SkTdpTwb50YwIO16XTCRZY5WSoyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fNlipmJ2A9zyIao5CuZtGFhpuqw3NRuGKMKbyD665iRQzVoTl
	3Ww3ymadrUOV+ID5ze66a+jXj72LHvGZiFZbEZGSUAvwNprrtNzjlIqO
X-Gm-Gg: AZFdTZev+Dn+n19y5B0eMP89ISSPEQ+flZz2MUgScNu5MdoyDyrnaP2Zl5hLRxoIYxV
	4/8eWE05Qys9rwYyX0bOhbB/EdHpKeXrDU3xMhT7lU0FX1pyiL0qMWShXajsZSiHYNyitwcbW9D
	kFV8T4IVQ0VQWxlhisUhtjVEsxwDLO2xu4jWu0RV/l5GQmAxMjn/xS8VlNOPe/EfMHAQPX9Mrwd
	2dS4wicU0E2b7q3dDCgRifLr6rzRMgdQ6UJVuzqkX1NnBYGNPQjfJa3PQ73FL+F8FPqc1/fV5sh
	DxwTdxx1pD2u5VzUs5ZbnezQf6JyvIX/QNaXlnICEPIoxzoJBCB12OWVkjZ28MakIMUVpISQzX6
	JEn6vjKBWXFFfZ9ANrkkstQhrulNwfae7TFVCRv0TGyIWkW4ypQA3OeIUjXhI7yhBLInjAHP9dI
	xz6aiEkFqUE9PLx7+YJFuf+zkfUyuGkdvnhJsA5mRQBREpl0pT6mqSnu/KoZNAQqo8/4yWHKV83
	CyxRHfBbqZg60+MzcJcfO6DCPuxK7oFAuFRi52vW4BwGeoHrDBZrQAeHssRhl5i4mxcWQbuuE7l
	lH6+3v5MXf6yyu8d8UfHHnTC6u/i0+giFTO+IO31UvYMe8EYqQM/R/V7UnfugORPe4EB6M2IQb9
	SEgcRvaONvO6a4OVj8NDoX5/i
X-Received: by 2002:a05:600d:82d0:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc34d95228mr27131395e9.33.1797071458935;
        Sat, 12 Dec 2026 02:30:58 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:58 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/9] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:47 +0000
Message-ID: <20261212103055.170862-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..d80821ab8eab 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,9 +16,13 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,t7-usb2-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: port control registers
 
   clocks:
     maxItems: 1
@@ -54,18 +58,31 @@ required:
   - reset-names
   - "#phy-cells"
 
-if:
-  properties:
-    compatible:
-      enum:
-        - amlogic,meson-a1-usb-ctrl
-
-then:
-  properties:
-    power-domains:
-      maxItems: 1
-  required:
-    - power-domains
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amlogic,meson-a1-usb-ctrl
+    then:
+      properties:
+        power-domains:
+          maxItems: 1
+      required:
+        - power-domains
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb2-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
 
 additionalProperties: false
 
@@ -80,3 +97,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <0>;
     };
+  - |
+    phy@3c000 {
+          compatible = "amlogic,t7-usb2-phy";
+          reg = <0x3c000 0x2000>, <0x3a000 0x20>;
+          clocks = <&xtal>;
+          clock-names = "xtal";
+          resets = <&phy_reset>;
+          reset-names = "phy";
+          #phy-cells = <0>;
+    };
-- 
2.56.1

