Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730438;
	b=i3CFiT9SFIMGLfSYR/h9I0a4MyYQ0cC2xVm1Yfl1aVM1bLY5oGoJS16w3J2ToOjjdK7z
	 80db0CJdw0A32qDMvLU+SU1XzvHUt0MBxvXpA4JpQA7FqLmJD8DSISGZDUyw5vOyJHdhP
	 4Ro3E8+rjUxe3Wgz6aiFvus/vCgw5o9dfh03mBHW0AN2Y3m82iQeEBb6119fQfyYjrd6h
	 yq0FAOnFlR5Z9NluDgy/D9s5UdpSgBNr+19UEboxPcGveM3goXgLyf0tXM91vx9PCUDrE
	 VwV60akAG4+2a2BgYcxv8YgdNSdCVm3s7qkpDKwH/rrrcKkuH2XlPcib3ocwbbO7zmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
	b=Joeze2HUVDu+xBeAGw2DYYnUgmgF8Qypi6rJ8L1Q1KxLBP3aXz0IdVQHtjS2YX7au9qh
	 CmE4avTr3Pg34edTGAG2x+KOyMKLUHW2xJpohEZfScy4kyPxrLJxXksoH6+7gNtAzVnHl
	 saAf5u/E22yGKdlmxCEwrG1GpT8N1AijfGLTjrj5iEgDO6s2bA26E3OyuSelbHj2/9qPj
	 rsTL6hFketHv9N5p2EuLDv3LEwMghsd6eHjeYaE8Lxd8wPzto1H1uDzyI0QwFbJD+5Df9
	 otbX2wf8079DasNrf6vXlE5V2zNOcEAUZL2UqCFKHOuD6vghELSGPX8XXng3+Sqc/yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTUzSIK9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XdXzdSGs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03C4606A693
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03C4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTUzSIK9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XdXzdSGs
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfw4h2172867
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=; b=NTUzSIK9MfRz813x
	NnO/UDz6dZN+YdFeziXH3ClicrJvvqReEZLuGb8u/FqF7Vao17EWXFe76ful0bB1
	1vACCThpp1b36Uzt5BtvBWOBx4D3hdiQutISME51ngrfEmQrHZzBIN0FGgHEC0x7
	exgyLXIeft5rnUwnjFRkUjbs1NEBkiZfR3azqRxfu1HksFboLTGGWphDgAkcNP6r
	sJeVMgNj/Ly1qg8uiqhRMQNx/mtCjmk+7f8pvmtxsckH6/wabG5pIGrECDDHZtKi
	r1TDwy21iZiRXwU1US7JRdYHKXlQICkpv3xbEYMFvUZsjpVqaDB22ZgC3fGwuhQk
	GD+taA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfhugu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-952cd9b0194so1602041485a.0
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 07:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730436; x=1799335236; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
        b=XdXzdSGs9c8vqR3iLPSSYa6hFXtlwFoDcblz09ddQ9W9JDwcdxH6fAR1xj9QpsBpeP
         kqRoR3gYHCn/XSpxr+HfRF98QFxco290ZvpXPOBpIeD9uUH8bndRsdeGoAhta4zYi739
         ZfJKNoSBKPyZx7ItxEBhvMk/rHy/Z1+4DSr8DTYh6vVa350SCq73XHRBhRwzDW0L68OU
         5jRmzPAWWSyoFmCr5aO7KHsUQYCymyMJHaNqGQ+5sHyFXwfnz7PSw/pd0eMlvpSrQNVv
         A6mUGZq1N0qYHyqZQDCJHFEEDj90Eo66PQyL3WgW+MP/spKHpswwMUZ7r+D11y3eyp+B
         2kgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730436; x=1799335236;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
        b=UfSsMixwOKpMDpqt5WC+RCn8URhlMjuBNgkAg4YNbW1+1mQaQb+OG6wj6BOFznI7Jm
         mCWjVmLQeLWgnuPY0pHAMR3bbjcOgcRAUgPiInA88LY7Pk9PBpVlAoeK18LRXsJaHkF1
         nNRFjQhBFHiRmTAkb3GiUZY6URUR6OqhKH0dyMPyzHYrOS3J7wwUjhCknliUz0c0VAsH
         5QK5H498eEaiyK7ACJJl7YJdeNivn1QBSepGzbnOquVzyE7sfFxSeyj5csqloxLhp1Jc
         Au19203QgQBExnHeIySKha5hCiE8GOU2aHIX37l7RKNQT6SR0EUib1mUZ85znDyBvZyj
         Q2Rw==
X-Forwarded-Encrypted: i=1; AL+hErELucd1dEV+EHxWqsxvtduTkNH4e8HFIDb/ip0cgXwK3rj1wLVab/cAVFXjSbLrFJMdClhE3ZiqP50=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX2sPW0ronMwWfPzS/Qh7UBOHMeHK4UbYOJKJcSOpaw6HWSzKF
	8RhCltLIXmg/Ztikng/WwQ05R0O1/pJGPvnkX4epsW+F1EV4UdTuRVwlcpfqT3PyS0KdqeEsyDo
	j2DpxgNVcG53aQeJvYe8AuIixReapkeFnYhXNfjwYLcUHLnpoHY8IrQKJFN3zRhA=
X-Gm-Gg: AZFdTZcIZsWhhEpWwhvCeu8KbEq3ZqZ1jFepgGg8yxgT72z6p0Y/emKOqaPxDC9mH5B
	86tg8zix4aw+Danyq4AnhFzuoy9xKxfzZCXC+dc/KSsdzWSu0M5hZ+BlVkR+uCUHT0rZ9WXd5vN
	2TjrIvJ5cdGWrXbrvdwhYco4IMHcq9F6wA3UKYbn6G0wIsBRXonvpAvn36bgYKNHjIUqCuZH3Dt
	wjd0mMme+5+70e2VaA7OxvVegwKZGKeucr5jAckhUp+UVxzL01lvr2S6umw3SiGzepsdGPCaR4C
	OwHjf8U8jRSpyIyKf2OxVQOxV4TqRN9ZDQhjDzf4O4DUjWC8bUyzmoPaCsLWyYzPKbkEq+/UIUk
	61f16ILV96pFacvxBACwtzc9cnMIpeiPp2zuLdw56RAnzODvCPLXMeMDswNz4y57YT9xFOZ6aCF
	qhIHJx4Hc+vfUhzuKH3AMYMZceJTBTlLZ3LkGjJUZXodinFRX2lXGpnm/EoNNfE04b4reLy14w
X-Received: by 2002:a05:620a:8085:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-9562d74bfecmr5221258385a.81.1798730435883;
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
X-Received: by 2002:a05:620a:8085:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-9562d74bfecmr5221251485a.81.1798730435298;
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:14 +0200
Subject: [PATCH v3 1/7] dt-bindings: pinctrl: qcom,tlmm-common: allow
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
Message-Id: <20261231-msm8974-usb-hsic-v3-1-d48dbdedb45d@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2102;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IYOdbg4J5H7BKpMVjr3PGrqi2fv/YItvv1x4YVNBeos=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK4d1cwifO/rl82lYr7z84ncBbBNmtLDbOwB
 1WaiFkJeACJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuAAKCRCLPIo+Aiko
 1XA0B/44fAq+W4csvVEILwUS46CgxajBOIPwp6zS4BrpxsjoGAylb03Y6xZ72G4t81Qqvpzkom6
 DFohz2+Z2c0QhkAYXqsENF93u6xpe9CO5bejQ+VqnjygbvAKzCg6xSf2NvNuY0lyxfX5SBviNmn
 MNVXPrj9DlFZaL066HcGfFQdzBWzz9nEqjxEaW5YNakpEFeQJNlTL9LaGOiI1ChVSwjM+Vah7gN
 bP3PbLXaIuUb5GjWJWR2R4TqVFbOX19mkD//8F08eLhq0AQYcEKmY8j4tOs5cHATKyBrF6mQL/y
 oZovK5f8lzpCo7hBotVh6iz0/U1jEha0cuOLlXb+Zryzzc0n
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: oNlPWr3cUV35tAbYexLdAaVtP_sKNh1T
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3672c5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=lXUui4PtgMoNHtkLDXMA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX/vHj5T/Dwj7B
 tjAYWFRmja7cDJiObP1TxMaWTVfe6MFax3UozUy1d+KhIwnciX9saJEynsK3UNIOG0E/ml6eg/k
 /jvC9YGY8R0Yq8LpWroat7VbK6ntJEo=
X-Proofpoint-ORIG-GUID: oNlPWr3cUV35tAbYexLdAaVtP_sKNh1T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX+3WXic9KwW/6
 x9QySEaQDW7HgLgDQIT8ARxwOy+C7dc73zFSeqUch5l0b7xQiSqD5NHtkQ+zXih508MKmlw8gxx
 y4+zt2pRwKbVPFnUMhP5sahs1l3vqiDVlD3VDzNimAu9GLTz2fE+9Fxd6ZHfIKdOFO+pwsmnlv5
 2NNZuoSdb1T+5aDZDB4LUUhGkOUpHFTT2lbCZ+GNYdUmqvnXkCArnCwm84eiFiF3LqYtg8LY0VV
 77OKXH7j6FS4Qyx3O7dwRUMJiWCuXnc+SbBKTds7V4Q5sJp8z8rgL5Aw/EBAXdhwzawQT1dsnzr
 OOWBnUqQybSkiA354ZHi3S8v93kTFtJ35+ifNwglKviNlO9fhqV357NNR331vMOj1MP9N8OhEHt
 o/jGecmkFfTmZDlLKsjTj92OzhWS59l8AefkE/EhMx5OhkVS/xueV8Ocml0T878i5/64COWnlDC
 eQnrsa/s4gp6bSs8RZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310060

The common TLMM state schema requires the function property for GPIO
pins and forbids it for all special pins. That rule is wrong for the
MSM8974 HSIC pads: unlike the SDC pads, hsic_data and hsic_strobe are
muxable pin groups (between the gpio and hsic_ctl functions, see
HSIC_PINGROUP in pinctrl-msm8x74.c), and the msm8974 schema already
lists hsic_ctl in its function enum. As a result any valid HSIC
pinctrl state fails validation.

Extend the function-required conditional to cover the HSIC pins and add
the now-required function to the msm8974 example.

Fixes: 1b88672e7fd9 ("dt-bindings: pinctrl: qcom,tlmm-common: add common check for function")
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

