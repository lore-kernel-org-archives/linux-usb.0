Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826131;
	b=o6p+P/iGdkaRIGIC+n0vql9GTp7Cf+vWaoClwVcEyWZxTjFgbfbdpVkaeVhComznXvcI
	 7pu6+X+wl7y3vw0n6ln+WRcSqcUcf0GKJbv2z9x7f8H1qLUn65ZR+mP7/nivR6aDN73/O
	 /oVOPCbJ8YKdm9A/34sObRhutEEDIdGll7LU207FO5tG91okjPnaabUjFH97dsgUkch9w
	 hzsFvBVkWu4JN3R3ujq4TWXtXzjkyMf24Gi3r4jnEaZovbiWL1oh6H1sBPBpFLgrmfMBS
	 v83LOS5et3NlguorG0pxoSJSjRmuD9HC08pkkwZj9WD3W/x/ALtQ5qX51d8LMWNF0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
	b=T17/AzCMi+zNPq7zmtWfxIHJnQ5teCzrBJPBgdoFVLm9NNyqHlLHZV1aBAki8Y84rk2K
	 vT5QqDBZF+oyL7VyjgAxzQOie0dQE21uWonVsqsCMXLQAfSHobyzj/RAaziZMm6Ipe+DC
	 2RIkNi5M2xY/m3kINNHyBAoMLgRloyF0xoyJ4FWtm/rNMe9nVMP8HWdd0NooFVlm0IoJW
	 W3y5cOeuJk1O0pEtr8IWMW3XoH+EuFI4alxkvGrZuDbB/3H3XIILCICgS2CAhBjc+/eiB
	 dEfxwamtJGPC4RA+ZYESiJbp/iEo9gPU5ehGKQVQXla1v9hc3g0aKWV4yLXr4lXwsKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jFMu0SiD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekQkhZ8X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83DB606A338
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 14:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E83DB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jFMu0SiD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekQkhZ8X
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUoI3665882
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 14:22:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1hiszdcfzdC
	GUJyecppq+zRwkuNF1B1hD+vsd51JBCU=; b=jFMu0SiDOfqQeiL0u72K6gWaRO1
	fQ8Nh9awiDEbHWWyhu91GMyK/WroFit97zsYUn89PVYO3pBmz/lVdEy3IqhzRK5s
	LYe1AL33xMsiizriFsstQkqeeVrsZvEzCswluTyLtdBW1hNUITNy8fIdkyhYGm/e
	DqXA94K1vyO57bIxFYpokEY9Mx/luEGK/zMUfZ6dcFP77DktOQmRu+Rf/cDmqJtQ
	g2Qom4Y7Z/4wwt6tH3zqw+6XS8rd+DcWUPgBNgeUz9Ah5C2F2La5eKVUSxE7Vuc5
	28KnLdSerRQJFpAtkPVHDKckqiXQYsLWSTyn+wdhp26dcy8VJiPizhryL1g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab0mp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 14:22:09 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f3fd180b58so11370415ad.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 06:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826129; x=1797430929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
        b=ekQkhZ8XOUS2uCSd7xIWXrpdeBvPP466muK0jZB/399EjvDoGwUga61ubGryxTb507
         n9fo3X/QJYxvcVIUAq+s9MKE+R7R6EevgQ67/apB6x55hPMyK/+nqQo2bVFyjE52XRoc
         66lOXLC42/ipNQU8lBHeBA3JsNWNGrjQ9Uv3BoeCLmuPv0oqf7/vXN9Trzfa7IBx9mgy
         nlm6WFQAsf1vygt8X4eJNjwUPfg5m/WpPN+FoKzR0q4RdIKOoJhnk4ctTA76mcULHl6o
         qOxUNBdmxAwe0+gm+Uieb5IXWwqUM7NOI08shuUq0qBZ0nSVrOxQliP6dalgP5rFozMo
         TLzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826129; x=1797430929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
        b=rFP2mSVW0S90F5blxLCQH2X5JR9Q6UTehe77c5pVNX0o544EYEeNa+ZjkWqWQEYanq
         bj4aCDBdQL8dg4y0TdQveTZbYRFzmEevMcQ+1UraD06Xwl05KMpGGrc7mbJ3BLj4e2Zc
         2FXZLhjwchoC81S6N7IUcfXIQRWBExHFwuIIL2vK1RuDif2+Dt360I5HFzA/nxsysaZ6
         +M1IgpOUmsk4XV5xdXWOug9yaUl/52nIwKZOIJkZXsVy9jJSwRuYuzBo92rnWBg+KTc8
         CMC2E9w0pHTjY6ujlErS8i32e9fd8hyosO3MR4SzUijuwHutApszmVOxmTXfbgJQovy9
         loRA==
X-Gm-Message-State: AB4q+uFLcCDPaB+8zi2SW+WLcOZwh3qWr3OhP1JfCpJmUr58Kn9nXMeN
	1uewVag/kndrn3Fm9OFncQBgOXOPHL54skCBjVz41qeVYMJhoDPMWScn4aIG92DmHc3csEAScQN
	5z4M/tjJn5i7fRbIxD6sNRlivjpOgndWIEeizxMPIbNODz8x4Qq7BvDAS8vz4qNI=
X-Gm-Gg: AZFdTZdI3PfeBdNOm4DlxKRYq2nu8gFXPuIRK15dN+2V7hK08juOuS3tV08LC/miQjU
	r2dZwephpIx2KW9ye2Tg5lZd7JfhK4LupWXNSKCRKulr1cgwTmypmmwRTpVWlte3926LN2S/26r
	3ONyhHvkxUlaHGwUAzCHY99relljZ1zEOEdQaj9acS76qAKIMdctWdLhu8v+dZJ8STT4JXFGu4D
	vMTstvzFFqQExubAT3XFfQkcfzHKxd6F/elqIDEt1VgfDiWJaJcmlwDbASxRhxipp7GwwvjTDv5
	kMVkO7Cd4AKuN4/zLEtwpK3R9xrrmkeRONCuAimMIpq9koAFUs2P15rfr8KEQx9r2ek6rAoQecb
	Vn5GxMOV4LGv97/y7bSBeiq07jbN4XKNvUouC1GSgNRqDFsgdRajVgew3qIs1OjDOxwKRb9FXKr
	AwUD/JGg==
X-Received: by 2002:a17:902:da87:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f42c42b6ddmr32823015ad.45.1796826128992;
        Wed, 09 Dec 2026 06:22:08 -0800 (PST)
X-Received: by 2002:a17:902:da87:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f42c42b6ddmr32822765ad.45.1796826128559;
        Wed, 09 Dec 2026 06:22:08 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:08 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 2/7] dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources
Date: Wed,  9 Dec 2026 19:51:47 +0530
Message-Id: <20261209142152.3389756-3-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196411 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=HmkRj0nT5UQon3SBszkA:9 a=uG9DUKGECoFWVXl0Dc02:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: 449JqIbzfQPhi-SeVQQx2omASw1Df_NY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX9Z6dE3wIKWMY
 WPaLVK4N4tVGyfH4drRk4TwsqNJb8jYGdRfNHaSqGEgGXCZX+ua2o+CrkWRqC34j3ubzJTTf+zt
 uibZzXpeStyIaJDFAQ567eccQyTpDrxYFlFnJS/+BWjWgknc0m/svHnL/u0OcKUo3nPYfmwUiGf
 E+zbtQyWwUg3FcTlNRsQnXouLHKIqpKFKNrOwQdRma/1ElglV1Rc+CCsNsdpj9iv7zY00A0yPSz
 4KUB44sEHZIJHTMiCY/3QslXhdnJc4MzwNLf6b5lZpphYR2f0pxpDqQpxKipN1Hggl31d+gYONK
 cI3q+VBzq1HUTGMAW6IW2BQGRfzJ3f/G3+ZokQL183K0hkE1wy619IOVpx25gbq4S5XisEWwfD6
 jEwj4b3semx0pQ7tLog2GrrVGlWQalDkOczcUMzz9XS92P7rOktFil/ikSxle2Wjh81PTeWKG5Q
 7Eh18VMVgstz/xmFfog==
X-Proofpoint-GUID: 449JqIbzfQPhi-SeVQQx2omASw1Df_NY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXzYntiHFiQsYa
 3elQVe3fMyyY3pETm7UcIQR5585rTPonFdjoXGlxGQe8XGq3D01EUrW/t/CEb+uS/FcMH6jSS+1
 KdakfWmQH08hph/XmqcLBKYDS/eC9jM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

On Qualcomm automotive SoC sa8255p, platform resources like clocks,
interconnects, resets, regulators and GDSC are abstracted and managed
collectively by firmware.

Add a new binding file for firmware-managed USB controllers where
access to these resources is exposed as two power domains:
- Power domain: Controls power supply (GDSC) to the USB controller
- Bus domain: Controls clocks and interconnects for data transfer

The binding makes power-domains and power-domain-names properties mandatory
for firmware-managed platforms. Clocks and interconnects are managed by
firmware through these power domains and are therefore not described.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/usb/qcom,sa8255p-dwc3.yaml       | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml

diff --git a/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
new file mode 100644
index 000000000000..50361fe97c7a
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
@@ -0,0 +1,114 @@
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
+properties:
+  compatible:
+    const: qcom,sa8255p-dwc3
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 6
+
+  interrupt-names:
+    items:
+      - const: dwc_usb3
+      - const: pwr_event
+      - const: hs_phy_irq
+      - const: dp_hs_phy_irq
+      - const: dm_hs_phy_irq
+      - const: ss_phy_irq
+
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: bus
+
+  resets:
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  phys:
+    maxItems: 2
+
+  phy-names:
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+  dma-coherent: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - phys
+  - phy-names
+
+allOf:
+  - $ref: snps,dwc3-common.yaml#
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
+        reg = <0x0a800000 0x10000>;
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
+...
-- 
2.34.1

