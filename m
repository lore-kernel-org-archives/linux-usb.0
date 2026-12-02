Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196639;
	b=t/yylvhkxd7HLfzdd//FHby+5KOUjiKpikfsLFJW1M0Pwi8NPV9BQ1FZZ4SnanJiX6gf
	 NsG7L+OvsPzFdGVAbSUkajw6TMghz6KcPWHY5QfFiOYE65rGV+K9s1T1L1d+SCsZqIxDi
	 yr0UB8YTStCjRno0cWF/VamNTEjcDJaoIMUhHgDj5fIezGypgO2IvviarZfugUrylSqoI
	 qjJhlqU6GhAUp2CIlP9vjzZpxmuFQ1uEhkVDtPfljjOCaN2lWqP4pv6Kd/vrNA5wviHlt
	 ZZS8D1Wxh9yvj3Cdwuc7iNvEh352KUH+7qUR+bTNhpQs7wQUfkLiXAuGntk8fawzXWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
	b=TGU8UVwoFxHs+t8uGuTlckcH/R6UOMVbYIVBKAmBELxUjR05zKG7e5azzZPIMpJ2l9K6
	 fD63tRvJ7ahZhGbgtzazLqrtUlpX4E88bdt0D22MjXhFRSL/9+A+btYL9SWWjBA60OCrm
	 Ve5dJEKPYPoR+ZJnp4Wmtdsz/IsSQxe/Ni3hac8WtAmhQQpDHWDsU0RQan69xFQfytuqx
	 pZBegUVENZkvCCyZC3wQXtAYeTg3wfzqucCP3i1+hUWScMavrd2DBGLZQ6lnCeHcNt3mE
	 9/ZbkyI626uap06rru6tDl0APRx8kDEulgpkZ85b9WONEThpmxigG3CTtVOyg6vD/WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DH7SqDT/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPwL4kLH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31E9606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 07:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH7SqDT/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPwL4kLH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26otZq267556
	for <linux-usb@vger.kernel.org>; Wed, 2 Dec 2026 07:30:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=; b=DH7SqDT/6dC2mG6V
	gK8l5HsX31xk8vSvRKRpRqUWVHcKqzYbGpt/fM3mrfsWIv3OIDvb+GCzOkacrJ7E
	fq7K6W2/dvws/vJDIH2szPBpPOgw9Od2iGKi+M+NcWarlntlKJ/76rvTMlKZPy3z
	T25mzA9cS1dyw5qNB2IsonfCwGfREXCyHshLzSl3CFmf6XlmGd6WR9qmBqAjkT+d
	HKjm/9RUaYRmHsk50NLcMU12v/nIFjTBCwYZrVFa8b9U1BA5nsz8hsZlAMVkY5cq
	r83d6ZfzRgXWDAG8ts2xSopTTGSFJI8g44C3sBgR7vBeDO5m26qNBQkTuJsOrVlp
	LjSt3Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax2qwd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 07:30:37 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a0619b1fe5so10520569b3a.3
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 23:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196637; x=1796801437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
        b=fPwL4kLHNmakNI6Fc7/Y3jrtn0aIDCRJExZQKbrQUMPOAuB6DWLLM42HdRCtV0TiEY
         uHz5pReTmaZNg2yqYc4hThXTRTlwMfZMPS8y1cg30xcCTsNRyzCnsITlXhw9qdfuVyqr
         YeflgKDsOEwuuz+uZP96s+7mvcva4nF46abV0ViwPUdosYBgK4GUbyBk33womlhLRfVW
         zJAbUF6zwWaMKyZFTMvlXXpfLfeUTke0sOiP1Vd6Y8qYXayt5YC8TNBkL37MIIZ7eQHd
         4ZrZD69CizC8K4V/ay9p5bQi5bkuQoKBitv4rQ8GS8dpfpZZezVzAQfLmCdADQoof906
         ZJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196637; x=1796801437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
        b=ALiw/xXuvz4WK78X1F/yErku45KX9OQ6XwtrVHK0+MTK5rrk+ol6PiiidO7hzVpnWn
         liS1Q4RCaDurcM96K3ndA81CAg/Bg2hWGfSZxZNJIoJI4Y6e3vjbof7cTPho0di6uIzY
         gkxoIozIUcRFyi5VieG7vrXkhcLk297s246bRPBpFiRaoY5yOfUHSQzVnEeNuMOXhvPb
         VKFqGCJY89HzQu+k6NMpCqxNZb6QJxw2hSBI6b03+ntywaS0aLCCMm0JJbghDcQe7n2h
         QUQZY1DhN83q1nPsERtxOCkGpRsudZYzzo5jAqlZdZ8GtoA7J3iv3gqhxs/LmZ/AvLgn
         NkOA==
X-Forwarded-Encrypted: i=1; AL+hErFn+75Egp+qmPmKK+LBEgKibFvaf3TpHEeE1zySUeDcLJzp8w/jJvB3NgNW6t3AFqqM5xtXcXUDAWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3A7+m0cZ2f5zIVKed/cnnOfEc7U51RtySZ+3H7SKAj9M3hAPk
	2ahY5j0B0WorMVrpNbWuxItGWMTtgoTuts49JoL96OtMtLh3HaFK4Zyw8EGIM113frvQ5RXopRU
	B17fFksTYlId1Nd5p2faKLYRLJIzXTaquFcg5DaSuy4QsdqsnrpPkpOmxlwlL4+Q=
X-Gm-Gg: AZFdTZcl5DdlNfN3swJqfxJhRqPE6nmF+vN6c8RW2vUqainb2OSuNZ+GdWHJ3R6REWS
	mirYDbZ0aDl39gVi2j+RSJgF97TdZhWJTbqjOZWSfr0/oXn9qyQ8FGZNOEop45ujC1ZrovU/VDM
	bOnQp5oDDmb1wBOVcS9FT13qxSXgnetoODRf2k7DWP+GDRQo3HzrENDs1INFVSvs3N2I1dn2aAg
	9zM4Ddb7NWkFDjxYqfb22NJ5jqO8WN3CzMnLeTsOm8fxlFfTXbN4cKrBRoSuEezpb8fkTpFLvuk
	KrCGV1sIAs4doOWVNdIK8KQe1c5huBxkzHuIY3xle88aFFkc3u07N5gntO6j/T/cpAVM6fqHrxx
	ESJkhLFHE8q8G6wFWpxB6JubbAR90I7gqFHvopMLBZjdeB8Vn+ygz5r2MIGBMarjCngPrYFryjA
	==
X-Received: by 2002:a05:6a00:1d93:b0:89a:5:92c1 with SMTP id d2e1a72fcca58-8c87d51b324mr35037047b3a.56.1796196637224;
        Tue, 01 Dec 2026 23:30:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1d93:b0:89a:5:92c1 with SMTP id d2e1a72fcca58-8c87d51b324mr35037020b3a.56.1796196636791;
        Tue, 01 Dec 2026 23:30:36 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm17740206b3a.16.2026.12.01.23.30.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:30:36 -0800 (PST)
Message-ID: <cb1aef10-41fc-4d5c-96b8-6c4738bce194@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:00:27 +0530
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
Subject: Re: [PATCH 1/8] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-1-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-1-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX9XfmLsPooH9v
 NklBXRu0E+7EEzW6FY8rSxws7eF5KrEMWQauRH9vRPvsRBfhK/hScd4qlC3VVx3ZIzCtWplV/lP
 XZxhzoTSvOji/bf0UhDOFKkjoUfvoiA=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fc91d cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: yEMxpyL1qlABk6Jowou32JNnTYvPItkW
X-Proofpoint-ORIG-GUID: yEMxpyL1qlABk6Jowou32JNnTYvPItkW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX5ouIIAKDEe5x
 soS4LKHTTCzBiRqO3p2Rga95TanldDmjMotQxSKWWmuP4/8oaoAwslCzXkBEdSfnlVRSq6/SNMi
 3SbhAgJV5Po+kwrA5VFiSGoqn4e4ZTH5P8yzIGjxGS0JQgTGeuK1+LRXazmFgBsBhiiZliJ2WLr
 HugT2l3VtSXXIXwApTgvxMfAFTKyKWs0xX/p3b63YkKsgduk3ZamhezIdaJoe1/oLwlN+RYtmKN
 17jYIjS+Bkpf6ePvHEf7wpEOijr1FpxjxA3+YpBgjiuMd5Sa0a9rz1CfsP2PBjV//y00olV65y9
 5WUETxriWBVfxLAdPMpU6RdntxrUMnoid2ZWkP1afYYj6908Ac6ZtXsExrKUg1UWSlC5NJxkrwu
 YZiFxFzC6ilQyHoDmy6LXjNW7i3Hqa4LOFKtF+k16MdNPybws6uLXQlLFIKM7ALaNkN+enJ96N7
 uW2CKnj4Sik6TnDQP/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1011 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gdsc.c | 21 +++++++++++++++++++++
>  drivers/clk/qcom/gdsc.h |  2 ++
>  2 files changed, 23 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

