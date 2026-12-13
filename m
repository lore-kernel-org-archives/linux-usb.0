Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161118;
	b=f2Wucgdb6Me/iXwdaa5IxrGq0TFyv0YydLbsy5Vwzu7w55a71Y1oLjOQyPPAvI/ToiFi
	 McoGR/Eeq0Cv49rvweLjuKuNBgEOf2FAp7s3hbblpg6f+D108JkQLbvNiS0LoROPak5wg
	 0qmj8Rp0p+3Eotq0AMtj24PFjwbxorZBBY75QfOr6K50UqqOMt6JlcQaGQRECJNP4cURc
	 Ha8a1NtzfHnQenwuZoKMGjJSNzutr1gBtUb6xdabBLGSXXdY3Uwasmg//vx2cG5Z11IwY
	 8fzkSyXpyBmwbb/kMi/+qyAjDd9qnxoa8VYsYxS497BAVwiyamh5eGxVJ2Ji+HZ4LTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161118;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
	b=oy6Tc7zO1Yza4C2PsDHkmmJSDsiNUz1WB2EX7gP4bZ3GrlIOMeid+NSBUSRv0p2HiOiw
	 9Z7P87UKy2uzBSAfVzMkiDJpWKxtmLanv49Z+n+jcK833fL1uWCNw0EtIHE0iCE2/Qmw7
	 EOySK030IHcPALG87AvDjQuu0ZjZGa5l0FSM779A4D+bX2i4Tbq7nbAFzJ9NxafGRj3bC
	 hoWLcOe8M4nTqpI5kV6BuKJPJ1chgscZw4Hzt2mBnIP6waDDqCAp6hF2nX4vK1IBSOcZ3
	 MoyuC5U1HHJTHIoAmk16ESSmJ+OBcSx423VjjsaPPICsZCiO+JpdOgb+ptlZceNf/DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA47160A2620
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA47160A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1298348f8f.3
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 03:25:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161116; x=1797765916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
        b=0+T4uK7esDzX7/YM2ij+eylVjWnWJjPYUYachLAS5FvEylH659Rs6m+PvD9u8aERUC
         r9m/SJ9ExRiCElPRzSBIva79/2UsNGegn/1ZGCWuO/gDSf+HJTATT4nmxl50k6qN5zK3
         f+/F6kkUVt9SJrmZTq5m6Vw+2LSZb8cQp2cbSH/SRV2VKTDDCfq48CupVb/9S3pOdGZ1
         ryKI8zh3sAnYuyEagp/gLDtZsGSitS4UNE4Z542wlU9Ua6BAre/ukfViGiQi73GC77PY
         ne8jZsfD5ADeFR5DWD0Ausvsor1HSGzGTY9svlpZm6eX/mXxuPffm4auZQJj9G3o21sK
         29Bg==
X-Forwarded-Encrypted: i=1; AL+hErE4AqgH4y+thFCKSQ4djsI3SAmmW4KsZDzrOh5cyajrNsCE+3wKs3tz3A/LtZdOqbVZG0Pkk+Jiup0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWzc/Cg/yAdzieJjT1On3b4WTtkBD/f7YSvouUEjs4nJAUxBg3
	clGpkhNI/Ce7s3ec9o0sMWLeXqYRCGT6P7cTg2pZx52W0jWNTOzzihs9
X-Gm-Gg: AZFdTZddy9PKnwXsfy+K1/b9+h2ItaAVecrMfLgKkJsHPYimiyCGRl+sQ4c6/RSEFR3
	ZDcgUGlWoaQ+2KbTWSPLE6n4pGYso+TyD8wl+FDG12KhsvbMfS6t6dRUpQyV2JnfBnUPzvXd+s7
	PvVEYfTv9zb6SfMP/ieYXP0hbJOh98kW4JD0KWqFVFIG7e7I2E1BnuUOJeFEq8RASfsk05k744V
	vre1UytNoAYtixBKUOTcEUxfGbsMybWokqVKNR1OOcbq+ESRD+ggAjKSjvyNE4YUPRCLOiXwit+
	hotihTcTvvs3rLzyVYEXfROPmOOF3oJE0X86x5tq0jFlJM3WdVQHP8ECfINeTC8UHx3YSg5y15k
	GGskg7YFetpjQr+zXvpQA/3Ic0YF0ZBY5Vt/a+LWLSfdn+6eFJma0CoZC6p/ojJJAwKja+eong1
	/SVWSpRXyQl9TL8yaCDRvpqZQkLU/AT5qTKZcZKKrgvEQM7GxrOiJAp5R3yDPnSe+kFw3sXeYX/
	Qgct4Wa7F42bDqo+DzSo3pa7wQ2aI/JifTmnfRnjsuCO8mPJSZSttRZRGhwy/YhgRqoINOJXnNR
	p/I5GwpN49xxhiKYJpdeTqCnUcRLGcbCru7aiLjsfpJ4GJ+rAGXEiJ5lCOfVDAaktu/UlCuve4w
	ytBqv4SWKIVCFi+CskuY7EkzW
X-Received: by 2002:a05:6000:290c:b0:4dc:c684:7e4c with SMTP id ffacd0b85a97d-4e4e81936femr6224660f8f.45.1797161116273;
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 06/10] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 13 Dec 2026 11:25:05 +0000
Message-ID: <20261213112510.961141-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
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

