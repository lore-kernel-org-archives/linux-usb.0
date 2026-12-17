Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502788;
	b=zv9/SfMK11z14+uCmOYY5uxf/l85XtwJAjwo+JFWB748Q+cawwEIdrHv/waNul5dPebu
	 mdgqTZM4gMpHeStQ1fnrp5KS5+3tWo3nNNkUo1BtAGBeWBPbLHz1EBrF4rll9kBp/valU
	 PloTBojyZYPCw9f3f2Z9/coaaxBaI24UztUTyX4V/neu/crPXmKqNPAVP7TJV5Zdy+xit
	 aPVLebokUuELsltNwpV67Tj/h2ojU5GeCn+GIg8ysi5k6wfbHFoZ2uEFoXqxW7pwNQuSs
	 ZH7jBggeDnXoqU0cS3xX+kvtSV7mHXHhbC4IS8R9tZr3bXKHQGEGFdoUmMTON243qzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iBr9yL6Tr/ErMbkSOQ1/5DkkhoK37eXg1flpQ48qk6c=;
	b=IworY3EY//i6P7oLckHk4gttiAr63SSUXrtTI7YrWsgP/DG8/0u1i/yx8cB/kZZdo+RS
	 +TupYfwQDCACvQh5kaw3/nqIfLmSD4Zpe8p2b2rvEcgc3t3Xs9H8/sDGzaUQtJVzaCB0c
	 9elLEHrWaQHLkqBpIz4m38GyZifEXBo3MK7osP/pLLsa2smYTOA9b/Sb9YRX0hQ3cEvmw
	 wzQJOjk1YDJ00BN0B/oDIq9C3g/wGuQ5LCrqF3BRPyhVVaeesC/kyGcrLCqS1CVmTK/JE
	 ZyLWhBJ8HStiE6hFs+Qt6gHLyHTQMpNyCmYzIafKlFtKHPQ2oE9PNx8qXrqY2DMURGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jh0hWz8Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ecOq040i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DB1606A688
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 10:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DB1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jh0hWz8Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ecOq040i
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cDNT2773040
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 10:19:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iBr9yL6Tr/ErMbkSOQ1/5DkkhoK37eXg1flpQ48qk6c=; b=jh0hWz8ZGsz3gOup
	znQMavbFLQSnlTqQ22Txc1qOy4FIFEvtA4poJXa9zOzyqtQnkSk9bPxfoF2Wv+Tu
	yhn3ScE+AJE21d9AwCqFzMESpAazaoEGlrxUXeOgeendIhqPiExsbVtrX3dVTliN
	2gvqpxq00JlQ0k0UspYjDWCPI37WHxcGVcCn4LzxXDT4Cxus2B2Tt1xUO1JHQuBq
	lxBo4wMkf4TjMnRo9UonSgNkXcyKVcXsGH3QXns/uTLEHpehzUoD8chSfc+ZSjG/
	A39hM+t/CWzwWHoJKq0UI0LGJynbowktbQu/RJCdBgK5HfIvRR9dpTBGHu/tBIDX
	UySyrA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3e6v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 10:19:46 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eac84f7b7so1627291cf.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 02:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502786; x=1798107586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBr9yL6Tr/ErMbkSOQ1/5DkkhoK37eXg1flpQ48qk6c=;
        b=ecOq040iyQBURM8c9RHSD+MdvXXXeL+eobRcMLx/iESmsNFD8Le3PMEZu0117ZcFAf
         BXiSKks77B/w5cu0RSyaCmZKZGbJQyituTt3h46iNXEuuE689tVSlqNM9fwJI9KKbBSU
         WMZO0MPUwUNI14rGoGekNGgMTHxeGowAHl0xzodOOvSL8jvVv8s9NSx6gaULefrMnBoC
         NnGZckDIgAbZNjy78AyycRIJh5g9rJjIgFQl0Na2PQMydEozg6QjzgKo8CocZmKp7qs3
         KmDgoNvjXZkPP1tWcXQYU/hnomPEUBa/rZ4NRMlvODMVzDz+KkGdRkzR1NKxkRT1j/Ta
         bGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502786; x=1798107586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBr9yL6Tr/ErMbkSOQ1/5DkkhoK37eXg1flpQ48qk6c=;
        b=iSGgnkKSQaovkdOhavGpK+f+PmZIUQtyfSA/6K2nfMb3PdsV/LALPMMA+zuzOIASET
         VADGYHa8Bap3DgwtrjVLB1+wNZnm4o2VQy+klsyT2pkS3l4QN9t8nsUnneORC7brVjPN
         jgugsDBQVjPOjEjg4mA0iI/bv/pLwgMGE0hBcOl/GG7NVzDSF7DIIISvytGgdr3ohF8M
         E1N2VjqH8nafzI33oLsG/0JEHLDmP6eSV9xs4GLw0ZbCyv5HZnqdGSnjgvf3FiEF6gVw
         X3ndu1UELF7u9EoTnMvO8cwtIbq4ijcCA2PzwgP0/PHxaBaYOLVsAkl6PPpbEKSCdcqU
         KExQ==
X-Forwarded-Encrypted: i=1; AL+hErHnw4TNUUiBfGsEyonAnJug3Dz7NxMyFRmm3+dLz0wbcYi35FuOntoFlEjw6+MOvgW/WgaCCqKoOxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjRgDFE/ovdyv6fokgvsL5L7A8I2U+eAmUuxkz6PTE6LxSmJTU
	1CxKQrz9j73IsxgAeJCrNq36u2kpN+ITNDfFYj85OKjNDrijfUygaKdlmb1sESM96pAdOYvyPyT
	DSupx/L6pk09DnW3BtpBUnBkgHa2dI0QigPtCnJbJ22VDmsvDCOeHu4U/LoFjcZnTYyEarkg=
X-Gm-Gg: AZFdTZdIVR8fNZyTCnjm4i3IaQVBshSfUBFtG4Hn2onUI7RuKE7aD2LNA//G5L9QcWD
	YNh+m8CWoMiRGw6nlbZJAwKU3vH6C5j3ux6827Ca3JcVPdG9++o47ty4O8vMikDJzfY8G+RvNwf
	kiVK6nT6Ux1v1Qn6TvDC0lLQ1j9Zi1QzShZm78algOjP508l9ia/Ji0DMCHnIwIVBVz3ClHeQV7
	RSkNMCljg3atCrWty99TKrPq9OZWU9jDFrCmpJA0iTWIcHlGdvEb0xC0SEgk3nAy5aFslO6nvhn
	rjsqM/zu798JwAnAqxJqk16dmwxbQ/SLf2HaY01mgkpineLBsPpbWsvSi7EvmyfLCyqmK0Cs83J
	DP0GLShBg1V9F+t5gipUSRrMyXZtBYORkHphSdWAynypkPZ7plUUviPDhf/ZhEg4N5zrgFX6sXx
	7wb1E+dg==
X-Received: by 2002:a05:622b:308:b0:560:52f3:488a with SMTP id d75a77b69052e-56052f36336mr15699031cf.4.1797502785871;
        Thu, 17 Dec 2026 02:19:45 -0800 (PST)
X-Received: by 2002:a05:622b:308:b0:560:52f3:488a with SMTP id d75a77b69052e-56052f36336mr15698541cf.4.1797502785276;
        Thu, 17 Dec 2026 02:19:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cad1e1sm160859266b.5.2026.12.17.02.19.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:19:44 -0800 (PST)
Message-ID: <6f792e6a-aeec-4c08-9ec6-9849d2a3cb7e@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:19:42 +0100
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
Subject: Re: [PATCH] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23b742 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=pGLkceISAAAA:8 a=pm3m0HoLrGt0j4knT8gA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: tmJn__ySu1a8-ukq4wNUyGsMUXFx-xWd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX6CvDsasDo3fh
 sUqcxYymsVQzftxG0wsTfh9e05ps68H20e6GtAEVnXBhtiingxE0AvZqsV0UQGE7hYTTecPqu7B
 go8a9kSTa5XodAAGOPhjWQH+d1TufGQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX0LqHZEB62FCA
 XL47voa0k0bnLwDqVAd93TwfAOsrh4MUyCHpm+g5iaaYW4aG1QtuBg2SXG+uDq7Jn1++P/oYV8r
 iWH/M+3ELd1ANkRyLN/ER/AV5Uz/Nl6hyPXYwBNA9FnkGsfxf5o8pdPZnnSPtp4WaCkm8WNrpb5
 XAU+ZWRYm0XRQ856rz/80KweFhidrSG6scoLfiCWIDhKywdBfXqNcM/f31ks590B5Y0OR9CFjtg
 K08r41+MfWBCKLEqNw9eTWWZgWrX95EYHzWbRdf5Oj+62f7PzR9Qq0lfSZo87qs2E3U+SLY3BNN
 G8LSKjQg1P6EsMrxpDMzADqG//gtDeQyBp17s11Y59YM2Rxf6izLCbsPiVWSRVSsrNXWImxQYRC
 SOOsgibCx27y3GJNHNVlFeL1x+q6Ua4Ou6f3RDGJPi4zxJc0zoMtEwq+Asf4+U43zhkF5NG7sU5
 Tz7twQHBgGIP+NA8SGg==
X-Proofpoint-ORIG-GUID: tmJn__ySu1a8-ukq4wNUyGsMUXFx-xWd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

On 12/17/26 7:45 AM, Vladislav Poplavskiy wrote:
> A Xiaomi Pad 6 can wait for VBUS instead of powering a USB-C hub. On
> the PM8150B, all eight zero reads of SNK_STATUS came after CC_ATTACHED
> was set but before debounce completed. The upstream driver interprets
> zero as default Rp and reports a source to TCPM.
> 
> Report both CC pins open until TYPEC_DEBOUNCE_DONE is set. The tablet
> powered the hub on all four attempts, and all 18 SNK_STATUS reads with
> the powered HDMI hub showed a valid Rp.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---

Please check out the sashiko findings:

https://sashiko.dev/#/patchset/20261217064531.71725-1-vladislav.poplavskiy2004%40gmail.com

Konrad
