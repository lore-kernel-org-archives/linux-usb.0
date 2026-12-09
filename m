Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810897;
	b=ZJYW9ynqx+wsGFyUaqEd5zi0ivFE//5YdqvzP9PI7E4EZkD2yEks83mZ9kjIURawtWGO
	 021kc7gdBSJD0UTdRDAQcJEpR+kQ5zH2CSOOjAaNQvs3jyagUGe+sb7htEwf+7nicXzhT
	 PsA3q9zXVrg6eyboNreClw3D8KAQmQl2CnFLjEZWLLuryJ7xgOhnpjhe1xeJS6aubfeKh
	 B30fXK70WTmKiFkr0Stnk0k1pT4iCxz8ojhpSJzsvZCed63+V7BYkw/KbNxGDUdEKVcgI
	 5b86xYkifoQ/k0AY5oeb19iEBoY1Y7oQ7pZHjkNXnyCZWhB956cqu5lvfeABHHOtYag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=;
	b=zndlvKIcGisi18w2YMfu3MXKQzPb3DTiM+xaFXKZxi/pAf6NirkZibEHKVOUYieOIJoK
	 4FFu23ZIsQ6N4B2jUbIP4kXT4zP9XvRDe3OokPtbvWBSU9nUy7uMCMfSYb9dOdwEh5rVM
	 AM5TQbaJY/YR1EERRJUYeyXTmCb689QC0sEyMjXMpq2SXfdp+5/TV3tCzLDGP6Yy8yItN
	 93+GF9kretvoY/Z0nVEkCmGCxjP/f+zAjJHHetyp9vVwgaUL+feYDT382ayXzQAuidT8n
	 dUSmo7YOFGGs38Llor9QPYSUGLvVD00RRpIzumAKyQI9Nv84huz09n2vd1K3rT0n9Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GwJNICF0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FaK8JMO8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D46606A335
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 10:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D46606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GwJNICF0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FaK8JMO8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ZqZe1929008
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 10:08:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=; b=GwJNICF0KPdAgthw
	fGZBirpClfhh7R7f3fykczxCs8Zntd96u21sK2AigikKy27RIX2hqRkKXEuhB79Y
	+HCcKUf3rWhh9vp0aLyOoznGUls0jeVp6xP7ncl7CfGpPMgD4UvW7nHnGx0MS9xc
	tXwX+NUubJZlDJQIZQM/QcvVtDQS5lVxG8VtQRYTXPT8DCHj1ygN5GrQey+49Fv3
	a7FU06dfIuxX4xq///mdYH0LWsMrH7itb+epr4FDLSQeO+noOrcO5tulmwKmhxkc
	2wl8Btiez/ALhI73GXg3zpVLGhTuxr9397Do283EnL6Ouag6SrzRq/gWosPCNheL
	JeLWew==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgqfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 10:08:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so1451841cf.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810896; x=1797415696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=;
        b=FaK8JMO8zmqSXCytaT2FVmkIBiLWPeap1Xl89WC27BZ5kgGyGXQpLih55ypsEgy9pK
         Anf/xJ9xQQXGP9be6ASjX7xrqjyydXheWZM7/1vpvqYpurEbfeIZBiBoxM3OmQ1RZ2Tc
         wehr9P3zldSmgCTUxdAuMoLcq8LsByLsQXk179CUEJWjJ85z6jiMLttKP/vCAHloFnL0
         xGdBzcDdDjEJanSgMMrURi9ToVTFUJoL9ypkbbSbiaZh8rBWw6OTpfdA+MQU0TA6/Ey6
         v5/j6XV1qRnSwTZOUOFxqYvX+yikkEpMZRMR0zKUaEwWlnRP2btkNqNsyBz4ojoZurwM
         O/Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810896; x=1797415696;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=;
        b=wI4LAETnjU73rguzQLRttZFkIT6ZNohhT1rr0WTLlUlyz1C+/6V6iUEV7v3snqhDCW
         SueybqlfgfzLboVOFdMdYyYVlW2X1r8tpp4c6Mc0oDddBHp2tLkL1xVAvtyzMZ0f5jfQ
         /u9LSfoW8m+RSkZUqdb81H8SwA7xpqm7dWe5e/UYVbKFlw1c0jhVzuKATrHG4AP/JvEc
         7ihabqoksaessFHxgd9rfbzevwk4U97Xv/zMAq+/1vCMN+Lq/e7B/MGbH2zrxM77iCud
         2/zgoRMcXf1O0QpUzB38wFqcJr2/x1nh40WZ1pHIWEMfRsOiFAiD3KvNKbcbRXKyZFmU
         PUOQ==
X-Forwarded-Encrypted: i=1; AL+hErFpK/zlGx8X+WAnmQPYKfbXh0YWkw1NHhuxWG/QxdtPc/8NsichVBRA+05umBfV/xxvLoyJ+P0sSas=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Agg15blgqbtgw1BDk9VhgIZoELWzt4iwpzuOJ++m8v53ua0dV
	xKrYTwbZzpqsZJcsTT/dFIquVEBn3ULwA/OWUu0D7Cb7zR+3jDeOP13EiPhZRaDekxskrEqUwSs
	Z5SNbgXU/vzS1ZzwJczm0hf67BLacc4O956910xp1/aLrRS8fa9kjV7mnAHXe+Qk=
X-Gm-Gg: AZFdTZcEOPdzzrLV9/d2dkowkQYkxOO6cN7szrHFHs+sSSgybPl3glgkbtzwLXZda9R
	fUDgHhX7xrV7RNCi89ZUqndZk3IXVT1CSTlYf+Vdt9bD3XzyoGsATpORO2TahTOT5Mj3S+vgvj3
	cBl7xJbTXzMN353fRD7YZAav351geQ2sEuJ6GVl+QU5BKFpi3PiHF+zEaUbjhFjQIvSSPzXD4V5
	T9ZpAeJxT8afmlDpuO7NXQJ+ePEq9n4o1IqokGGe73x81BEjH2IBqBw6yKEze9EBiJ3IwUVs0W5
	LaiNm2qUsYgeTBmSL4dvh3rWRbsKmgYKTUYbsijcEfg5nW/f1EB5sAKKIJV1DPohKtktPjTPiiU
	bjI3QbmmRLduaAW8imv2xjh9kTLMqYlEvUmnWVReQeDBvppC0zjfjhi+YPBMolGuyjsN3Mg==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr9107661cf.3.1796810895052;
        Wed, 09 Dec 2026 02:08:15 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr9107381cf.3.1796810894588;
        Wed, 09 Dec 2026 02:08:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9863bsm64329666b.82.2026.12.09.02.08.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:08:13 -0800 (PST)
Message-ID: <b385fb1a-b94f-40ce-99c2-9d2607014555@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:08:11 +0100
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
Subject: Re: [PATCH v3 1/2] usb: misc: qcom_eud: clear the enabled state on
 disable
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261124-qcm2290-eud-v3-0-4f31aef8c1c3@oss.qualcomm.com>
 <20261124-qcm2290-eud-v3-1-4f31aef8c1c3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-qcm2290-eud-v3-1-4f31aef8c1c3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ddRxT5ZKrkmsoFKz8rgvqkMwrbnQaiAr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfXyzbykIhVB+uS
 cIo8g9aztYkjiywTHo1K2Qr6+ba0Ixo/RqLBMkoFvar+n1Ld4we1KA+iDRqnkOw+CkmHPMVUl7z
 9jm23qGhgVg0V88uFpJ9OPuIE5P52TvbvQBPaa6kGUcP13A3S6thMXImwgXfC3g6DdDzCnW8ijW
 mezWceOCKUs1fCyp4aHhENwO8tF4f4F56ea0DKo8wCCraNlyQwK/PRzYfChARWpyliReSFZUomy
 iu8xFHypW4w4lV5KftqIh1w594gf0Gm2ksoIG0qUSiXds1Ppueqtu79ulGYeo7ZnPv4efipLkAW
 8ESaX2Hj5Z8HnrgSQkKWtGnh+cAcF4MkHKkUE+J7cl98z2a5KCOM2JmYqBVsv00Kmik9zWcRj24
 y0AoT9f961U1fJgWkfQqwy3TEB0+qVBGDJY01onCUxK9FVDURZi/ROjKQ3qB8FwuwPCnZwTRvs/
 GZhYr9qvt4eQQoxdipg==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b192890 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=-E-to5Ux1U2JvTKcIZgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: ddRxT5ZKrkmsoFKz8rgvqkMwrbnQaiAr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX6yLUoQ1UR9li
 /831FDFGhog067Hki+yxuyYReHMOmvIA7LO1w05bHCcHKFI7d9JCNfbXXPOruYomrjuB1LFvHUI
 c/9H3RIDRuI1r6o86LA01yqhYh6WwkE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090037

On 11/24/26 6:46 PM, Igor Opaniuk wrote:
> enable_store() sets chip->enabled when the EUD is enabled but never
> clears it. After a disable the "enable" attribute keeps reading 1, and
> eud_remove() disables the EUD once more.
> 
> Clear it when disable_eud() succeeds.
> 
> Fixes: 9a1bf58ccd44 ("usb: misc: eud: Add driver support for Embedded USB Debugger(EUD)")
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
