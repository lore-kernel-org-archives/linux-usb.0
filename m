Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226882;
	b=lC+dFX3p3ACJByXQ42CjsOnmO8CTzu+fMV0O3zpCaiSuUdZvdb0MYjfOkvyp0lyxFGZj
	 uEa93FlsTXdEHS2wZFMbbL3mo9Q/du6LAVLBUiJLN97uJzCjN+PM39StwHxVu8K4U2Gd1
	 34mMxg7A9B9FVXcVgOmjvxyfSmcm/cTY628vEK8dgSXAgKe4/pYBjVslsZka0hb1nBcr+
	 NowlKxyL3Fqu2Dv02yEiPUI8LsEbZgl9zrVDSACnFeaMfyG4z5QtA/Nt4rvJ3HBESCTDo
	 k69ZnwmarqoMNWjQOSMF107XR9BYVTvAXYC6D8dZN/G/Ae6QArZAOqF2ZFxakJOYFwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226882;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
	b=WqME7zidh/9iyOU7ffKq7Q7UxrQVZAYkk1hIL8iwx3iRRE1pXac84udlNpsJW30+/xCT
	 HbDD9msEfsGRyIRZ7jvs7hBJ4BKSNGYXTAv7Rma3DDeWxOpzXPBJ3Zah5aub0XN3GLn24
	 jFX/QfM9JfL7iAv/I59pT8EHGoWfMt40fsxvWRrNlEkiBZLoD0G5PXR4emVqXqGLYN6v+
	 14WDzS2VjIZvc1278aq38lSSIr3CWv717KzlG+h7q3gDDv2VVZnn3c84K3kby1PeXSv/W
	 0Gccr+cJl3ls4K/0E8TzRpau36mQzijWO8hh3ogFA1WhBoih2W27QcidpMhcv9fnFPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b82BOK2b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jkmDMi/1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA9D606A680
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 15:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA9D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b82BOK2b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkmDMi/1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQCob948793
	for <linux-usb@vger.kernel.org>; Wed, 2 Dec 2026 15:54:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=; b=b82BOK2bqh+Hqmon
	G6JwV4BgMZr20adO9qehNL3UXcOgNszSUku9G7uyKY/S16dklR+mkcSwumztVZAe
	UepwWUJZdZ+U/QRKtaw6+SAzRYNuCvm9xTcxuegtnyhcROGfMEL4TNzlBTBL37GI
	opIFwRdByP/1POmMxBhfTCYUX0+vRxDzXZHMHpByjVmyuGuN2wLTbtI8jTM+33eA
	pzG1rZ9mk2rEBp5S0AU2sES2G84VxpAG+0EfnrzmOt5P9RfFS9LF5OPHYnwN2Z2c
	TYIWmvFa5jUf/EWn2CQ0LvunYmmsm7DPU96qlmzFmi46aOGrkfVXD8yiyo6p/DNv
	Ok/rew==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjs78u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 15:54:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495f7e03b9so136249485a.2
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 07:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226880; x=1796831680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
        b=jkmDMi/1gRReZ9cbGwW0M2Plqfacu/uglzkF8Cx1pLgnUqnSgd0/qzIygE8yijqXAA
         hk+atSq8mE33pQlphnnc10QfZGpcdcqE7641yChcvxVtIXKXMLJ8FyarGkC/xYcOyTKH
         3Ui/P/RraHs8+qm5/zmIkmZBRMU2q3PtNznb4/R1sS8DcsDV1bc8Kvb8fuN+zbUVxWPc
         4tDPb6bTdZO7XxQo2GnEcg8sxK0VOSZd1kZtixOOLQqKA0xZbJBXYiFzg2zUkCKcTARK
         jL/DXh+LM4HqVMrF3UqbxNVAUHlfA2snGoAcfw77yyO+fCY+KLcADDjJcYj1lGiqZ/RM
         HFzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226880; x=1796831680;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
        b=vXzsalM7TkdSljhHjagh2emBMoBSK3IccBBDFlbH+kBQMHRAfVt2Ksvc8Fuhb4UJ4t
         j7Ei+luk0MKz6GCuaPVg85D8OjMmCiL/ApCqelm7FxHKtVVZwsAjWMxn1k/wbWKd1pbA
         3ymyHeV64RYqe2w4+7wOvdM6GUndToh5vm58oI0ny3+Hcw46KFQX/YetFC2h34/xI8Aa
         EkQCtgsrw8wOqmh4SfcXGXsLSDLaX27Y+lX9wtQXdfEvEJTKBRQsqbNFHzqifHhNSqfh
         h4A5g9RlcRCJv72nWq9dByKGkz7p+rwTQwQZVn/vwgovLOGFx0LVOHEcXWEr8VYaiGy7
         5VBw==
X-Gm-Message-State: APuU4Z/X6BHEaujr5rV5D4Q/sezaU2zsxcZtq184a1HUjjbJw7DvFRLl
	H8op6Cu7+15n+iSF+XgdlOlCy0vm/JKXwcaR5u86A076ttsPjUcMa/1kIaA5TM+2ewL/AggfCtp
	SszhHnmYieizhN6XkayMXPrU3oz9ktWKCN1nRM6MG2avpbvG3jJ8UZh3vQY1LGS4=
X-Gm-Gg: AZFdTZfi3z0ykMJ5Vv3IJTFpl/vbq0vhxWK/SB6UgXP/n2ZF3et/5E1CIpf/iDBl0LN
	/9LOARRS+cHvS8KpQ9EJ5hNHQzTIZLKq9eIIoh2Wf6lc3EIPOKy/l//L42y5thK/WaN9RDgoHz5
	/bNc17hIi0z1Z5zxZudeUDBqfGoyW68PeqLwutzgLRuaFyF1yiCofw3u+1QNzCRoXMNZ03Suf7c
	q8SZhsiDsOOOMvCDnJ+DWFyITMk/Ag15zjxAQvqVVrJOQs7hAjx1Y/dWBslbnKWgy8nnplp8+Rb
	kMHUM+N7gWzEy+CxxCQexn4tcnwE0jwUHfOvRebWfafGMCK1NURk0qa++c+NnKMEQWs7zlOTjdl
	xagQsQjrmPxgyYeR7sluHCJW9b51/e7BSgl17c/RFc9MsWkTV1rZcS4lz8w7BHvpZTQb3Pw==
X-Received: by 2002:a05:620a:7f9:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94a3a7cf24emr2210893385a.1.1796226880478;
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
X-Received: by 2002:a05:620a:7f9:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94a3a7cf24emr2210888085a.1.1796226879973;
        Wed, 02 Dec 2026 07:54:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm16416701a12.18.2026.12.02.07.54.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:54:38 -0800 (PST)
Message-ID: <d0c790ce-defc-4f5a-b443-332c136f4d01@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:54:36 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Use retention for USB power
 domains
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261117170854.3257471-1-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261117170854.3257471-1-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: j6jJamI8nEjNeNvu-8XXZ7uXBOgVikcr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX6cIMWbkIM12b
 gyfqrQCu4T+0eujPCj4paDOPBnogTe95Mk4UbXp/b+s+Geatf3la9LVBIOe/hwE2+qjyXAv9xeW
 Uknm7OxuIBHBUxvyjv8m3C3qsGaT9JE=
X-Proofpoint-GUID: j6jJamI8nEjNeNvu-8XXZ7uXBOgVikcr
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b103f41 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=EVpmFBKafh4NfMgf9iQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX15YiqRPMa0Uo
 CXXefqCgrP3QRhCBzVb6UdKs5NQMX1xp54M5pZVGzcoVFXRK1qxJqn1j0H1mgRYUhnXDO+thLzX
 DOwlcOJ6arpESic63UN7fck1NZjfSCZPNKoeoKoAG5Y+0CDbX+zv2p16c6J7vGmdVbnuZ0a666J
 vJUbhiWBiqlwat3Y9tnaeR34XCzHiqKR8ClgWxFnz6HmwkcAmPkb4vnf2pyZfwr+OI2Wo4WHZ9E
 qbRSXOrr3kAl+nZhbNsqJNOpLjDv1CNiLe8bTv2zSR2Fp9/uXGbnluwBdo5iyrUuK+oSW4q/i8n
 RBxGU3MpuA5uW7Nkw93QBCuqxVqEHBsYhG7bEQqH9yQJX795y5ykvXxh1DZjlmjD+SKBhqzcMDx
 6eO05fmNPaXxEWKyc1ARUCGK9hVl2BSulZm0RtYPG11dRw1xB5Hp0qfGGy+MLAxPcVoL0AkuYtP
 9djbyH9L/2u86YXtBwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020063

On 11/17/26 6:08 PM, Akash Kumar wrote:
> The USB subsystem does not expect to lose its state on suspend:
> 
>   xhci-hcd xhci-hcd.1.auto: xHC error in resume, USBSTS 0x401, Reinit
>   usb usb1: root hub lost power or was reset
> 
> To maintain state during suspend, the relevant GDSCs need to stay in
> retention mode, like they do on other similar SoCs. Change the mode to
> PWRSTS_RET_ON to fix.
> 
> Fixes: 01cf3e27824d ("clk: qcom: Add Global clock controller support on Qualcomm Shikra SoC")
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

As a workaround:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
