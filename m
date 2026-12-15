Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338088;
	b=F2brinvyAAZ/G7UC9dqn4F4QPfRjc037olLIaawtbrfb460+/dBWG6utvChpgiJEADM4
	 G8F8BGHeeX24Xt/T53+HfH4XnT4lgDscNDL2VqBYzCxQIAYK58bIIkgJeq520ZManWYaH
	 PxpU6jMBlMcvr8lHAEs32a/lEEpyUHcZakNUSDV1CKajQfkKSDbIvcgb0rT6RPXTMfvKE
	 uDajHjLCyO66mR1clMx/kxYjJxn+O0JecYu9mCEXvGlyGIuUGw6WwdmMTy7bv6pFiEORk
	 AmJ0sMpRThPf6yd9IGCrWfIGCPehZl7RM+1RILQ95cL9PeOJgvz8LHF2K+88sDniZ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
	b=i48aL8YEBwyeKnYbO2MkNe/9JdYpOTTH51lTi//0o2DEgX2dInhWbDbN2GdNUquGoy3t
	 xEFAsC0uXmb7ZvjBSl2EyYH/AXSEF/KXXtr/1u0aKtiXrwu2hqhd9m61xdW/YWc+lE3R7
	 mozdWUIuAhsRQKLPXwQbXkJ71QxqhKFvcWe4e1bAjwNq34Pqa7kSDD9b2zlBcimXuUrgT
	 2D1UWJGP1LuIm9j94a+2jgcEI9UKdr5QRsgFokzDwU+Iy09tgDOrGL5erIfigXuElo0k/
	 VdjfRuPhksCQzcdmUC3SmN2/C2HHgcuLNBoNme4EJJ1Hjfdg6+sxem50PIHmIvXbbvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXWt0IjF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1528606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1528606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXWt0IjF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9HmpS726367
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=T1L42+60CxLy2+dXjz5TriTK
	MXs7H2WRi2rd2Dz69Hs=; b=Y+BaP+Qu0U9wOQEA3FCB06+hrx2TEMDpE0EZ0L3n
	AJylomz/bisp7RMJl47sQBoUUVNaOOJRviiwysdFWQiShoYORTW2RGeXIyKQTYmt
	WSDJn221ZufMnTa70vjXk4Stu2DZ+TsMJp18x6F0dZo83nU1BebYgNlXoy/VflV1
	W/ikzNFFbmROtGxVJEH7Nr1sLYfPgjvmfRNn3wq12T9bZTkTwFHzpKP81FVkevK2
	p+ex6mfoyKvRdWA6Zmu1MDGrJimRQh4VAk8Rm6FvUw/05E6t6fzTZfcJr4Gm22ud
	nM4HJDMXRKcqgYjzu/JO4KWkxj9rKObtwDiSdPEIBlxvcA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtsey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:34:46 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e6eed6e76so17801171cf.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 04:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338086; x=1797942886; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=aXWt0IjF+1CTOcsLnqAxcfW1smrcwC3/cP5y/CKHiBg99r4I4jFYMkAo6fxVVemooO
         sni1sCs8bor7M8g21kC2j8dTnbApxwplsWttEYZpSWVSw0ZyQonW1GuYipOyCrpT2p4G
         xlpeAlg4/xXcX9d6Ud7q7xA5UpdbNGtqf36WJOCrUSDW6+6a0aCu9aP0trzVW4G/aLwY
         JVtQh/CZxQj8s5jliBO/eDhFoOYTie3uFVUCPCZ3nfjqJkimY6Cxg2vDZ639SAdhnZZz
         XIQuNoY1kKUSv9YmRW01YJvVblg1CJtr7V1zSPMhiD7xgcq7EnaVAbJqxPeNpjBbwX55
         dStg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338086; x=1797942886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=JjsfgvyUIJIIT8rFcnzNJSfglnPxdTcq3NwcBtOb0s1/KQk8r7Vv1c2KYeDhEQe/lv
         586n2mF/5IZNLROGrXG618CHbv54/5OwQP9GwIAHfKVaGWvNJe8975CrkwH5jp/2fgXt
         Um2gsKqksrQmu2aDXd5JHovCcf7TDih5886210miNrC7gZ5ARSV6GWUq1xKSdqFlBiK8
         MZD5HvG7a5jTsJ+QnuqOfXP1QYqXxOYyClhDouCsbnQIUzhwvNwFOhRr/tQUxx+wNopH
         U8+CuAswOhLzsoLL9F6MUOgV1ceE/eahM+twth6AiWIq8yqPV6dSJD2Ib5Y8DdKP+Uxy
         SmLw==
X-Forwarded-Encrypted: i=1; AL+hErE5vxV7mbOVyz1PVefNTR6Q969X79Rfephjh8FqZ/EsVOFGinfrjIVw6ZK5fmoB/VxeyX+gVC4Fowg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2U8KH2yywqqZYcTkvdu++pcY7y8oLeXVI58+DPjAItEdd0ntj
	EnfWiFLaM29YQTNpNRy3dnkLn671rC5DDGzB1kRMo+iKR1oUJ22ttvIsTf15tFaN1/70NjXGwuD
	wdUV+h5mTvPiqqmGQ+Z8dFWe6e5cyfQIW2WCiP0u+FVPgVLuPvGPZXK1WqoZW4ds=
X-Gm-Gg: AZFdTZcjamW+JsV6IYFzgaB47H2T7ViXX0gqUgQ2wyOnFK1GZv0gJ3jncDP/CoVLVJT
	Sth2hzYGRdmYualRAK/kOavIs5isGWe92h4+4pt0WlRcMo3uJjP8YYvKoIGTKRuLMMQ71xwA5Mm
	Uur2W6IkW9toAjneZ9u/YG9c6KrnMS2af93gruerM4nySHLyplB6hYz2Yqc9jgi1b8i5TRnTA03
	xxuY9wQEzIVoAL0QwXRwfPkFCyoy56LD21e0i2mSxPC0K9B8mmVtoHRnThmHq9sCkdLcTJMNVtd
	jfUIGlnw7ct52fIm9y3sSXMT1pMJa09GdVT+fVLfgSgk/RT1+dOKGhd6UOnhYuJZAwvV1AttbCN
	CztSF/wvuU+ZJo8BtZBC1ozDnrg/Hcy0ICifAwGwxoy7c6u+PB/8c3+Dz9bynrDRd3rNOuMtuog
	==
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37627151cf.54.1797338085994;
        Tue, 15 Dec 2026 04:34:45 -0800 (PST)
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37626581cf.54.1797338085400;
        Tue, 15 Dec 2026 04:34:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm72987875e9.3.2026.12.15.04.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:34:44 -0800 (PST)
Date: Tue, 15 Dec 2026 14:34:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Message-ID: <wo4scdztuqmsdrfuiwjkosyxo7jz3pzzg3bkpbt2nqf7f3gemb@kvf7mstd2gkc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX6s0KqmzHWUxI
 sf0ConTIuD3C7VYJPPq/9Xu46z9tPgb0eeYLjrB1KtVc6bD5lUk0pSOj+p4N9FSUVOFIwVZtEdU
 4e9GYnTOfnthuAaK7Kjy36yMzRzVTQFGkSPjmZYt/6daArY2NIskGa3TCczyaEz6BANE/IQ2Z5H
 SdxBSkqFtJLj0F2GZ+qc8cvJp1LM+/vVRUFVsf0egkJxPYurI7iXzMaJG0ExdpraZUpa/wbDoMj
 bDhzh/0B9kgMhlqn9ajMOVd+xeaiG//NaK8MtS4bPnxZsXm+3sfkdRcRyAZV5ozU5gig1boeYpJ
 D8xUM4VkMk7GT87HMcoFnpTPet6XhgpdiUmlDmzXypJSiRM5AZ+3Yo6LZfgS95XxKZNT3khTjja
 QE1J4imj4uZV8FtDuvpt3/Q6EdaNuSBQTFJGDv8LEGTIszSR+l1CmBrtnbNtKG8AVWN41LZpmrz
 LZgHiJHU9iwiERkzfBA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2133e6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: PJSp8GUu4DyqBmQfd-1AiALL21areY0X
X-Proofpoint-GUID: PJSp8GUu4DyqBmQfd-1AiALL21areY0X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXzza+EYB0D47N
 K83w66LxQUCUNToJyl1o9SXvFPgabc5jb531U9NAMSPepoXdu2RPzYDz7djSg8nY/5F1Y6piR/P
 YLsEh8utR48sGXFn5k6Rk3ZIgkqH+eo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:49, Stanislav Aleksandrov wrote:
> Add the device tree for the Qualcomm Halliday SoC
> (SXR2250P / Snapdragon XR2+ Gen 2).
> 
> It describes the CPUs with their idle states, cpufreq and OPP tables,
> the GIC and the PDC, the timers, SCM, SMEM, RPMh with its clocks, power
> domains and interconnects, TLMM, GCC, SPMI, the apps SMMU, USB, UFS
> with ICE, TSENS with the thermal zones and the PMU.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
