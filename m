Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710176;
	b=ia6iAZO4O5+nlVmuEnsht0HUkjaewTsswuVjlRGMQaBHz0dtM/4B+oDiYK4VCBYouXqw
	 ZzixmKk4mZn1HrdTyXyaH0AicK0C9mDS/qzw+tcAmHb01dz7isDI6tlWFcDI7Xo0JYktB
	 70h4s0gbaCVqffy/bncJhn/ufK/hhzCnoR7CmNvp7RhIer2VgLbo12hKNXctiEoYMxjyf
	 X7rTtCEZx4ewBXBbVLTRVELjf5uJSUiXAITcyd8roJMeg4qjqoYXUKAgjIK4opqR5Dnhu
	 aL9x5aJO9tQEZM8EZLgp78uwyjZ7ZEoyA1z3Wlvn3vUraxkHsP81UH+44/0kz5Td9Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710176;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BOPsubS26VbRt7w9H2wd3RTTCkpWUy0GzUa/uu47Mho=;
	b=MWW5ZGERl85YLEzHwBW89OGKKSfgCDJAXOG3WzfLVf6jg4aTNzAvARuaeYimcFP/8Iyf
	 XPqOCn2ffCD3/oCv3RW+VBpyaElcHyzzozdkW5WLaSyTvvRp5YM8EFI1o1dBabAbSxkaI
	 f9f8coHY34CD7N4eeoiORLL/BUZ1cNtRTwz3ZkvW7H+VVGy02/Rwl+po505aT7JytMndV
	 86aQfb8MtQGS7IS33aeAiJNtHSR2NxUaqHKcYIwh7LBPHIlE6lFiBZtzKrZaG1Yj/1FNH
	 nyPGeg2PSHt+SAs6HZ1p1jIX31yAqfM0iGGJ0vrtE6Rkcy1yztiHLm0FQrrQdSZuCPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8CJumJs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9C2606A697;
	Thu, 31 Dec 2026 09:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8CJumJs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710176;
	b=2u2qCLhwPnURXL80umR8b0s3lyZMG0qUrqqC6xxIcpw9v+SxDEH6jEsEWDEKcJq6/nyp
	 m8GYLLbi5XdKZx6jkXVXgA4+rMo/3TpS531F4paP26uBfJLSGnVsDgwg1t+UL+aWGwgrv
	 WPNNS+UpJlZjDCV67pJ0RbQ15u1vYB5a2/1GAovFE2Mz3ybJcwsCO/jkN/Y5ZXtwLXsVs
	 UWwHFwag2pspJJj38XcdFDbDN/rpEtHyW60ejBB1N3zOeadCkCSvatLePDPQhgaGQJ+y6
	 Z8SVhSmjzjQxJiUjn+PknTj5wD54NhddLnADn8UpEOUloI6uZwmcBwo5IlHrF8EmHqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710176;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BOPsubS26VbRt7w9H2wd3RTTCkpWUy0GzUa/uu47Mho=;
	b=sNHjE6f/VWMwD5X6AFWXAv8mZA8RsYZaMqJIkVYJ3XmEX2ueFj++6jE31cBj5g4Wh86j
	 5RPfYLGbK7rY+T/L+ryla5Iv0y4hyjDsnvDvE4k7yD7yPgDb/3v40kHCRojcgBncSSPJY
	 EHxiAKUBNKJyMf5kFaSpY9AUlfWX/qK8vP8jXPwQCbH11ucVilihxIKmMxoxoEuS2moip
	 /fn9ww1o/kjisQav8FI0kFUKROkpPkrt6RIheNE4Y3PkogrHDdRE0HGDstsJAnApkQ5zy
	 gO8ADzUN7YN9qjabDNjG66DdhOq4prQXxzl2Owo8afE2rNRQb+9dxKYSmYykCTLkaGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E03371F008B4;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710176;
	bh=BOPsubS26VbRt7w9H2wd3RTTCkpWUy0GzUa/uu47Mho=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c8CJumJs+OwPp/q7BfEPr8w3xLyIDJHQsB2OGGRU5SWjRjZgFzL4gTCzL6XvX5y9P
	 Z+sW5zXO9xdkmtWXrx18aifS69SiV5bz8z0BHRwsZDF/o7CFKNThdciX+KvVHHSm+w
	 ImfFDHWlEw/iQcl6MiyPB8Vw9TpjER1IH9kAHqALTQCj2hzSLxlm85RPXmiSk0TChI
	 JToF+tPZYJIYLoeOnrmQIsxnehwH4VIu6ofr+D39BkvL0EV6JYJdHzdoPSTj9rz7XG
	 fcU8+0P46hMz9HPLIhn4fPto4hXagvwZrV/3rKbDxYoS/SF1+O8ara6gTmJjfTQZui
	 e1qRMxzu/gEjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6457758E3C;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:48 +0400
Subject: [PATCH v5 08/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Add
 support for USB3 PHY on IPQ5018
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
Message-Id: <20261231-ipq5018-usb3-v5-8-487dc1ef1241@outlook.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=11024;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=v4/cBoNtjwophtTS626YsuJ3VZB2xkghP6OFl/vuaWQ=;
 b=YNJxGwSdrYyE4BwjRPi/Nlad+HESnbH4Ebwo2cM8GJaLNMQoi+Kt5TFLJf3GbB+evmjhB0+1T
 RGPlkFYBVfvCvE+QDxIWT9/6U5S4kjIgvYdt3CUrlUVDuNfLzWbq9y4
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

Add support for the USB3 PHY on IPQ5018 chipsets.

The PHY outputs a 250MHz PIPE clock routed to and gated by the GCC, so
register a fixed rate clock. In addition, add the register/value pairs
for the PHY initialization sequence.

The code to acquire clocks and resets is the same as for PCIe so no
changes are needed. Add a USB3-specific helper function to acquire the
required regulator and TCSR syscon for USB mux selection. The PCIe and
USB3 pads are muxed so select USB3 mode in TCSR which needs to occur
before the DWC3 USB3 controller resets. Otherwise, the SS link doesn't
train and remains stuck in RX.Detect.

Add PHY ops for USB3 power on/off sequences to account for USB3-specific
delay timings and enabling/disabling the PHY supply.

Rename the existing reset delay timings to describe they are for PCIe.

Lastly, remove the qcom_uniphy_type enum as the driver makes no
distinction between the PCIe GEN2 or GEN3 PHYs. Instead, leverage the
existing PHY type macros in dt-bindings/phy/phy.h to distinguish between
the PCIe and USB3 PHYs.

Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 .../phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c  | 179 ++++++++++++++++++---
 1 file changed, 157 insertions(+), 22 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
index 49cfc8fbfa67..a5e750430daf 100644
--- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
+++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
@@ -14,15 +14,22 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/units.h>
 
-#define RST_ASSERT_DELAY_MIN_US		100
-#define RST_ASSERT_DELAY_MAX_US		150
-#define PIPE_CLK_DELAY_MIN_US		5000
-#define PIPE_CLK_DELAY_MAX_US		5100
-#define CLK_EN_DELAY_MIN_US		30
-#define CLK_EN_DELAY_MAX_US		50
+#define PCIE_RST_ASSERT_DELAY_MIN_US	100
+#define PCIE_RST_ASSERT_DELAY_MAX_US	150
+#define PCIE_PIPE_CLK_DELAY_MIN_US	5000
+#define PCIE_PIPE_CLK_DELAY_MAX_US	5100
+#define PCIE_CLK_EN_DELAY_MIN_US	30
+#define PCIE_CLK_EN_DELAY_MAX_US	50
+
+#define USB3_RST_ASSERT_DELAY_MIN_US	1
+#define USB3_RST_ASSERT_DELAY_MAX_US	5
+#define USB3_CLK_EN_DELAY_MIN_US	35
+#define USB3_CLK_EN_DELAY_MAX_US	40
+
 #define CDR_CTRL_REG_1		0x80
 #define CDR_CTRL_REG_2		0x84
 #define CDR_CTRL_REG_3		0x88
@@ -42,11 +49,9 @@
 #define PHY_CFG_EIOS_DTCT_REG			0x3e4
 #define PHY_CFG_GEN3_ALIGN_HOLDOFF_TIME		0x3e8
 
-enum qcom_uniphy_type {
-	QCOM_UNIPHY_PCIE = 1,
-	QCOM_UNIPHY_PCIE_GEN2,
-	QCOM_UNIPHY_PCIE_GEN3,
-};
+#define TCSR_USB_MUX_SEL		BIT(0)
+
+#define PHY_IS_USB3(phy)	((phy)->data->phy_type == PHY_TYPE_USB3)
 
 struct qcom_uniphy_regs {
 	u32 offset;
@@ -71,6 +76,9 @@ struct qcom_uniphy {
 	int num_resets;
 	void __iomem *base;
 	int lanes;
+	struct regulator *vreg;
+	struct regmap *tcsr;
+	unsigned int mux_offset;
 };
 
 #define PHY_INIT_CFG(o, v)		\
@@ -92,6 +100,14 @@ static const struct qcom_uniphy_regs ipq5018_pcie_regs[] = {
 	PHY_INIT_CFG(PCS_INTERNAL_CONTROL_2, 0xf101),
 };
 
+static const struct qcom_uniphy_regs ipq5018_usb3_regs[] = {
+	PHY_INIT_CFG(SSCG_CTRL_REG_4, 0x1cb9),
+	PHY_INIT_CFG(SSCG_CTRL_REG_5, 0x023a),
+	PHY_INIT_CFG(SSCG_CTRL_REG_3, 0xd360),
+	PHY_INIT_CFG(SSCG_CTRL_REG_1, 0x1),
+	PHY_INIT_CFG(SSCG_CTRL_REG_2, 0xeb),
+};
+
 static const struct qcom_uniphy_regs ipq5332_pcie_regs[] = {
 	PHY_INIT_CFG(PHY_CFG_PLLCFG, 0x30),
 	PHY_INIT_CFG(PHY_CFG_EIOS_DTCT_REG, 0x53ef),
@@ -100,15 +116,23 @@ static const struct qcom_uniphy_regs ipq5332_pcie_regs[] = {
 
 static const struct qcom_uniphy_data ipq5018_pcie_data = {
 	.lane_offset	= 0x800,
-	.phy_type	= QCOM_UNIPHY_PCIE_GEN2,
+	.phy_type	= PHY_TYPE_PCIE,
 	.init_seq	= ipq5018_pcie_regs,
 	.init_seq_num	= ARRAY_SIZE(ipq5018_pcie_regs),
 	.pipe_clk_rate	= 125 * MEGA,
 };
 
+static const struct qcom_uniphy_data ipq5018_usb3_data = {
+	.lane_offset	= 0x800,
+	.phy_type	= PHY_TYPE_USB3,
+	.init_seq	= ipq5018_usb3_regs,
+	.init_seq_num	= ARRAY_SIZE(ipq5018_usb3_regs),
+	.pipe_clk_rate	= 250 * MEGA,
+};
+
 static const struct qcom_uniphy_data ipq5332_pcie_data = {
 	.lane_offset	= 0x800,
-	.phy_type	= QCOM_UNIPHY_PCIE_GEN3,
+	.phy_type	= PHY_TYPE_PCIE,
 	.init_seq	= ipq5332_pcie_regs,
 	.init_seq_num	= ARRAY_SIZE(ipq5332_pcie_regs),
 	.pipe_clk_rate	= 250 * MEGA,
@@ -151,7 +175,7 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 		return ret;
 	}
 
-	usleep_range(RST_ASSERT_DELAY_MIN_US, RST_ASSERT_DELAY_MAX_US);
+	usleep_range(PCIE_RST_ASSERT_DELAY_MIN_US, PCIE_RST_ASSERT_DELAY_MAX_US);
 
 	ret = reset_control_bulk_deassert(phy->num_resets, phy->resets);
 	if (ret) {
@@ -159,7 +183,7 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 		return ret;
 	}
 
-	usleep_range(PIPE_CLK_DELAY_MIN_US, PIPE_CLK_DELAY_MAX_US);
+	usleep_range(PCIE_PIPE_CLK_DELAY_MIN_US, PCIE_PIPE_CLK_DELAY_MAX_US);
 
 	ret = clk_bulk_prepare_enable(phy->num_clks, phy->clks);
 	if (ret) {
@@ -168,13 +192,90 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 		return ret;
 	}
 
-	usleep_range(CLK_EN_DELAY_MIN_US, CLK_EN_DELAY_MAX_US);
+	usleep_range(PCIE_CLK_EN_DELAY_MIN_US, PCIE_CLK_EN_DELAY_MAX_US);
 
 	qcom_uniphy_pcie_usb3_init(phy);
 
 	return 0;
 }
 
+static int qcom_uniphy_usb3_power_off(struct phy *x)
+{
+	struct qcom_uniphy *phy = phy_get_drvdata(x);
+
+	clk_bulk_disable_unprepare(phy->num_clks, phy->clks);
+
+	reset_control_bulk_assert(phy->num_resets, phy->resets);
+
+	regulator_disable(phy->vreg);
+
+	return 0;
+}
+
+static int qcom_uniphy_usb3_power_on(struct phy *x)
+{
+	struct qcom_uniphy *phy = phy_get_drvdata(x);
+	int ret;
+
+	ret = regulator_enable(phy->vreg);
+	if (ret) {
+		dev_err(phy->dev, "failed to enable regulator: %d\n", ret);
+		return ret;
+	}
+
+	ret = reset_control_bulk_assert(phy->num_resets, phy->resets);
+	if (ret) {
+		dev_err(phy->dev, "reset assert failed (%d)\n", ret);
+		goto err_disable_regulator;
+	}
+
+	usleep_range(USB3_RST_ASSERT_DELAY_MIN_US, USB3_RST_ASSERT_DELAY_MAX_US);
+
+	ret = reset_control_bulk_deassert(phy->num_resets, phy->resets);
+	if (ret) {
+		dev_err(phy->dev, "reset deassert failed (%d)\n", ret);
+		goto err_disable_regulator;
+	}
+
+	ret = clk_bulk_prepare_enable(phy->num_clks, phy->clks);
+	if (ret) {
+		dev_err(phy->dev, "clk prepare and enable failed %d\n", ret);
+		reset_control_bulk_assert(phy->num_resets, phy->resets);
+		goto err_disable_regulator;
+	}
+
+	usleep_range(USB3_CLK_EN_DELAY_MIN_US, USB3_CLK_EN_DELAY_MAX_US);
+
+	qcom_uniphy_pcie_usb3_init(phy);
+
+	return 0;
+
+err_disable_regulator:
+	regulator_disable(phy->vreg);
+
+	return ret;
+}
+
+static int qcom_uniphy_usb3_get_resources(struct platform_device *pdev,
+					  struct qcom_uniphy *phy)
+{
+	struct device *dev = phy->dev;
+
+	phy->vreg = devm_regulator_get(dev, "vdd");
+	if (IS_ERR(phy->vreg))
+		return dev_err_probe(dev, PTR_ERR(phy->vreg), "failed to get regulator\n");
+
+	phy->tcsr = syscon_regmap_lookup_by_phandle_args(dev->of_node,
+							 "qcom,phy-usb-mux-sel",
+							 1, &phy->mux_offset);
+	if (IS_ERR(phy->tcsr))
+		return dev_err_probe(dev, PTR_ERR(phy->tcsr), "failed to get regmap\n");
+
+	phy->lanes = 1;
+
+	return 0;
+}
+
 static int qcom_uniphy_pcie_usb3_get_resources(struct platform_device *pdev,
 					       struct qcom_uniphy *phy)
 {
@@ -206,6 +307,13 @@ static int qcom_uniphy_pcie_usb3_get_resources(struct platform_device *pdev,
 
 	phy->num_resets = count;
 
+	if (PHY_IS_USB3(phy))
+		return qcom_uniphy_usb3_get_resources(pdev, phy);
+
+	ret = of_property_read_u32(dev_of_node(dev), "num-lanes", &phy->lanes);
+	if (ret)
+		return dev_err_probe(dev, ret, "Couldn't read num-lanes\n");
+
 	return 0;
 }
 
@@ -233,7 +341,8 @@ static inline int phy_pipe_clk_register(struct qcom_uniphy *phy, int id)
 	struct clk_hw *hw;
 	char name[64];
 
-	snprintf(name, sizeof(name), "phy%d_pipe_clk_src", id);
+	snprintf(name, sizeof(name), "%sphy%d_pipe_clk_src",
+		 (PHY_IS_USB3(phy)) ? "usb" : "", id);
 	hw = devm_clk_hw_register_fixed_rate(phy->dev, name, NULL, 0,
 					     data->pipe_clk_rate);
 	if (IS_ERR(hw))
@@ -243,10 +352,19 @@ static inline int phy_pipe_clk_register(struct qcom_uniphy *phy, int id)
 	return devm_of_clk_add_hw_provider(phy->dev, of_clk_hw_simple_get, hw);
 }
 
+static int qcom_uniphy_usb_mux_select(struct qcom_uniphy *phy, bool enable)
+{
+	return regmap_assign_bits(phy->tcsr, phy->mux_offset,
+				  TCSR_USB_MUX_SEL, enable);
+}
+
 static const struct of_device_id qcom_uniphy_pcie_usb3_id_table[] = {
 	{
 		.compatible = "qcom,ipq5018-uniphy-pcie-phy",
 		.data = &ipq5018_pcie_data,
+	}, {
+		.compatible = "qcom,ipq5018-uniphy-usb3-phy",
+		.data = &ipq5018_usb3_data,
 	}, {
 		.compatible = "qcom,ipq5332-uniphy-pcie-phy",
 		.data = &ipq5332_pcie_data,
@@ -262,6 +380,12 @@ static const struct phy_ops qcom_uniphy_pcie_ops = {
 	.owner          = THIS_MODULE,
 };
 
+static const struct phy_ops qcom_uniphy_usb3_ops = {
+	.power_on	= qcom_uniphy_usb3_power_on,
+	.power_off	= qcom_uniphy_usb3_power_off,
+	.owner          = THIS_MODULE,
+};
+
 static int qcom_uniphy_pcie_usb3_probe(struct platform_device *pdev)
 {
 	struct phy_provider *phy_provider;
@@ -281,16 +405,15 @@ static int qcom_uniphy_pcie_usb3_probe(struct platform_device *pdev)
 	if (!phy->data)
 		return -EINVAL;
 
-	ret = of_property_read_u32(dev_of_node(dev), "num-lanes", &phy->lanes);
-	if (ret)
-		return dev_err_probe(dev, ret, "Couldn't read num-lanes\n");
-
 	ret = qcom_uniphy_pcie_usb3_get_resources(pdev, phy);
 	if (ret < 0)
 		return dev_err_probe(&pdev->dev, ret,
 				     "failed to get resources: %d\n", ret);
 
-	generic_phy = devm_phy_create(phy->dev, NULL, &qcom_uniphy_pcie_ops);
+	if (PHY_IS_USB3(phy))
+		generic_phy = devm_phy_create(phy->dev, NULL, &qcom_uniphy_usb3_ops);
+	else
+		generic_phy = devm_phy_create(phy->dev, NULL, &qcom_uniphy_pcie_ops);
 	if (IS_ERR(generic_phy))
 		return PTR_ERR(generic_phy);
 
@@ -305,6 +428,18 @@ static int qcom_uniphy_pcie_usb3_probe(struct platform_device *pdev)
 	if (IS_ERR(phy_provider))
 		return PTR_ERR(phy_provider);
 
+	/*
+	 * Select USB mux before the controller comes out of reset. Selecting it
+	 * later in .power_on leaves the SuperSpeed pads muxed away while the
+	 * controller resets, and the SS link training remains in Rx.Detect
+	 */
+	if (PHY_IS_USB3(phy)) {
+		ret = qcom_uniphy_usb_mux_select(phy, true);
+		if (ret)
+			return dev_err_probe(&pdev->dev, ret,
+					     "failed to select usb mux\n");
+	}
+
 	return 0;
 }
 

-- 
2.53.0


