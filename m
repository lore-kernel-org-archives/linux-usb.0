Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620007;
	b=NOBS6pN5FloDcZmOFG4LeoLkuLjC69jkYcOKv0bO8EuKpW0iZBsRUsH5RIfSZ32yN61r
	 0+UhGZk/YpmPFnzk1W5dj3yDPNcCoSRCLJMpTYd3neRRXMWt5LewNAQBscdHljBrkVb4C
	 PoF5Hu0jHsB615tlDINaU0TPfwyNcY0CWnYmX+f7DH7gn4u1eK9GuIy+by5kGvQ/BwO4e
	 NOH6qYg4thCVEX3m8pLQ1VdBCHEcSuAWbkgFQBYxX/GaUd5VO8+mZF6nhtUvO57ickEqE
	 LpZ6nnRHaNuJOQCmXGhF3F38VzoIvtUeF6esGJ6JlduQOk97arQy1NVq1MPB+6hVDlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
	b=30U/09+rOhIpeBUi9jQ9BkHvi674B8hN25e0d5dTf2QPXFX8AbAcyz+9mFjoDQawOeLC
	 R70QsbO2gcaEaG8xIsijitb8rkPKzpKF3AuQK6HZ4aZuLo4o2dwwTbTHk+54WmAKzdLB7
	 SJQ1w9zCRzkPTdaWD0ym9jUtaUynSsWR0zRPThoevJN1PUSE3Ec1qQYaVZlZh425NB3wu
	 oqeQ6wP/91k6xF0D0DxroUe5KGIweondcKIDPlBM/NW8purNctLJIk9ZiOuK0puTXb5bO
	 9fmtzSJw/crTlaD2DAEsycj4nO8Uarnptxh/a9Eiy1clzMhQQN6NpFP9d+hmyF6TTig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IuLMT/vP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5Covrhd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D6A606A682
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D6A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IuLMT/vP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5Covrhd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6amh93308086
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:40:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=; b=IuLMT/vPaOQBBYys
	TJvRfAz9ocwxWUMNr5dnYaXIq5oTfDhXMwUEYF4sJyoPowyP/QsgkANMp9niRUKn
	JfvPtR7fDg1jl4reUwUVu9vMP1HuH8AYqL6aoNmKz3HYU68bUtpL2j8bE8xuP6HM
	vdHV4qZSXp/GqiuzsfqkOQUQelFEgK/XSwSAoghghNPaMjp3ndBgawVbTVorPqu+
	ruSNljMMf9hifgopOOgZ1o8iwJhXm4hxNkxRtKRmxSWpufqvOagAVoKOhEHEyr0A
	uUtiQ247erSI47aWCg08VN5Lsr0Acpd9euSp3zkcAwwCCYqxmj0TPDB0g/NWVXGs
	OU0Xfw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevt375-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:40:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so7354467a91.2
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 00:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798620005; x=1799224805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
        b=N5CovrhdURudIdggtMmTwf3etyURTDGXm5QpILefn6rAp/Y7QkMcxx1+s/MLaPH2OB
         QlVeFP/xke7zrrSIWlMElDdgdpNh2icnUZa3bX4KezCRLEjx3TJ1LQcJ+hSj5qUpZVK2
         wP7GZ0zqPXArXBY4tt5huKEJuiOEx+5EpTIM1pjd/h7tnZMWHedbnuh+XWvnaVtEWL+x
         zN3t3Xa+HxTZ/cKsjm7btUB8WIYy6f+hA4HdYFlEVt2mSj96uHn1FRjvYHpyrC8shr4C
         WRalgp12K7XNsmlew9eZep/Ca3LKPZziF6mV4UooyV6iA/58VTjfujNkCzjfhjeo0aIZ
         Fj0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620005; x=1799224805;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
        b=FdCSHwNOXwreR3JQuQiX5FVXAC86sfpci6WYpW+6qk7tj95cZ6uXlkIxYYJbN7hm2v
         HULC0mYFl3GPaq9jKroh29wOVr2NVe1NvVmGwViv/p30QriaUlNeJkUQqN2SDpvuKyUz
         8n6GEMVr9lLpXni1MzTjq4slQqvnGIMZxNwHWiLk5psTzN7dXEKd9vTKHY1C2rWzv/ro
         2RbcxUhNr5vP0LY49jp0mV3XSvEO6JGh2NZXnscS8aqMVlPC6Diq8AxmkW4uC7WjpOWY
         k/h+iBKPsCs9cIFuH9YlW/YHw4z4x3L8p4AWjNY3+aT2FSRBkjsgZa7HfFlp+exIG/LI
         9hmQ==
X-Forwarded-Encrypted: i=1; AL+hErGEoQq3BUOk4BjbaXg1okID6eyb1r+2xErwPDpw1XhqqaxeIIXp0t+tYdFvYCNa3FTGMevlTear5ZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNxrp0OZ+YfcU61EQi7ZrKb2fsHJbYvXX1sAyRrDLaoU4o/Zj/
	gXIXpB1IgIdVDLV94Ie5U6/zmaS+E9gYlieVOTgoqVVj1/wG3KQtR+DAnCzH6J3TPGTqUXQTmVp
	0kBXY8f3fI74obLjcMEd0xIuvFt535AHzCbN2GGCGWFupDQxTHCvnUVLoN40UL48=
X-Gm-Gg: AZFdTZc5lzGBJOqDd3Pi8C8JpG6ZnSK/cCy6FHuZDCurDR11jsK5VNOH5LNDRuKB4rI
	MsX2NbOxxR0dNNCE1CkCpjYPV0PrrOURxx2iN08ixnHmGyo112i+GoGTMfEQBWEpYG8kplDZvAI
	ul0N8TpHOgu/86tQKVe5BqvQEtxIeBx4slGxNYGGSpyxfOju4utRM5l3HfZEMYYzr4+JEncDaSe
	KeSyTQwNnEP4wvX4x3Cw11vqUZFycBu3UzdpnCr6P+HFgpPN3F6k32zfNtRSib+iNen/hXlAni+
	7wv3ff58O4sV7xohK1B463W1FwvFDLklLgWNU/fwLc1I/2OIspAM1W8Qu28tdaNkPak2o/pQseK
	vj179Z2fIzko6bgQbiROEwmqLPVb1/Bk7lVVDXEhWW192nQV7YQCm5yoDwUCfAsU2KJPh+hRqAm
	sRZJkwrqSys8m8PuE=
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr21522536a91.60.1798620005129;
        Wed, 30 Dec 2026 00:40:05 -0800 (PST)
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr21522519a91.60.1798620004637;
        Wed, 30 Dec 2026 00:40:04 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm28810486a91.4.2026.12.30.00.39.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 00:40:04 -0800 (PST)
Message-ID: <b23be1ed-56bd-4a0b-8175-9733da13aeca@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:09:55 +0530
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
Subject: Re: [PATCH v7 2/6] dt-bindings: usb: Add qcom,sa8255p-dwc3 for
 firmware-managed resources
To: Rob Herring <robh@kernel.org>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, conor+dt@kernel.org,
        krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-3-faisal.hassan@oss.qualcomm.com>
 <20261229225720.GA3951628-robh@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <20261229225720.GA3951628-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfX13nMAA1NR3Fh
 1sxqtfqpykeljqbPlApeRM9kY8a0cIJu41sabvbgiblQ91/K2czRupLYFzFDKhE4ujMuQOMBMnk
 QtefP8nSzQeg5zK4aI8IZrEwTsAbvcY=
X-Proofpoint-ORIG-GUID: 0YLZATVG3ect6CuNHFfbRFcXAlLBihqw
X-Proofpoint-GUID: 0YLZATVG3ect6CuNHFfbRFcXAlLBihqw
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34c365 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Bh36NFpEmk95YM2S5RoA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfXxXR5wEk95PWK
 Rrw6NZU8+9y7WBq5IO7gB11QNeTQarQkM8leMxUDieaxT4tRdQmnDdUHxTrEIpuGg7mkq3vgZ+x
 a2bpWGtd+c1j4GmVksr7tsrAmFHJmyg7C1FLUoic/47N42zXseEQ0CdAkQ6PnohijfNxHILZ0uF
 e1nvo3pRAv5TlLwYDlWEgmU2N4NF5BXmxf4OpwBl1vHR+2/r3BdgARV8GSFk93dgcW0OpYNet1n
 EZAJN7JdvQPsOlxYYjFvp10+fja6CJMkYn5ShcMs5XSw0Zm1zYZjByyxXRmDrDAO1AjAb+C4jzV
 GuKD/sJdJ9uVBVO2WQRNZziCORdZYtp1Lw49LNldp5AIGwrmx/B59NA+OTWvVgGOBwqiqplrlH8
 c083JnFBOfk7xxzFaqaECftShcK3dvQn9I5kaE0mRrF8PGSlEi0wa1o2LISxE5hXBvmA35rDWap
 qQWNG837l2zUYYVbVxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300032

On 30-12-2026 04:27 am, Rob Herring wrote:
>> +description:
> 
> If you have paragraphs, you need '>' modifier.
> 

Thanks. I'll switch to '>' and rewrap in the v8 version.

>> +  qcom,select-utmi-as-pipe-clk:
>> +    description:
>> +      If present, disable USB3 pipe_clk requirement.
>> +      Used when dwc3 operates without SSPHY and only
>> +      HS/FS/LS modes are supported.
> 
> Wrap lines at 80 char.
> 
> Can't you just check if there is a usb3-phy entry?
> 

Yes, agreed. A controller without a usb3-phy entry is the HS-only one. 
v8 drops qcom,select-utmi-as-pipe-clk from this binding and the driver 
selects the UTMI clock when a firmware-managed controller has no 
usb3-phy in phy-names.

Thanks
Faisal
