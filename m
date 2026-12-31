Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710176;
	b=md9ZcP+4zhKV5+cKadGQEShUUaXe+3xH/7qtLHCoS4kgtrXpNvxMulKBi6BukFa1sm0x
	 rs+59/wJicBm8aSd6K2vH8M7urIgRgJLJepaRUibeZwdOE97PoEr/6dzqhZEgYxJUs9oB
	 Ug5cTRO4qlDlFxB6nQS5lFzLKvMQbNKQ9F1dNwmonD5cajraPqfgepoVdnoKj+NWOggnw
	 j4V/OEyAcon9z9noMvLte31gKoJ6D0zwi8cj7HDVBU2OUIYog5t2BtUvfn1vo1As6kY4w
	 FowNclP/4SyPywQGAKsvXKQcnSOEcPUfGk0+deKvR0W/CKMJnUyEGD2x7KB/AlMu0rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710176;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K5cDZ/hPwtTTEDaXkDRDl7yUibmKjHd2lAI7KLxS0a4=;
	b=r51yAVfHoVvddvelt4vV2zmbmeRFlVlMDGXTAJOljZ1z7Mne4bBLYyx1rqbM9wX8SYcY
	 AV+g0zOPNOk6pP115Y4xHeJjASluO6w4XSu/u4V+3OR3F6x+vt5ljGYwDGV3DiMXbfQgV
	 CL6UbxFztZ4GqlW9hQ9OjZgvCxsqpKWXTWuAw+7B3698aXvxwlia4sK/OArHi8ijBY/dT
	 Jo+w94GlBFfMty3H9etGxh/vd+7O0mdUzBkbjMFf5oMSgbpTO/vg5q1pSfkaE3uiatKz+
	 KQhZQrLzP5YCD2nTqCHorCOHIM6az96d0bttfewtg+Uiva2lLg5OADICYzu/9EIhRHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckwRfBnd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22456606A6AA;
	Thu, 31 Dec 2026 09:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckwRfBnd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710175;
	b=mRd754q0e0JOetWMsOKG0arLd9ctP1x8rvAoNbQWqKW7+UXFEqMbriEn8gb5/PpOfk7h
	 BKFAod6CwnUGE6r3Kb90ttXjZyci1rbnNtNJmgY/KP2iNl5aBnkDtAzOPOQ5Rbzl2XSBA
	 agxITmICJjdWTwUBoobok2qmxdigEn0z1Myn0kPUikVtixY0pyr4dJ4h5THrUHfklzVt3
	 mrovuCoCgF97uDRfvn6JDbEG3CRsy3pEkNnSuGNuYneACHfFcLNnpIta5Wc/vugZsAEhq
	 Tc+NfAO180JTKUlXbUIxSaMtLgWMYWxapuAmsj/KWwA4zHR4YD9VwgEGGcEQiLOwt+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710175;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K5cDZ/hPwtTTEDaXkDRDl7yUibmKjHd2lAI7KLxS0a4=;
	b=KwYE/FksKUzFQf31WJ4k0AV2yNj/n8WtGR7EEfPOx0rI2tbMqQwM4WmMkvnMaLfSp9/a
	 0MfwjdTzsk5WNnHVqZUPr0VN/OGyOYiFF+u4sreRkyEHJTpgtghKp4tRmdKeTEz+gQ/zJ
	 DO6c8f0Ye1hLpkXII1K3TAD6WXFEgsRQD2UEhEsxq+VBU4w5sxl/mUL3p4802pMCo+055
	 kE1tDtBBKljifLw+iSfJFz6CdkIVSrGAiuqAMF+bXDQiBJfDFRArKH5SdcjXIS7ecV0Nc
	 y5g8G8U1j/a6H9BmmrLbDiYppXWoStcLkcfEM7Qo82LWb8lVYHkX8itW8Pe4EYZERNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C31161F00936;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710175;
	bh=K5cDZ/hPwtTTEDaXkDRDl7yUibmKjHd2lAI7KLxS0a4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ckwRfBndJGeI+FIXBykdNqByTeudilCeDaniB40hrWg0fmZXHhBYOxB5Ehg8JjQp5
	 5WTzV7AcruQxWGbDT4UksH+uoxmk9Dur5qTZmT//yIYs7GZjRh3N53IiAaaz82pdhE
	 zlnvRQx6OOkxEKAGTTb7sW32TZIH6B8WsB51iGOYOrTiZBtlLA15ywK5LyVSQM/M99
	 O41dT6kpYcTrlT5xdQsVaKdmPDTvQWsDh/XuZAe7wxx5RimdlR8ZuZknih31Ua3zHN
	 GBqBQhnUmx28+ojpPfqHZSQXDzppg/o1Usr0jAPR3nQrN9YNj7i8/+mZNxEV6OH1IW
	 AG9GjK/gKGeeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34CBF58E46;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:51 +0400
Subject: [PATCH v5 11/13] arm64: dts: qcom: ipq5018: Add clocks required
 for USB3 support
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
Message-Id: <20261231-ipq5018-usb3-v5-11-487dc1ef1241@outlook.com>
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Stanislaw Pal <kuncy7@gmail.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=1295;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=Lfls1DqxV+T3HvXy1hFphdfzHJPhk8iPuY6Qf6jKtVg=;
 b=G7MbE0KGAPNH1mcsgZ+JnHyMiqU5RVfP7SlmxJhli32VXhM5LIXcxE0v+11q2biDSCfck14rH
 e9qQfFwQUyOBcEBps2QlGb5ls/LCS3G2S+9jmtqBxAYXJHNWKJY3N/d
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

Add aux and lfps clocks to USB controller node for Super-Speed support.
These clocks are required for USB3 mode only and are not needed for USB2
mode.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 arch/arm64/boot/dts/qcom/ipq5018.dtsi | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq5018.dtsi b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
index 6f58e6cd5cc0..409978aaabb7 100644
--- a/arch/arm64/boot/dts/qcom/ipq5018.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
@@ -620,11 +620,15 @@ usb: usb@8a00000 {
 			clocks = <&gcc GCC_USB0_MASTER_CLK>,
 				 <&gcc GCC_SYS_NOC_USB0_AXI_CLK>,
 				 <&gcc GCC_USB0_SLEEP_CLK>,
-				 <&gcc GCC_USB0_MOCK_UTMI_CLK>;
+				 <&gcc GCC_USB0_MOCK_UTMI_CLK>,
+				 <&gcc GCC_USB0_AUX_CLK>,
+				 <&gcc GCC_USB0_LFPS_CLK>;
 			clock-names = "core",
 				      "iface",
 				      "sleep",
-				      "mock_utmi";
+				      "mock_utmi",
+				      "aux",
+				      "lfps";
 			assigned-clocks = <&gcc GCC_USB0_MOCK_UTMI_CLK>;
 			assigned-clock-rates = <24000000>;
 

-- 
2.53.0


