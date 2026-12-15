Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330867;
	b=jpiZuxEusr4V0hWfOAkXzTUCF87kWkYhM1jViwQC4QZOlMDS72a/ZePo6IzJVOmQkji5
	 TERQCBE/XFcg8b+Oq4UYgWhzpoK+10n8X9Op6iYLgc/Aq5bF1wNcEl99gFYksd7NN3JuG
	 BGlKQI0jqkE0ZHhhmgZx73F/U0HFM/c50Vq/ibxoic+VzD1TeaBVNBP6hEq170MAuTyxd
	 Ruwu8i2ctsFRWXEw6FwyIsVKR0HpLKdbuaTugxgVuTF8YciIS3ZO3Psdjw/Vw4H0WHWv6
	 NzqVX7mK3HYCdWZAHsOUYdhoi0/jOZCco/cjWTAMeiBq8ByXqz9Aze2h10u8lmG5dPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WGE8hPuhYP4GAs3jEGQvEhlR/89oD939+nQ/r2u5LdA=;
	b=fO2Tl0lSMtMAcdgzTZlpuRNCj8Jwz63IhVnTYA3Zy4GRdCDjVos58OmIrBHqRp5lXP35
	 /lJxOdF3AUk/nOGLfjQiPfx9wouywOAxydtSi04y2s/bJ7Qf5thOL2eT/i5m1vCN7Ispa
	 KoFpqtC8NiZO3gvIDscKVBEFqP9yvR9DvneStTgMQImBwSQIRnvNIqMc81qbhxJ6p88I9
	 ITdR3vb6x3pCbfE3Onvxt6OBR9DXa9+OzPaIUTWxE8JYW/H9FsJnA7tJcYe8zJ8Q0s1Af
	 0m1I/qbpgffowQ2lOF5v5unKq4DUcnGVp3samrhLf5SfP09PSoy+hsWk12l/SM7xlig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YeZL1n89;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bPr/kNkT";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA2F606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YeZL1n89;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPr/kNkT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAPT8h4029736
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:34:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WGE8hPuhYP4GAs3jEGQvEhlR/89oD939+nQ/r2u5LdA=; b=YeZL1n89t0Dr2On0
	maVaSjfnT+C8tiM55KMQiuDM7QlBIjnquffhLD6IkI6OXnog2hCXoHxXaR9tDbuJ
	lWlHW5DyOHIQFvo8N8/LyOd7IpnsIVrfZHGBU7VqZQqMA+l/c+O9wGzSUrD2OOEV
	7+nMT1lzo4vZYWTagBjFp49OtcPyJ5taEzcbfYnPnDvCcWUeer6CnpOiEj35BMpm
	XbQPxSi8vCnPkJBaje6p1zIVv6Xa7u1SVpDmUNSUqwhOU3uLDpBIhWier76daUKU
	eCypxmBQ7N7F8lgjPZULOnfYaH7T2rok4OCE/vgDyQ0jp3iiZnOczcsqMcD+4JmT
	j0eZfQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh098vu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:34:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eafd730b4so809721cf.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 02:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330865; x=1797935665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WGE8hPuhYP4GAs3jEGQvEhlR/89oD939+nQ/r2u5LdA=;
        b=bPr/kNkTt+4LJmFaMp9OKRjDywAl82cTlG6OoZQtcIIQi70Vm0GIk6T500JdrHVmHt
         DOPPQTtn7GjBkXuYNfNGuFbW8yuGHbiEvHQITZctzzLi0jkqa5+eToGrN7lljllwPkGo
         fcevQCQP7xXP6WRW3SoUT4fYCY7hc2E1vzVWIlxyD3KRwd7T3Z91UgkxssMoEL5p3prv
         HfvS4+EOkkDus5LuHa7Mys2lX8mULdyCG3pMRplQl5abVi+/OXbr/WE9SDBQDPJ8tqng
         IXMtRZOyw2jS2DTs4zabzgsa2ToMSBrr+XAjkVuqqWeTs4i7nAtjRlGcFi1yOj4t0UMS
         wh4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330865; x=1797935665;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGE8hPuhYP4GAs3jEGQvEhlR/89oD939+nQ/r2u5LdA=;
        b=q7prNkIt5F5aK+LCXtAQ/lAKAL6ddb8tUTrOtqdleH2kxXNUeLhD/F39zslbkGAv8/
         HTfs93mINm7TL3wFjiL9fllldW0F2jyZWy38VmZNHEO6DtAB8J/eLi63bOcMMh+7R7Ls
         iYwWG1YHSQdK5MaDARpJq22fCYAPH4XvuOW8WEnELns9wZGhnlBkyt3kI4bkxFr5PAws
         eZVujKbtO2rDkFjD3jY3MMjcfdrzZ6vJfQ1u/gzYgntKDNofW1Iixc7C96yosV8Or9f2
         BNaCfU462Yd2/biW+c7SS8AMzFGmX88TBeGfdcmpvGtpvXrFKbKmaurpvLLfN2AKYWCH
         feyw==
X-Gm-Message-State: APuU4Z9dItLC5hUxuAYuZD2zfdPg3JCsKK4tQeY7gmJntuWy1zAPGUeX
	qYGtNi2aqAefo8+wFUxFSSSICM13AEocN76X+rPlGjfrO/XvjhKaR0AnTsbuc4o0e2lLWGx4+z0
	g94O5gER7nWSo+jrr02JvqqECSJiqsFm+hrBXVs0iGD/92rktvbM+U90lcLl1WGc=
X-Gm-Gg: AZFdTZcaSLWuTvpbQsRSfDcWx9bmuxM1nGK/ViM5D+omh0/7qtdCK0TUIrAy6LtM3KJ
	Cp2MlfZAuYtfG7B4rT9b47Rcsce6iu0JKNaYVIHHBRHmcFSD5Z9cCu9DP97WbQz+USaOW0Fxyce
	Hy2lOmzEoV8Kj+xmtCa53nXuFzxPR9cWdrMwkEZpmIZii6/J26BwK2h4SEwbKiohrsywldwc21p
	+SvD04TgybaJ6Y+DA57NidBzgGm0zFXwZCjwCrpWGAW12x4MLW0jrIqrVYdIdUEjWE5dbAME3u6
	7/FTV4l40Tew1AxiTHDpjBgGt9NSCdJiBfyvrDVwGjy79cSqsG61JU8U8dMuZ8GgRyXjBufm6eX
	n/Nv1XOuwLwPF3lXUBT46OgyFWbZecHpjXnYsfj543tC+fvsDiTDdWiZ3qj026wc2+wgF0OI=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr32605411cf.5.1797330864838;
        Tue, 15 Dec 2026 02:34:24 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr32605181cf.5.1797330864356;
        Tue, 15 Dec 2026 02:34:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f777sm520879a12.25.2026.12.15.02.34.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:34:22 -0800 (PST)
Message-ID: <4059450a-fca2-4d2b-a782-ab5cab3672e2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:34:19 +0100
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
Subject: Re: [PATCH 2/2] usb: typec: mux: ps883x: Fix unbalanced regulator
 disable on cleanup
To: jens.glathe@oldschoolsolutions.biz,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
        =?UTF-8?Q?Ram=C3=B3n_Jes=C3=BAs_Miranda_Hern=C3=A1ndez?=
 <ramonjesusmiranda@gmail.com>
References: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
 <20261213-ps883x_probe_cleanup-v1-2-83df7f615fa8@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-ps883x_probe_cleanup-v1-2-83df7f615fa8@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXxl/TuEezjtfY
 JI7AIn+BY3rOZBeDrpydWUnLyIO19PAQPBOQZCIlc6piYaUDZIOmGHA5p7tALsqDq43AnsTE6Md
 ZQ6E7z50DlQpPzdLmMz+gR0QO5PIj/uncvQZGGdIXvAzThZKc3pB5J6ZIqN4AnbYT18+9ljZPbO
 o28NAJrkvhh/lVA/LHSRSIbjj31rXS0NbMmx5GlRo03XPMwIL121gtWqO3QqXAwznQ4UOIZ8i2h
 OI8AVhuSlIluG1zRpqaeypudUQen+arZ//7f+3S1qN0V/NTptGd33JsSe9y9Mwy3VUw8jF6YmPs
 LG70oe9gQFak1fbMCY2dzAXpLb+TpCWCUU/QjobSS/fiJlUf5FrFocg0mdWGUkQ8rdf+2Pe9KtB
 pNrVs0r4U3kicXOvkTpCAIO+jf6qWvWLobER8oTwCm/KLSDrVXID5t8h/5v/LYgavhRwWmivYTd
 td7vGmajsM8vj0OW1fQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2117b2 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gxl3bz0cAAAA:8 a=EUspDBNiAAAA:8 a=CNgOu-qLdLVaE2OrorcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXwIl9agnqCSC1
 vUNT6fWaoPqAWqVcaBdpyimBn2AVbBEAdPBW1zx57D/n94M6fO9ZpVr9A0Hyii5WgkI8QfcGBxy
 Rf/yewzxWYnMoLhg+G2adUD2GtITYd8=
X-Proofpoint-ORIG-GUID: cpog_CJV8G4lmJ71puGYBjmUZTjLCm0u
X-Proofpoint-GUID: cpog_CJV8G4lmJ71puGYBjmUZTjLCm0u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

On 12/13/26 5:06 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Since commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer
> off when not in use"), the retimer is put in reset and its supplies are
> disabled at the end of probe, and again whenever it is not in use. The
> probe error path and ps883x_retimer_remove(), however, still disable the
> supplies unconditionally.
> 
> If probe fails after the retimer was powered off, or the driver is
> unbound while the retimer is powered off, the supplies are disabled a
> second time. The regulator core detects this and warns:
> 
>   unbalanced disables for ...
> 
> Use ps883x_reset() in the probe error path, which already does nothing
> if the retimer is in reset. In remove(), keep the existing order of
> asserting reset before disabling the clock, and only disable the
> supplies if the retimer is not already powered off.
> 
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---

It makes things a bit convoluted but this driver already
has some yaks to shave, so..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
