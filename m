Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465897;
	b=OeP/kVg95h0V/zMywoDPec0ARVt66btVL+Bub5CarM3jbUKRbc49PS7Zu+lKgTlY0Doc
	 A2VSuu2rTBquy859yF28dIgjhm+rikpl6WcEuTYdtcrFiicH4IMbpoAgDrl2Rgbg5MJIT
	 cjDhGOPzm/AQwnHTXjK4+GJQP8Fb+auav/Hb9WXr2eK3o/qGxP3TSbhC6Y5/9ofx/6DIx
	 dCOrjLM7GlK+V30aSF06Dvp1pqDv1PbrFZ76V/svaQsWAUCBP/1dbPjhbwyG53mBSI/40
	 qg03+hNRtqd7BNGOq0qdihnMC2rJ47A04fHw//jfLfmtiIlhTIHci1GcbPAvZGtauzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B3Q8bY6vFoC0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=;
	b=XCKFEkUZHA+PmSKyJQlXNECgQztJJXttlKNAyZMLntLdAJUNdsGrv2yTEQfxTTToklnO
	 az+FP0i8SX50aWDKznGWagRjI9modXLAjIiVGcnlQ2pSo8QfFjWRC2KGg5yHF5vhIRXMO
	 vCDCsPH+c6146T7VYk3j/PyG4/wam4+bTtv2KT7oVe4YXNrKjy1YADKk2ex5+OsBUaDT1
	 WSYGYegq6qRl8NOZOGJjqZ99qYKt2e44zEba3dQhRazGjSalTso6Dd7fK5vaGMva9d7hj
	 ozsy9kklK7IVLXx8UmbG3BFRR2s/FSpBuSImqA5HDcReDiAq+4pM/wzLvOxZtObMc6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7IjwHuP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LILgAt2I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F579606A684
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F579606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7IjwHuP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LILgAt2I
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBrDOr1911715
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B3Q8bY6vFoC
	0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=; b=F7IjwHuP58eDv1E9q6lZUTyIii8
	RoTDu+ulQxd50RVctWzXTd048EQCjCgE+eB6V186jfEhzL+JZSuA3RPaZ6w89N0a
	u65WZmmMTufZuHD1ZslYLmzY0C6Npwx1o5HKWNviCS/2lFBpYrBiK0zcXu1JyJ+L
	Y+g4/6UzsmQOoMEUpZl4KkMF7iyfvF/UfRImsdjiYbiD2N1+oHiLgKIx0LJmPMy7
	FZV+pkjIOpjYxibbqxcFjtBlbO32g/MdFuYDie9Jr0H2NzE5MQjSbhfsvc7tN60D
	EmIaMYIfMN+cvJw1XblQhCHXmVqe+3obyKU8P5vhQy/S+gpappYDWyuL8cg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfnatk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:35 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c903836aso4435754a91.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 05:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465895; x=1799070695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3Q8bY6vFoC0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=;
        b=LILgAt2ItARCQD2z3hwWq2B7nGK2EsOP0BKDaeEfGlnkPAt2IcKl2XxwxuUFbjw9nz
         h+YbDmgt/UokEPzEkurY/ycCziR45rqdoJHkjkGLxQCXyg/ojbwPCju83niGlrHn6suT
         UK0KVN0jSQuk3TnAUHno8uBIFDhWGDyH/oSdWFRtkhyD0urt7wpJcB1hof6iHUfNL7Mp
         PCAKlM0Zl8IgSAiWaUUPgljy6dpLbbNcTwh+Hs70OglT2XUNmoGtOai2Uy3QvjUFVm1A
         BC6GgNg5bF539T6AgTRDyfdTWFrsWyYxzoOMs18jVjBpGi8grfMzTUwr7Sz/Uy5LizvT
         +oiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465895; x=1799070695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3Q8bY6vFoC0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=;
        b=MK/g86dKnA3wuxlRdcy5xjPawem8xEFjwxABnMHI86vKR3nFuIhKSFtLrvd96furVJ
         2kAkg9xEbUNYjsfBLbwMFDbDFPXLtb1q/Cb/ogmWLteFAW7dys4b0iyRYV3RgwhPMgJH
         j4uerGxc8NcF4soq2f7uNRyZ+dwWxRXvC5cOQwx4Fn4gLCai35xuXLMaWWTtO2wUjd1W
         viU9Y0EKOOagd1Em6JOqm2XoGvcv3ltUomZJpG2ug4bOSyaveOMIipqPesDWpe9C+zi5
         9Oyb00ZrSNasda6S5X3v4X0MraE9Yhev3bE4kFG0pYSI+Dk1WabVXEbiIoQ5Kh7bXne1
         mq7w==
X-Gm-Message-State: AB4q+uHmXTv3tL+xj28UiAhFDHZiR1TYW7dLMUpMiXV854C6d4f+GnmH
	+IFeAxz+eIenaVdPemxhIaIXHRBX7wE1VqnUNNPX5HWI7drawwTnfgxpZVWnc06SEVNcDO+eBam
	bCMCC/woPp1BYNB14PVZ8l/LORZ+3fszpkffczxYAUj8NEtZ7EfqlG10lVqRkgvQ=
X-Gm-Gg: AZFdTZdHIa+Fp5Bfo5EXLrue1tOQcJfyup0mU9rA71SkbuU3HbXvjgWE16KCRa6JneV
	Q45H488IADdgsryZv+xdO4ZR5dwbAiMVgvxZQpKBjo9Lybqy73ggCyfAVnYFPRZXC+6OLI5NmLi
	HQsOTnc+IvyfzBFNQZoVYRFptKpQAr769qPnGaHK+W6lMiTg8W3n409R8iorDanVrGaOT98HzZr
	KSMMMt0Ihy3qJs4XqPZqPBZm6hSNbEYynX+S95Jipjei4aTlvnTGcrMi7EuN7+fYE+5MpFW0cF9
	WSrGMTa865RkYvy3Gl2pykZMudXf8aqI4rAVpcgMgG4vhqeEcZ5Wdhk23sWXQdlX6blryJGyiIL
	OJ34oYPeG99rfBkkXLvH99qYw0NpKas3IJDZteoD/4TlcsEHQ2RYGL6q7cy+UYW0NW4+5c9hWER
	fqmZXIOzc2BwKkHWY=
X-Received: by 2002:a17:90b:588d:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3bbbb441d0fmr10673568a91.14.1798465895055;
        Mon, 28 Dec 2026 05:51:35 -0800 (PST)
X-Received: by 2002:a17:90b:588d:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3bbbb441d0fmr10673546a91.14.1798465894507;
        Mon, 28 Dec 2026 05:51:34 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:34 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: [PATCH v7 2/6] dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources
Date: Mon, 28 Dec 2026 19:21:11 +0530
Message-Id: <20261228135115.2721732-3-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX4tHv7+cKPGRL
 7fPEp9C6Oib46Rq1gvGvwkWAy1THsjrDBPNj+sPbS3VuwcJe+H8nREZY7wXj9Gj4Yudu0RBezmY
 6cdBox2LHNesNouADy3sXFRXXXNObao2amD8dhueebFuDEretCMAOKHi9/t5STwXao9DyO2QxZg
 BADyaBNBcExumhvSdlVd6yzrp5qajgI0Sfu5o/QhizGQAyU6LuVls3gu5WsdWRGBmfy8ShOPAzQ
 QvRmFDibVHcBWtMiFgAqq9TWNcWV13KsaSe1dYKDyyZd4DzjZeZ54ytb9yaUfaHEkPXf+gs8Dee
 gX67E1glY0skFk5EoHsHr+BK1icpumRMPTGpip7+aJHWSS6hrA92Zbv7ykUJnizcrae6BeQs3nA
 blOXDD0nP5CN38OxcpZf7KVUYKapbJo+U7m/Z5l+Y3H/DAKG4VuqaJpCAy9LPCx0XVOfAZRuxR0
 YJWRLF+tvR0K7+08PLQ==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b326967 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pS_07ZxXQ9ucwXbB5CwA:9 a=iS9zxrgQBfv6-_F4QbHw:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: ZV1rT9-ZKkHGsFPhLbMmhM39mNapscFl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfXwuc10bJeW9h6
 3mMPp0iTa9wdgWY+OwkbBGwC8tYnw1132iwSTaPMqXJJIQdqjOgwVAF77dnkkWei03HKfqOoHC8
 IAhtcoXverRXhUJ49PMlTrqHcm7PyQs=
X-Proofpoint-ORIG-GUID: ZV1rT9-ZKkHGsFPhLbMmhM39mNapscFl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

On Qualcomm automotive SoC sa8255p, platform resources like clocks,
interconnects, resets, regulators and GDSC are abstracted and managed
collectively by firmware.

Add a new binding file for firmware-managed USB controllers where
access to these resources is exposed as two power domains:
- Power domain: Controls power supply (GDSC) to the USB controller
- Bus domain: Controls clocks and interconnects for data transfer

Controllers with a SuperSpeed PHY have a USB3 PHY and the ss_phy_irq
interrupt, and high-speed only controllers have neither, so both shapes
are described. High-speed only controllers also select the UTMI clock
as the PIPE clock. The resets are optional, as firmware resets the
controller when its power domain is cycled.

The binding makes power-domains and power-domain-names properties mandatory
for firmware-managed platforms. Clocks and interconnects are managed by
firmware through these power domains and are therefore not described.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 .../bindings/usb/qcom,sa8255p-dwc3.yaml       | 187 ++++++++++++++++++
 1 file changed, 187 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml

diff --git a/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
new file mode 100644
index 000000000000..7a622a97ae6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
@@ -0,0 +1,187 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/qcom,sa8255p-dwc3.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SA8255P USB3 Controller with Firmware-Managed Resources
+
+maintainers:
+  - Wesley Cheng <wesley.cheng@oss.qualcomm.com>
+  - Faisal Hassan <faisal.hassan@oss.qualcomm.com>
+
+description:
+  USB controller on Qualcomm SA8255P automotive SoC where platform resources
+  such as clocks, interconnects, resets, regulators and the GDSC are
+  abstracted and managed collectively by firmware through SCMI (System
+  Control and Management Interface).
+
+  Access to these firmware-managed resources is exposed as two power
+  domains, one gating the power supply (GDSC) to the controller, and one
+  gating the clocks and interconnects used for data transfer.
+  Both are SCMI power domains that are only switched on and off, and
+  neither carries performance levels.
+
+  Controllers with a SuperSpeed PHY have a USB3 PHY and the ss_phy_irq
+  interrupt. High-speed only controllers have neither.
+
+properties:
+  compatible:
+    const: qcom,sa8255p-dwc3
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    minItems: 5
+    maxItems: 6
+
+  interrupt-names:
+    minItems: 5
+    items:
+      - const: dwc_usb3
+      - const: pwr_event
+      - const: hs_phy_irq
+      - const: dp_hs_phy_irq
+      - const: dm_hs_phy_irq
+      - const: ss_phy_irq
+
+  power-domains:
+    items:
+      - description: Power supply (GDSC) of the controller
+      - description: Clocks and interconnects used for data transfer
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: bus
+
+  resets:
+    description:
+      Controller reset. Optional, as firmware resets the controller when
+      its power domain is cycled and may not expose the reset to Linux.
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+  dma-coherent: true
+
+  qcom,select-utmi-as-pipe-clk:
+    description:
+      If present, disable USB3 pipe_clk requirement.
+      Used when dwc3 operates without SSPHY and only
+      HS/FS/LS modes are supported.
+    type: boolean
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - power-domain-names
+  - phys
+  - phy-names
+
+allOf:
+  - $ref: snps,dwc3-common.yaml#
+  - if:
+      properties:
+        phy-names:
+          contains:
+            const: usb3-phy
+      required:
+        - phy-names
+    then:
+      properties:
+        interrupts:
+          minItems: 6
+        interrupt-names:
+          minItems: 6
+        phys:
+          minItems: 2
+        qcom,select-utmi-as-pipe-clk: false
+    else:
+      required:
+        - qcom,select-utmi-as-pipe-clk
+      properties:
+        interrupts:
+          maxItems: 5
+        interrupt-names:
+          maxItems: 5
+        phys:
+          maxItems: 1
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb@a800000 {
+        compatible = "qcom,sa8255p-dwc3";
+        reg = <0x0a800000 0xfc100>;
+
+        interrupts-extended = <&intc GIC_SPI 349 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 352 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 351 IRQ_TYPE_LEVEL_HIGH>,
+                              <&pdc 8 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 7 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 13 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "dwc_usb3",
+                          "pwr_event",
+                          "hs_phy_irq",
+                          "dp_hs_phy_irq",
+                          "dm_hs_phy_irq",
+                          "ss_phy_irq";
+
+        power-domains = <&scmi_pd 1>, <&scmi_pd 2>;
+        power-domain-names = "power", "bus";
+        resets = <&scmi_rst 0>;
+
+        iommus = <&apps_smmu 0x0a0 0x0>;
+        phys = <&usb_1_hsphy>, <&usb_1_qmpphy>;
+        phy-names = "usb2-phy", "usb3-phy";
+    };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb@a400000 {
+        compatible = "qcom,sa8255p-dwc3";
+        reg = <0x0a400000 0xfc100>;
+
+        interrupts-extended = <&intc GIC_SPI 442 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 444 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 443 IRQ_TYPE_LEVEL_HIGH>,
+                              <&pdc 10 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 9 IRQ_TYPE_EDGE_BOTH>;
+        interrupt-names = "dwc_usb3",
+                          "pwr_event",
+                          "hs_phy_irq",
+                          "dp_hs_phy_irq",
+                          "dm_hs_phy_irq";
+
+        power-domains = <&scmi2_pd 1>, <&scmi2_pd 0>;
+        power-domain-names = "power", "bus";
+
+        iommus = <&apps_smmu 0x020 0x0>;
+        phys = <&usb_2_hsphy>;
+        phy-names = "usb2-phy";
+
+        qcom,select-utmi-as-pipe-clk;
+    };
+...
-- 
2.34.1

