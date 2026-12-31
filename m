Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730448;
	b=wVUo7tSWbaFLUGDY2wdN4Y8ViCosh+vs1/Xq+HsGfEHhAWRElbwFipNTUx+Dd37hqnoK
	 z4kDJflZaDPESrxJd4ZYmoHmxnVDnjIkuedCuh0xxOYthJGn6HgYA3SYjcQs7U0g3evM7
	 rnNXH6mqydy6tm/2er3IJ6I+niB7oB94E6V4MJS6ozaq7aHbrRPFo2Xv2jffdaHs9yYBn
	 DxTt+OhiDiwHu7LBtAbY5n3Ag+2U2bzsHJe+yoWNhLhuoxEVVIs2QrKEOFCHF2cT7iG0V
	 vtPKYc74o+MUIRDtZusaRXYbtQCtdat3Zxs5fHoFyqqcPoE3E4yprT/0NhKhbb5PLRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
	b=cvymCB3EK2tCIFJM/+AIOjqjcjTQDA+Pe6KqzGCRpq4HlTBjAEToVONV30ZKwgLBAWTq
	 0dBlOF18ccgEC6PJq54fbQvZ/wd+yVCQeRUbEfU78DMlngvz4Bph7yzmmsg1gDtD5BtYY
	 adazW1ATcMWMOjaOTPH0KOh9h8is/o1F8FB+zLTwfZqMPGgl/InQK2S+KhKRuM29c15US
	 SywCZoHVMg8W32k9QGMkwLE/++lMz6YNJKuy8Rw4fPWmgvn/2deNOVMZV2Y0L9YQAGPhX
	 YTHR14GbiS+Wsr4RdHWXYQ7bQ2+xarsgzWt1IJr5e7RuJftv3mJPsWH3378MyrpSiJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gnco+RaG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LIlWthmH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62036606A691
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62036606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gnco+RaG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LIlWthmH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfnED688993
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=; b=gnco+RaGEFepkm7h
	SJegYzYlq2NC4//0j0P3HzDXNty5VFNgX1vsxWnacl30x+7kUmMNF8O52UAI2UoO
	zE/chm3YYutmfzCyrID1YAMrUydYaR8JoTV5bru4BRzi8QsqvEaLTpwlBEVhrhOO
	cjj5GQB0YXay/eUFvuY1WL2GotbWtUZ/EImrr/j9L97HZYTN0FpHtDmK6V7fEkMR
	WE9z1Afc85+1/VooFkCb5B/F0fkfHeb9kXhq6s224qJASiJ2D3UdhpLWMyOqqfRs
	DPhn/TgmoK/znyclMUAgPPNUJO8hJdUUnr5977+vg/Jkc4x0ID2lCPLpS5x87ymD
	S4JACA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp3y0h61-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9525571f5ccso70749485a.3
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 07:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730447; x=1799335247; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
        b=LIlWthmHHKaJDBCO+SAv7g9qUtrOGqGBNNtLbDZF4p4xQltkV/9QpPpEHkHHjbjyrN
         LQtPdlF9l6sPfl4F390d1HFpGRGokTwGpE06WA1/jHD5KLSg77qTyIdOr3UawXKSIR+m
         9geFMWyu/KLBea3ZUyyLSajPrA8jXQBxr67Kd3XTYQOmtXG8yNEa68H5mBHXL1ogqR10
         WlkbqkviGudkM4cJurV8Yp0aDtGqms3PcPg9KM6e+Cju1YwV9bM73jKxqYiNCO+Txisq
         QpIgUF0HfdrF//Ctbt40hCk0N6XeEfc5NTnohzBS2SpQPyBsL1I0fF7G4t3EBuXBl2Ty
         drTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730447; x=1799335247;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
        b=EKOjh5OkZ200ma9oMdCMYnzorC+pD0SEEFO97Yd66v8dr/dzWZqUsLnsiPX5lzMlGi
         hkLIOAmdzOn2gfdaxGznc3b2/2oBQH+L3GsadzqnCg0G7MToS5q/MgY7Hnw4Cn0b3S1g
         F6K8onG85oUDPekfv35asIHOph9lUydSSvXlB7yLsupPjYzva65uKj3vGWdFNu7qb84/
         TF6SxLzAy5OTWLUBFCX18e16T7XwYBnQCUc07MFUTnlJW0wkBs0ou921fkJuhjEKrWZH
         3qkWR8SHgtvH5zjx/5Mg/82BRGKRFvJ3L7i3CZ6BYW+VQnSXauZ+RHhZai396c3vZf1R
         bOwg==
X-Forwarded-Encrypted: i=1; AL+hErFC1lvfcS7kuTmDCU5jvW5x3QRfoR/pwnFZ3epwdOsECDBO/2R9tUy96t6eoLjSoZkAPZHD7qFL9p4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH+82h9GGMAwDt94dEUvDNBUBvH8YCoVY6Dj3MMAlbo7iIlULP
	eP07r5Lyqz9qu3ESBsOI/btn5nHyVLrIidwiw3+5vgvthfU+WyYoC6jXEiu4cejW6MlVI3IbjTM
	Ai7UOUjEMh1gXDCs1HsakzpIfvUXCDnw+rsG2DkPYUXqYWlsWBDmNN+Wq9zxNOS8=
X-Gm-Gg: AZFdTZdOfuaBZ2EfQhny8wk6Ul5al/fVPK4IH/WnzcdhntwM6Vhkl//XGv7HRwd7p72
	iFo/GFu/A1hHpv8dwx5Kg+1CJwGwumaGmtZM3W3GaVKnwvnex8WMX454sE2I/HmaszDFgBXmiUZ
	I5VY7GENQ2U0DidHLYt6a5jp2sH+4QfPCUkRTe6X0d9J9+WFABU52Cj9GMgGvT5e/NoTCB1mjUd
	++yMdl9rkWYV2u9ingQ3070uRxJiNGkL7+DCOH2194j5m9gUFC1WQS/CFvDdDzXDjX4CWkwC/OL
	2EF3tFb+x5XFrI9Xi8pRKI5qvNXsNyxSSpka6C5zzLfcmcNFcaHCnBz1FwdXUP4U54jj2peAnWy
	vy3ZFiIXyXl7YOcxulKRqgl7qtnxjOR8j/VlKKuqvcbZP5DKmYpojgDGtVWtD2Ky8CbKa3jMM8E
	CkgDeOV0Krr8p+YkPbnCk/sf5UaWzyu+kzEz+cqOWeNgNnBvELtif/V5OC/QB0CDQyPblEKesm
X-Received: by 2002:a05:620a:c46:b0:953:2649:e493 with SMTP id af79cd13be357-9562ad922b8mr5408446585a.33.1798730446409;
        Thu, 31 Dec 2026 07:20:46 -0800 (PST)
X-Received: by 2002:a05:620a:c46:b0:953:2649:e493 with SMTP id af79cd13be357-9562ad922b8mr5408441885a.33.1798730445897;
        Thu, 31 Dec 2026 07:20:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:19 +0200
Subject: [PATCH v3 6/7] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-msm8974-usb-hsic-v3-6-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3401;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=acFL84l3kFbNaPOpgaFzNqpqPoY7uPWXatv1UytLK3A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK9246BpYcGk9XAd/w0B+a4GA9zZ2tU2auAM
 nU+0UywHX6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvQAKCRCLPIo+Aiko
 1S58B/9wolGqlE+XBqshkZt2HZnmhtnMsra5mThBOYHm+mRcBysagXTyhii/+dGb/p+Xl/UzGzJ
 px2Uf8xkH+ZO1Ss6KflBhj6Qty0e1PUPl4fYIz5sYE1qnN9OdpZwJX6iJ4SjNqqp5IAvLolcC5n
 8hcHu3JamUmQLaU04hUkm1GVsrF1ACJnMEY2vl4LTAqqLk2NEefn01963JUE7dLP7RRBaKaU7w1
 ulOsHiOzrjkkl93VjiECI8NTc/2lkyF90xYlOc7YYH/vo63cwSzV9JdhumofPmGuoAMIHp6AI9C
 IykKzfofmEqsQ9/Lh7lHIC9OmCrWYC5t1d01uAiXqJpQpwQl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: gRcHw79nmO-QvHld-E9B35lROtZwEKId
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX8DDIJt2Th9z9
 LU/COVX1NUQNefkCM66qAoNLkkuDIaf+h7hHw8tPE0JpaxhlMnKQimIi8tQQ1RDKjeuNEvSqpRF
 NW9ExxQ8OLButp89cnDB4+Ie0hncxjA=
X-Proofpoint-ORIG-GUID: gRcHw79nmO-QvHld-E9B35lROtZwEKId
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX2xIzdhqGhkOw
 nE3EeXCQx6+k8WcTxqfTquZ9UpFEbfowmjvPCzgJuAUHQjQbi+pZFII9gr5YfVHx4dq218h98vV
 WckUFrwIU97YDiTBAln+Y0Em4gTHv887qRF7ZNoZqxQquUOGPl3y4+2rgJ8MjJ9jIhlHBqDFolh
 pmRTxBSwSr+kvl0ZHhrWRpycV3hykaPolRYd8FvVwSbtZnRwSkaukHCOnDv8lqGWTmH6F+F1SoZ
 T0idsmKAF5TXC5lhRy4egbbAFQxoo1cSW0BrEguUtu2alk4nMrw8IUF+DlMk5o7TNBCRaFFmVsA
 8hfwFAdTrqx1JKI//5LTOQBZE4k2d4h1pm8UVT0yMpgGNMkSsNILf50toZXvxLr6njpJZrduTKb
 BCt4HYEP2Su5Lb17lNvWf8xEvH/IDErjB4zbNt42GQbEbwYYoR5Ma7eJlWtXk2IHLRcrOYjhqW9
 jn3LA0XQkjq+cGs9jKg==
X-Authority-Analysis: v=2.4 cv=IZISymqa c=1 sm=1 tr=0 ts=6b3672cf cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=5Fa8TnEhGjnZuDuQp3UA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061

The MSM8974 HSIC USB host - a third Chipidea controller with a
dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
described, leaving boards with HSIC-attached hubs or modems without
upstream support.

Add the controller and PHY nodes. The PHY is a ULPI bus driver present
inside the ulpi subnode. The controller requires the VDDCX corner at
nominal or above while operating, as voted by the vendor HSIC host
driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
up to the CX rail.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index c7854ae0f2f9..61ec4ae39a97 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -787,6 +787,50 @@ blsp2_i2c6: i2c@f9968000 {
 			#size-cells = <0>;
 		};
 
+		usb_hsic: usb@f9a00000 {
+			compatible = "qcom,ci-hdrc";
+			reg = <0xf9a00000 0x200>,
+			      <0xf9a00200 0x200>;
+			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
+			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
+					  <&gcc GCC_USB_HSIC_CLK>,
+					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
+			assigned-clock-rates = <75000000>,
+					       <480000000>,
+					       <9600000>;
+			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
+				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
+			clock-names = "iface", "core";
+			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
+			reset-names = "core";
+			power-domains = <&gcc USB_HS_HSIC_GDSC>;
+			required-opps = <&rpmpd_opp_nom>;
+			phys = <&usb_hsic_phy>;
+			phy-names = "usb-phy";
+			phy_type = "ulpi";
+			dr_mode = "host";
+			ahb-burst-config = <0>;
+
+			status = "disabled";
+
+			ulpi {
+				usb_hsic_phy: phy {
+					compatible = "qcom,usb-hsic-phy-msm8974",
+						     "qcom,usb-hsic-phy";
+					clocks = <&gcc GCC_USB_HSIC_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_SLEEP_CLK>;
+					clock-names = "phy", "cal", "cal_sleep";
+					#phy-cells = <0>;
+
+					pinctrl-names = "init", "default";
+					pinctrl-0 = <&hsic_gpio_state>;
+					pinctrl-1 = <&hsic_state>;
+				};
+			};
+		};
+
 		usb: usb@f9a55000 {
 			compatible = "qcom,ci-hdrc";
 			reg = <0xf9a55000 0x200>,
@@ -1709,6 +1753,34 @@ tlmm: pinctrl@fd510000 {
 			#interrupt-cells = <2>;
 			interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
 
+			hsic_gpio_state: hsic-gpio-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "gpio";
+				};
+			};
+
+			hsic_state: hsic-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "hsic";
+					drive-strength = <12>;
+					bias-disable;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "hsic_ctl";
+				};
+			};
+
 			sdc1_off: sdc1-off-state {
 				clk-pins {
 					pins = "sdc1_clk";

-- 
2.47.3

