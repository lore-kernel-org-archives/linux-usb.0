Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333081;
	b=w6DLJ93TT5Tp3VEOghpB58QAlmwgRW6b7n+iVeDAiaiWHMPFULElHo6unDRik7DQjehw
	 VHChPxnuW7+vlXIwjYLeKl5c7/5Vn7Ind277d1rnmqMsaHvamarZbVXKkPmSXEftPX6+C
	 lElMqbMJyq5xrPdLl0xFC8n1Ksd90yv3LyxBSRHd1YXn/ugWB0Ljj8PtViTFybQpucem3
	 LPff9sFA1NJith5xUT6ZP8XiEslmG6a7H1FLXmXl4tU+KY0YZmMJ7zgAEOMeR+8Yvgv+4
	 NlcKMeon19wkfson7tQpp3wpxSsnmI84OjQXXeWPPLtZ9jJKBKi1MHz8CWNTmgTKwdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=;
	b=lxXXrRUTrjvkaugH3NxyVagUr1E4+DNYSZBrZ2mSY35+tGfD+eDVlDkPCWUELP0LdfkS
	 v0IUkabdcaGhOIvgL3EyQnuS9Y2oCBgAs0c8bX8FprXshHPDZNMCGaKewIrEiOL2C2too
	 V7g5yonev7D1Y/vOQ3Z5hfATUFIM3AKlFxLR7pV+Wbk6iVUyFD5qevx3Sivdt9A58nGeX
	 6kuCp7Km0Eua8KjUOBYH3VXkhlpqmECgNnyqWjL7nP7t547MpElLWCph/6lV4zYzGuQKo
	 2ooVIhY9n+LZjxgKXCboR6/a7XHAXZB7aEEDxeFyN/qTG6GpY19Xaj/FcXxzjlba47g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i7djUcy9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a5CIqi7V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5461606A326
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 11:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5461606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i7djUcy9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a5CIqi7V
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF95s5p2170010
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 11:11:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=; b=i7djUcy9EXanCtKZ
	0kkkKTkjuJLEuLsTi3pjLPSkCNCE8mF6jng+o6LTGkHxQXHsHryox4VUoddtdEr3
	5rLesD9fc4ZQHd2w4lZ62+QcJhkBj/kU7iBfBOcffPnCKMyWmw6oHpFRuXUXhKNI
	pStlsW7aa3w/pp10IBP/FEpuGCkhmRIeOFiga9TiOoqV7adhfjUqVHA24LHjPGxk
	XPqEqKwb36wvT8tWc9NRnaWdCzUh5xTxwUWZHmCP6KdgvY8b1k0lXwGxi+7zhBWB
	AA0TwkWNVCFoG7FwezRWHAeRU2oPze4NaL/88xlPg68DT4aIwKTfE2vOFIUCN9K/
	TXeRfQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaa128-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 11:11:19 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-943fffbc5dbso5223685a.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 03:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333079; x=1797937879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=;
        b=a5CIqi7VdgiFiaXxxXvvIHVxe0oZ1uy6udQfxj5JDmuBh4CKjqu7vE5tyXYNuL3rbq
         vz0w6Q0NF40q9uAsNVae1fCoHqwr4ELG9JPZbD/vQ8eRJcktdk4XpcyDwjCQdnGNQF4q
         lG+oOnBDH+QW+tG3XBBdsdWXJGL+fRTx3gmYL7PqqPd4ALxJfJefHGeuX1wT74GiUGrQ
         peTdyfRLl9HibtUaaWsS3uwrOZsK6AXz3JeFK4a727oO0GXsMdkI1X7O+fxAIaN/AXHh
         eSKYXu0nGC3Y7oCahmFUPqU6zsT0xkTxAfmq/rkN3oKcx6Ps0a5FYBDIH7VZRblfjrKT
         efww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333079; x=1797937879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=;
        b=TZ7OxVkBtv6HgS1YD5B9Gj+kygIbrRzJFTZk5u+ilTnj799gYwR7A+76DGhW4C34wk
         yBJMhfnD+I5IRxD5NjjCJ/kiIMjFLPeItVv2CjFKCSTfvXB27b/woOV0Ky0rdJq8P4f7
         3n/Mn84GgpGQxj0iuIpBS7Ld1NX34hL75Hz7h+7+70U1Snp/kqBO6PZ5SXJYCEXPAWBi
         F4gpwporOcNGk3ELEwKus6A57Md2NmYox1G8RYx8qb5QNzd4ZvS7poR56zbG/MSeWwCt
         3JBtoBVmnlIZgtXIckBtjHJF9caY22q6NNFWfUeZD3M74q2jxvMnJFAXMdITRufoEGVr
         CBOw==
X-Forwarded-Encrypted: i=1; AL+hErFx0GIJSFUEc9MAZaqv5rQaHG7uq7+v8+xvmdKHWRaXLwFY0wc7TPDoNJI+dfhgqPYZugh/4zYUHbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvCSZaMhhkj+ZIGP1vFOH5PIIK+yt+ZJg9+40phDBol0WsaO4N
	agSBjunrUiF/XdIMPtAcXodTf9d7N4vg+nKQtw3i0z9GrRRzqHeKVK3rqmRAGgrTlTc0VZJPV4/
	XOPdx84fFhTzLsvbGmVBILmrnPuMkbM3im+DgJCyFiwevS7qvJKX9PKi7gsxyI+s=
X-Gm-Gg: AZFdTZcac7XWA7n88viPl3UAiF5OfTitMVI76NtQAYp/9RtODNOGLQ22eiy7HuAfNaI
	iJQXKkkvjH24k+Pa59ZbG1A+G/PaQQST+TFbeB99DTSnPbIPYzc1x5fl81j9DUGKD8o5MDHdMZ3
	n+NGEyO/wXqoNGEfPnCVUSLgLlkd0qa+f0JdWFsZ95MiaxwU5RZZNDTOQ9MKVV4Pb6wYb9AFccd
	fZTjPk13U3zA5Opj0zASRxEzvEqPFS2BU4qsPbX+RHwAr+83tYryommT/SOgodHUIzC7UYObMLn
	roLusL6Hb1don97JoptoCv4lignzAW7MYcE56lOyxjHnl9iLuSWcxVDLG41da4Zlnf+DfOZOLRi
	hsM5SQQ9JZIvqbor2+1V/3AkeBjgHgjKHg4y341cckXdERmym2CimpUNxnoBODbjavIYEHRk=
X-Received: by 2002:a05:6214:acc:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-92423b55f8bmr44106666d6.4.1797333078785;
        Tue, 15 Dec 2026 03:11:18 -0800 (PST)
X-Received: by 2002:a05:6214:acc:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-92423b55f8bmr44105846d6.4.1797333078199;
        Tue, 15 Dec 2026 03:11:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm581903a12.28.2026.12.15.03.11.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:11:16 -0800 (PST)
Message-ID: <9867a6b8-7217-4625-8699-31055a4efb4d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:11:14 +0100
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
Subject: Re: [PATCH v2] usb: typec: mux: ps883x: Clear the connection status
 after power-up
To: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        Josh Pozzolo <sweatshopking@gmail.com>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX8vVd1GvrV18h
 ZhbPYribatEVpJf886levjgWXN3Sq2tb/q6bCQ/HOLxnIFyokTgbjnxqQt8TWLbLjfwMaOkJ27f
 qA5lRjOt29jGC3k8fqX0ZMJTDjaOK84=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b212057 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=qIHr-xOVDqqNRcy4wPIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: Y2vVpLus0QO087or04OX_VaPchIXt5UL
X-Proofpoint-GUID: Y2vVpLus0QO087or04OX_VaPchIXt5UL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX0I0N2RO+oJqO
 5+cNEUcpCCHipcPwPQcWbtdynevAMcPr2uIfgqCr3BhpxlcEHsYCVvN3tRtWuA5YyTaZEQc97hs
 +m5eMWSVvDhulLjGcSMKqSGCa3OayDeauvr3qf5qa6aYmjFwl7fX246nti4lNbPD9NWRbZaKJBn
 CNlWn1wRXAWebnXheAfF8SebPvzfz8jHoFKZplvMQ0bfdK92YoDK1PuFneP+JKmo/z9+6Is2//H
 Ni/kNumyzHjy1RRdToXST/ak6VUO2NA+VymR2iX24O3qHTYWQbck5tXiWJRNsjzOKkP2lLTzWCF
 GaipkQTCn/eF+wfgwzl33gQ4RCHGyyjeOM8HZAIO4UUdVC4gyXQDL8ukmSaAPtwMvVxjWue1Ymg
 VPL/TxZb6+t0TUMGC5X8OePz1eA4o8GmUX6Er1bOqtxmABXqDw/E2HLXUFhRAQ6v/ephisHn26U
 T8G5r1Kkili5oswNUBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

On 12/12/26 10:10 PM, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> Since the retimer is powered off while nothing is connected, it gets its
> final configuration right after power-up. On a Surface Pro 11, a USB 3
> device plugged in with the reversed orientation is then not detected at
> all. The normal orientation works.

Do you get a pmic_glink orientation and mode event beforehand?

Konrad
