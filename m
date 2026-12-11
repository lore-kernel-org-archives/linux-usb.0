Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980859;
	b=idSsMTHWdfhBQbYnzA/8wGNPLAcmOpeN65UCthMYpxa1l9ea9QHCS2QLzPwaPc44c8JM
	 QtJxuJSArSVVA8ChcH0XxgSwObOCV1t1ylyxu3UsAekqPK6E4OXyKOZ5iYY5kNNSqj7DH
	 E/P1axFaekPBIfTuYcW7sCZhyU2YCCNbp/cgnE607NvV5B7kT/rXgi3IurYqGiS/DxqjO
	 KEUZHU2VJBEkfWCWfwoBC/w+yvIubeP12KCAmCFRtyROvloDY5VTR7IdCG9qxXoD9zwnm
	 Bp1U1AQDWvj+bcGfXftbXhtdKnYs0w1IeTdfF8RNHUoAEmj+sDBnXzxFSLdGh0A1mpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DrJLZo/uuoBo2DSOxJ/x3nofE9+SV9T8fpPs7t0kqPc=;
	b=c2PXRI1q+BNtLi57XiGatCS9J0JPzsbFddcyYgoZWxQQU5Txp5hLphj6iwSuVb6OJk2H
	 zqwreMI2gjSKUC1SC8eIYnCUBhHh0kAxs9Rl3Z8wVrwifN2RQD/L5lswNU+0RXNYyvb4g
	 WyWmRUyytQh5r/8wWcIq4eT80IsNXgESSKgB+m6HewiLurXp93JHMVps627mMO3kwXtm6
	 7TAoBS71Jvw4pYduP4WKocLx2SeiSc6Ffgvna4d7hEsjaY+GBSfWyOgpZ+zyf5TKLmu1z
	 uWxo7VhsMOBIyw6N8ZL3nmeETRlzYHAmfiVBZVg2ThrUsAj67X4XeHF0AS3Esf9VSxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEqHgWgj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZfd9YbO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41EA606A325
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E41EA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEqHgWgj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZfd9YbO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCAD074219
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DrJLZo/uuoBo2DSOxJ/x3nofE9+SV9T8fpPs7t0kqPc=; b=dEqHgWgjqTZGYtGo
	3esomi+73Q+ZaAJmm0fKJsyumEhTxl66AJ5EimN05CtMttllozRU+/CkDNBnl/K+
	YCjWG82csg4maMsrN2BAzs/jvLYohoIxmy0aiUl/p0oyPkm3hMcCQbegQ46E5DJZ
	IYS3Y6+/9ows9VewqLHIb44QYeHBTtTJOPuDp2mBK3/RcNF+a77Y6XkE0W5IcWQL
	PONrb3Fo1h+s1WG1lD8g6C8PPytMNzR8NNXejKAhJv4wb0hmgwPQXuj1RVIQzKXA
	Lt6M4MnFyNXZr+my5zDWnlJUP5HMEYvJydBouOl0eZwu7JkXOHMra1FCTOLwVAoK
	3g33NA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90nfs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:20:57 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so2346161cf.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980856; x=1797585656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrJLZo/uuoBo2DSOxJ/x3nofE9+SV9T8fpPs7t0kqPc=;
        b=SZfd9YbOZNtlIo40oHb+Hy48Q4OFkfIFtenXLG+3En5CjLJz2T6tQGOa275bWsFP/A
         V2FLF+fYYJwbmV3flLHKIOBiYzwEDRv+TvhpkoSIQFyvEiP/UrXguAE4MVQgSPI7Qr0h
         a9CxxU5Ofo1wV46WxJhd/aaz6dE+iRUupuh+xiYEbYVx6JwcrB8YtmiGk/rLsy9eVgvr
         8pUUodlHmcNll04xgIFUBSC+KCnaBClWlarZ0ID1HzOYMO5ul9EP8PFPY3e3txihWuqA
         cIqODsIE+2hiBDY5ym90j+wNS+HsSaXNX0Wf2mlWzNM6eJGhJTIBZ7crxmezAjrQgk+M
         noeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980856; x=1797585656;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrJLZo/uuoBo2DSOxJ/x3nofE9+SV9T8fpPs7t0kqPc=;
        b=YnQdiFy5KIKODOwlE4I97hY0IyIoQja3SvuDozNmsTsEfpgWtN/67tUqfaJiEoq3MF
         qDfD/OP2wkAtMqLN5sfD3sm8OiokmyCXQ6ylJaESrOXcHSAKPqwP7HevDrQmgYGrl2H7
         6R3KR4ODafZSYuGMyDhfyZt2sd+teMf+vnRVVyeIUDLxNCAuhUFEhC0wR0pkrbOUcgiz
         wApm0XnwjJBKIDtLgY5XsG3Aa3f7ReVGGBZIFFxk6DxtufjQRCpyXi/9A+LUo4gO3U/1
         vCUR9PRNxrkok0IZgZao74o6VKzxsSUzXe59y4N4eJu81X80pkMQWF5PlymjztmIletr
         mAAw==
X-Forwarded-Encrypted: i=1; AL+hErFC1HT9Vyv7fJMBRGioG2MpsmieQozCjoSQn11jqmawmjI8cMZJU3jO5kGFD3sdONnYNWxoj+h8g6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z99BOYbtU+iQumjX0RHeaIWaW9aWkANFy5PYMnaX34Ih+ljlugi
	M2RO61NvHXVmdkw+h9zqzFfQMX4Nn6qSvjkredW1/7eYKfspuxb/34hYakmIRxKGa6ByyRF9WKg
	M5llv0RfRUg8ih1pkCOQWKTXxxFhS+kTrFS53Rs8Oy6/xI1Z/Hr1eG3asWJsAGfM=
X-Gm-Gg: AZFdTZdUKSegBd8QBF/r26v653auNNJBp3JDc8k0TmniLm+0q4fjQ/ZKIPG3onz84aK
	BiDheebxeIfyhyGjwJiml4G43HdnDKUFCoE+yfJjY29FhhbFITFeWM0utJxFm/DaIB1wQVgaClb
	uCR82OzRbpHou0Ti9W3ZxOremcNuaDguUSeL4CCGeSaZyzONN/69KdOwJJWWhZmWJev6fkrfElY
	uQjWxzL0u2fDKSZ/LO3wKkyvQYs0F7dPOBNcuuRJILZoSzwjCBtST8zd91lLPhFGgZjuho+JKJU
	XNPUEStg2Q65VEUpGCPfIjp4WL4WZhgnl2WnaVzhttU/wMF5k+cq53BfLIDVPD9hyJPsbbf7u8l
	EdvWkd732xZUPfQcaY4hy2daVKiWRI+vKbVTTVTa4IYL7wdLFfSznq5F19OZ+zfuN9rzyy2o=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr5481431cf.5.1796980856290;
        Fri, 11 Dec 2026 01:20:56 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr5481281cf.5.1796980855837;
        Fri, 11 Dec 2026 01:20:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a3c888sm504231a12.27.2026.12.11.01.20.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:20:54 -0800 (PST)
Message-ID: <7b05db1b-6b40-46ac-b92e-267730c75479@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:20:51 +0100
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
Subject: Re: [PATCH RFC 1/2] usb: dwc3: qcom: Refactor DDR ICC bandwidth
 setting into helper
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
 <20261130-dynamic-icc-voting-v1-1-1a05a5320adc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dynamic-icc-voting-v1-1-1a05a5320adc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX/M6j7PrnOSre
 qWK12zyMH/hpJMa/tx6x+9MP3h4gnqC2puTuW6eOma8ZRPfGuzW9NEPpO6Ov6G/6ILQ4SrYV0KC
 3v9QGp7L/6bYFo5NRN5+UOp7LhpzOm0=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bc079 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=v_dgZNlPhVlCAG-SulsA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: DreJ6ug72xPY-ei-PgGAvzfEjxlffAkC
X-Proofpoint-ORIG-GUID: DreJ6ug72xPY-ei-PgGAvzfEjxlffAkC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX5QYvN6N4Ka+6
 yGSwbg6y+chRruYUNFlP4D/XoeKWbCkAvfvo/5QtZ7UG8ug2C7diZFj5SzCfzDdAhj7UErtAE1G
 foEiymYf9MSdB+/vIRcCuFJg6xRQBS4TLHS/x82L7LiUFzj+zIKjqTVtwmTd9CUi2+SFgOTOlyf
 Yxczl7rhJNoFP+lni0yN6abGt5UyLAXj9Vcb6/SwoD2yY6b+Ssuxyw5JroC8rsDXThxZN5LjUMM
 HIaJ3tOOQpVcsa/QGOxVuWwlqZwPnj90fko0OrGNKtdMa3d4eSeVEBDkkb+EolIXGIASIM9IKce
 /ZR2/umPwq7qg1cVxa0PhrzZkRDIrO9Ei+T6fE2qScrGZ6drU3feDfd+Bf/rTDstUSMMMamJr9g
 eKWsAsu8b58YdnNb0+nv2o5Ck8u0vt2NtnI+3e3DKH9e5+L9CuR1iiUFOeroXyTkC8go4KFNHW3
 whieISQ8PXVV4gytMHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

On 11/30/26 6:41 PM, Krishna Kurapati wrote:
> Extract the icc_set_bw() calls for the DDR path from interconnect_init()
> into a new helper function. This avoids code duplication and prepares a
> reusable interface for future callers that need to update the DDR
> interconnect vote at runtime based on the connected USB device speed.
> 
> No functional change intended.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
