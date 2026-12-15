Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360710;
	b=c2DodYmyT9NteVCfSLWTX4IEQ7oEfuLWLcY/7oiCXvCpRweUc+aqb7tzZiQKEbvKB1Pw
	 uP9OTZ3QaCTsE27yBp4cYG/zEdEgoBolBz5ih7dkEuDTFLQNbs2qqCYTZ2PnTs74aqay/
	 dWMxPYI/ste7zQHIibYzP04IcQp8n0vxwAwKSJBCoWloC+fiLJltuFDbAII4yG9xQDSg4
	 UxT+qdlfBxvhh9xH6p+rAOxHZXN/na+LDSxnLaj/4k2Zq+aafV1psfy9/o+NsDVxm3aBy
	 BA5jeBkdVugxFmnHtAvP0ftoMsEDlRqjVjJfYufIqNRMp0D+o4uKvBzQnqxGIZ9qYWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
	b=b0XqgC0WjGXDtDguWX1WY1a1JBEJBvGwMZq1v8VAAFeX7hz8S8FEBjjQSzPfClxvPNoy
	 YVb2/eiB139f4o5KfcmKimnmtDbDIXKrIbaJUb0IS/8n7z7efRT/x6VKG8U1K26nLWfld
	 zsOg2d5tMypVznwGy+WWn5ktcNS5jE/Ts7o32TKKMwxptFHq/FUY/qAlNRtI/P/RZXDAL
	 DR29PvGneS1PHms59a4+7CvNK3txyIMlwCnspI2mjvJ0FDzEZmSsKnMpdciYnnjHhYLXf
	 eclgKVWsarorGL0tAcYicgZdNUtxAGouj30Nqt/vaJB3y6zDwZ3j2u3XSJCmhZRa9jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKqyx13J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AuM/qK3j";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877C2606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877C2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKqyx13J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuM/qK3j
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKG31406954
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=; b=KKqyx13JQBxiyq3k
	+ni29G/ZMubruJr9HfsILddBON20ZSYzEwAKM7XRFMVYTNBpwESDrGtr5kK9BtTe
	PIo0+4vSRJKUiQ7vWOHu9yNKWLFk0r0C+cksKNbWg+tT6Im6xBoMqCUhsl+2J/6b
	50ZeW1iIC/c7jyLLGMtx5Wmp3S5qLipGR+eqiBKB6MAoC5MXcS6YvbBfVoulgeKh
	6LIVJtlWaX1YRKkll1Unn2QTIy+jmz/RslL4UNIthh33CEqspBFCuBYzJE/WzGBi
	ybmzOiZasz2xiyTH5C916ie41p2tXexMXDUs/tDBAYttZiuS+v/ItxibFWgwDDM5
	c5HwtQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bdnw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55fc89a25dcso27100651cf.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360708; x=1797965508; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
        b=AuM/qK3jEAI1BQVbgO4W+xa1rHzQmQdn3GUGyLvTn6BbKnqJ2yExHCyDoW9/6xx27b
         uD7PLnv6hfdPCiXu9WE4SszpdRkOYfI6dg82JAqtaVcSFpx+CjY9iMHMmtqVSkrA6lO7
         icmeEFknq2qFAU24UBN9HQULsEQ+Y9NVQ+9CgEgwUixFuHg30j0JpIIouQ1YlSWObJFQ
         mlgW+JQBkzpXgZspQ0RIF6bB+0YR/9GTMaP6hxsRJoTNm7vQB+R8KP3xKwtN7hobU1JM
         2MXM3CKMZTXqYzoyr3hgiBR1cLlfDHKX+j2VKltEHPtTsZkZnxrurzPBkPNkkDXnmXDa
         yt+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360708; x=1797965508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
        b=2GXmfPWHMutLnAxN5rgu3XrLS7eEvWLhYZmsVz0E+rjZ8AlRZepODJEOyDIu6UCohl
         +vs2EbK8fDbG6ix6kIJVm0VAjf44rH5wvzNFhgh5IUYo5jw9MrlzK0ING5hmcPasQLcP
         sIw+wupLfvflemdc++bF5JrCNHLh10MOrsV1/qsUhY653sThG2utTSq4l2QBSYM6zAbe
         sONMmSy/jr1UOW/YhLm2NWO0Lvm5LJeT1Mont4aWeIByPOY6+BoAXL7BmNScRnlUyZ6W
         ekbxAg7IFQA+qDpT7VZScK7kusHAn5Lg4OcPHWPPfKJ7KxQPYSG+TQ3UT67ZkoNpleZj
         ljnw==
X-Forwarded-Encrypted: i=1; AL+hErHTYzq6bZiV61WnkH71eBCdIfnMF1hNJ/YJhLuE5oAvb/yRnZXCtRAY0gzOYFbUWp8bcUPHxCJR/wI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmEWli6CQHI42oq351xvzJih25msrZhqWXeNsvx23px8ZPm0Uy
	nq8rN0WQjxNtN5nMa61O41EeoSnU2+BsLlFOzxSuR9bJEEr/8/2anfj8CYbGSNvG7NJr4ZlRRUm
	tzfpe/IakMHUGyjI28L7VOALEcAq1dTIkTl/Z8vYAfbMNMQdgG8fzajrM0YFPfAY=
X-Gm-Gg: AZFdTZdTqw2eDDCPTzhKvkJkKYQjmteqCmAV3ARmT1g4n+gVKgEmu8jbDVAxOGRZepy
	spPD2ZsgSY85K65/2DX35yRnSUdGhZWyl8qvUbtfyWBjhEgABvr+qmBRMsp0VR/1kM8gST6IOk5
	bhTWUgeKBf/ooVGP59OpRRxFOLpx+YUT+INqHKpoi5nChnx/BCT4P/cqxGtRwzjEeT0gP4pHPGT
	jLmjKD4IyHj2Zyjr03pbaD46vzGB/uWywBUVSB891NAMlibg2TFU8+oNS6OofTYc/GurDNZuiXb
	hCHljN9uQLRLtVlTVoWlu4qpz7L6W+QH4Qts3Vq5Ph6ZO8jkoooDO4ygtTAntmL7IEE5Un8Qios
	xY9QKFmqsD4LRsePW0XjRrUwSeGMJDw/vFIamDXqN9k5XxfZ+6aPtSnWVJSwoLiO2NF/w78JVzI
	IxkItUdqc1B5854ARmSp5ew9Z9XwFv6aEOmBF53rndF/xYKGlI71weE7P5D1oCIhwWEioa/qTY
X-Received: by 2002:a05:622a:1921:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5602fff3089mr58702341cf.9.1797360707678;
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
X-Received: by 2002:a05:622a:1921:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5602fff3089mr58701741cf.9.1797360707089;
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:38 +0200
Subject: [PATCH v2 1/8] dt-bindings: pinctrl: qcom,tlmm-common: allow
 functions on the HSIC pins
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
Message-Id: <20261215-msm8974-usb-hsic-v2-1-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2007;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9q8NGWQK6ii0/t9zqZL3aclWNrTWoQOecacK7QQMB1A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw7JYEBF3HzPcWGnXYJfkOjF0ge15tztwoMi
 q5EArQISaWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMOwAKCRCLPIo+Aiko
 1ehTB/43sGn0DyQ5uF4Qh/vU07MAMCq6CKTYUSEGCUAiMtHSCUj5TXDBXVeB81Gf1Z3EuvfX1id
 tdLOlfZJ+ecTu2zX6trHpkgRsPgLix6ypAO3LwaYSlm1cKyK99oe5GaUNBwXM1T0VgndXSLl9an
 02BoqzPTzwC1jFznHUp88tERNfxQG/lQ8UIszq1vg5Zlx0I8sRbvXunj8VxCumy5OeuCeGuocKW
 oUgq6T3bjQw6lmqsGMOETjwnluu6EI+VEirfBtAZIRqjBjJx0rJZ3DaX17nIygN0hX1e/V7nI+M
 qHV5cgM1Iz/umrx8iCz0OjD51teTSUXcfG38cwEtgpYPG96/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX8VZGq+soATqe
 VIpAZCTOJwM4Zd5ZAWsyjh5MgSv+I/5avcyFw7wyFGmePiXvabZXwCc7hRl5y8VOLVz5IwGG507
 A6TJfDeCN8P9/HyBBzEgIPrTlV/D88Sgf3JH2g6vLXmE0YYnNgnOAsqGOxLm1IMqxHBI1RlagBX
 SYCvViQWPrxMFPWgkIXrm7hfXFfgUonaBnpOD5UQqaTdZHFSSAN1WEOTZozgX50VHV2DAZUtwaq
 KwYiOBuoPbBQlzUEomZWa+mDpvocb/U8VTQ3nhitHsfLBhhvpMcM4ZUj8HPpdU0a/Asn5fEFw3/
 R9yiNIYICTllmqwNO1zqt/Rw1NR7BNXXYBe72nYbOBXVLISSJJ5yC6L7PWZjXGjIed9TCJrU26a
 qYLEGuhzrRj1k9Gb/SD5mPPBSgHot7yCV+qkX7vQtrSEoFChKtQLdtRJ+Se+nfjuWvBRaKZ4Lkm
 NkdTY0b1IBAcxQyFu+g==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218c44 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=ajVk9B4GSH7WaVlF-OgA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX0N9qjsGmjroK
 g2jmIH9m9PX4oj6oT+JTgI/baCukiAI+Nltbz3Mo4bOW0LLDMmRqpmB/CBHKLpEGtSGJq8u8O4b
 XvX3dKKeGUds1zA+hiy6JNzKCkg+QB0=
X-Proofpoint-ORIG-GUID: gip5JcozR5QuBWiL_ZMpFW5n3Sb-Ci_6
X-Proofpoint-GUID: gip5JcozR5QuBWiL_ZMpFW5n3Sb-Ci_6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The common TLMM state schema requires the function property for GPIO
pins and forbids it for all special pins. That rule is wrong for the
MSM8974 HSIC pads: unlike the SDC pads, hsic_data and hsic_strobe are
muxable pin groups (between the gpio and hsic_ctl functions, see
HSIC_PINGROUP in pinctrl-msm8x74.c), and the msm8974 schema already
lists hsic_ctl in its function enum. As a result any valid HSIC
pinctrl state fails validation.

Extend the function-required conditional to cover the HSIC pins and add
the now-required function to the msm8974 example.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml | 1 +
 Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
index a9aff442824c..d9178b265268 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
@@ -161,5 +161,6 @@ examples:
 
         hsic-state {
             pins = "hsic_data", "hsic_strobe";
+            function = "hsic_ctl";
         };
     };
diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
index aec72e8c0621..e10aff02be89 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
@@ -95,7 +95,7 @@ $defs:
           properties:
             pins:
               items:
-                pattern: "^gpio"
+                pattern: "^(gpio|hsic)"
         then:
           required:
             - function

-- 
2.47.3

