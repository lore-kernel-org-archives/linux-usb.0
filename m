Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992049;
	b=icxCftqjp7I+LUUygqrIjLgOkVOKgEsqMLxOY5nydsWx5a2PuR777ixVLriLMyCnC6Yo
	 0G6aDdpjrnceq1KB2OI+Oj7hr6czobt/IO1nNJkPwptr/FFUa+W20Zck7f7K+miOXccYO
	 Ga7Iscg1CIckWeEtIFAOooIFhl1sBLIj3Yd+9+uq6/xOit4tGZ3wsIqu3VmwdDwpoSEtn
	 KLNkJ8zS6xaVBddFDOHfVKYwbhPlrWEsPjce3t2IhZ4Jt2sFjjR495zjPUraIRpEDnb1T
	 NzZaT1WpV7y90Cn6SgLMYRCJqjXbbuEexdn1iFy8y921EkvuQZYrQ/+0vdGbFejDuIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
	b=oMrm9+4XSlcHCVbCde/DWvH17p//Ctdx1IJqRsKhaOCtrhXnZdzFF8U8peZ6hDA+UKuZ
	 UYsazu9X9b1R6tzskjBbSX9ZaH8ECQx+zUkDMAIw0cJVgALr/UF0vXgj5FkQZS38JkUqB
	 ox96/sMWNkp8sv/7yc+WZ+fisVGjD3gdUxMmoGpifxbsRv0w+2R0HJVt65FlyFh3n4v6C
	 Ak+9QZlRISm/m9veK8wpJA/iTfI8IAUfQEeK1NZ85tlOeqlYuYgvT1GMz0Hzn7VkgljSU
	 Jzj3ZDn7sMv2wiP3ejkabT87Fa3uruLQLafC+PRzyn8UlxucnwuvRJQK0GWeRTLDCCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyX9BYSi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATqN7rIl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70074606A32D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70074606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyX9BYSi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATqN7rIl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCTl074233
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:27:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=; b=WyX9BYSiTM6WycuR
	tuM7BiaG6FTLmqwCB9Ki/3CJAGO9PccPhl8MgU4AmHZ3nn+qpA3wOXaHS8sa+V6K
	d7CZzIcvoZlsqSbQ/PCDTWNCBVVuU0yvks6MU3RmjC5zE8u3y3GnftuZVaA5TgiZ
	gvzg3y36SiM7nwmtEBxCqwURQHvfUIm647+gzhhK2FpmuOUV5YTylcpLLU4/xeti
	d/87cw8pBgfwCzK/iMGK6zSKpyFl/nxzTsnbP9nDSfs44D+8n62TlXM5InAktGl8
	XZUvesbnGuBoB6EWvrKq4vmLxXKSiom207l17RGnWWg/zeDZy1zzc+7zP3w5fu2G
	8A7s6w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91911-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:27:28 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so3268551cf.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 04:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992047; x=1797596847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
        b=ATqN7rIlBVYhMsVGwzMj24s4+Ws9g8d90XgrsqxDll0etFEI/DvIrohrDQsTUrcM4N
         LIBmW63EL3f7+KPklbBvNM9JnU/iNxtebXrhvejIMc3J2zBuleonkX0yVNlP+6Vfj99/
         zxrn2nBReSTL/iCmXrk+xWN/dNNh6jCe3+pJNRSk3pUZCKhC4sw+BeI6RniaB1BXpZC3
         h7IVNpxGfOPj4qEEQsV1V5wCfn0FRta1QzCPxAz+B3DtqTOr502vhRaVbsLvd7MFAlKh
         6zcOOtLD+CErjRedtDD/9614Bm3kE/C4qRtof5FoP5+lKnCNyB74exlxbzhCtcKKjMfm
         IJcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992047; x=1797596847;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
        b=afT4x4X/UV/bjWW+nlKMuqQSFPrRKkCUC80MeO2a2+R+pOuKyGHxibx8w5yKaJb1pd
         p8q+1onBdCQFeqVe6NEUIhdnIIwQK7W9JyqMU0YSf6GdHk16XEeaBIpcHKVVULbrlx59
         3CtxLD1zfdydmPpCXd9sp9ODOdNA04CTiRRffSzEBxUDvcXPTYh5Fti2hI4r0lkfgv9/
         yTnkqgNuIVCD9y/6/e3D2/qcIOJ4jdQPT75dWxHSq8R6e2imxhnePsvl7i6EgAtaeB2M
         rUTgEjTArinwiRMkzlxiQONVjcQxXH8DbwIVB+am0n2iZkHQyWudH1eMz5r41cK0oD8y
         YSGQ==
X-Forwarded-Encrypted: i=1; AL+hErFIGhkDsk7eQ1+cqQkzV1lPW0TdeYJFFxDBsfaKZmJt3iCuhl+HlMXiNnKCZBnN+u4gOaw+vXVr7B4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hzvj8QlZdal96sX0eV0ogKzkvDfxzvEHTLZN6Un54OzBB9zj6
	XEPB/lfrGBvkDF/cqXyrWPpdFPmsQ47NjjT8TAKQQZ2MBfduaSfT6d5ETdoAr/Vyc0mhd4GiIGu
	oXeDP1HPPeVQId0ecKV9kaQuZ+uIGH4F/YRpVM/mqpSOTf9A8yNb2k2S47MuIHuQ=
X-Gm-Gg: AZFdTZdpW3UKwV5zA1bfVI/lz1NoL2aUTm5SeV7J7DiYtqfTaAMk1i7fbStJ1N42lgQ
	c5dFTRKFaXMUJxkxYpQOgTaBKfiWa56OEV9Udjq9IXu3ywCgA83Yfa+/QkITDyuNGP5OzeKr/A3
	yP8Tm3oE50scwOK8A26gNNoJ02ax1GPb3bwm7td3NuePUZoXZot2atrdt4yR1Kk7HL9URs5ZTo1
	lL4EqbLTgj72FK7llWb9SfCWF1x+oWY7xp3AnIRs5VC8EdbQPXKGobMeJ++QsoKnMduKTpnsmXB
	JYqyML2vnoxTz01k0Dm9HWtzBBTUesnJFwiQER1PI5wH+s6pMLkWKWJaVj725lmHpF0LhUmjIj0
	IM0jqL3EvgNLSRSoHJa/zrKC8HplAjYJar66GPtSjgbxaL/q/An9gOFfVHLzhGzShptMWE5c=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr13384791cf.1.1796992046787;
        Fri, 11 Dec 2026 04:27:26 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr13384331cf.1.1796992046385;
        Fri, 11 Dec 2026 04:27:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a381d9sm655832a12.24.2026.12.11.04.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:27:24 -0800 (PST)
Message-ID: <50e5404a-38db-46bb-9ccb-314abe15d3a8@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:27:20 +0100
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
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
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
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX871tPQAH/IRz
 6DlP5XO23r68FltI5wN3dMpU4scsZlctcQZaypWKtaKe/082LGcjFwZfLJ/x+D+VknCdtRMBBlG
 V+8Z9dZLDcjiJPsw2JFbpCF7o58wbUQ=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bec30 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: 3owAq09tgFaZba567irGiOalz_Et7wtc
X-Proofpoint-ORIG-GUID: 3owAq09tgFaZba567irGiOalz_Et7wtc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX9avAnlfPDTqf
 LF+QrSHF0uEt2jPnALtTJHbi0eIM9rfxCspdG7jteLL9KJKZAgexioArnEZRE+ahwewtW2JIvBa
 s+HROvbvGYo+KQ4JoRZDAuAcnYd6LX468ntr9Tx7tOGXyq3YsZf1XkbOnFCsm2wTI5pJWh+nQ1K
 QqyaRv05c0PGarOMPHKXcqDTNg++9ECsdR64NpG5/PARTPQ/PmtXQ9q5A0/EUvVhSst9rcdHVyh
 IUmdqv+rRdktrnt9BCCdFatf1xl3MlpsiAoEhYrD1HPyhdcPo4qqwQbj/RCv81ymqxY269wKlsj
 iWFujuvDWoCe8oJ5mmr/GDDP4ghlCa2+hltKVPBeaKMDDfG9+NEsHRdQ4Ah3dStKsh1dJkSdsKJ
 9mqjac1RjDRzZ+shyJSGqGRr8/X0yVyi8bSDnkuO9SsaXYG2SVEbEXctVAZ8DdAIcm/pq9AvYe2
 FUDQIrdTUpZWcEOfYaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110049

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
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
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
