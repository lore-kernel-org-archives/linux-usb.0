Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701604;
	b=MM3bj5CFqSSadUEzRn2GslIKUfv4AdEBsIEAnL7EGtIUFkUELFQfH5Vhbv5z8XBeFNlm
	 jBo460ULgs4WllONR+iC3NnBFyRaimXi5Ul3cTLkSDJBhqgF8imsjJhhtsLpeitQj8IUq
	 EuTwPVx6cNP6ndbsyt+/E6nFjy/B1c8m77XEwNSFxzRpY6P3qz7K9V59tHYQ9f+GWaUr2
	 Q4LrgpVn6NjOYcYStB+yftwiB+D29R6PP1LOvGDYYkm96q+RaX5wFAJ2utq/+LP5aueXn
	 ZhJ4oIuPP3ByPw2yQQowh+WyYHMPVhRfnKuqRTq39sHsVqDA9Z+HS2P3QzIOOhyEbLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
	b=lL5SLM9Xxg3dlBH2lsbApCCJ2lhfhD1e2ZToSjzVXSsr6i4/9El0abY1/OK3Y7nu/YvT
	 gfNdKVyr76vLnOeQ5eQbPn7C7iV2nUEi6HAFcgn+UlnvU3nr0Hv7qkeCmTq6ZnEP++Q1B
	 fS8IPJ/shFgB+i1lILbN8QGygUQ2o9S4iPJgSxpailhhzgH3MHCe+wSDkkeiZ95RDoh2K
	 kJOO/0clO2jULbWFAkDHNCW9k/ahc03ve0f38jCyYZUkx7apuSHC5YbmZZk19jVuLSGzw
	 O2s7ESXCxUFUUOg98EpfRBHex2z6kPWAPIKV9z/Jcm+LRWp+bC9X5/PzfljNZo0lDPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE+9InSB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD+jn12i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4367C606A330
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 03:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4367C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE+9InSB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD+jn12i
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDJiF4098309
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 03:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=; b=iE+9InSBgnYGBxkk
	1C03tFfu/cxICVbz+0Rud0GotHH5IZHWIhgiNLZ18hk4iqBKhFRZH9iYFMvKhkAX
	3txFa6Pqs/zYLriBIpmd+FMvC+0+2T3tblJQvXbMTzhbjb/x1z89yo+p9t4Ss7kJ
	XHEQ80Nky3J3345liY1/KxVQc+R5aoWq66pjIXXaQFySyXzJMCrfyCmxLJEb8kCb
	X+lsobkWJ+EzpJFycdQexoUQg0A7oUKlT9ybo87/gy20YeBlJGp//r4zlRIf6gQk
	mXKxksl6Sr44PYqcoq4mM7m09X1G6a74XyLBFgLS4YmOeYFzm/FBvHNcCO9hW6AA
	I77CEA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fh12p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 03:46:42 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040c6e0ceso38698245ad.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 19:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701602; x=1797306402; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
        b=ZD+jn12iUpTDVsfNvdR9zlWPtGcym0avuUksYMgrE46Hyq7yH7+YwaEAyC1fMd7nxd
         I4NWdBafV2i3xdjItLTOwFPSRHcQYGgZljbRhqWE9J9/CZV7P5Tfie432N2Z7e8ywAoh
         wApznVBg/5VYOazG718uWdr17kzJYvqfkTGE/ofypB5dVAzxwcXMUhqEjseGcKmPvalR
         p9HwYMuc0VWldujVKCR65M3SioOlUlZ+FkQMNOWwMRJOJjP68H1PFxArmWjJg7AwxsTc
         ZYTscIr7psn8UgKV5hPQg6U40nxyC3SWgyF1g1par2iS38SPu6s3ffmLyQeJIA+2sKU/
         i5BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701602; x=1797306402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
        b=KJQGEoUfpqUGcv8F4JUkIopiI8AJw1HAZTq4AvOMf8QkkISQ+mxTyPht5ntN6r0ais
         cg5d3rOhhetwNMugqAMSQJChKOGa2yjTNB86aDvfUIugzm997mcXUR5qAe5VDm5eaO1k
         i29AimYfYzTlfuRZ4V2xWTfh52AQqRW5A6SiEyeJjTGiXfOMw8Xcw2wwAI16YtT/9Pym
         x+seryIj8NDnpu6ClmfoICmzJ+MxiFYasdN/PVZbfLBeBBE//KlWHFfhfo8sqmDgLSK+
         aNs8WVkkFFciGd+ap3GiXrCNuvDRYjmdwS2SiEUqJ2dbRhsMdyWKhzXcjaKWkbXS/5S0
         kzkw==
X-Forwarded-Encrypted: i=1; AL+hErEGnhpy845qOfgwzS0kBIFNLMPGy8m8lfjIXtame4VYy/Kzk/3wI+eWBPd6d6zFn6CYrFf2ovSobXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqjhQfwQmpwaUo48reQm70IGzbc+jo/ph4mf70QofYMlKci38t
	IIk+NhMcTPbki2UpY0DJChUO9dv9PJJnIB0VoOJj2Jz96Z7Py9gX51g+g1BBt5R7iMjP1aVcgH6
	2qBcqtHG2wpZjUOeyqeDsr8411vvnkF69NriSxky2LqnRbpE603q8/L+ut+IFdLI=
X-Gm-Gg: AZFdTZcs8Ylhm5mk1rqWNE7bzVmeuUolwCsrmIUElVRQUwBoN3kbkhUkq6ktcnV2SxT
	ZEy7qhevKmuwKcw4TAhQijzSdBuAR+p/pMP7pi3P8CdtEPXcOoF3IaihXfYtLsC0b/1ndGnTVm7
	qloqmfFz5N7nNYauSOGvjX9WrThIm/aPY8Bbwc4IbT4eub68FiIT2OJ6cJKx0drd+MS8HsZTrtr
	PlUsKbnDCObhnNoDdXOIf87q5yRQnUk5VLzUI7bM29URvBmycmCHrBb3E5IjDNi8gUAGOHrqPfY
	F4OVVtodKAFz5JCwne0uoynXe669ijRwvCSWgMyWwwjAhQ4VU4kmGihIKDtS7j8j27guarN6fRD
	LoYAyHwvOBm5PyGT24qAlzynkWWCsGfLHoFn6TNg6lVyfjWQ7jAbG8qW51KQJnaDQa8DXuOrng3
	xdbigR
X-Received: by 2002:a17:902:e84b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f1ba16c1b4mr143592775ad.20.1796701601938;
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
X-Received: by 2002:a17:902:e84b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f1ba16c1b4mr143592535ad.20.1796701601485;
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:55 +0530
Subject: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: ZU7270272033hoZQY7IbNYjp3ekLZBYa
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b177da2 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zroWNzDgHOBiqxzc7EQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX6GzQFD02L7yp
 0CZriyGAXRkyQaBDJA1MQkJvMS2YfyvXZQXZZ9rK4q3qqo9cVdIhXRW8KQ50DZpVwJW1jd8xAsG
 uz8LaAqyr0cMjEVpsuw5ucGuJW3Nj8Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX4lgTGiheieDF
 fYaqYUjNNHemFpR4xudMVNXdeBvQZNyqOo1G563YCg1fM2R4QeXoYVgFeaIAYCSvf6R7jMl/4xq
 sjZ16o3ee9dEsIVen/ZU1UySheKtyr1uaWDZFFxWfRY2OHeY/jqjaY6uyddQgvuz3V6IJVYBX9B
 qB3l5wPUx3KyvyrVgPRaXo5IQ+1VGkFIDosvgvQR/XbZtP4TSBEmemaSD9otmKHFAc3z/Y7x8OC
 n4vuMxxR3m93ShQnD65oYS6I8qz859ca3PtK2qyv3Ce1HtPuOF0+3DdNvrC739A13umIOz3FMBD
 t4zhicHH11OcmfWTD7yUr4TK/36YJ3Fi+avCQSlAb3U2vdYkXVCal3bzYWWyvdWMFouS4f0bvaQ
 UXJP8dYJXcZ/AE164476ONlJfF42jxuKSWejMWLgEuO6GFcn/PMII7v4cQBWIQWngS6ScwHwMV9
 DRLanCY71pUKXCAKwLg==
X-Proofpoint-ORIG-GUID: ZU7270272033hoZQY7IbNYjp3ekLZBYa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
the requirement in USB host mode and PCIe non-D3 cold usecases.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-shikra.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-shikra.c b/drivers/clk/qcom/gcc-shikra.c
index 5f717b0c9c3957cf6a1f3affdd0291c868fd02ad..4a58dd107b60402bf25e2a6057e13e66c1659d15 100644
--- a/drivers/clk/qcom/gcc-shikra.c
+++ b/drivers/clk/qcom/gcc-shikra.c
@@ -4056,6 +4056,7 @@ static struct gdsc gcc_pcie_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "gcc_pcie_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -4068,6 +4069,7 @@ static struct gdsc gcc_usb20_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "gcc_usb20_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -4080,6 +4082,7 @@ static struct gdsc gcc_usb30_prim_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "gcc_usb30_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

-- 
2.56.1

