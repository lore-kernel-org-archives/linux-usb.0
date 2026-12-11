Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004363;
	b=WQE6hrksuSUb7nlLLDTPSj+y8NW50KMCTozpl8tj6Fk+sc7VR7fS3esx+pQw2RxOUlge
	 PpZQoRi00AGR2qwRjjayuU5wpFatPSURCsyQD70wCe62fCxOK6tfh4v2NS9jlINKlwc4H
	 nL5fXFu7RHhhURtvLky8tpUGveT7KnTDrw/SOz/tG0AbT5GmHsJuvXL16o+BKsfatkEpw
	 nvxbPuRXOGD1XEVcJJuFIh2vfkgBtDgl8KOA14W2E2b3M4a0tkrGCRTXV4FpN4bgEoBwY
	 59X6YxH3X+doLPUPxmbs/rvjK72L1k3YMZd08+Cu+SMxCCmn4XtllbDgKUXqZ8TCb7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
	b=3sDYBejsxSq6pCTc9mtETh1a891RiJ7w4JqmeehUaZzjGmivJuv74qSJ6DqVXwgtu+a8
	 M6dvvx3smftT3az1Sty1Ag30cEr5EjZ7d8SMV1MychK2QMFh5XFjekMz79tm1FO9XEl1c
	 T81r0kbvm816zUG0ZiiI9rFmgic+OF/U1BgaLc2Nyi4qQyvN57ZqxgeTokxip732os6LI
	 /uLVNkq7CV7AE+6CktdEm/KqZBq8+9SzhAeclxWC7SzQ/IlYBf3ED2edTEVl/jl6XIClp
	 T6w2oMPN3kJf7OA7ZsRzUbb8BFV0oY5Xc/vVU7NWV3sk4hsPSzBtcpBYzIWCWOdwrcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+4kLwGQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVtbsNZP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80637606A327
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 15:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80637606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+4kLwGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVtbsNZP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvhHM2837557
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 15:52:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=; b=V+4kLwGQ1IAYzG6b
	rO3VRkKJShgx7yzjEjjU0iPprZtrePV0MEslZ3PgNzuvH1yWbf0VMUjPreFjMPQB
	FvERnpW5+D3Bc7Gi94Qi2sLqLVM4MzyBE1Rwb5PJo0/2Ftd0talBQWwqLpzBISGC
	d2lhBfQj/uW42MxrhWaL1YR1mweT5I2G/CEaN2TOsj2kdzAeP7AjfxTdTQKV3pfb
	s477a7rwLBHJqHHRkDe5yyseGhhFsoYBCOvAXeg2rd8+jHcC4WSmusF0+OZ0JOrz
	PRx5AJhYtsGKk9hBZ3l9HCRvBBnFU9ThJugW6G5LBgIcuGSbMb1s0LdU5aovVHLD
	uzJgsA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1v2pp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 15:52:42 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0282786c5so73542e0c.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 07:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004362; x=1797609162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
        b=AVtbsNZPhV/x3p5VHHSx5iwtrQLEb7ncvyW0zCOuoJpW95iQ93lXlkff6hg+VahMsP
         wbMLA/r2fFdnIGYCR7QiS3uEdhX0q11OyTUk3e8hPzV6jjNAV45XdXawzrn39mmHRlon
         iMio/7xTqIV9CivH8jUXPd/1CJ9ALaMHEwYdGJ0L9i48YmO4nG2SX/6r5oih1AWDsuj1
         G/I3kk0svkR4FwJbEcWZsyGRiYdRFxZmCawnbQASsTddCo70+/vZFHI74HwosCZgqixx
         0Nr6TVb7FuT4cjH5+Gk+AeOu6lZv+YktSAvKXYgztR8vCsZKzREqmacau5agmyhhTZQk
         pU8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004362; x=1797609162;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
        b=CmTNrpq7p22fUZ+q1eOlhcKgBDpbClWnZiSVgNbs0gWK83L1d0M7dnDNFX16AEnevc
         SJhz8llFEBlUpLTUt8XA+sk6vMf4KczXB4Usd04t8hXK08CwYkDEdlY3to/umvzE3MMr
         X8+J6meBPQDdweW5Fa9OkkPKEQqU7mUaFwEPeND4L+dnqtpcAKAMz2F+WMFZa/8rL7/9
         aM2ksZA+8cKlgroUHcfk9vn0swi6RNNUJIblCDUUhevyVN9PaIdst9GaJQIoepY9iGb/
         4r/rPk5OP7xWvUDAvTcwYer4lf3pR/syG97ZA5oI066x2uph0mfyMjr5k85mID2ODJkA
         vsww==
X-Forwarded-Encrypted: i=1; AL+hErEMtXC9h8d6fWXAHTXZifwhzvfKPCS9XXlFJ7U/PqMxMxWhoadSoGOW3B6uWiUlDZAw5NCCa/zjnsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVRJKAiCVhLQPqLB2kDf5max77WAnGY6fkrZG8mHm0K8dYUG0G
	xxyFIw3y6SoeZ2j1JE6gUL82B6hDHHrHgrLMNSWy9OD1huHFUAIjFMzvo8EvG27n6Ev6osQJIPX
	2AU2oj57W/qKki5z6HrOOJXjzJMfYvOBAEUdavmlvCIU0AKjAJqkpRtiTRwYHJb0=
X-Gm-Gg: AZFdTZf0eLAzhvyG/GJT++2VGQgk7TKSM945hj0GktQpZPW1T+lbxLOXkM0UylTwJmG
	nDsiWf5NDHGbCKdVgXwJLYO+jUVn9KPtX4w5LwigLJKeNY3fM/24/jLK6V2ZtjJm/9hU9Fz1ozd
	gPtBc7OwQ2folshNkmXNhgu1HpoldH2I6U31XvlwcuY7pN61vsNU0Vmy/vxoKwgtE06vkacSRwg
	piNW5OQNWfe243CyEp5YwndJR/aTyAuwE0zmDzNrblwWIKLYQiMRM/HS3ojAaOAYNH6DXuFm1z9
	TzEzRdGbGrqiyB0ZS03I7YxEIQeD0VdcOxkQz6HtBzy9tfroi22qqI7jEpFW0zyxY/b0tABB+Jf
	k5Z98DuHLQe80BMueI20unRgkoRWoKEn/Jhpj5Xqu6vhrbngzf2v0NJCDZaH0i1trKJXiICQ=
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr1080696e0c.4.1797004361514;
        Fri, 11 Dec 2026 07:52:41 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr1080670e0c.4.1797004360965;
        Fri, 11 Dec 2026 07:52:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa9a06sm94267266b.50.2026.12.11.07.52.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:52:40 -0800 (PST)
Message-ID: <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:52:36 +0100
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
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the
 remote before the work runs
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Sebastian Reichel <sre@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129134442.579-1-tvlad744@gmail.com>
 <20261129134442.579-2-tvlad744@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129134442.579-2-tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfXyDT+LE0+dbOG
 MVWpLC7+/wb0C4gP48+gev8DPzfBb5CbC8Q/pmCdHEc8wIzCn7kX4DDlBPQRKI7yqAEK1z8jJNe
 D5XjrND8qPg1GQMaL8DfzJOFTLwzu+T2w43wpGhQuy8xnh3rPi7fzRrr55mD2cZoMYfbt0JHQrZ
 4SVF5wOucu7rM0fwfYFk4TFvgBSd3XtK2CnpxGSsbyTW6PQ4cqZQr/W3+tZImgy0REUckJemi+I
 2vPmtnI/6TRluFDTNZSlibQKodxhnBloc2WklSpxPuUqv08FkqfDdjXpPmfIbVvneYEMFFMep4V
 sa9tDc3H3GeWvj6HF3Y4/UKmCxxMnbsp9lXPjC5z/RfZBGyFxfUqUA9bD2+Y91Ilt1WiHDI6212
 vcxn6cF20L0BoTJxdpACMDCqUQaMsxrmoI5a5UUpG5PAFPX3BIuvnuHif4RieeWXl4aOvsCbH20
 4jdvpR+9B5iImkwXIbg==
X-Proofpoint-GUID: 6ZvHvMytn_fMwmGYGguLEo8Et8vwKdsH
X-Proofpoint-ORIG-GUID: 6ZvHvMytn_fMwmGYGguLEo8Et8vwKdsH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX4xtrOrxxGqPD
 ngyXpvvLis/wzGobNGCONOehDqtVBO68AST9TvJbkBJAr945RFsP4rgJ6Ip5Ry43a3mqtbdC3u7
 lMHnyjnHenKXrSvR7K1gftCnja/ioAQ=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c1c4a cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=PPf8kqn2ulLSSKh5dDIA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On 11/29/26 2:44 PM, Vladyslav Tymoshchuk wrote:
> When the remote service goes down and comes back up before the register
> work runs, the work finds the service running and UCSI registered, and
> does nothing. The restarted firmware is then never initialized, and no
> longer reports connector changes.
> 
> Remember that the service went down, and register UCSI anew.
> 
> Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
