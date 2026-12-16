Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421138;
	b=hzWjOKGtOlLfXXFMkjWR4qfgWuPFHbsHu1QigzN0aztlU9Ity1OkMRabSOoxU//NuT8c
	 qeVbw5E94sXp1FbDGxRMyTfmzf0fttvYhSxJUYC2qLebHUUfwSYb9U8d4kzw2zO18w8Q3
	 0GVQTeypG4pWgKT500upSHGEVMqsUbbekmrqc740AwA0Jf3AK8qkp4poXEXT4bYHEnNxc
	 lzP1jEwJovNLGt+7hmVx1AM5hTq72c2HjewEm3rb9IfZGCmkAEUAtCPjzxIqfISJHSF+r
	 8qHOqw1O9dukXTXib9UHB5xxEMZXcFxzgwngNf8H76hxhbdLIENFwb4QlIYBkUJB5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
	b=VK/E85z4YC8V3d1JLexzNh7vuDX2vSUKvfqlz+XrJTJMbeuh3YEXjW8OM0oow5OELcno
	 O6HPbaMFtzRHCk8zE4O42piYY5wp3AoVXU5zx6zgk3k1mWsSX14MEXb3inpF5n926Rt4K
	 h3WL1Pl8FFBJnpMtkjjDGGWUcHq/T+MEiFJ/t00d1cz3jOed4yAPGiqRSm8/6ejWaHhnV
	 Um1+tUdx2dITXTj4ZNOP6zKmR3gloZWPh+H9Ieiq5fE+mFJBynIFu+Hxzo47NhbNygY/X
	 qNf/HO2fh1tCE3TAzFWySUIxrd7Plb42OqTex6lc6sduQ+PoNqt9ZFFPPKLu2t9aZwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MFdoJak6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4465A606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 11:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4465A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MFdoJak6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbE942331011
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 11:38:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rCHI1iQnAnft+j3WCql4QxZC
	6f8WLapSskjeW29MzAA=; b=FyLYWfS6gdEzTnhdLQF79vtN6qQO6UoFzn/Ut+2c
	TIKdFaEUdvia+FJ2jzq1eN5o5lkWcVRDkJN20Z324oWQu8aVjkbbcfDgNziwqIrb
	Lvq1OjPG/wXoICwRmR8l3FLne9QB4OjQLQbwspO4uCzP8YVOKKBlSnI+YHhBpDeL
	K+Evo9lbqKDC6WcTNqLymvW9LrSY2QoGwAdnwpjKK6QBfIjWO2Yti4neKeZMxoZ/
	yKvr7oeFOea23gj8kBpohNDweEtsdjrUfiJtsX+gtbfu+i+/QqyiEcQalTPWT7h2
	x5R1H7NzGfnTYX0/4FAE0bKAqjjW/hXOVsyyGBzUrWj/Qg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53jue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 11:38:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7d3639f5so323687785a.0
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 03:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421136; x=1798025936; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=MFdoJak6qqEddNFvyAXUKAgevfJnYCw8ZpiuF0Uy9BncalLzSUhMRqTB7yA10kfl8q
         eFQd5nBQ6KQnxWd1hxLMXcsaJCfz0EIKSeOWr7ha4G5Dz+H/8DFpzNGnBQY0OrkesGwd
         zXiidIl6LHXQnVatnzLqn+27RgFgUypToPin0SldUWbHiO1q532wv3bFtSxKMMdCsolA
         7kjoMmhtsKY8OEJoKfuzs22euclG3zWN0YfstkfijSHcHT3qXM+AbnPk8HHoVGi90TWN
         nXtR3wMTYdQyY8Fc+Mfc21b24EkvNxWvWRsQCR87SuC60P5qB8J9f99cR2XAFNlY7fhO
         FbSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421136; x=1798025936;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=V98Jb+SgT8nAAmK8BZLXd859tQO80y+22cJD7yBrYLpJ1hIqr0BziemYYnmj3gNiSf
         oMMIKIgBi9MRpXwyq+mdXiOg1r0CpSr9D+fUWzfjc7e7+d/vNQ9/BGOmCquZEerlzD6e
         bITxJe5d62PbUIqtBVwwvD6tm2UE1ug8uXxbr8wbeAN15X1IIydE8uPlpICff64/+Wir
         aPukXNhQ85VphyGyEpcr79oNcI7138J30DJ8NggnOJ57z9XT+GXwecKOX6fONFHBDivo
         D2IgABX232HDer7ra2giZJCft4OYtKD8ZqDV+MEhyW3dXmO1r1ZbJCjp5u1CvqYyV2CQ
         6/Mw==
X-Forwarded-Encrypted: i=1; AL+hErFKdPXJ3x4aaK1ohlAj1esQ4ZWfSaSosVXAYDvLJW7Wf3h6120JaLfRY9zqIumpbuBe540qs1y9Yu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVZfcFv4E615GaidrjocfX8zQswno88sZc6dUFxltLAOS/fFhX
	VV9axSCaZu1mgxo4pSDd51YVnU81QpRoBXDq/2Thu4zgl/Ua66WC8PkZNumz5g+n9L8+QK5keIj
	Cq2ssuj+x4PzJFiTaztK0qX3au5xQAe7kTFLHGrIvbW1JERR9UAbFy7G9n5f9am0=
X-Gm-Gg: AZFdTZcBA82s6a9DHhwep4MsqYjG/OO8njoJP8ZyNYd4GtPbRFvv4n6zK6KbFz8N87N
	VY0UvKfXq6LaPkdSulNFtIKJ0k9p4cJTV8jRoJHUNX/yXlKdMl28MMmArC/t8wRtgZWjOmeTZ3t
	VFdHeLY9GTdp7r3YL6r4k0ua7UK9qVagsFsDI8JuXIzRIKHjKReY5TS1oWkSv/182WLTACbXXhd
	91Po9Us/xD4QlltgjtuDxDxyOO9n5Ql9pLZyoasUyPSJzYUbTcNdoWz5lsi4Ngtia4wL6wCEO9v
	c2R+OhJk6D5xTICSIYn+edXqUkVU5cMMk/+JizL4xgljyILfUW8zHpZuyjHLEtFYHSdixkxRBji
	0kDy9yKaM6gHVzMrpLWJfeliPQT2FN1LDv5QR2M+zxh26/jIgM5aHxbgdmcOHGbK3xnGjePkmuU
	s=
X-Received: by 2002:a05:622a:1aa3:b0:560:3e17:2d41 with SMTP id d75a77b69052e-5603fd75f88mr27300501cf.7.1797420635681;
        Wed, 16 Dec 2026 03:30:35 -0800 (PST)
X-Received: by 2002:a05:622a:1aa3:b0:560:3e17:2d41 with SMTP id d75a77b69052e-5603fd75f88mr27299821cf.7.1797420635041;
        Wed, 16 Dec 2026 03:30:35 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm5286958f8f.56.2026.12.16.03.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:30:34 -0800 (PST)
Date: Wed, 16 Dec 2026 13:30:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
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
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
Subject: Re: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power domain
Message-ID: <grruv3l7hacrkc67eqw5d72g6yveh4vcuxmvxmdrlyhvxmcfmx@rso5tp3sbtdf>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
X-Proofpoint-GUID: 3aKeEN6qx6wppQBKdO2exhPVCgLRBjkI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX1hIQslGMkJCg
 YjHKeB9MofEsFqJGaYnnJ9PfpwzNQT1eiYo0MIN/OUJuYvdD6Cwse8O8YQm+GhiYke4hIgAJiXj
 /i/ikNutj4fiZvW8q2iRXJy0JCEY2EU=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b227851 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=xILP1kl06CNe8KIXFOYA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX+ueMgc6KMooa
 JYYV35jPZLeUt2jZssHCEajTaIk+TJpC4fot3BmBiUml+ZVHmXok++9IWedWWqGAIbu6qh5cmBm
 bvqo5sEmrhCivofaF+ahGTP9ju4ggjPFcLgEiCVNV/8KRWzdDkij2NJ4L+42mpcAB7IXBHgvbDa
 AhaLYXDLANTRxwe04rFR9J985ACL/XnVFPbCTfnV7HBprauPbP1Np0VIDQM24YtzuvMdc+kaYNI
 45L5qG9+WTN83LkwDe7OA8v7RLsF3iDdVprnv5AeXwzy3uyoE9ZXIsh5wAGNnCnFL05NO80EDFQ
 PW+awJmBrAnUEYMMYOw2nxZ92Wth7F3bb/yPY1Ly3q5/8Gl1oD3rz9UJaleiTQ9rBZMheRtfDLo
 y3rkBftRR5wJHlsFDP5nZ+X3EY+qZIQXeflrA8jTP7mgNOewIRBv05fU8t31IJb1sTU1Dtbz7/+
 wD+7k3e+dc/QcfCyTLA==
X-Proofpoint-ORIG-GUID: 3aKeEN6qx6wppQBKdO2exhPVCgLRBjkI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 26-12-15 20:51:40, Dmitry Baryshkov wrote:
> The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
> requires the CX corner at nominal or above while operating. Set
> use_rpm so the common probe attaches the power domain described on
> the clock controller node and the GDSCs register as its subdomains,
> letting the genpd core propagate consumer performance-state votes up
> to CX.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
