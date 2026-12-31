Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710176;
	b=utp/w9ZZCnGAFFIHHAKWlrtEHj9aXcNkpZmAUFIVDoFkUo1Ib4iU4+Zi7tN/SUR71kAz
	 KCKrI6EjcZV9fZeyfSLnc7NbXv4TG17b6xSdLi4P890GGSNK65nE0332BIKDbyDSzaFAF
	 U5V4/iN1CW2ckwz9Qqcz9oZiyTEC+5Y64QHoupHkKo3OtuJiGjHqJoa/Tg0yS/5ChX4wL
	 Q+WoffazPZZVY4tVDpLL/ymMAXzKNp3Ych/LCYGewNmu315Yu+E51lAYCm0ofSrxQn+6U
	 ZkD6zhYJJPn/qRJRGWjKdRFVE6eaepSLgc2nE1S4RPJ6UkFQJQ+OiP24cONe8nBmIHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710176;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wLERQebAptDmhAYyZtq5UsNoVXf99psDeAbPxHRZwJ8=;
	b=EeWkFKkWnZeV6T9Z50enIwhXic75vBTR8tb5OJRta44UA7T2Tk59nAwKibzEmsDjcsno
	 FaO6QkSKL/fCnwDyJv4dA6iHPBkaSf3uI4PUabPxyCv6dkOSxRIpUcklVN2f6Odbnnk3p
	 L/SmHrsfcNMtGzNRi/uJmwMmh3q1vTZ76+mzlmn34AbQcedDJ0AFnFtx1/3pXenO/LQGz
	 peygu/7NVOokMxAFtbr9E3OzmpHmV/uXiXo7agbfxtzT+wrccWCfrIwzvA5xoRWWnIMkz
	 gBV41+FwLkh86HgQzsgNY3e0mFSRqMrqEvRAz2FJiKwG/DLnQqEK2oTSsqraDXRl9IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFd47jn5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC24606A6B7;
	Thu, 31 Dec 2026 09:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFd47jn5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710175;
	b=2iQCq+Jj1e+3ZYtVKUQf3YvIOS9EoIHW4BOIEFpkEGpaLFB9yEr7zD3V/JwNWZSe3Nco
	 0vnKdTc1jNESlsKtljaHzsH9fhojngvHADw7yBiZr7hf/Hd9e9yqEvP1spw0N4+dEKg1M
	 Km3W17cB8eSZBEcGfdknS0avdyr2MRFmOsYR4DqIhILlwxXCKd5Be1jS2tYqh73hrl2cJ
	 DwAMS9VrdeVG61Tmf5TxU5VMrTv2scW/SaPPSwFOzMmKfZnHpWRjewclLqgprq2Kq/hqM
	 SIex31zYlc0H94/Io0juzglfYGDT6b9oytLkQf2tCuEb9+uwajdnjdQJx9dWXs0NpcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710175;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wLERQebAptDmhAYyZtq5UsNoVXf99psDeAbPxHRZwJ8=;
	b=FAKB1luFescUZbDD4jj0QK9ZJBqTSe+GfWnH7Nag4vULvAuDVngx+xRTcbmNEszQhFrO
	 g2YiUUyNYL3PW2vY1/ZArPl3U7Mg1D6PCFgUZTpDtunhb4rxCpf8ZU6LDFlYYNc6hqBKN
	 9wszFwBmj2smO2dAzCTONlkKQUius8SakbcJtR+MWsCEOsQbwofHSkQ+dgVW/h2dlM1S0
	 6yk5ZZAtThSSS6Ivj0wSqWYqJZovqBk5pI/mzvFAVtFvgOHtn0lq9LpA+flHvKlt6qYh1
	 75kxl4KTN+ck1as0fvEZJIAwntdSrokrE90R42UbYk2ISE+gK+tjHIb1CUNgdxXz5Eg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FD961F000DB;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710175;
	bh=wLERQebAptDmhAYyZtq5UsNoVXf99psDeAbPxHRZwJ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jFd47jn568Ag1jsa29U/fYBtASy0MT8LS1WosQQR4VaeA9eIvVIINgqJx1yh+pEJK
	 xNnDbNguv2CqnukHePhxEZprNLlUx5DDQt6N2Q0/RPhKeqoRPeaAwJ5clw9NCRffBr
	 65MBdelDE5/8UWIj+IIekpd/UPb2wYwfcL5AsMEJcPPNTcapfaiTQKSZ64rQh6FxiB
	 1PMS08zVccAFuriDhniWyYAGfOmbxxHdjxmVVdqg8nBdddYgqZ6XRuJQkcSZjUyf7s
	 q0TpFBgl6WE5LWE9gSKLibjBQeqnUKxK9qZlH0pOZfzWbL0rF1oCepMvAPCZZ+kioJ
	 Jbu+djXSPOvAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A562B58E40;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:49 +0400
Subject: [PATCH v5 09/13] arm64: dts: qcom: ipq5018: Add USB Super-Speed
 PHY node
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-ipq5018-usb3-v5-9-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
In-Reply-To: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nitheesh Sekar <quic_nsekar@quicinc.com>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-usb@vger.kernel.org, 
 Stanislaw Pal <kuncy7@gmail.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=1365;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=J+03XzTOVSOKK/JapqBg/D2unrwJHnX1DGdYRHRyMz4=;
 b=MAUxZw9EYZOC/WuI3nIYwSqQLK4udEBjJGAk7z0d5aIchcxmQc16PKRtBQ52c+He38lFIV/KZ
 FEEw6/C3YhQBU2dziyzUEGunWDY4MfGjAa353ddVzJXcufcmYqIBk5S
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

Add the USB3 PHY node and populate the USB DT clock on the GCC node for
the GCC to gate the PIPE clock supplied by the USB3 PHY.

Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 arch/arm64/boot/dts/qcom/ipq5018.dtsi | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq5018.dtsi b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
index 9f7dec08b63b..6f58e6cd5cc0 100644
--- a/arch/arm64/boot/dts/qcom/ipq5018.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
@@ -179,6 +179,23 @@ usbphy0: phy@5b000 {
 			status = "disabled";
 		};
 
+		usbphy1: phy@5d000 {
+			compatible = "qcom,ipq5018-uniphy-usb3-phy";
+			reg = <0x0005d000 0x800>;
+
+			clocks = <&gcc GCC_USB0_PIPE_CLK>,
+				 <&gcc GCC_USB0_PHY_CFG_AHB_CLK>;
+
+			resets = <&gcc GCC_USB0_PHY_BCR>;
+
+			#clock-cells = <0>;
+			#phy-cells = <0>;
+
+			qcom,phy-usb-mux-sel = <&tcsr 0x10540>;
+
+			status = "disabled";
+		};
+
 		pcie1_phy: phy@7e000 {
 			compatible = "qcom,ipq5018-uniphy-pcie-phy";
 			reg = <0x0007e000 0x800>;
@@ -452,7 +469,7 @@ gcc: clock-controller@1800000 {
 				 <&sleep_clk>,
 				 <&pcie0_phy>,
 				 <&pcie1_phy>,
-				 <0>,
+				 <&usbphy1>,
 				 <&gephy_rx_clk>,
 				 <&gephy_tx_clk>,
 				 <0>,

-- 
2.53.0


