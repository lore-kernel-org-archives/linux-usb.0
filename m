Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710419;
	b=YZ6Nn6TgKISteoeRwnh+uUx5vb61u/RRLwzeNHytEj4BehcE0V66q1Yr7S18jmEPZwPz
	 EISNlbV5sSOTMiFKxxgwhDpHaY4+XOJWC6r8+AnaP5i3as7gnWxXLhoYPTkVj7kBJTEDj
	 n0aIKuaQABdIdWKqdSJZYw07TPuxX+UQko5SoOiXsmxYCwiHvxo1B1Pa/aAOx2xpSPvK+
	 ersmCkQR8E6iswCR2mqmE45DpE3Hj4uzZSdbiG93ZUMFvCFpC3i7znG0Pk9rquEU1DSkX
	 1Y4XpKo9mfdi0LX23JmVd0dB8n8idtaErGXfUKR0DUKkLqXZNveXcd2qkXtWB2nnajw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/aEvT8YZHGj2qhs9CXuCIbWijS+Lebjv1S/yMq0azEA=;
	b=0wRxdoauyIvab7eZ+1kKAIpMb23kEgMbym43LM47iDP+MSnkaUtkADVZG2fgfj3IZfdb
	 HhuD8SbkyqT5a2fuIm5xlug2ih0Jtokz1yJWibfrPTzujnHTfIQ2MoabPAl22U3wWIQYt
	 Ur8vG1FQGUziLjjj1dRmaNBEf0cHjaq/X8iexIkQXWrf5CBTkRl9XHwKhuTmptOznCEUY
	 BmWJOcRYyavgvE/nmf+ZzN+dd8GaC93kF6MMxql6hsjEzVfZiTnZOAZAjvwQlODgoCrnS
	 ERLNikti6ma3almieYDVc8fO7390oGf6TmvVrT5+cGo4fkNs8MCV/+keG6+8vC7ggFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fDK0FerV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzg5dXBM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABEF606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 06:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fDK0FerV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzg5dXBM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDT7h563919
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 06:13:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/aEvT8YZHGj2qhs9CXuCIbWijS+Lebjv1S/yMq0azEA=; b=fDK0FerVmTjSy5K7
	623BnS6oWmzWi/5HOlpsAwySbpw+Az5HxyQkvzGcfUQf/trEKcPOrJY9l9RqfI4d
	RVZo7hnMx+hUjXcVUItQmbD8p2Q4uJQxKODEncSfCrYL0McLHZzxCjivQju0N6dC
	PaULgcRVA5qrs0uTWG+xRkeGj92OuhSc6fYQOr2ryOhI2sfsuKDkH1CnnFIPk1oW
	cz2tfeJtQqtZmHApTSjjBnC8MNlqPXxdYaOXpTbuTIHiPGtaieQ/ACsQMqlkNtcm
	B4Tvl2ovNz/PJxPH8kIjX4m93qgBkRCVC4dOwE5XEkZRjb50F76E5q0/Qfj5G8pZ
	+HRY1w==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduaymcat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 06:13:37 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso4372132b3a.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 22:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796710416; x=1797315216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/aEvT8YZHGj2qhs9CXuCIbWijS+Lebjv1S/yMq0azEA=;
        b=hzg5dXBMSVquK3M78lu2A2HjxGE7UPO4giLpgYExuWz8WkbBPEeY0oLjxp4alJWZYU
         ups8kYNJ8/SWFYRId/f6lR0BdDacuRCrpMV0+G1IzPIR4502oDbZaPqOE174wq2VFUFi
         4SN8X2rADQuoucg0GtR3g/vqqB/mUNpfyud21xgIf4PGvQ9pvFrjNLJXo4D2Z8B1uwwX
         EpkEgRuGhX/OEkc3PhdOgymvg2okRMwOBbTnffdr+vHb2TnlE5N0rzgYX4rTr5Ltzv+W
         raEaTKXBpqx5KfjfsvwmeDopQ6AWZduaMSbSGO0ZTqz9+q1barbhkgHdxp2207jgLECt
         Fe4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710416; x=1797315216;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/aEvT8YZHGj2qhs9CXuCIbWijS+Lebjv1S/yMq0azEA=;
        b=xl6SbEiDJQ4JtA2PuDVucL8IhD2NjQxwcbkrMqtHlxh0xz1OkiG02srt9hMSVQKRqu
         D/9eHjK6DMJx5IhE5JrhijuKawV4mYOsGfMu47gLo++RTLyzVvrQHjsAAhQ/cIghw5Gi
         ROMVNAArK5PJIKnXs8URk+bu8Eu5xPoLtQZVOLxaOoizfn8hCjfnnAYLYrshBs+izZQU
         MFqgyjRObuYvZ12ua4Y86vC3iNRlDqT7vBBXnnb3RuEUKMLfxEzS9b5IcUgbWbY8ZH2N
         xClYrmq8yY0+0CkQK8ESNFQisGFoDpsi4h0UmEHzL4n24YxFyvjNEmbbh9VC8Ty6EHsp
         Ic7A==
X-Forwarded-Encrypted: i=1; AL+hErGaLsSOal6123EQcX6k3Sj3bsXHsbj4aoq8DHh8d/1T24xwjin/iePgOKWeRC7rlI9KMvxvPCFKx08=@vger.kernel.org
X-Gm-Message-State: APuU4Z+H5PG3+QZBT9bOQTJaob/wwvzEx17DGl/NNUn9bJv+ygUMMulR
	Yo2ryoy4HqXhvcl4OIvKH7vCVcoSv0HM0nuwWsWqQWtIMwu1XepW8P3ilWbT2FezG/IowKNgXpb
	YnvhfHIqA1DRMl8vn9Fwri4g3Wpa38tJv737CdyzW4RPClBljzVXHtTFJ3p6C01xZNp15CXo=
X-Gm-Gg: AZFdTZenC3TllJvsLTXaBTWd7drrxRogVmn2nhEQR+UvdfJ10iG+7+6wIZyl1LEBIIM
	2Whvxul7IVZ6Znue6bTXI31jl7Wc4gdncZt3li6oejYK9LGZClaEV75m+2Ntb18wHWKoGQKNX/6
	sY8Xam2aUialHAT41Nfw32qN27ZcMhhIX4oJlAhuryRv++1Fq//MydY45BhX4iNLbaBdLebZH+W
	TT5SvTcSQGn9KUBUpQ4e3coQ2uCbiwAH7eOLPN2u1OMlQMMoBcP+J2liXgO+G4mNWEmYlpvY3Il
	kkpPpMUGPdHgkEtRezNeZzSGZQnwOiirDJlImbgEz57XrwGPbOlP8ejZcs38Ux+GDYMeZODn441
	DQhiSc6G2rxAs4YrHXqksISaj6s8yWzGqt5OLp7/07d2AtCJR5gUYjt5rcUcqT7sf2cLfTVRNXt
	aA0+1KpeWQYRQUyoorhWhdLIXKmFhkf0bYwG3jRQ==
X-Received: by 2002:a05:6a00:448a:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8de2dd004f5mr12467451b3a.36.1796710416269;
        Mon, 07 Dec 2026 22:13:36 -0800 (PST)
X-Received: by 2002:a05:6a00:448a:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8de2dd004f5mr12467424b3a.36.1796710415763;
        Mon, 07 Dec 2026 22:13:35 -0800 (PST)
Received: from [192.168.1.8] ([122.177.244.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm7180070b3a.21.2026.12.07.22.13.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 22:13:35 -0800 (PST)
Message-ID: <bf0cdf08-0912-449a-93de-0db3de4a668b@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:43:30 +0530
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
Subject: Re: [PATCH] usb: dwc3: Add description for skip-phy-init property
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
References: <20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com>
 <axdDzZE1HDn9Vyfm@vbox>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <axdDzZE1HDn9Vyfm@vbox>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMyBTYWx0ZWRfXzaG11JeA1PLp
 cpEW/e66credewo1yWY+6TtOtuLmTaeDdcQwDgy7qTj8OMFbsEBgJ4iXrAys1SxQHwt2jU+4btn
 GQp8ui4OxnHxkL+6UnNkNzXi2ySTCn5MscZ7qjdAOPrQ0FQXtg+FlqjoG9//8qDDExZYh1BLfRS
 uTvpOV98dqxOvFCjtDENafvRG8UYDGZjZZKrTnhBBmdzEKW5PbZjNyRVOd/DchH/Tmp0+O68YD2
 rmLcykQ8WvPKo6PdnxHpgf9TrgSssdgBPH+v82x3TGizg3e3NCSUIA9LxctApAM076aKVgmMa6a
 ZuohucAaSbYlAe2mhCJVRdarcbAsUdIpdJE8J6SViDZNDxSzcIc5OuXI+b/4Fq4FIIxGNVJOd6N
 qnt86bKWoCw587ENDPWAVb0dzVSr71ofUxlBe/2gLiZ3ypllYtr/9mMw0LDYshDllN1zRQ5moz0
 aFEKAfsJT3ytkFmmd1g==
X-Proofpoint-GUID: MZylGHwxF43dTglWjpzHV2a08MqSNhsB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMyBTYWx0ZWRfX0Nq4DAlTuePb
 Zj3WpcVmdK+ME5Ve98vAqvQ1JCwHdqDRtTc6lZbomgZMJ07WIxNzGVUJbGyU9RbbEdpZ8Qg1YU7
 WlDdYPbGA/wiWmSx1sf709UIKieDfJY=
X-Proofpoint-ORIG-GUID: MZylGHwxF43dTglWjpzHV2a08MqSNhsB
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b17a011 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=zq5uyZp/pLdBroSWIaAu2Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=jIQo8A4GAAAA:8
 a=QPk9geEjhwHTPcTtOjcA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080023



On 12/8/2026 5:21 AM, Thinh Nguyen wrote:
> On Tue, Dec 08, 2026, Krishna Kurapati wrote:
>> Commit [1] introduced skip_phy_init property but missed adding description
>> for the same. Document the property.
>>
>> [1]: https://urldefense.com/v3/__https://lore.kernel.org/all/20260914-xhci-skip-phy-init-v1-1-9c46b31a5a39@oss.qualcomm.com/__;!!A4F2R9G_pg!Yows2cUBXvGJ0R_AzN09jKWyHPnco5WppvK5eq-iSfnT9RkW05ZH1qCzaJTwzFw3MWPm5UqcQA6B8189UdJ09fVhk7beBErP7-BH4g$
>>
>> Fixes: faa15cd73bf1 ("usb: dwc3: qcom: Add support to skip phy management by USB core")
>> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>> ---
>>   drivers/usb/dwc3/core.h | 1 +
>>   1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
>> index 294d2736cd28..35052ed371bd 100644
>> --- a/drivers/usb/dwc3/core.h
>> +++ b/drivers/usb/dwc3/core.h
>> @@ -1192,6 +1192,7 @@ struct dwc3_glue_ops {
>>    *		  before PM suspend.
>>    * @xhci_power_lost: the core was powered off for system suspend; xHCI
>>    *		     must not try to restore its state on resume
>> + * @skip_phy_init: set to skip phy management by xHCI stack
>>    * @imod_interval: set the interrupt moderation interval in 250ns
>>    *			increments or 0 to disable.
>>    * @max_cfg_eps: current max number of IN eps used across all USB configs.
>>
>> ---
>> base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
>> change-id: 20261208-fix-kernel-doc-2b48de287bf9
>>
>> Best regards,
>> --
>> Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>>
>>
> 
> Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> 
> Also, props[] in dwc3_host_init() needs to grow for the new property
> from faa15cd73bf1. Can you send a fix?
> 
Actually in upstream posting [1], I see props increasing in (6->7) but 
not in final patch on usb tree [2]. But I see even Danilo's patch doing 
the same [3].

Perhaps, since that code change lines were common to both the patches, 
some rebase issue might have removed incrementing the props index.

Will send a patch to fix this up.

[1]: 
https://lore.kernel.org/all/20260914-xhci-skip-phy-init-v1-1-9c46b31a5a39@oss.qualcomm.com/
[2]: 
https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git/commit/?h=usb-next&id=faa15cd73bf19cf9a12324ae313211d9a4098d1f
[3]: 
https://lore.kernel.org/all/20260905164448.209348-2-davidcollin899@gmail.com/

Regards,
Krishna,
