Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944498;
	b=ZIv4JjRgbTqqJsbk4yJvKqHsGUGiAt5em7fB/5trc+bA/5pW+XMKmVRj/TW2I17ZSsZB
	 FwUSb4dQyByV0CCI8XlVN0fM2AIh/UpNRSqxMjWgLDVILa2kuUhS07BeI1BmQiOl/M1IO
	 IMETBYu9AorKGH5JfAAIUBheoaq3hsqJS2SdxZC8ERcG8bq308ULhxuTWgi5wFORo4zWN
	 N2fYfpJOBCdMth3ZNavRfeAVQkG+MzrbbRpCigQAYb/CRj96O50Btz5NWjKkne/6UXU+J
	 szSvat1+F+khqV4a9ODp1zzbpuqtJT0+4MPVvnOOnxPliBrozMr6FU++Fc6hdma2uPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944498;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
	b=Euz23KSreOEcMecssnHexuo/7LNmYCJzFrLmXoGeJK2uwyFF7w+xI1+1t88fz+kfaz9x
	 avwhM1ciaOWByXHPfCe4PzhT09D+UC2akMQyRVkIe53GFlcxR8ZTEJsS6bLYzn6on64qg
	 9rcJ6rL8yAjv1acWod9P4w/hdIdyYWLQ0xmd55LnOAk59IFQlFULHqZli3crYxh6RdQY/
	 vpimYy+v9G5ZzuqzKy0CpQo+zOh0bakNo+A5qlonfzbhakwS70lZQnd3aVnCMRKrcVD0s
	 4B3TdJtqod5EqfV1LxASo/CrOSWPpcrbSjRr2w++oYTG5H20ZLs7C8f0KLGE+2KRtqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9DB60A2601
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 09:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9DB60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b467581b98so88926275e9.0
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 01:28:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944496; x=1796549296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
        b=heK7dMsrO0POntqtTVYPIUxPwnbqAOf6ZgJdU7A72KWup6IhOC2QrHkZfFp093lL/u
         8XoE6GP+2TizC6nD9vCgpH3NHKZp/X0wv6MeR+UCmADeHkyfaTGYctFIrWnXYpeWvjcL
         CXqIX4jDMU4wSduiaWzhsMZOtmCq+05V2z/YpHG2COvMh91OEa8NlspVRm7FF7PW0jgQ
         0LX83q7sXu938vgNAGXAcDwisZTo9qancaqQkObJM+pfCEylqTns2hujozdKXn2nxgFO
         aXIPQupVrwqyr/8paPhORns9RXDrPyA1WYXFTqZqiUX+rdZSxyq7fpR+MLP8J0UfWEhZ
         pTaA==
X-Forwarded-Encrypted: i=1; AL+hErFI9zdaRQyQFBFgZREsslEO9c4gU3sGDYMQdMCwN6+DMylGplyTY40reSC2EtaXFkJaFOeDbc9nvE8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9arTcK5tpG8q5lxbEOpkT0KB7K8+WF7GKaxo7GlPZz2eLBKYg/
	PKK5r8Q8tJ5116vI/x6I5fzRwOpji6yzUbmY/qqpD9OcJuUnDKSziSx1
X-Gm-Gg: AZFdTZcnZKrEvAgOTh87HeI5nchURFKgNXFu5w2jNlDIDyRTTvUBcwHfTI5z82xnyh3
	Zu36b0jib2Y/bFGPrUQ0rteejIOSm2ch93rjNDlNL00OZedlb8cN7fLBEHkrDd984v5Ecsmml4T
	IxWZgNe7VizPsMXSMI/KapKHkSlY1LX2PSJynvjGiOQIEQfc2pYOkRKbyUU2KQ5R551hGZ0CfcL
	NwqzGgRSrZ6VIt44/NHBDyF/oCCXoaz6oMyjqgqdcFOBA7qFrmX67LqnKOX0+1WIMta+nW1DAKk
	cjbHT/ziu1WhG4/N4gHWm/vYVKZp2AiMU/aUPsbXjSbKk1NmAjPZCEQq139yQCyg4f/JZNlMQO7
	MmRyUHrcZn1lCTzNQMrn4Ui1kcs3hK+I+jEgWOF5JoDsa0MIqgHGroA9mPwnUsUOPj0rQxrlfcc
	PWgGrcvLWR16xWK/zSO1cEIbphQFpRZLWl/t2CsfHbhbcJLIDWY5T4Ej6pueDmUsgmJsL7A7dzV
	Ns/eTz3vxreXWdwJVuA6hXYorjaZVGQiWx57wqgUnwYrZ/i0HZMosAqxHu5gZx9f6fYkuwL0a4X
	zYViGuFidKU+5IT9Zsx1O3p9Cl9OEUPhQOXV4F3qfNOMCig58LB4q4My8wolI28ZFJVikIFbVUI
	NEdOstZ8W9yLRxQxqa71qww4Z
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bb8893a89bmr604758265e9.28.1795944496191;
        Sun, 29 Nov 2026 01:28:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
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
Subject: [PATCH 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 29 Nov 2026 09:28:07 +0000
Message-ID: <20261129092810.146043-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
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

