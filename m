Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710172;
	b=lBaFLgZGQMU1TqSvUe5lJhALGgn067QlIqmr+jRLJHK9lM4Yg7POuX+L+/AsB6o6Y8q2
	 mU9SsNcmY3iKgnvrG+OrCrz6LWCqbnj4iMlMb0lcIte7GhrxzqlOyxS8tW5IDgNiZxGH/
	 diqDjPucQ3cKT82TIrugRPIc29J/xpInXoQNXUWWFHjtxpTm2+IM6/iTAWPXQXrBjQ9Wy
	 7ypd56/DNeaswWkUeqfgfDWccpj9li/WQCLpviX2Mle4Uxtd0MbuQe9uMk1BsPXXPCWDS
	 3nbpIGsXU+iJHLvzQGxj9unV9VboJNxlUI8jUk4jbHgEL7xE7XJomsvl+7ne4hPgzlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cn/wbX1sM04l4qFjE9385JzXh9MaTuOeZeP7qfewKno=;
	b=sCNLhkNNN5nsflsclociPja71cs/4H+x1qEAnRaYivBoO+LGzKgvTy0pIKJjQ53A0UJN
	 CS78DZJDP6xm1qtTEO5gvjSHI5nIprdenig9heq9zvGtGxisKZI8zxkm3ejGt5nj0uG11
	 OpqjokLXBE6Sg5VzloJ6OgHQwJFTaoKGl+7nguvjjTR/nVovTO4tWz8e224QtIo58rDBt
	 I8hYhg9yPkORaTwEn/uL0OO53E1kIQGpgSea2nT71JiQJ8MSsDjg9RA+p4XW+n9NXnkr5
	 x0CsAwMNjCWY8b03hhO9nSaKq6IyJUo2nmVAlAHgOSnSUpGUX6Zj/Dm0y6wqOobwksg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqMkbDB8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C44606A68C;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqMkbDB8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710172;
	b=1+pzmPY9v6NeznOz3aXlrMukLCNpKMFvoH8/uokWcuVMGMW+Tc6mlCDjNJp5M9Lk2cU4
	 Mg1cpM62J4wDhs/jDgrpMGAWLJ2Srtr9cPQXiBe1ueuoqT8ZfO6KzLxO/mYslVotcR/J/
	 RMT0TcLKe+Ii+roEzGmgRymBlJ/VmvkXlML+c54X9/7E3g5VU554QGSsVH7hxImb4txc8
	 u2ZD+3dLvPY7MVvV1b4gMi++cDIlICPldPW6U0TF0Rw6L3h6Jqbnqm/wmLFs6emeH0LfY
	 QJQp7/2LE85WMFUSQOSgwtx+v0hY4uPR8MXMR/OjiwF2AeSNwaltTCCiZrwwGOMOIow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cn/wbX1sM04l4qFjE9385JzXh9MaTuOeZeP7qfewKno=;
	b=vIJv+UvHDZkWTl2edNco1HGx0RhSvtdxvkRK6yRfQM+1Y4Vhh91QJQ4y3B6eeTlfIRMD
	 mQWOjiImmZxhFE+LavnXCkgCHIfSIntdkitVHH6bMz/0nndEdm2T2s/3Ns5mGWCLcZ3ZN
	 L9HvBg72kOAnq1Bx+YXBgOlzCtoNTnA0HdKBUur4S/3wNf31SY6jgMWfuy9+5+RCQSDfd
	 8V2M0TGYPltn8xBtlVhtFGK+cUrT4qzT2ywnIdQ0rfpbKTg0gnWObz9ldJO8H1JBcLIEM
	 ec50DPgcMeyxd73u5x5GMzwUaTr1SAg70yOIMr2D6FbGkqTnqRkiHE0UvEuP/ljoLLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0AD8F1F000DB;
	Thu, 31 Dec 2026 09:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710172;
	bh=cn/wbX1sM04l4qFjE9385JzXh9MaTuOeZeP7qfewKno=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZqMkbDB813IJQD8LbplQLnvEYjqmOtaRPDfqJsH0NlNIjBDLdcRJXw7N9N8X36k/G
	 RfDI8eLLDf92dfvG4xCV/6izpqJ8eqduZX2D3SnGDTW54355dPRPvmrXfLUVBRa6TM
	 5lOanWoy086i1AaNEXXmUvTIOXqfiwEqBzaQVsBnq7XyG42sTx6yKQsiCDUcpCjYLt
	 3glCHSk0vsl6D3a4rY/ekILqD0fQQpy1V4oeBF84yfXBrkyyK4HpFI1tStryeVJq4o
	 sNTK/cj56fGDibtruHYMc5kohpXxixHWqGgddh8yYDB+w7LalRi0qlvHiO5fgMnclo
	 jqo1NS5Va/09Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C7EF58E18;
	Thu, 31 Dec 2026 09:42:50 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:41 +0400
Subject: [PATCH v5 01/13] dt-bindings: phy: qcom,ipq5332-uniphy-pcie:
 Document the IPQ5018 USB3 PHY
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
Message-Id: <20261231-ipq5018-usb3-v5-1-487dc1ef1241@outlook.com>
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
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=3216;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=TqWnP3AC9DE1HL7njHHwCLpEe8r5+8+QRZEW4l8Wl84=;
 b=DrLclZ7zCtvxSZo1C1nJw4Zj5dvr1NytbLh9mJoi96VtesTDZMx2xNxon94wFW51fmNy9PFZP
 pf3ckQWU1j9DlBq456KNMhH5bSeoexG2VLyO24al0/yWC7h7mXdTW+z
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

Describe the USB3 PHY found in the IPQ5018 SoC, so add the compatible
string for it as well as the required resources (clocks and resets).

The PCIe and USB physical pads are muxed and selection is done via a
control register in TCSR. By default, PCIe mode is selected, hence make
the property for USB mux selection required.

In addition, the PHY requires a 5V supply for USB3 mode operation.

Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 .../bindings/phy/qcom,ipq5332-uniphy-pcie-phy.yaml | 44 ++++++++++++++++++++--
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq5332-uniphy-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq5332-uniphy-pcie-phy.yaml
index 6e9df81441e9..f59fa4e88866 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq5332-uniphy-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq5332-uniphy-pcie-phy.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/phy/qcom,ipq5332-uniphy-pcie-phy.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm UNIPHY PCIe 28LP PHY
+title: Qualcomm UNIPHY PCIe and USB3 28LP PHY
 
 maintainers:
   - Nitheesh Sekar <quic_nsekar@quicinc.com>
@@ -17,6 +17,7 @@ properties:
   compatible:
     enum:
       - qcom,ipq5018-uniphy-pcie-phy
+      - qcom,ipq5018-uniphy-usb3-phy
       - qcom,ipq5332-uniphy-pcie-phy
 
   reg:
@@ -27,9 +28,24 @@ properties:
     maxItems: 2
 
   resets:
-    minItems: 2
+    minItems: 1
     maxItems: 3
 
+  vdd-supply:
+    description:
+      Phandle to 5V regulator supply to PHY digital circuit.
+
+  qcom,phy-usb-mux-sel:
+    description:
+      TCSR register address for mux selection control for PCIe / USB3 mode.
+      If the property is set, the driver will configure USB3 mux selection.
+      If not set, the setting defaults to PCIe mux selection (BIT(0) = 0).
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to TCSR syscon
+          - description: offset of PHY mux selection register
+
   "#phy-cells":
     const: 0
 
@@ -47,7 +63,6 @@ required:
   - resets
   - "#phy-cells"
   - "#clock-cells"
-  - num-lanes
 
 additionalProperties: false
 
@@ -67,6 +82,27 @@ allOf:
           items:
             - description: phy reset
             - description: cfg reset
+      required:
+        - num-lanes
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,ipq5018-uniphy-usb3-phy
+    then:
+      properties:
+        clocks:
+          items:
+            - description: usb3 pipe clock
+            - description: usb3 cfg ahb clock
+        resets:
+          items:
+            - description: usb3 phy reset
+      required:
+        - vdd-supply
+        - qcom,phy-usb-mux-sel
 
   - if:
       properties:
@@ -85,6 +121,8 @@ allOf:
             - description: phy reset
             - description: ahb reset
             - description: cfg reset
+      required:
+        - num-lanes
 
 examples:
   - |

-- 
2.53.0


