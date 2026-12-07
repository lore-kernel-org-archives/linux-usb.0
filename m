Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679978;
	b=vjTXKw0cBLfibn/3XPizeyTekSIxoSMtRU6rSLdDvMZ+V0r8IGfOaY9l2knuKQySdmiR
	 d5ICA846l5Y5cirrzIyEIaDty3nr8ZTBAInBpLj7jva3+vrT9wWqZlyLM/OJpbH2UIPOt
	 leoOcy/Go5G2Udd5Rqv2AP3zQhWkP5iRlvfwT5Mh4JjAUm1v9BODLkwRuRDro5faGLWeT
	 QUQVQQma4dYfjECNJr9+yLmnAF8dyoZQ70fpcFcYBM7F/51AL7kiIFjKMb+cXraX3l2ob
	 FB62GYSZCBJkLW7Skcxu4HOpr6y2lHcFdnhRkGl9D4HWAMqisK9TrRKRhAG7NmBtlVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=;
	b=JHz89qFsGXC8jJSfNvjix9Xyqv5ecI3EbmLutX5WhITHUFpstZn7qNp3blOJ35ANqACr
	 dj0MSih6FN4gX5GvkrQoh7jE9ep/B4Dl0fO6utdI9akCiQoL4RPzX7CaZXDqFQdpOPUVp
	 BAzdPkKaUKwYaGCB9999FaVbvFrkPK7xkJXsvLj/4heuSVTDWK2Wj9MFJQUOlm5s09UOh
	 8/U9nqu9UTK7q0Pb/HzRK084YkJLI+V13E100Nf6Dz1+X+aAJSqL1JELlMC5X2Mue0v0s
	 YJ6ZVtlzNX1MesKXkhD46EmXI6qO8dRRVoXPkON+EuLG1tYz675d3vMf1fqPF3+6aPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SZR1tRgf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+X1Rw69;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DFD606A32F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DFD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SZR1tRgf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+X1Rw69
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7L3W2W061937
	for <linux-usb@vger.kernel.org>; Mon, 7 Dec 2026 21:46:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=; b=SZR1tRgfiD+ZxY/C
	J0FAXF4ll1gluRRRkwLrjO3MqOKD1tI6BWqjJO0Qby3N3+3ZUVyVTs9aQUP2g2Yl
	S/MNxC21XIIT2A9tZG/cfT96K1SC6wBFTYOVDCCh09WrFdbwSsxfVv1U7WqrTwx3
	4zQZEJLJwQQ8EmTzGKNQMvvx3mKgIufQ3Yb43+c/VYJnRPn6gu4TLkwSGEz5s3Hz
	VGATF1LrbzDU2BGV5f5oAu1k0/wRmWZtLQ9HzSClqTJThtCsaDYz4sC9kmoJto9d
	Z9lEfKsQhzfArB2Ob5Kca1L2NMDOpOfOG5WXby1g8SQ4Yh6T0ujWsXteB+A9hjVN
	Q0Q/PQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf42q4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 21:46:16 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so5596376a91.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 13:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796679976; x=1797284776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=;
        b=f+X1Rw69YvjGHJEq465N+Diotj+EyiegWZ5FfPr26u04U/0CxBPYJf0jPI+dWipugp
         yENrBeLBWBpbIxZcdohLhMs/3CED2sDY/MMEwUk3cKiorvIQdXUtv0iCVJBIFqI+0+c9
         pukmyXJVgwhJx2hzGoClLljcpEwlDuunzkSrfNEXJexXW0PxoertReEA+AzD8Puhpbkz
         xc7II/1lo75vQQq1K+At4EvR7g5wVMvwnfuXSujB0eHPCG6Esgdo/6WDkmbTCkrRFPuf
         HTmrnUwz/Z+3G/ICZUwFz2tzK3sIuGGYS4XSxqxV2kWNa0h6ynVpzbrfmVbvKEXtTmvw
         R8RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679976; x=1797284776;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=;
        b=m2CuFof//RtAJGSfOLEZvU2dtK02h6gu5eswKaypBUdVP8HWLglkK3L8uTgo0w6uh3
         8/c7TSB6k45jlDM8iM6gDKUlEfPqnmofBUh4vdt0UjUp0/9mNmc33UGy837oILJL7Ajv
         0QYA4Ci2Eit0awykIW31GxqmX5wKb5ogHbIvj3fairHBnj1s1QJDUqUS/qU+3s08CQxp
         XSGsSGBjtGRL71CGznV1Rwvsv8ibQkxKJJziQDqfn5Fljq+q6ZqFdBw8FebsL0YkdPV9
         fSMXQ/EdnSA7XCc09B5Uet29TIOBYK/FWBMnDesW0HnrZuvz+F9GsJcFmiZVee/+YYLe
         omaA==
X-Forwarded-Encrypted: i=1; AL+hErHOnE4CMQK0dG4IjG50snF75G6Wxsf3ZBnLeVDmBM8FO6tDHBpE+kN9pEPlZYpFfz7aRwPMfObKrKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uESyfk/NWb4lJMkubj+A8if+sDUhyLBrmEXNUaj8o93D27jLHsh
	YGxhfXd2DY9a9zO57/rrRhDEhctUwuw2pvUFbhJrInE0V5GDhxl1T4Il4jTi42XHFnHbYGBWjfo
	9IEzBxbDzyXIOC3F3+c/RrPzjqJvdL1CcQSwv3sU0FwX87uOobHIiyZ6uXBQ8ck4=
X-Gm-Gg: AZFdTZe+D/cEmtQAwW39jtA4hRaeMR9ERs6uatVSGz+1do86UCtSwnT+uGGrZHcv3Cu
	+hLexHJlzJchRjOIRJ/3sg3QleFz5yn+I0fi1fo+VeZ+9OVMoirWrendQ1J8beTQGRYDVcvqlI3
	p0DUWeZ0sb2Z6pZwCP4pp79njF8+APyyLfdn0whVDmoGC77eVGDvPZKHoaF9WRwUmNecXVYpxf+
	JWo9w4243orvFR9mQeA00PO23V2bphSMTIP5/zQYNSdT0/lqqGWsIzWdGI8RU8sk3/Mqckmmslw
	FeHl5wshHcy2TjOxtFD5s9cmF6gOtjhv2VICpCIhao0eXtkoJ1h8kysKpY+T/1iUo5OVqZa1YXA
	1zs4sAvEBZpgqR4ESlI/BBiGM3ENM+IociX8okv7aKH14f6iGepfTUzWrFfmv8FLzD/YZHDoGYA
	USS3cMXPtlRvT3x9fzvM7bhaPDuet4OWw1uQhvVg==
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr11961018a91.53.1796679976189;
        Mon, 07 Dec 2026 13:46:16 -0800 (PST)
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr11960986a91.53.1796679975788;
        Mon, 07 Dec 2026 13:46:15 -0800 (PST)
Received: from [192.168.1.8] ([122.177.244.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm892524a91.11.2026.12.07.13.46.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:46:15 -0800 (PST)
Message-ID: <6b530989-7e31-4fa7-ae67-5aab4115e6aa@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 03:16:10 +0530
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
Subject: Re: linux-next: Tree for Dec 7 (usb: kernel-doc warning)
To: Randy Dunlap <rdunlap@infradead.org>, Mark Brown <broonie@kernel.org>,
        Linux Next Mailing List <linux-next@vger.kernel.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
        linux-usb@vger.kernel.org,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <axbzbym3ZoxD150q@sirena.org.uk>
 <5530708f-04ca-4248-9a78-9414aa3c546b@infradead.org>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <5530708f-04ca-4248-9a78-9414aa3c546b@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: K9mMUA8HZ8hZGsmPyxTIxrI5yW3jzXv0
X-Proofpoint-GUID: K9mMUA8HZ8hZGsmPyxTIxrI5yW3jzXv0
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b172928 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=zq5uyZp/pLdBroSWIaAu2Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8h-IKWCPG25VXuXgZL4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfXzrNmisTzszts
 4harPMtq8oFXRC35oetM5thh5jLeCTp4OcE622bqukyj/dNnznBhIlGzZpbMFNQw6RyVd9urdKp
 TzLEyxdc5UdCyG6D4a4IoV8Ezf1qbRk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX7DYbzgTqcFFZ
 zdQH4xpJ7p3yqG9ElhEWXU2FWY6MUGfxkpV5csmTkMzQ5ldlPV9W2GiRqzZAwCMOqzM3OPLrIkZ
 oAF9JY189SjLHE07rzJs5uHY/tf2qj5rpyD1t1IEdVZ7XhlPwffsilmB19M2GT9gaCjxneZvqA6
 xgmQ6KtmRZUTEauz6IAVMnZg3jOD/qaxOvZOgUx9MNdPkA1Y1iHsMfo93X/oPbfokZiCxI8PQHS
 v8UTT7xQdbOj6OYqfVxz1wW8eTMGsPY1SYjjjxwpM0AYv+jzjbvXMPH70XREJi7Plg4tqmdIXSp
 N0B2eiB3YObtZeXq3glBBuu1/+7OPjXz3Vy6PV6eyJjxsRreGH9iru+v6xToxGImW9PqA8G7UH8
 pzV8RU8fX9dl8PkHTZbpoKDUke1UNEwo/gumaOrJ4Qs26Fd8z7oOSTqS4Tv3qg/2exaAWkQi26m
 qUjx+MBlmM+UKqQ/olw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070076



On 12/7/2026 11:44 PM, Randy Dunlap wrote:
> 
> 
> On 12/7/26 9:57 AM, Mark Brown wrote:
>> Hi all,
>>
>> Changes since 20261204:
>>
> 
>> The usb tree acquired a conflict with the qcom tree.
> The usb tree acquired a kernel-doc warning:
> 
> WARNING: drivers/usb/dwc3/core.h:1462 struct member 'skip_phy_init' not described in 'dwc3'
> 
> 

Sent [1] to fix this up.

[1]: 
https://lore.kernel.org/all/20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com/

Regards,
Krishna,

