Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710177;
	b=SQV71aovTev/B+ri70chXGNkvSACy9i30rGIK8dwykR800vhZSb3SGPo9bkUJ9GEbmBV
	 vmP7YBL02PkZFM6lH0GzKmIFAtnaxmGIX3AurSJz36Dwyl0e1RfJOVndBk7dCz7ZAUReQ
	 bMC1M1SEupAk6iaHir1Q7I0XJk2/RTNH7nXdiNnFAJao+NQ/acNE3IyLAzVQ7L2QKafFu
	 nbO4A/jWNZCjVki16/dI2MJMkM9fOK1B/BLhzAlRQWywE6LhZh6pCMKh5KMSSIju8+Ytd
	 03Wp3NsjbUQurJCb/cePoe5aLfo6UiEE67q70ooKCiDzGcvQRxAJ+8tRHJOWUynJB3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710177;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o4i/rey6lK8voR/Zj01uPc5TLkdC2eHzQGilEHsWS/U=;
	b=ueavzGWQggQbh9lc+TJrkI7oTXunTSF8EqURfSpWWINuvOEWyVTOIZl6gU/HFWNY6xa2
	 DCErSXTnorDxxmiGvsNLfJWv7xIOYThLGn6Yco2gG4tXX/OFam/CcX8gwb/fWRRSVUJOZ
	 fwmyHALgkGfH8loApFXxFsIS4sbF1JsiElYqYUb8w/cZ2RPVUCGHmxu3D2cx/W4lIOUf6
	 0ikCGPv30fLXrClHH87Ca2n5lqu0T6fIgwA0tIDF5kXBcf4XJtLZKLIGTIIHewHbUQgWY
	 ADw0FYTtAjmVJNgKMhV8uGTlBVgNqelbM3s0jpiY6NlFcelYbEntZD5+KqEABEyH0vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9FIdF+Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C3C606A6AB;
	Thu, 31 Dec 2026 09:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9FIdF+Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710177;
	b=GR+8Rff3tnKUgKaVpMVRdaMuCj2LkatMqAXTiBOGkTw+OclUQx67WDoFym9tLjdX3FyG
	 ZDcl7ZuaCyPltkPVjZtQA5qFXVPloaAg2Fr50X4ZzxqdzNlc2jfuxBTZcBc+UOinOxcX1
	 uR0WP8FrL0mg0SY/r8Qv5gZPu96ijnUty4vJQ6/sc1LLFdbd33dwVMk3MsUqBDI5O55vr
	 jPaDxVDpaDBkaM/kbxcCiLJ/sDSiwcgRfn3RGxBFjaCLqcjrBVzDxVjVChq6zlgwiAKyI
	 3zFZCR1+HI2jIILOxpDu/P269R17JGo/xfx8pQ7UQRaR6Co4pZnDCpYqK0DuzaB0Y6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710177;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o4i/rey6lK8voR/Zj01uPc5TLkdC2eHzQGilEHsWS/U=;
	b=WKfI0MckHxz42aEnTGaE1IXJBCIKGxpvAAI52lPj/FjjNf/yD2bzTX6oQTLyPM3VMAiH
	 A4x1/rsgcF/F1IMlfKPC5iJtylt8uuW2DjzVPl3/f7EgRYlKMum49j9pBrqTjRJTKl9Tf
	 KjomdIalqmOlyvKAgVmIiEz52e7kobargrqw2iCjcCmSDJfJPwpT2OOuVcQWRfLnSXquw
	 iggxPKolrvXH3TZ7tfdR5fIGyjfXGVk6GrNtfe9+UFqHx+xEsqPgQ/cYzekcudrq1bPuf
	 c26eZm5YXXy90hLaFZDOuXpoVRAFuOOJwIAAhDKBdhV15ldgI5q5BzK1iOxtNr77AtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A2F41F000DA;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710177;
	bh=o4i/rey6lK8voR/Zj01uPc5TLkdC2eHzQGilEHsWS/U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X9FIdF+YgFI/UkF40BmkeRqfcBDHLJEbXj2NcJ/lew0kVO1mpMe2AxrXymtmtFf5x
	 sAt56kcUv2JYlm4W844ZzZiF0+kqGqJIL62Vt0RiDCD446N68wQx2AN4wzeCJ834jR
	 UWuWqCN44Pu3FDPXjbuv/MssZgBmb07WLk9vyQGgW88NaqfVvM+7CV45llvcoe4WtZ
	 SC5Pg5Nd3C9bWiROSdtI5OB4z4yWM6TgaZc0YTQgadbONubbYaD/9iYmpYiMGpBrEm
	 DRzgc3zWu3RtzkvoCyiIr/92QHIjmQLRWD6bRPE3yMhqAfRjzMwlfOOcTBztB/kUik
	 xHoQ2UstdSKtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 982B558E31;
	Thu, 31 Dec 2026 09:42:51 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:45 +0400
Subject: [PATCH v5 05/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp:
 Refactor init regs table definitions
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
Message-Id: <20261231-ipq5018-usb3-v5-5-487dc1ef1241@outlook.com>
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
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=2585;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=pHIDe29ajvZSlIs5tNF3eUBP7fFHXhJL5oJ8n3BCBxo=;
 b=gxMA9nniGAatEZY9+IVn98na6GS4b2X208QgVj54LFoFqc8KBpc6/x/VBpD2iY1ZatLKZ/9HJ
 dXHeliHLpXbCnlMoEtwyiEIGAgvRUq9dop++FE2N1UtXAY8AfuhYzS7
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

Refactor the IPQ5018/IPQ5332 UNIPHY PCIe init data by introducing a
helper macro for register/value entries and converting open-coded struct
initializers to the compact form.

No functional change intended.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 .../phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c  | 60 +++++++---------------
 1 file changed, 19 insertions(+), 41 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
index 386bdc782ea8..701c7e886a9b 100644
--- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
+++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
@@ -72,51 +72,29 @@ struct qcom_uniphy {
 	int lanes;
 };
 
+#define PHY_INIT_CFG(o, v)		\
+	{				\
+		.offset = o,		\
+		.val = v,		\
+	}
+
 static const struct qcom_uniphy_regs ipq5018_pcie_regs[] = {
-	{
-		.offset = SSCG_CTRL_REG_4,
-		.val = 0x1cb9,
-	}, {
-		.offset = SSCG_CTRL_REG_5,
-		.val = 0x023a,
-	}, {
-		.offset = SSCG_CTRL_REG_3,
-		.val = 0xd360,
-	}, {
-		.offset = SSCG_CTRL_REG_1,
-		.val = 0x1,
-	}, {
-		.offset = SSCG_CTRL_REG_2,
-		.val = 0xeb,
-	}, {
-		.offset = CDR_CTRL_REG_4,
-		.val = 0x3f9,
-	}, {
-		.offset = CDR_CTRL_REG_5,
-		.val = 0x1c9,
-	}, {
-		.offset = CDR_CTRL_REG_2,
-		.val = 0x419,
-	}, {
-		.offset = CDR_CTRL_REG_1,
-		.val = 0x200,
-	}, {
-		.offset = PCS_INTERNAL_CONTROL_2,
-		.val = 0xf101,
-	},
+	PHY_INIT_CFG(SSCG_CTRL_REG_4, 0x1cb9),
+	PHY_INIT_CFG(SSCG_CTRL_REG_5, 0x023a),
+	PHY_INIT_CFG(SSCG_CTRL_REG_3, 0xd360),
+	PHY_INIT_CFG(SSCG_CTRL_REG_1, 0x1),
+	PHY_INIT_CFG(SSCG_CTRL_REG_2, 0xeb),
+	PHY_INIT_CFG(CDR_CTRL_REG_4, 0x3f9),
+	PHY_INIT_CFG(CDR_CTRL_REG_5, 0x1c9),
+	PHY_INIT_CFG(CDR_CTRL_REG_2, 0x419),
+	PHY_INIT_CFG(CDR_CTRL_REG_1, 0x200),
+	PHY_INIT_CFG(PCS_INTERNAL_CONTROL_2, 0xf101),
 };
 
 static const struct qcom_uniphy_regs ipq5332_pcie_regs[] = {
-	{
-		.offset = PHY_CFG_PLLCFG,
-		.val = 0x30,
-	}, {
-		.offset = PHY_CFG_EIOS_DTCT_REG,
-		.val = 0x53ef,
-	}, {
-		.offset = PHY_CFG_GEN3_ALIGN_HOLDOFF_TIME,
-		.val = 0xcf,
-	},
+	PHY_INIT_CFG(PHY_CFG_PLLCFG, 0x30),
+	PHY_INIT_CFG(PHY_CFG_EIOS_DTCT_REG, 0x53ef),
+	PHY_INIT_CFG(PHY_CFG_GEN3_ALIGN_HOLDOFF_TIME, 0xcf),
 };
 
 static const struct qcom_uniphy_data ipq5018_pcie_data = {

-- 
2.53.0


