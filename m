Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892331;
	b=wDEenqg70w0ctYDzUezAe/IY2+vUn4J+H9WNmlqPyiHQQAzg8sdXm0QSRehMhXvl48lO
	 kI/7I9UAfNeAZ9AcRVBd097MjH228I9AbEPHlgY5ZOedd9UWpWiu9tDhJ9hv+2yco2rN/
	 VBx3Shs3RFMBucxoEElZoaMkv4WUqd6dMv5JSHcc4dy4Dz4wsh8JoWmMgk290R+G/JZDX
	 0CU+KJovb2mZmiZe9sbpEYMe4R1Sph646z8ENkATjanzgMs58lOZEySVfvLXRjLZ+2F/6
	 1qtMgnovs1fOhLIoSxA8f6drceAJVSlAYEeosTTZvktIBtEZJH4/n1v9BE7tA65vGIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=;
	b=b1+ZZkdu/AEIQJKWbruFLc7+N5WM0W9cHeT4HCA8BBwj0dRZxkzT06ddalQ1N2xBVTmA
	 YyWpp2hwUuesKik60ow+Yv1c2clTwaDckgWSg+d+nUuMZTlIhwx5V5YmF7DJEnO5htg0S
	 WQrvrh873b/NjkKZysjKZmF1DiJZhhaJn4TuI+MyYdxibV6yBi1U8TZDjrKFY7SkOhhYH
	 Kcvao9jgg2jda5aAIiF0xY1mRV2qnobsJZWdOMHTbJabueKEp1rnPdxmk22wzNxfckoON
	 S7bAVT5l8UUXqsQzVAQr0flSYUUxgFM8hALTmqDH8twgjgaDQNeM8OoWShW18wdbOvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdehPfBq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alAqriZE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27DD606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E27DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdehPfBq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alAqriZE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SHWF3900732
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=; b=QdehPfBqfV1Xp8xq
	kNjBNF9rnCMym0xMPiYNCTDAqGjf1SaSttXDtA1DEnDG8+Nrg5P/sAMSmSnO8Aqt
	Y3a89Q+aarFnAkPyqSpDz25f4UaEH5Z/yolJ1ViQKETjT1t1/MeDzhM2uaBAeRB2
	Fx9Z8fnLJ7ucr95o4livL3RqmNhM2iSqQcrZogGnOV/2BLjYdJj9NpkRY45CZNvo
	O6FEZ9qcIc9Dro118aiE/OHrg8tQc7DUQnaQNYst6OZlCOyoybKo26RivhcXsLvM
	35XU5PmN/3akiWbrbaLMZXAq4XG+gE02ZHe9bLoEAx9jwrqkPWwgV06EFQAUJ32I
	rIbyrg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjg94r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:45:29 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53635fe2335so4002241cf.3
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 00:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892329; x=1797497129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=;
        b=alAqriZE8xn+SzB5hCdGvkcRAndiITsh4DF9uU3kOWeVy1WXSud1sVTr73moZN+9iX
         klAKq10duRcTUMCz6LVXSSQp4G1o5zze0TJumOrVxOD/8gOdgx48zd9BxIOvK2Ng26yY
         rWrKsw7hjEnJuYRDHgSnuE2QbNtes37vyXRFzc1PKsYBy/yZu8P3nf1L1H0FIj6PavOx
         G7/7qmVEZFP6f5Rpa56TLDtt67JJknq11t9IC41E6x6WId/AbOdd0s0wVME98LHKPWrz
         DHv4n8Wp92fcHJVKbpiN8NIsTgDtdf7mWEAweXMLdSY2TC+wtrhzRRHMAp48wJ7AIma6
         e/mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892329; x=1797497129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=;
        b=V1zb2PUqrP1iekDOs2BTofqdpzKwfkvxGkfCC/GaE6VoLocxatUs4CtGM2eY1R2/PG
         W4moVLbXh4dpace5q1jL9UVl8ClAoVVx1OWFq6mGG9Wg4mURqWewCVMcb+am667n6MVF
         NOxzH/BQbsKk4BPlaV2yVvN2K11xp16/dZyI+qnUwfckiknd5QmNiKQB/gDKZawOyX6L
         XSS5I3KuzRfklS+sp3GiLdSPr7efsjHuMuE6lMrwhBD/KySv/Op2g62+XyqVashCujTP
         NfCIYHvuZ5nWR55ChGzaiabeHRku0eP7XcZDTiLRE5hdpIVAn2+C1K7Lltq4PLKJ9A+g
         IIrw==
X-Forwarded-Encrypted: i=1; AL+hErEOyMGbWr+9HXHRTJCx0OYJ94nC4ZTc1N5lBTUMYnWLe1btzxsjuKOChIVe8uypqVMk8VvoJRoEuK0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Mv0OytuelOU9OW8GOvdXD7ydBvHuatQYzWN1QRJuXFa9EtGDJ
	7k8SprUXXETXbtif54YV7JPkIbHF/clVqwEeSGcH0x3Z/p3p/K1i9FzSbqS1KB2xD0N0WlACkrX
	7sSiWsgtLqOoGVtkZuoKHH1Kw1TLQK76PiWw9Ts1Py9bKwnR5yqySwre94tDENam8SW5xII8=
X-Gm-Gg: AZFdTZf4UFW8iRd+NBfb0+MLPfzTR8CavruCHecbJ/zb9I+Ge2EssDRfVSPLB3o9dmO
	OPJGgqdbgrRkrqW2Tb5qSTFp1yuNmldesmv16bXKLIhV4aJAPUXovOrA9JH8ESYA4zDCRogRZ+E
	SDWUHK+mHNIggiNHbtkmnUnJi9oNeNpA3ggrqwDwyo2spYs/963amLy4u8uVP2IXrwoRKTBE/66
	5VE4KLf5YqX+wZFYFkx7nb0kMqmjkI5NBdkV7KUD/bEjAo2AYk49iXaDEsTqYv4bVT0QOetnWNn
	yJ/NegivNINlHo/YSSnXM7Ix52/ToUiqQMZGPusnkBCoBAJoqjUySFm+FhTFjivYs07f3hrms5J
	dahLYQRbumg15T6ybpWvEzkxBj4EFzAc5Bob9EYOKZ2E3r2gDqplO8jzQe3bAdDLAkqj1b80=
X-Received: by 2002:a05:622a:aa0a:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e84fbcb0cmr68527611cf.2.1796892329084;
        Thu, 10 Dec 2026 00:45:29 -0800 (PST)
X-Received: by 2002:a05:622a:aa0a:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e84fbcb0cmr68527281cf.2.1796892328576;
        Thu, 10 Dec 2026 00:45:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51ed2sm162610466b.60.2026.12.10.00.45.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:45:27 -0800 (PST)
Message-ID: <00ae4b48-28d3-48f2-ac5e-d41391e80ad6@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:45:25 +0100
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
Subject: Re: [PATCH] dt-bindings: usb: cypress,cypd4226: Allow pinctrl
 properties
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>,
        linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        kernel test robot <lkp@intel.com>
References: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: O_uqb34UB30llLB6dtOxL0MnukDFGtkO
X-Proofpoint-ORIG-GUID: O_uqb34UB30llLB6dtOxL0MnukDFGtkO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX52yB1yyLlBau
 1eg5IHMp4FNhzUf67kNyAOKYz39HK05Z6FBeOoWoURadcG9hOThzXLWn2S94uvzZUOpzxeyJ5Qd
 KkOC8G+Izc+5yBd6yOPO3f7lM67YGvs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX4MpSh+/hwkQW
 mpC9COwl+OmWZU2hD1em98v7js9Qgcew5ZppsioGUZbBl3hZOVtzxjNy0zz1HaybZGX/sPCZY8S
 8KBfT3TJ1ZgtHvn4jEqEJo8Ibo6fTr0rHgIDOgQo7UZr26HaOhhsJvpfb98E7fgQUgtPFDv2iK6
 +fjsJ27tGzcuvFRs9fB1JutoMWNWDLlUoVeNJ2sSzWAEGuOFJsayCHOKcfTfdVwJSluS9wY6EEP
 eTSfVw6EpA1h/ukAEaFWSff4MaMt+fFfMMiTSEKV2YVqc3Bas6oamKHjB/VH0Ni2SM61f21rSZZ
 3Ju9mQ/ec2CXxezSoqwOgJ012Szz021ADhOGoDSgIONIwoLmERQxnm/3MK/Zm3aOET3a6q7Kzt4
 N2nCPohOyQAWC59eM/HS6b+xv8lBrkxL7/ssPacd83ZgLg+Eo/EeE0NYDOqGle3urMnkuzfkvqp
 MPsxsWO8fJiGwwF0bHw==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a66a9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=Lni4-G4XbGvgDQ5KZmoA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100034

On 12/9/26 7:31 PM, Bjorn Andersson wrote:
> The CYPD4226 binding forbids pinctrl properties, causing dtbs_check
> to report "False schema does not allow" for the Arduino Monza
> controller node. That node uses its default pinctrl state to
> configure the host interrupt GPIO.
> 
> Drop the CYPD4226-specific prohibitions and the explicit pinctrl
> declarations. Let the generic pinctrl consumer schema validate these
> properties for all three compatibles.
> 
> Fixes: a11d61551ae9 ("dt-bindings: usb: cypress,cypd4226: Add cypd6129/cypd6229 support")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/202610151448.T0qpz4x8-lkp@intel.com/
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
