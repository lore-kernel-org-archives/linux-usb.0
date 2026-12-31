Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710175;
	b=s7gB2CTGiHy+e8giHWi6/T7vJD/c3UbEZuoIxkRsEfq94VMVYwiqSBh/nY4aOrBmmaDm
	 Y8u4/DcyRPrziqzKBEhEkxcAQpnpbYAJuU5r62hD5wije+iw8eGxc1LIyBKucXSXdc9ol
	 LF+7+SXZfT+GdJi0JGmoQ/RQSfzcU22mc5N4c0MaBCmDnvOaO5g/zxSQGpbWkOhg46Ry1
	 fAR1/OZH7mk7qjkDeWvuHLzStKZ1qTr/FrKJYjtttYTf+OkFLtC/qbYxeAYQ9AVioj9oW
	 jUcAQHwLCLu2SOVoE97sDwJ5S8OXFD+tsnFdbIae3m8Khp77hnokpDHN6p0LCMrDkcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710175;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=snkBOlTjeVJ0ZDxPPYv0UAsflzjuTAJjdZ8lJrP5zZc=;
	b=i7YY1I1slbGBA/b0cpbIIARYotS33VREXAwcbkoTLsp0/a4HCIvj39gEVCjb8Q7l+z5i
	 ByD9YC7LxH3BotxfJ46ApXEn+riA0dF4VsWiH0z8Tnvp06SS7g8bPSi2poo9oFGhYTdxd
	 f/HSg5WqnqpUxV/xbtZlhyl2L7zvqHfuwHoudYgP7jI8A8G9ADNttlg70hiGPOUa8A+BE
	 3kdWOcoAf3a7ZeF6rDmrJoOU8hAA+5i/zHzcE99N8RLHu6UGsFez6KbHGMODoAFx9/gMU
	 QmVCgthtoAu1YiFD+P+ed4rSbnUd6CP+ZtH0qF5K5G4AzzWhPMgKQ9YIjTOKpkxr/Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejkeUCLB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2754A606A696;
	Thu, 31 Dec 2026 09:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejkeUCLB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710175;
	b=CeU8JEj0Mm1yLj4dh77UO2krD8VHlYuL6Md/17sLt7Z4wUX+hukqv6+/Pc6BmZnq47/1
	 oU2VEzZnFqA86wzoGXjyNPHMct1sJDJSasYQG9bPNXRzbzv3hCgGwoC4HkhwIU2Z50oEN
	 k6fG0RiGtkceoP56E97fC6C3fSEOVBr0yAN2ZOWbBQTqt7Lj5+JQWd99jkxyVEfApO6Ny
	 f4Ye4lnTRbDqFe4mYCsm/XD/+hyPsiWeg8vBGtggNoDrJ3qd9OLszH5/0EAZ9/RLBZ/AO
	 Nb7Az0erx1oZGZnwIGc+4MiDGwRA6UMn83yIMSAuLhrXO6ABBzWQ5vsEkUnc6Z50Pdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710175;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=snkBOlTjeVJ0ZDxPPYv0UAsflzjuTAJjdZ8lJrP5zZc=;
	b=c/kdgl7tsbD3FTvFOUEaWZaKqQGVzlMfhUGZCPTpvrd3vxMxQv6Ctu3lr3qkwGXWJ8tk
	 pa6TTidlGXuhvOw/jm+E6YSywEjX9m7p2CkI+ew/kGsqI6B8thWG1TE+1haESqcpV+TER
	 iLZoiqlQ5KH0rdQhVytdw5OP9NOTS3QLViE3SmICvMghZoXcLHU+UP1TzV5coZeczteHx
	 Jpk1fr9T5S0f8qzXytM0gS5euZ7sYOiAcnYQHtHFROKmdC46l4G90GHdMLMDRI3Zmoj+I
	 QOJfDG47G87DfJVnijz0penI7YZT64CvIWh0xlwy8Ix2Q1KQNHRfZt59X1AdRb6qFtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56E681F000E4;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710175;
	bh=snkBOlTjeVJ0ZDxPPYv0UAsflzjuTAJjdZ8lJrP5zZc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ejkeUCLBQ5QjgQMW3/cmD9jWYzQdbxFKTw3FT5qGYSilR83mzs1iZLbBrmw2ffEIZ
	 O8Mpu7kY9kn3v+Q3qPINKWoPmn7Daas7rEK4PrT2ZBoH876UZv7v2u40D+0VW6B755
	 3FRifcK/46729zJ6wJLNqQ7wCWzxmvlXwXYr+6TvOohsvDGgHrVMVrfKNfpJuG2v5v
	 nh4nXOk1pp8wSGImBbYD/kuEp8bx6BQ/3YSWuZj4eg3Hy9tJZ8JED1048qppUQrkKs
	 uV9+UM1MEOaWcWUIpnhGUHy0ZqXKexcfrtklLumYC52m+zLSd1F8qmzADjVDJ0I2uS
	 03JaZfx/11LCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6C0058E35;
	Thu, 31 Dec 2026 09:42:51 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:46 +0400
Subject: [PATCH v5 06/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Use
 bulk reset_control API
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
Message-Id: <20261231-ipq5018-usb3-v5-6-487dc1ef1241@outlook.com>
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
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=3364;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=4mqLuJgUi34s0ClepTRw6bWuLH+tjy+aqJfAaFo3TYs=;
 b=yDbB2gF/+TOOWvmQxMrdgcEyZZ3C5vHQbbayiKooIKGlsCTKd4CE0f/qlK4rqs3e5aT1AHrFH
 Kcd4N+Tc7DOCfdnmeC8e4E0Cbk8dDXAysoqEHdYcZ1aJx5GuXd08DTs
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

Switch to using bulk reset_control functions to prepare the driver for
managing multiple resets, acquiring reset controls by name, and
uniformly storing resets in the private data structure to enable support
for future combo PHY functionality requiring multiple resets.

Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 .../phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c  | 31 ++++++++++++++++------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
index 701c7e886a9b..2531c1856dba 100644
--- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
+++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
@@ -67,7 +67,8 @@ struct qcom_uniphy {
 	const struct qcom_uniphy_data *data;
 	struct clk_bulk_data *clks;
 	int num_clks;
-	struct reset_control *resets;
+	struct reset_control_bulk_data *resets;
+	int num_resets;
 	void __iomem *base;
 	int lanes;
 };
@@ -136,7 +137,7 @@ static int qcom_uniphy_pcie_power_off(struct phy *x)
 
 	clk_bulk_disable_unprepare(phy->num_clks, phy->clks);
 
-	return reset_control_assert(phy->resets);
+	return reset_control_bulk_assert(phy->num_resets, phy->resets);
 }
 
 static int qcom_uniphy_pcie_power_on(struct phy *x)
@@ -144,7 +145,7 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 	struct qcom_uniphy *phy = phy_get_drvdata(x);
 	int ret;
 
-	ret = reset_control_assert(phy->resets);
+	ret = reset_control_bulk_assert(phy->num_resets, phy->resets);
 	if (ret) {
 		dev_err(phy->dev, "reset assert failed (%d)\n", ret);
 		return ret;
@@ -152,7 +153,7 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 
 	usleep_range(RST_ASSERT_DELAY_MIN_US, RST_ASSERT_DELAY_MAX_US);
 
-	ret = reset_control_deassert(phy->resets);
+	ret = reset_control_bulk_deassert(phy->num_resets, phy->resets);
 	if (ret) {
 		dev_err(phy->dev, "reset deassert failed (%d)\n", ret);
 		return ret;
@@ -176,19 +177,33 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 static int qcom_uniphy_pcie_usb3_get_resources(struct platform_device *pdev,
 					       struct qcom_uniphy *phy)
 {
+	struct device *dev = phy->dev;
 	struct resource *res;
+	int i, count, ret;
 
 	phy->base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
 	if (IS_ERR(phy->base))
 		return PTR_ERR(phy->base);
 
-	phy->num_clks = devm_clk_bulk_get_all(phy->dev, &phy->clks);
+	phy->num_clks = devm_clk_bulk_get_all(dev, &phy->clks);
 	if (phy->num_clks < 0)
 		return phy->num_clks;
 
-	phy->resets = devm_reset_control_array_get_exclusive(phy->dev);
-	if (IS_ERR(phy->resets))
-		return PTR_ERR(phy->resets);
+	count = of_count_phandle_with_args(dev->of_node, "resets", "#reset-cells");
+	if (count < 0)
+		return count;
+
+	phy->resets = devm_kcalloc(dev, count, sizeof(*phy->resets), GFP_KERNEL);
+	if (!phy->resets)
+		return -ENOMEM;
+
+	for (i = 0; i < count; i++) {
+		phy->resets[i].rstc = devm_reset_control_get_exclusive_by_index(dev, i);
+		if (IS_ERR(phy->resets[i].rstc))
+			return PTR_ERR(phy->resets[i].rstc);
+	}
+
+	phy->num_resets = count;
 
 	return 0;
 }

-- 
2.53.0


