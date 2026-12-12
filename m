Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071466;
	b=AshXvT5JVuWTdygOLLJaQ+Vi/D3mZe7IMxJJvRl94u85s69xjYfiRO822Lu71GqMlB5k
	 CuwntuirEKqaQEAy36Hjqel9mEnDvrwd022716KfRenD4z5OGgf0+G0OPOt14rFhkpcnP
	 zlrWd1Wzal+PuYNt4pF8QQb2f8uJP9jYZKdCvEwN9tU1YBXU9sCxljs2wU8P7+FhVp12R
	 ygzIwP5yi3A+335lCR7sApQx4tSYLoLcT9VlxXOL60V3/JN/9cPlZFoJTezyFRGHB0fFn
	 M1yTIyxNdagbAP5VGTq/+beuFkHnO4axvKj1/MSqyxVq5aEJVwVwvbaqlx7rWmIyR8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071466;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
	b=iB2B71BYMzisk/su/v8KU3PT2j3g8pc906ey5LCJmVFo2y0O3zdzbON7KWa5D07jRbm6
	 r2IVuF8v6kgks0us8B7wCoPPQqGbgPLSKS+DCAzrA+GaVQ+blK9/Sa89H0gAf/krphZ5/
	 atRm+eLSbHb3UCZF11nKrfv7i/KJpvc7Gc15QjroJ+TUx0jM4CwzXIdZHNOTOJjcfQ8uV
	 IwWCn++rQ76Z/uVBbwTPsRNuElWIfcg9IjlYWDngOio512gCM6VfQpETFGJPgqK4KzjG+
	 +sffPUacq2WLTU9gjlbac4EpdNTse2jhiaZlAthytNsyfS6sfk60x+hr/jvFrPRV/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E3F60A2625
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E3F60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so16866975e9.3
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:31:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071465; x=1797676265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
        b=RSOd+wa3YzfXDp2phaYnehVqlQf4MAmiYw+BgwZcytmteRFoepW2OBXyKLJbhGu3jR
         7bbMxa1wKE0RMyG+AcSfgiFsPb9aT5WipZlAtMu0La9Y9iDaWWBx+Gr8wD9pjYGmwUEJ
         r5z2q6sT+fb5DxC/AGYu0xG0DIoIZDVtYsio5+UzAh6Z8CKSyHfjjlWolzyqS89DYcTi
         V+2BMBkjzesKPoFz/GYfYRest9RIoVUwk/ZnN0w8GqyVFYFzFeRsRGy1DUWwQK24zQY0
         LHv7dd6YjKpWfYBUKTx3prhbTQgO/bcK4I6Jt6+LS6riOXsZ3vHrdeZzK8J0ILDU8cBN
         HZ1Q==
X-Forwarded-Encrypted: i=1; AL+hErHQMBzLMstcElN3HUUG0Sd4JbtAmbJiX3HzqI5e6RvNwlvST0U+KHI0FXnSeyl4vt0+xD404BsBlSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z//pluo13Z8s1PxcLVMpKE2ajzAM+UjrhNeT0NELeAjH8PKj8j3
	enWWjn1hwTkvyEJLe9QOhdPqCCmDU3U9aewBdqSVs1B1TmMMILpmTBpg
X-Gm-Gg: AZFdTZeq2YQ44uRf9Q0JSgT7DOCkErw4LlJf8JUjOlNInw5b1ON3/0usu0wX/1ipvyV
	uPxeJesr943JMo9PyMjTn0wqIBorfzB4pT8I0/2PsI/gOA0EX3wCHWNNIcScS1j7wjtTTEIaNSZ
	XmCv/Tkae0LklwLIiG9OPlfl0FC0aS2uaQtOnk6OrSK7SJPLK/pIwcamI/DjaKJ95Y/+1I82YYY
	X9mVxhRGU8OAxn2fVEhyBxS+q2r/eWp5i3RDuagnlX9KXYbF1IL+Y3pbF8bB9wOdiTSlX5Z50nL
	0sAdHoAFkzM3trpZyfuZYREVsosLcD8bLwA2sQZUnwFPZG/0Zn67iTtZuHBKWj/U55RYfjJ3gfs
	NarQ1PweVkRG80rB2fOT9a+SuFAKMKiqgcXlG8pwVd2gVLLhnFL4GxATQSPssAvHfy7dk5N5TXw
	0mr3Z/rxPazXk5UEc6HacfQsV9sEAI6vvMLHXALf6BAYb8bk/XE4gEl/mfkvbq8w2k5ddw5HUga
	x4jESAZExbDot3lifjQkxx++YQw19Xh3bvRQPB5SpUXcN6cUpt3WSyTuWAn+xs5G9bUeSpn6vDz
	Mqk8Km4cA250bcZgqnET/DFhOIXjckHMwLUD7KP8lTK/ZT/Il4ZzPtcIapxVJd+UHBqBLUt7+2o
	h72nTZqgy0omS0IqUrgqwoJks
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc36816e4amr15178765e9.1.1797071464954;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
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
Subject: [PATCH v2 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sat, 12 Dec 2026 10:30:52 +0000
Message-ID: <20261212103055.170862-7-tanure@linux.com>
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

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

