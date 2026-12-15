Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360719;
	b=iYlHCjG4XtOKTXGCgCHo3L5ZuPDRYDvOkkwzXLOYh6+myBYHyEE9B1JT1fFIoUY27z6z
	 QlUtWP7d9OFbqToRAEZY9d5ap9Vkv/5nM9/3+5FolJV/6VUvGhNRZZrsCteWksBR/E+/r
	 AxMq/pIbRtQBzmMSzv+lq6HPfKOcTFm2GC9plK6cDhBJI2epqlMCGnLsFmCPCiaydXKhE
	 B8+nchAwNEttA/ctSzA5Ri1Y5nrCyX4AfqrL5fqbLYaroQhOaxJfuBpYgU5SKSmQue6eg
	 qcY0RkURs/+i3i1s5O9km8JhR9AOrD+d7NEDZJMEKalCxp2e1R3Ue/TB1BwnVuk6fsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
	b=LxetxOhVYovMyFxjRARCIoP1+zAuNa9GSyn+wIwYGEkVAXN2vKnAK5/ZMIIUgfNjkgJk
	 AE74DxW5NHYw6XoOtSfMbcoRzIa/SAZ3LFt9zP0lMSZdfdyExcHCbdHvddmgHPn2iB9UK
	 OCVf3CeZR6FDJneUGwmpE+PeAX1JV9EPWo2O6SngGlPgNlFJ4fV57nQkdbgkIG0YI5nA5
	 ch3GbhrI7sOU4opY/7ElFtH53qCbXhC+UxTgmqlkdE09FOU9ZkmTBGwqLDYdGnzgbZf8q
	 zWJ0NO5CBh6OvDajheHb/wk06KDVQs0Ht8nKeWcRI+mcADZ+3lUcRdvqp+RGJeztUrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="X0c/UBiQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icKj64mz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538F5606A32D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X0c/UBiQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icKj64mz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKcI1406945
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=; b=X0c/UBiQE8nnTlZw
	o95R3oQZgFPP5vjrKmfuCu619Pd99MxwHKV6YEYGmYoRB2Oc5Fnyra8l6Ivxo7cN
	29P9Mz2M5v2pCbohqj9ZD9pLTzTzPl2D1NbESZGk2GL1gPQep+NhUHxPhTCXvn4P
	miWT21LWfbeIFpf5NP0og0oyVXhTRXv0i20y1i5u7N1F6h3OL+m8vheaH+/6ZL6K
	vrrAWCOKz6/b55ofQOv7723XgpELoFMOMYpe5Ggb0pTzwQN0V+JSQIyPF2GwjY5u
	rkZpnmns/WKOOrgmLzUvDgWl1SbGmtAxiLuQ2YkHkcvUFBL12Kxsiq0aR7+u9xg1
	7iyQaw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bdr4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536720195ebso20404241cf.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360718; x=1797965518; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
        b=icKj64mzgj2J7Lg77MvCQR6km8bQlEpKuhUq4eTqSXswC2L8JkJyuBrTn99+P2tOAd
         W47r+UuOZNRf5XyYbefMgRZOOk7wUccX/9pUsr0aYafh89Dj4TvC3TDi7erDsFhkPwcn
         1iFToBt5E3xrk0BLNI6Ifu/y0jhW6XqQLntb0dZpsF4ItBPB3LRQesnxl50fyu8QD8pk
         VBx17KSa3/mgNJkCK2cisviYu+l/VAzTAqnWu+r2S5IzIoZdYDj4OZIQnDlNprerYdSr
         d+qHyuzUutiWc4sR1mOU8/XtjXthsot+7lNGZuW2I2wrV5kzN14aNabUAkdMdpd+e/Xp
         MyIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360718; x=1797965518;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
        b=cmHKM3e+etSOjXSyaVUmdJ4CSX53PCYN7cvXGL/H8X3PH+F5aLpZnOt7OriDIoigHP
         nVi4CBso+g4abqdyW8zmQLlQ+ZRQIxs2UP+5/3aD06cSsPdtH+WQcUMh+GAlRSAOrPUU
         JOYJxxeu8p6ys0Z2TTSyRmO3JsLlbbnrJREo+RyBpARHyDABf8uph6ZXwV7QKMzPw3U8
         jk6Fwjfk5jd1Zi/UA6FeQMpn6Xjs7MePmR4GDDeRHFtu5DMa7qV3qbHsnKWfrw0+ehO4
         0ngEg9JkTmgGyB/K79my0MXe96TlWikN+uhv27IHAxHxSJZWYi6GEp+R7O6GkIZrX5a1
         A/IA==
X-Forwarded-Encrypted: i=1; AL+hErHidFwdjZQpZtNS9guPfWzMcapdUxSJnIBw9wSc7tAk++drXkF9Ebpdx9hrxCXEL6selcJx4DskawQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlCH5A4gRNa06r7rvOKBh4lW/CusfNyMnbQivR1n2e9Qb0YMRb
	wYZbokxdKH15H6sGgQXykJDoA1p/srkX5s8SIneif6pyegb6ht2j4DpDJVGRU5xSJHpPXj5OYEp
	xUmBvyanrnD7/mv3FQjLe4xZHCBzq0XQ6FbrMEojipCYzzEtQl/8We8hdzuAAHwg=
X-Gm-Gg: AZFdTZe/2RRb2WnP3WHVJpr8xRUdsHFYY8mam9EccaGtci3IrYQY1cmeZN0IOKUGoHa
	2umT2MKUrdLRticofgqTX8eV6MXo6S15FesgH9RoCHtswRMX0AIAO6JKjQ8860xpZVFoMWBH0EL
	fu931czBDiBUntsf11nAfdrx9QOCAltEe99UkIbt7NsqW31cfT906UHuexGACaDBduRcEfv59UB
	9wN/IJy/EbROk2ZlPwoNSft3wNWtToKqQtU5bK6J+440l1bMPagbLweV+oGn7g4E+QZmBcyRocv
	WXq0xCZGBcFWc/zMCBhAxB30E2sUP1pGJUiry8ERP631My4GfajpgRLj4nVl5amu2EQdlcc/BSw
	o+RCnFgC5ORkm/qX79oJFtYsVBe/nAPQPsVFrjVfu3P6+4HtltS04N5nCJMupYtLwvplcse4Hnr
	AFDi3kPL8mKcchyeQY4AzjYtC18dheXd3ZAV6qHJKjA+vDSu2bpU+tLafEPUHSkCbdaQMmgzR9
X-Received: by 2002:a05:622a:a10:b0:55f:bbc0:7d22 with SMTP id d75a77b69052e-5603dcfe130mr4801671cf.61.1797360717565;
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
X-Received: by 2002:a05:622a:a10:b0:55f:bbc0:7d22 with SMTP id d75a77b69052e-5603dcfe130mr4801271cf.61.1797360717104;
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:43 +0200
Subject: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power domain
 to the GCC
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
Message-Id: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1032;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=w2ar7sVX2fplDj3CVG0wRsoFIgwzNUFpbYWyRB/PA5U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw+PL6v5zrijEbQGps+0bD9bG/Ojic13XC3H
 B9gR8JSq9uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPgAKCRCLPIo+Aiko
 1Sd9B/4haE1/JkLF0LHNv0EHjHSvd/NGyxwSQ63SjtkUqWgaRR52xlcQmG4argla0+zu7o8AKuK
 f+5Esb4hR+SF+Z/UkWXMgWzKcznW1E/NLOmEUYJqIcMO1h2MQREvzUfwGfp2yPHMXKFwGrWAGGM
 afl6xSgC0iAD/hZz9yDoddtWk5bAbJJCcUogXBoVy/3BgBgio3czD3TyjXGEK7qPas7EFB7btuM
 GYUwIJ/8Pv4r508mLXhjGv9XO5qv6Ivf/b+HPnmdDpXPu7YrL21ugKU5XMfAH3pw0sL9ZisQ49Q
 FXqnSQBP5JEhtpQoBe6Kykie1OPykMlcopJbMGj6CBsWe1uo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX4LbDQ4DuiEOP
 F8B7bbY92ytQRdcYlqhM09yD9ZqYaAFBv/BE984gwchpJHLcdjQG5dfcZvUmgk6qJoCRULScEG2
 l584qkEUNw8h9Uzvn2v/6UPMuI0DvS9Tpcd4vqQlmUsQA6Xky8vXXhEVsHjeTerVZgR/XR/kGhW
 TwBYicQ+4JcgU8O2hsEtebx5kI6v7jtd3NXLg1k/I3erd4rGgYO//wVWxpezmZYAfXcaUg33TQ4
 CV8MSxfrY1x7q0rUc62xITzsW63gR70HNrxc1YjtIe0/5SQQRNfNzVFj8wUj4GuNhkMpAyQWzzw
 J6F550BF4ALg6Qj/h+dO3WHSJ0ae1Cav1UczEzhgS0nh5avEImJQatdto29iufMdVxZ08GPLpWE
 LdgXjq0OWCKY9KE36SHnOiOBBmVBDThbg4QW0gIT+7ZcgYIbH2NAcCqrUr96M4cZsE8d5n6UFDr
 GDyNB6+eOsvj1Lksj9A==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218c4e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=EszvqpDiBnmCf9ad25UA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX2ptgajlJBJO0
 lksx45ut3cE1MTIhH6TAfM1+P9aHodnETcmhW7O1+/n0ar6eIam4jH042Mbm9MdaJmAnvHiAO/d
 kKbdHYOmbughAPY4jHhUfjV6Jnn3W3I=
X-Proofpoint-ORIG-GUID: 2xLoWYmap_I2d0WuKN_4e2un16PCGGX3
X-Proofpoint-GUID: 2xLoWYmap_I2d0WuKN_4e2un16PCGGX3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
the GCC node carries no power-domain link, so consumer votes on the
GDSCs cannot be translated into VDDCX corner requests towards the RPM.

Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
propagates the required performance state of any GDSC consumer up to
the rail.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index f427c92eebb0..4c7a46e92d13 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0xfc400000 0x4000>;
+			power-domains = <&rpmpd MSM8974_VDDCX>;
 
 			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>,
 				 <&sleep_clk>;

-- 
2.47.3

