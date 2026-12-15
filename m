Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360714;
	b=UlxSN7tWyj1P0dGJTLmkUv+yO+ProOG+vTWSH7O7xhniFtzrCR3HIqQ2/rsquw86yoQn
	 Jlx8gpWfMVLGUmqFflTONXNGjtVszlClcg9/dwKzsRpSjbRdFQkxAtDrY/H8wVWECkxZV
	 RO5v3DCj4UE3Gw2QQbsu1sgdPwASL82zNmlmynkbMZY8/rdgl9N0ggnAZbe6UxdpVoQH/
	 sz/pX0iPW57+PCr9jU/dQu7HS+f5Rym6xbH8boZ4CBWTRSVWLVXZgFWAkxk5JDt79jEj1
	 15QqWtdYEQ9c3tHL799sTo9ZBXq3+CecLGYdO3xJ3BPndhXd0Ifnbd1E3ySrge8EH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
	b=Joex0ZClAiExZ5zfPh5ZsjoHyuIj3IAeTXxAMTYeZzxV0jZay5weIz0z9fnAOqi6wAiw
	 wyONu3ilrN+re0xPmxKuKGI1nr+U8F7FdkdsybG4wDfkP+0yBaVyWLq3lisUULvsTtaRM
	 Q17jFTR3dRaHJeVBxlFCun2XJw69AZdXmvmq6kApSxqYBz6gvk/6NbtbGmI++oCQpUdDf
	 iSjmDES1TSNvmm29q+fS/sB7tViaH0M4acf3BdVNU+g6/P0MWNFt2bwRcdSJTJVhQDeJW
	 BgkUQeVuvigy2B2xuRZmvskJPJB8x590OX4PZJ9TZeUJdiTuJm+OlHWwjS5MgU/G6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNEAmK+Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWaerVyt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CB2606A336
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CB2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNEAmK+Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWaerVyt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKvQ1406959
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=; b=WNEAmK+YyQTdjCZ8
	PMittxc763WAQOykPUOATlMTRyHHHW0cadgJDh9mIVgs2MMSSZ/VQuAoTxHHwvYG
	ZhG2dK3JaupPnEnpaYl5/wszm8SV8TPLCd8a+Hfb7RzSzQdf5LOJB5wUnXzavEca
	CW8I+Tcfyc76/2Bsdg6oHqPCtB2ZCAQ7TThAYXwk8RhKpNxo+eoTeRJ9eyFpHjTg
	UTeb2btTPRxl+7PKJkoqh8iWxZeKpcpD+Kz67Lnic6ILLsmeDPiOB4Y8uYdCb3oc
	uWp+C/7ml3YVzkPNqQNIGF+bfPYXqCvqvS3TZ7XTNeHFMdyqM+oJOXfS//E95iN9
	AeiKbA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bdpt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f25154c37so19253541cf.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360712; x=1797965512; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
        b=PWaerVytYfr7v2wU5Xlx/YU3ZDB8PoGB2uFzdilR3wfWq+7m5xoSJU50ILdkmxESxk
         IqK2tTUoPELoj3EhDeYVBB7fp0cQDPIkbu0uT8/El8CQAa2dLf/uv6fAT5nE7Ip59rDE
         JQqnrAMrAyAwLL9T1vzQNF+KjWPQiyiAC63WUSNC2SMzTsvjL4ryxKgBRFctOOEfpjMA
         nAN30DgKYLCCtVZFxBPFn4+bxaegwdsy4zt6sG+hCECJ+meUcXmIr/mHrhNn0P1Lg3ox
         HsWUeVfNoElr+gfUEbHKpDyY0/rwnmR0P7R2WlLuEuWUlx3vvGMLoX4FavmG9N0m1+N8
         NY4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360712; x=1797965512;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
        b=R5yP8Jpzy2OMJ/PceUmBKm8FQpjBcxtge8o/N9gsxWwsaF9Z7iXwfy9jz6g3IVaH3X
         mcHHaPYEsB4YRNVdJ/6WyAyGp1ohlZChPBvHvBDV55d6gt48+wTWCRD1lHltzFyHOJw5
         c6Oz5iJ4zatRJM0g0jXfwsibetRG0bFs+sg2i/Mrsd22aaYAcUeLW5Oah7WAtyTuQAXP
         laJky9N7RLMild4x6XIM/VMz3jxOTVluze5O46cMZHBuklSI0I65DFDIpBfCmOeGtfxn
         5ZYmbSJVt5INdhikLoDG9V702uJj6kE0Yzmr9Rsjyfsni5A8sj5Vg55NwfAf9eoGq+ZY
         Rfnw==
X-Forwarded-Encrypted: i=1; AL+hErG8XZbE7imNkdhhGLoKuDYJI+Gbf6L76AhDbb+GQXPWACgEvRdBi0kA308bK+lHvpI4LS+TY7xHdgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqCAFS02vjC9m/NNJPRUpQrQt5TeGfS6FX6IjkJPFNGAWhOGx+
	ysPI9ChrXyUelABCHAeDAY4yih0Pwv/+7pcbOop9Bu/trY83FoT3ysbmbyMGVRWv7Zkoz3pEp+C
	QlhXu2ceJHKZKCJEUJKHfN7zazb4/9nio+DxcB+nG60bTqY7Ur/hEPxhLhq+PxgA=
X-Gm-Gg: AZFdTZc1yMb6YHYrdc/EhvrsjUoRflhBJB/ZuDxDy4iQSMu1jsmTS26tp/g5oGc3Hjq
	3bcXqugKFP4DxujSeGtIHuGfkXOjsO29a1lMT/3EJntofd2Ey8RZPJ8LAoceDDQva5rPgdc7RZU
	nb6panxmy7RSjt0diFEDVZa6wkXFtmG/1wAQSDOsH/sjlXtnsIMQDgMkDs5LodzhEqWZmTDQgEl
	R8Tw0uClRSf45fGxgQZz/a7TOcNrPOLsu8v4RXK/98LxC/yaI6yH0PXkqHPxdr6rx4EVd6Kkbqv
	B9fJ8jh30D+rOYh8XexefCmPAUIT2wNrKqWnKZVqmyyJQLCde1Mfo6DsLj4zx3zK4XH6Larv9X0
	iRlU4XVyJqZcuUkPeXcsPYe3PoHVr+c6pofUOGjqsu7GDDb+hM4iivUaNNDa/kOZWU/glokwn8x
	/kLLObiHDOsXwVE4zI3DqcEE8aM6YkP5MyjcSnXPg8UGOmr2lvoL6Z5ID9m2CpPQrNW2MA78D3
X-Received: by 2002:a05:622a:481b:b0:560:2aa9:f7d0 with SMTP id d75a77b69052e-5603dd6ccf9mr4839351cf.12.1797360711660;
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
X-Received: by 2002:a05:622a:481b:b0:560:2aa9:f7d0 with SMTP id d75a77b69052e-5603dd6ccf9mr4838831cf.12.1797360711212;
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:40 +0200
Subject: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power domain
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
Message-Id: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1028;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ym+70tMUP5jpNov/pfFZFqusL3zm1NYcNjQ/opwc0VA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw8CDy0CMup0GMFdIV0GeDhG4kzy0D+PihRt
 59bR3TceMKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPAAKCRCLPIo+Aiko
 1RW2B/41GOVVWU4of7bSNiXw+irjgLkHHssZauWXV0jh8XIz2W2Nh/r5lYf0DYvU+6TAbvvFPbv
 wz7zNK8EJb6bFfi77/ZZ+vADzMPKWwnJ2FbithcxlhvOi6/CWxGFFMzFZ5K72kf8R2osLXwcAHT
 qrDIrlV1akz8kDs2DoetXgF59cV8oyJTRohsWlFbi0I1LYKVNC1ZVPVjtjMCmRW7q9mbJHnYSxk
 gObBytoNb1FGyAb5aVYI2VwYDD5adLk09apk+DhpJHdXoV0SX0YUb65Sk0cl/73QataLkgAf/Ck
 vDqioT7CmjZfsRcLfEVmJ2Tzqspe7kVJDrIz0VygsH5B3bzK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX40nUU77kiGnl
 7Mvm8SEmzdyIdrD71hdJn0X+WlhwXg45+InXWitsqr86zePKI86xO09oBS2F/XOzialAF3EFoWI
 TdlCojLphs9dFhFfP+mxh8BZN+TvWTsHvCAEd688nq7+av0UIHnDUIfh/bJkAW/ERFI8VgvfIvj
 HTS1NB3GWwz9RRlpWGN4taBMq3YGOQww/qXL2Pohdm7/lL6DfzouLFAOHpeZ6CBP3tc4VtIcGWf
 hmRYfXfFDGgpHHK6fSVQquW1zgXTcFx5ufr/o1Am2ka+xo1vlkw974fU1guv/p4DnYDkIA5jUK6
 M3v3i+Q9H6scn3vBFwe2+9MfgyU2zy2z6Gj5dKl8W3Oeu43fNpNtXoAZCoHb5UrrUAAm/6hAn+Z
 A8gCP47UHAVH0vhtvepChnxvozvaqxvz9T8sZiht9DpH3FEy80JBX//CheD99EagqJ3xgXN9AZ2
 uQgq0XjkMMefDpx9agA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218c48 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=-G2FjYHkgHLnUNxFrX4A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX+B7deidmRM+2
 pimFM6Vs2GColCdto/xLV82OB5pudsm8S+j/val9Cy7dapZMl5bgX9LxzSLu1OKwqWxivxCHvLS
 Kwd4wuZTuFph44Hr3Q/i2tat0ConVzU=
X-Proofpoint-ORIG-GUID: yUV1KQ_OxNSqgH7h8r9CtZebVuMexQ1i
X-Proofpoint-GUID: yUV1KQ_OxNSqgH7h8r9CtZebVuMexQ1i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
requires the CX corner at nominal or above while operating. Set
use_rpm so the common probe attaches the power domain described on
the clock controller node and the GDSCs register as its subdomains,
letting the genpd core propagate consumer performance-state votes up
to CX.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-msm8974.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/gcc-msm8974.c b/drivers/clk/qcom/gcc-msm8974.c
index 92ad35cfb75e..8f2a0514efcc 100644
--- a/drivers/clk/qcom/gcc-msm8974.c
+++ b/drivers/clk/qcom/gcc-msm8974.c
@@ -2830,6 +2830,7 @@ static const struct regmap_config gcc_msm8974_regmap_config = {
 
 static const struct qcom_cc_desc gcc_msm8974_desc = {
 	.config = &gcc_msm8974_regmap_config,
+	.use_rpm = true,
 	.clks = gcc_msm8974_clocks,
 	.num_clks = ARRAY_SIZE(gcc_msm8974_clocks),
 	.resets = gcc_msm8974_resets,

-- 
2.47.3

