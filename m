Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338150;
	b=21bJn71x7iLCFPfa6xk/2kI/6D/8gds/9eiane9Fw3KzEXY44jypWIrEdeCrYa3DML8J
	 uiEP3+Ah78CMDt9fShgx5RkI0VXYbeuD7jC+ubbO/aAfabxrn98N4yJhfPUCqYVgBQjur
	 NXpe9HYd+WTEINcoWPNxP+VelsgBVyp5NlL9Van76cgNFEc2eSQ5jFNxtkoaEezqi0xiK
	 VWRBSlHw80fPbfR3mLz59EZjBcMepY6RU0Mlk2X5Kel664iCX5Kg7+ajjRMBEUI8Y5nAO
	 38WQjhoBdp3z7NxXmoAdw6gqTYqdDAMzTjGoChG2WilL+HRsCZrnJmFaH/6m+VWPl0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
	b=pdHiNSmK71TsiSIJ6syf0ZrVv4gUZ/i7MP/9CUE0s9jnqgrXp/axdte/PnfNuveWMPr5
	 nqDo0wEDY3Sd7xAyz8hSwRonmxd5TSKibpYD9MVL4z+a3/3xBRo9CEJKxrXtyIvCf5edd
	 J0KDcFOxlgP470ST7djD/WiAyUoTcB87F+hM/zU/496Gs+3MKnp7ufa5QhMTDwhLDqnFE
	 FxIiIBCzx46vqRWNvh8oB+CTH17VgkgI0dDq1+Vc5rq9OhcTY1lMBCMSiTLIvlYbwSoap
	 RQqUmRq2mNF5KV/OnI6WU6tQY0YPMQxSVlDb+nf4EWOUOtqprBSwEtaMoo4umAnFyFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEzDVorB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03322606A324
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03322606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEzDVorB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA2X1G145010
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=69l6DqigmS05FxVgit+kjl4k
	Ze9qfeDJMhQ1Uj1GAKM=; b=Be5rt1CtA0GllWlsko9JePV8HkTrEJFutFRxb4Iv
	UUwxKC8K4eAtYL/9TkL7UzZUcngBdVQiodAg91AtnULqbVm6xRgJvX3+PTQGtNh8
	yg5xL5IoSF/9Mf5ZP5YbovRh00OZFhk4t1ql3Km2ISoxITLEl7Kka7jsfimtuI03
	teG+qcDMCeRrgiaTWrgSTLpcNthdIl260YLiAjjMVrOOFanzke8jfyVblwREo0S2
	kS6W5JkRTO7zZs7xrL63ZRHGdxD4xZ0Y93S+DmEVTMh8Qe1YKBdLUNlTdyQMRnof
	rSALzUr7118wUjsdLOHt/C7M33LVBDqK85EMk7l0AW/vlQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhxbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:35:48 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db153cacb6so296731137.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 04:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338148; x=1797942948; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=AEzDVorBMF61E/DJGXo2fDu6rBg/4NwGR72O43wYyI2/0fheRqOWW6h/w0oq6lfQyB
         hAb5A23habomfLGjspeq7Bvay6r36qnw6XNE1cLvpNPpNdZzqsPzyGEtsrl4ZOFTwmzy
         mWJ8nEo2fTL/vD19istU3W1wqGnR5A+0c4IdUdDmD41jdexu0kmejjohPCe4UGY4fgyj
         kqqfOdg6I8qsmELl72kAR4KS4+xhS2ll9Yqfw6zS7o9vulVQ+wm+YyMcJociY34nFm+P
         IifTy4TxApHdjA7J27jeM8MVIVwOGT+kTR+xKn6En+r0G4kx+otQhWHWVT2xEld8CgVW
         7JCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338148; x=1797942948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=Qm4FyIXdHLGrGElvowOIVo9n6+iFWxdaUlHJE1+rN9Ih7n21oU2QScUPUomCHORprX
         aH0sm/BfmFWpspYSZSNqYacgK5+TaFYdGKtli7SCGZrWXY1RajhhHme3n1SSHFFmnx11
         MvRvHOUp4EOdqfKHuFgY07Nar+JPWGU07RlhYcYC+tGfG6cpJcX8L6h05Wn0TWwMjML5
         svo9VG0XHq11xDEKR9Mr1Wc4Vtzs1WHLS4+unINNylshWj6uPTHymw9W2TDdA8eTaO1F
         LBvOfjSbU9aw66dq37NatbFcuIMSjWuv71kx+vj8BVxn20EMt9FVT1tMG/Ndmu4tE/TK
         S0sA==
X-Forwarded-Encrypted: i=1; AL+hErH1N4j1gjEubJCkrJWwBB7BCckm18qe4wXLNHCiwjTTPRctV5QWW0XJfjC4Wxb68XMKmcSlxOXiTWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUP4kmDR8leKefFG23c4gCc88NNhbJuuICInq7/nnCG7HhslWQ
	fW6XVKCbIeCaiE8hZ3HaNomerao16r/K+1509h3Tw5erl0F7yk9WDJ9rKSdWqsNRiadvEFubEAb
	ONWYAOXfhENXtozE6kfkoVaXqT0oCBRTZljlRUyQzz1wrWSEFWCwWAumG0FxhUwI=
X-Gm-Gg: AZFdTZe1tfUq7DCib3dHzitMdBV6T+CgUU8JjP9VQHrEx+FAAS/76N+e88JW6c87AeK
	t3jzB0023C0b3OZGQzE+ZUD0A+mC0mUaGGqP4C8P3/+IZuGLaIjC2/g1hiPr0TvutxfPauxtCXa
	HS9Ti3kNqY191+6KAlkMSSlrIlNFWTUTxwKcoeblkSw7pyMQYDFothECefm6cLj6WFr4ybuX4XV
	AExYZklKRHpIkPv45lEw9IsCI3JFCA5SW7Kd6yhdkmuktr4JIHU5dUVBQwNQ2x43ifcxrcOhToz
	JX8BIZ/U99gtyuE13OQut26Bb09jaDDdH2tdosqmKRezxvOkoXK0IYxh+XrmFL/WOMewau0OEZH
	WNEKRNexRC77vHgGe6taYxzr0ZVjqW5Jv0PeBuLxUd6db8XJvcOZMhW8oIHu2/4DKAXB9wsKEUQ
	==
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104048137.11.1797338148185;
        Tue, 15 Dec 2026 04:35:48 -0800 (PST)
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104019137.11.1797338147577;
        Tue, 15 Dec 2026 04:35:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66ccb7sm4189165f8f.58.2026.12.15.04.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:44 +0200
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
Message-ID: <msearr3ly5nobukljigwyhpfkl4umx5fwkusj3gcfd47l3skx4@kr24gczyivrc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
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
In-Reply-To: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Proofpoint-GUID: iDs9FAfT_dUSi8Z0afnu_ogohGXKZhhW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX1p7cJVQzpzk+
 d253G5WeRri+QwpJaGvkrMFuzJL0SQj73SWbbJFPMJd2ZDZsv5XS9Sg/QAl7A6AIuGcofRimjIe
 /MX77BgzGuINB00P3gMmN2PGXcVw1dZDpMY3dlDBFuBxWxjkKczqfqNIpUiFw1BbskcN9b52YA1
 elcwYou+RP/sQ4YSwknobKk6Id4Wxn0aKVAatzHnNfW0Gb5E2NLzyrrXCI0AfR/YtikQgpR5Y2+
 0RySF7SR8ju6qcyC+EGWxWDKWPbAm0e/n9RQoBNYJCBG8F5f1m3mN3/vEBeXJuPGY3kC6bF1vhp
 JZHeE5DrkcCLL4FD54FQtLyMD969Z4HUf8bGWkB4HW2s1I9BUowqTKI4df42DeoRUzubBi+2AT6
 K/kGIE3p5JIg8EpuZJpoFklNqRKXcH/XIMCJJcW8WaPsy5MoyZC9cqvvEOj0E/XP872hTQpDXlG
 zKFv49wQeUSBfAf8BZg==
X-Proofpoint-ORIG-GUID: iDs9FAfT_dUSi8Z0afnu_ogohGXKZhhW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX4+f8AICdJpm7
 KIn9s3d0Bn0a9UojXxI2QpbtdWV/8lWZFV5jf/R/F3ne5W2/CvxmJSGbs49FfyHN5MYXkw33Lay
 27eBU0tg9FGa3JcneBBxiHDg/U0oDJs=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b213424 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:48, Stanislav Aleksandrov wrote:
> Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
