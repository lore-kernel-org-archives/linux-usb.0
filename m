Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330702;
	b=0wpueYGftPb8RmlHENcGEVVMUyfWej8+6E+ps2Wc6vh1KyRO/BSLqLLJLCXz9+NlAnmc
	 SQzdyHPrFEA01WZVn0b2QQYXO6vjPAC0eFF58VYbZiyOHzGKbhRtv9l7p1A6GAnnpttCp
	 4woPM+dJhahLpWNBITiVvzCDZtKWFzxB9ApNiTDegwnX9dgeGn+Zlv3mq7ByebtW7za1g
	 y7myYy89QBQDnpn8baZskXDxZ5/tqj86S8XrWSqtORBjrukFefD/WfL6NdoTy1c34W52K
	 ovmgLZBcWsNUwkZcIqfccZ/AIf7c9KEIH5KTstyB9lc5+DKEURMZ3okrjTuqfM5GHhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ufa2Gt4/oce6PPrTXhbaXpPqEv45gvufKu5yeYNAQss=;
	b=nkim/TKnJyg4amzpkC8TmomV455k8zDy1gWZyLeoWPcMxMGHaGBZLOWyMknX9YXjdInM
	 0qScU8WypuiVNyvhUbfaBtX5El2ACiIfeh7VayVqW6O6yOKBEa3Bs9kmKf4lRrKad82JV
	 q5HQgiYnLgQcPGaHxgKwTMnNxuW+WrzdHLc/Gz2QsIC3hYWbwbQ3UYqF5xtuGszmDn5j8
	 Zs9oCPUDDmHt29E6bb2025cKpgvt09abR7Vu49R1xOEWcxnl/yu6+/zkAnKPes2q93JNE
	 daBqKanvlr2N4eDnkWbDp/ZBjadtk0hDpDuH3v8sG/j3DQM/7vZ2C6PrgsLhZ+AN0pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxbyyvc6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbpG8jN5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63A2606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxbyyvc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbpG8jN5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA6otb144741
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ufa2Gt4/oce6PPrTXhbaXpPqEv45gvufKu5yeYNAQss=; b=mxbyyvc6Mw4csYXe
	zM3yiJUEEDXMbj520GOnhtw/O+hB9F5HJAc7SzUXhYUpmrzRyxsx2iSP8JfgkZPQ
	IG8zfil+ZAOm2QWc3Vzh+V0sPA4G0voY94X6+5wtvh14mvj/lhkdrVtyOq54iERX
	v65jRX94n8u08Bi/+UAwIVPoQ6p3Sq83kMN/H1GBvN1XRcYpxIAvw/WL3SKjrMKm
	dYG9huB4Cu2T+j4vuRCWhAq3Eo9UO2pSl1KVuZ89LCLPlreq52zNCzxbh7MtJsOy
	+ihKRa4fX36wmZOupIfvxJvEkQ4bB+Ak+6yEEfFNFexNS9ntnbkVXUAnZeLEUXHH
	now/Mg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhc3r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:31:40 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc781089b9so7775137.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 02:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330700; x=1797935500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ufa2Gt4/oce6PPrTXhbaXpPqEv45gvufKu5yeYNAQss=;
        b=WbpG8jN5nVcDSABWKuAfFVlTAL0+fQ1yzDDxycpM8s0j05+7suBJdtZ5u6D2CJAlOJ
         /6WByzEaLokF+NZ3ycWJs0k+XKu+SBmX+/h8LUeJo1pq11eQ3BKnYg+VHWjdkZlTAat4
         puFWT0dQxljdhJ8zZb3P6oSVBTvv0HZa3nas63/TfxmhtOYApNQm/HJ+XAUhy9qYRjla
         FhByaVaWfs9JbBYaNgNwjQ6beRJPmduNpgyAs/C0wDL9M5WA8+pusdrsvo2XSRJeuNE3
         2CP4opmDe5J6wI2xFtDstaTu6UMfWFH7pLakhNahgltM6geGO35X4Tz9cX0C3Bb/5JBz
         ki+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330700; x=1797935500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ufa2Gt4/oce6PPrTXhbaXpPqEv45gvufKu5yeYNAQss=;
        b=d5ABQN5Wm8b+q5jfI1add//GL5Df8IxAqLp3CjfH64IMyVn4KdNuwFF3Sx5IHrB7Xg
         Cs3xHQWXLFzZc7urSnKVQVkvmdYxPXMIR1tIXmO18EH3xFwlJtSoL760hecm2Uo7cgji
         Xa4TL7yK435IMT2JOSfQcMnaKi5T1FIZzWtHUPAaJS3xX9hWqZDlLBmiv9gb9VAdRrWl
         sUbRpiOOXKXmlwTZxxqNs68NfdLGs1FrNrF+Y2+un7+y7Mc/SHCDgJ6Fk7UPzRWURZV1
         aWQDb6uA74TyY/b/vJmsjPnWQyWw/lwo38jo7WU6Bj3ikJMqFBzDSosHmnknrZOcT47r
         7F+w==
X-Gm-Message-State: AB4q+uGr7hmBcPW4KXRR+/Pf5A8PVMx76MAl8fx1ineUjODot/brVKm2
	p2LtipW283gJKK5f6LJyEyigxv+hDFu2rS+1Ub3v0bPC4/7bEtoamPYOpxtEdUr7Y8gqAS4UJzf
	obwchnam73nJwQq0EiqrJE9dAW8YhJfNvxXJLxF/r7IhWDTkbQx+fxBIYoBqw0Pg=
X-Gm-Gg: AZFdTZdkdsYH41V7UwUZvHK/LorZ/yKoUoCKuvWkj75+m9NH9d+LZng8BGDX9ZJo3qN
	TmerwKB1Gvd7b9IP8MGao/38W9TNuBNnFRV8CMwT4lXefavYHnFNugxRPTNx6nlpMsRM8jwSD4C
	/wW6DG4BjYLPURaHg5zR0fHG4VBfysAWKpJndfdx/MUxrzETUNnq0BQ2MK11Vwz7FwPDp5yHGo8
	lxY9sSAGy0HzNB5qDEvHlO3BxP3mWAK3Q6sGocR9xkeTjCUWyvbXFtpaTNlDNVTpRQvjg0m6lb6
	cU+coSltHQdXdc+KyZyCb8Bf9uOx95+dn1b8vuDbpuJZzWi/lDuu2js83GNKB8odKAXUKgY6Kdc
	ieTthDp7jOZRvf9FG/3a37zSOmTwa1gepVXR1bqe4+cWHDe0/MMAVrOK7srjkGwLA0NAbUas=
X-Received: by 2002:a05:6102:a1db:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbbf2e1b4bmr319836137.2.1797330699923;
        Tue, 15 Dec 2026 02:31:39 -0800 (PST)
X-Received: by 2002:a05:6102:a1db:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbbf2e1b4bmr319831137.2.1797330699412;
        Tue, 15 Dec 2026 02:31:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260f5sm561439a12.2.2026.12.15.02.31.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:31:37 -0800 (PST)
Message-ID: <4c5eb3f2-709f-4195-8e47-b65c1c7138de@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:31:34 +0100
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
Subject: Re: [PATCH 1/2] usb: typec: mux: ps883x: Don't reset a retimer
 configured by firmware
To: jens.glathe@oldschoolsolutions.biz,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
        =?UTF-8?Q?Ram=C3=B3n_Jes=C3=BAs_Miranda_Hern=C3=A1ndez?=
 <ramonjesusmiranda@gmail.com>
References: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
 <20261213-ps883x_probe_cleanup-v1-1-83df7f615fa8@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-ps883x_probe_cleanup-v1-1-83df7f615fa8@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wiiGQjJnQNAZdMgilP35lB9z4AEuCR5M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXxORxH/0mgTKR
 fm60BWpVjkh62nYSGz589Seo53i1kCUDRDcOOvC+swjzehxria0bgaeD5ydJyq6J4CYJcJmr9cy
 Vtv+UelIpvXZcUNQihuOzUNlCnXbh6PrDh8uLfvMAM1MttbA7F2X9UIOcruRwnVsM92yzzjifxo
 j1vCxQmXlXN03CNVyHYe7Hjo+H2PnqwjsRSZCGa1YebV+ADtd1lFz+PbQXl5+JnCgr/SH72pkQy
 bOCPmb9hGhKwDmcyRG0wMOIh2JN8nQ1dge2RlHfaYcmnFuJOgbDcKCxjENRpmrstht2XIIGLlcI
 rF0ZgM24eUMnIY4wiNJYEHV1f/v7J7txDDvs2XPl2R6XCvZR34EulVXky0jKGUyQNGyfxcEtrje
 PUsLgHVvdd30wguXEtbWOvgp2aUsc34/1rjrHQQKjUU+AsSUIxZ52DSvcDT12klH7AWKRM1/KJM
 aNLrJG+AYxI5WtJxN6w==
X-Proofpoint-ORIG-GUID: wiiGQjJnQNAZdMgilP35lB9z4AEuCR5M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXzU5zeWRo2+zz
 A8ylC2EWR+VxuGqZMo8xLL/gQ57G6pW40Qu40vV6JtAspWfwEvyTW/mlwa3gMbNmOpGngwVETtt
 6+zRfzzHQtxAB0udMqi21O4vQ5KLWvg=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b21170c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=wxXZsPXsTKSBCLJGKVsA:9
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

On 12/13/26 5:05 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> ps883x_retimer_probe() checks CONN_STATUS_0_CONNECTION_PRESENT and skips
> the reset sequence when the firmware has already configured the retimer,
> for example for a USB device the system was booted from. However, since
> commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off
> when not in use"), ps883x_reset() is called unconditionally right after
> that check, which asserts reset and disables the supplies even for a
> retimer that was deliberately left alone.
> 
> If the driver is built as a module and loaded after the root filesystem
> is mounted from a USB device on a Type-C port, this drops the link.
> 
> Only put the retimer in reset at the end of probe when it was not
> already configured. A configured retimer stays powered with in_reset
> left false (it is zero-initialized). The Type-C controller replays the
> current port state once it can acquire the retimer, so the first
> notification then either updates the configuration in place or, for a
> disconnected port, powers the retimer off as before.
> 
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
> Tested-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
