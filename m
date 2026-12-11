Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993940;
	b=xcrIDx6vGRldH7HnnmCu+k3TsigaQNEQ/Disp/T3BhcSNIUvsteTpInzamBh3QAwIcUB
	 bzr802O2FQ5rJRplEmbcXr/PahqCNkuk+U96L82gPP9aTicwdTknz1SLaijkxtlPuUG1W
	 7MYo3fsnoil8nPPT13zcvxwLR4OWPeEVJokJekZrKXfSWYiwA1hFzULzZzHe56Z44ed/P
	 qNlFCL4j9Mi+R2lQ7upGp6kLIbXseGMnM5bh3f3BzUGUq8L7YczjPx7/t1hUPGhEWF7PU
	 yv77zlac6DzgzahsQjmIXY99oa7JCrbmYgN6irUCP7h3VS69hV3R5r3k1+MHlTjrplA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
	b=cX/DPi/DKEsvFEE8HydJfhERH3AvcVJw9goZN+MoFzcIfVb37eezaYPVDX4iIizLDYQG
	 lyl+mx/Ql6ooZ1cEUnS7ubReu6Edha0wly2vu3K+wEV84r6U0oE2eMrv6V9Xrk84FbRo6
	 Q62pKRqQIP1tgAKgp8CLT0QGfs9eyMoHUTG6AoqecgBxhN0hUMP8+sBvl7n8JnEAd/mdo
	 8sFiFtC1G+V43RIy88NwUiPcbCszYJOX1m3Dtvm5rRwK3ltkZTuescSLW2TDDet8Z2ycV
	 l9oHu46Vj9dFOhePCGJXWMVU0Q+wbWJtDs+Y6uu5xc7+4ttYkHlI2jyEruz8hZA4Gog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm7wFTvp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bd3ECXOy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDA6606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm7wFTvp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bd3ECXOy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p54n1483855
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:58:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=; b=Tm7wFTvpGpBben8q
	bNfzRDQ+4+9K2WCsLWHBUxUj5gT8C4bmTOffBKsAA6EKU5+HAWaPD9WSseS3uCF8
	pOdWVLmVHF5LiZgs8xERUKlCAdQ5WB4t6BMLQt6b699eJ6M7DKr+r4O1INxlRkbp
	Gng03dyUNQiMKDyMd/qg95/hXsvYOQN8RPDqtciNC9f71KUvCZD1x2s5albxfaIt
	ds17HHQd7S8yT3kdIE7eaMGGxDyvAlz08ZiWjalaXqdWh2tH99jjXLQShUNsd8wY
	Jl85rd+mhsuwuXtc4lFJ29HakO2OCv+VTA1KYffJNvEu0ygC2gNCEoyfePATXnOg
	nY9+Gw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhbcj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:58:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so3367921cf.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 04:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993937; x=1797598737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
        b=bd3ECXOyXFPl/KFdCaAXRYdp+IghrC/s/4yxnnVCC6/TYC/2FK8sFxklsZQKgslUdh
         baOwlFVUvbTBmPariM1AMotLhm0R5752P09olttPsO3CgqAp8uwSd0zM3sZ3H9MegvcM
         MI+8aAslyz6acIOJNagcVNZ3VJ++9ltPdDjPUEjX3x/FiAOAClExLLr79Org0TUOqPf+
         jHKiPhm6+sZOIR5V3jx7bJwX939+SKUgy9pFY8gpKV17BwhszsgtdOM9kM+cCJcZIAff
         3P0/Xvf3yQxAeMP1pRmOlfnzKek4jsKIyux5D/I4vFuwHCst2bDfwgz1hSYlFeEPLwyX
         nOEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993937; x=1797598737;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
        b=TKP05WIL7oi9sL2N18eSU7zFUyDSLKFpyNN9UsJM34KWt6yUE1UzlDqyC5bWnito8W
         EPDlBJPhfBaSUzBie2EfYtMFmxkInw3+YbeYBZxpClA9Jn124vEJKYUdCFoHXaebhTD+
         1RNs/gcqSOGGBwCNshR3udg8uSDTUvWpwMvPRRlVfmjr7IqVdEs/CnsEqvwZi1zELllj
         OFT8SzpYey/Gg/tmvwwJCL7RDnt1afLUnuIzqAXwwlXC1h62/B9lva8gDMODE08JpnnT
         bFNibWMJYeKS4uza4j+wYLrrP7kwbFg5JDV4uelRexWI8uJu5xRywKejCt0E6pqMbIBg
         t6pg==
X-Forwarded-Encrypted: i=1; AL+hErELNDbJrt2fBwK9o6Rdf/lXLi1zZthBxcasczTrE05SQlUmD1YpJP9zWzbR+5E+XFZTiegLIcUGj8I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hUE8uJZsHRnK5JSglBtkI8i6Fw0kcw4xiETByhXQJu1lkGdKn
	+b+NY7sBUhybnAfFPdrwuHDMRXY2HPBkfGAn/3Tfl2MPvCTaEl2O0mZDkd+FgpGmmwv0cpZte7I
	PYEsHliZgFZfQBiYXbg8EYN7rxjXFn7vbNG/JobsRTa2jA2qFOs7Bk819HCLwIcQ=
X-Gm-Gg: AZFdTZcCuCxAx+kfthC96Cv5Ec1mFq3eLc2DX5miup8YAR9DGZSUzfWVyaB4sBZ+xmC
	m4f++fL3Gg7t0MG9+ZXjn8xhvIi07SVDEYf9LHgjk2aMBT3jCL9wS79Sn2xhHWn1qZzMruPcY83
	II/66ov82IbkAIukElqns4ZnUhjQKnUP0d2cFwdxfNIcDDlqjCjYaDln9zvHbqlIBWEA+8EJTCd
	Zv3XxB+TaUhQpxR3C+R6Gq8gDMJAtfVqI1qRWWK/8AsIK5sxa6aC+nytUmV2HPQadOjlg8OE26o
	AtujMP0kDX9R3SrOxx1EGL9Ag39fObmGgBKefQ+P3D2humHBuK+FV88K3ThdXrF/VY9aIHHZI5Q
	IMQ8aIhZBJMfMS7BoM1l4LewHV5zRfsCeuFk+fvgfE98GBsoRj/ggIbrdg6vZyrTtR2E2kKE=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr14878361cf.1.1796993937104;
        Fri, 11 Dec 2026 04:58:57 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr14877791cf.1.1796993936442;
        Fri, 11 Dec 2026 04:58:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bbff8csm77800266b.67.2026.12.11.04.58.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:58:55 -0800 (PST)
Message-ID: <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:58:51 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: La8EmQIHYHau4DjwBEdypLqCR6tH6dFv
X-Proofpoint-ORIG-GUID: La8EmQIHYHau4DjwBEdypLqCR6tH6dFv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5lYu6WnAurjK
 +ZHIob43PoXgH9RNaBmhH15e+B1vhfMUk698M68oq5PVaph/6N+GPw9/TrFGOhLmi2eA8MyVpfO
 TALMisIjZE+77Dow/qmvN5Z01HZDrX6I+pmorZO3A6ktkeOvoySxl2cjePBRUFPGYizj1B8dXNV
 Ncilvy0rrxMt4lrs3ueH1x4++MvVHTYhFNhoZSitLQJeJHYIrWXWzXR+eCcDBHu6gV4SVh1oGSP
 phPFaBinxBvmbEf0tG3dbfwvNQVgscaVCBatRWIEWZxT8s8Wupe3xXfCpM5Ri2r27CtTpoaac3U
 nRTV5t9coF8wr7NFLuilDLNSb6+S56UpMJ2P7GG7QBv/EHE256COmKotiyrCCAvtMCUJOntex6w
 mDSnes3kcDa3UQXzQs7279bhysD/CtrCYqvFIF4fFAy24cHO3xsmExa11qUhyl28AWg68AG9jV3
 3DWll8vTkU5fhF3og3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXy7zE6zV0V/Xu
 e3yheZYf9uuw7VOKj0Mh5J8Qpt3ikCG9ADY+V0KN8ea082BvmrP+0NuAjv5opTFUX+jltoXH/tA
 Xh4uKdse/lBX3DOWE3C+yggVPjX6wcI=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bf392 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=0_xSzOOGBmS0dUOJiU8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---

Please fix this for all affected SoCs, perhaps at once

I believe this concerns the GDSCs that are in front of any
autonomous-mode-capable QMP PHYs (which is not necessarily
separate from the associated controller GDSC on all,
particularly older platforms) - so perhaps MSM8994 and
anything newer (or 20nm and lower), it seems

It also seems like the UFS PHY has a similar low-power mode
("hibernate", perhaps the same hibern8 that the UFS driver
refers to?), although 14nm docs claim that anything that's
not msm8996 should be able to retain state just fine as they
hang off of MX..

I think the story rhymes for all PCIe PHYs that can do L1ss

I'm not sure about the tunneled ports and I think USB4 GDSCs
aren't covered by this usecase

Konrad
