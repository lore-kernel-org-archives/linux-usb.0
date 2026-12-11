Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980003;
	b=N5wF31b4BpRHeErTNyFv3imFZ+Kd+YTIe4qHF8QgRjSsrkwk7184Yptm2uInNqUI6JXb
	 +7VIri/6phkFpc91j7UPqOXVZcBjsywKzDiuZnYNqRwTCu6+Hi3LeZFY510V0Nyn5VJk+
	 mcTxtp39RVVG8Jz9qkQUKjapM6psC9PjcFA9SzGw5ApEM1hlQyzdJajX4QVDex3u5dnph
	 KcRU6Gwe4oBOXKS1sjbmTk7ODLCmO3V6596VvyiLUYeYpKNNMFppfkj6wtfIQfaRePf9L
	 QWNbu0OIQB/hPXUpSnd+yYPjsTfX7LtKKbv3KQeaLK8IyDWb0C8QENYIqri0oAfdz4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
	b=LM2peUxCXzug58FJF2Q9BV8lajXfSR4hOe+6c4hF+SbI/plB7Y1j0I0NBIUAfpvMhefm
	 9dpZHoVeELkscM6DNMlof5c3unz2NDQdOc8BOMfdBVJnnAP1m6GQCtG/MtWaBHWVhfa7p
	 0Z5eT9kIsVCbiaqOVdmY6OScw5CHrvtf2svOBwfKGJtu3l/+6psn8D03/2rLfL4ve0HTy
	 NgCM09mGK3Yw7WRs+eI0GyzHqKuIaeO1XQrTKov/RcOsavRKHKdtHfFOheo5A/xdw4xUT
	 tgsblHFQXsEzqx3UHARnKA/jH8/3xJ8KZJ3wg59/UNqB479DXf6VQ95pBORdGoWQTFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOQDWwYs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ln34sIRv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACB6606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOQDWwYs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ln34sIRv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pnx0904599
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:06:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=; b=LOQDWwYsv2uZLtf6
	EDjaO/0K+qltzv/NNCH13R2HXxV+zw62cay1BdeDsAKAYGrmBBfUIEHH0Up5rcIP
	RloUun8TF2yZTYMxwQSKOf3aGh3wXAmw6EyPf9j3Ay3J3I09/DByFkEG00dYRX2y
	/EhH4Ve8Ux58ATwWn8c7ccP5gVC5bleynyahwsXRKy244B+3UgWRXPuLRi6arVfA
	Poq5QEPa4Mkg+lbWKBJd51NWarn8R1DvfBrJgdaO6IE1yGf8ovbyjw+suA4Rm9+K
	BGKCzEVEyZ1C/EAtqZEhAgkxL+T9dRgrcGXEoUsg+d9AM2N29BrkXrAlyhpU7F01
	WAAxiw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9qd6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:06:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so2159531cf.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980001; x=1797584801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
        b=Ln34sIRvfnVgu8SH883vYaX/NiQJZ6FbGockBeIE/dqing7DZc9PAVCm3rrP14WhSF
         JswLzO1QAyPfj1cFKS3fDtHwH7WolWhUwL5s/4nGPvx9kDgO1dC9GKog8VTzOEA1l599
         qcJ4ALBT8clpQM/DZ7rBxOI9R+7v1IfEkTJPkW+cEqoVBowxH5cf3JPnQoNGPCMB0G29
         uXoRDsqSik/DbGvaFMmlPBICF8+W/Ouxo1haFN/DZKiTs+XhxweO7c+VqgP/cl2KwX2w
         PeyatFhlIInlu+8jxqWwQSIbtpFs5hdY9KFoEAUSRjETa0nBTqwRVgs2tqDCOnYvfdqY
         mmXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980001; x=1797584801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
        b=jiAh+8QI9NWm2RiqGxzVJTDGI3sca9h/YBWMOPP5R+PgHaesK8PYlAUFSaIKTx/5Pb
         qBHG7A7Sk9mc4XEyHirDj/5trR0nOwFqB6MEMyeEfCNchOOUb/yYyt+ZZwtd098E3GLH
         DPIS1daUwG4ieokJAtf7GL9wVtrZ7cPyiHW5kIrX4i0tEHv5JDstKrfQ6XJgp17BaiZ8
         jczcBRJ+xuOWPU4dhF+dT8ylYMYx99z+3QZhmRnPwkgvsPTJzKQWTmk158sTJKBlUa42
         QgCpG80oxNZx3dtsb2H4qs8RWTAhAeXLkFmfTA+SotbsRozGwtJyTepd3AC61JgQ3Jlf
         3fYw==
X-Forwarded-Encrypted: i=1; AL+hErHc/pSnPlrhh2+fMVbpE+evjqkg/v0dDcBKErLefTC3CwSZybGGLeWaBgKP0xB2YBEkzuz2rAX35nQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/ZI7iXHLp0krSfsuor/fPwFHIgALKi1ua7JMuvjFzkTGrSiOd
	OWBtR6Zx21lMSxABL+xz+JUsInh3p66kXdLRXLOaLSLwlv55BSEfuQdPzkJ7KtNGwDTV8OE2jQT
	LbyzwkGdrifowjb2HJkL5jq5mkmuaAjUX8xPVwZ+eP1Mxbl9kP1bepx7vIF1SaEg=
X-Gm-Gg: AZFdTZdGFrSP6xZoyBTMrehsupq/JrEZGSPoi78kq3s+/ZxeM7/Ji2IWoG7QXegB5At
	Ted8F3EjzgD0aJ6OuzC5i9sBVRp6pd+oz1uEwn97QNV8sIy2byNfC8GAGgKjK5ENUh3yDgPxWKT
	oM25pPh5UGuLxMuAbhPuCvEJKRM6GxaVBBXdv1FwTF+H6Ne+d+vqKEmMG0HsBwTLDEj5YoAPYiN
	BYBxyMPlLma0Zae6KT6nXDBF3nGHS1xDBuao0vUhHTXaYBIWdw4tfbnJ/VnMhfYnU1B+a6BBAW/
	XF2KhJr/R/ID6AISItLnbY5wgZWDGDirg2XQci1GuYFOJggxi9Ew746MgYleuvFy1NZhMAEQGlz
	eCHSFGsZn80QVfxnV64/194VeUwRr0vDvOcO0xwlhVGGeZR94Z9iHuNqBYw45SIyCuyxbXHs=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6349421cf.1.1796980000852;
        Fri, 11 Dec 2026 01:06:40 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6349091cf.1.1796980000384;
        Fri, 11 Dec 2026 01:06:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656aa2sm60254166b.10.2026.12.11.01.06.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:06:39 -0800 (PST)
Message-ID: <c2f412e8-5700-40a8-8434-ac23bf07d085@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:06:37 +0100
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX+vCNvu40xlAV
 YUPmV2EaNPKCjgcW8LzAffB9sX8mE/xTxHVmb9cWb7p4a6VD7X/I1mz+PO6+GgLplr8TE2e3yBP
 HP8HFkmIoDr+G/Npml1bYGh+Q+ku3kU=
X-Proofpoint-GUID: 8hT3AwtiJij2d5oCln5s9c7C4z_lfUP9
X-Proofpoint-ORIG-GUID: 8hT3AwtiJij2d5oCln5s9c7C4z_lfUP9
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bbd21 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=PPf8kqn2ulLSSKh5dDIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX5BW6KXX4sAP+
 g2qH8NUAJGAkt95jaQgXEeNGaBV04g62TgZdE0UjaOkb3ZW4Wfe8Lf4zeYT1kE9UX3+930y26NW
 Dc6X/PrWpfJNYZLZDvso+IWC6/yiY9TTX/zuk1WrXijiJjmdgfAg/M0s+B+SvFyR5FXW2rQjmA0
 N97UnLD+TPrYACvevTO2wVOgKDybyOc4yhPPTqZK76Io37lOIi3/914zRvc8TitSWLDOhwQvL30
 YZq25d22A9Ecre+FcPZW8HKaQ2qjJunC//VDSoiIWyXCXP2H5lM5D+xRWKIWUCooksU1RFlzKir
 92l0Nc9prXU/GDky9hDxyj6WQqF/DFD35EQhnnOWwoHENoRBPRQ+f/DkKrVsOot4u/HFHmOsBMU
 zqOI87SaHxWQ1X10OMN8wvfSTO7lJn0WNHNZnuNq5JUS7yZJg65HBOANPnnDJVFXpN1DWCBuflu
 a9DLFWxqUYyyhdzeQPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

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

Sashiko has a number of concerns

Konrad
