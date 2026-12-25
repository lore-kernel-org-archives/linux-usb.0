Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229269;
	b=e/5MxSQSxNSYsjEY5OPgl5alJo82eKwELNBgj0bUgyCQKHzdXSf6A5M04E1XBUapTtEn
	 e3Rd8uWAhWBIdbHHm1OHfsgaDjzC3BSMuLHJEaJ08eOJ/nfG40prWp3iLKDPRtJ9GHpZB
	 zuaM9fSNAfNQl0ifetOqowITZXt6/OfxmzAOUIZIz21URIeGXurqWwPeWGZrsFc2PB6Ga
	 Poyjf9aFHLKUTrOwgzIZmBQv6HHQOOWbFxI2Gb1DH9bj4mzVpMSLPRtstJuSqvNVL8Jlv
	 3k1aU2frV/hkMGg4rPkJMFlAu1qMii2QX0zYrjRnCyT19jRaj3MzQdFjSnCt6vlt3zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
	b=trLQiPp9HEjv1sK/9Fd4RFkpQZuJeJlO/4skMSk7LQkY8Rzk8+8+y2PG/vKqcEE3dLaG
	 0O0UJuFDru8U1aK88i1tiPj+YSPzUKz2w+OqC2HKLbSBoHx4RbzEMWJFui/o6r1d9m9wE
	 kR/LBOpnXGNQC+KFupdxfu7bzmBp/4+8371XjpD2b1RTNGqDzaMfIPG7a+SCE2CXet7vt
	 v0tg1xWNYjPb/5VpEeWbC+jH1rsVqyTflCDl6iUrj4NIkA7JoZjhJtvrdzjh/Z9HX57yn
	 bj83DWdsmazif7QyZ0kbRlXkvvwiIMjxqzkcnTY5J6zNUTydjDc58DM9ReTGR2zCRoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBq1p88q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=glDLZOWh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A73D606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A73D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBq1p88q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=glDLZOWh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPK2B3o1280973
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:07:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=; b=KBq1p88qy5Ai2kfw
	2XTN6/OmwmyD+BIeC2NL8r5QvpLAlFwp1/a2GSM9HuQf68xzwYLPL+zfLah5Vd/R
	uDb2dPffGkp+M4YOpm8S4naSeSDThK1M/b0V15XpLBWejQeGix6xwnfbK+dAfaVJ
	Vn3aKcwHZjFRekNLjhOd+QYyFyT/rImUuph6MbYYwG4Z4dqjwaCvdCXT1T8VWZi5
	1FhOmQYtXTTXvb9X60fk7Z5cCjMzdgDEVgebaVcbhg6Mt2Q6ZZszAw89XWu44gY9
	H73wXa0gTblZPszaDEM+/4s++jBJdpuf8PDVA6sLCFcD7z3PT3ubJPgaLrvEY+qd
	V0FXyg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v9fah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:07:47 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso3413999b3a.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798229267; x=1798834067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
        b=glDLZOWhTtKfbc/m0OZ0Z/+RFafDNYcHhPvCvHImGN9cfBN4lD4rsKiEINhkccMNLj
         F+nfOuz84eibsjExOunrViDCGCK6tCmU4y3Nt0z/gpYbA2KiplXoi7xApCyKfvrZ4uUt
         61ohEVuLiQzfhkGpwMkrb7CvWX/JFDVOyyoJcWpewcbVAR9kDKCn9Ew/ANsr8GnymRcg
         gLmJAYpM2lGU9g8G9989767D/pHr1L6aZauW5jRHWw8EVqlgluybcEmCe0RQyVkhyzOh
         bP3PMmUa+LqTCCNYk8795FQ4+PEZwIC1rqApRt4iBGApYiIOD613VMGRjCwJaASi/yp1
         Z9WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229267; x=1798834067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
        b=O5bS6yCU/gl1XrpFNlwKbvKI+ARSjBOl3Q1j+tiOpaJqZa/XfM3AZxsyqhQL1DZx/o
         gy9uZCjVzTJVt6a/OZlmiwfsP7NnqmXswZad3M/eBz/QfWMirQgSZJNQqU997vyTvaU4
         2xc5CayITiR2/zic7duMEMTX0yeRsXZg2LkTp58COBz2qfXfa3GsASM4CYMvZbwXEU/t
         OXqmrxh9LJqpFyBSPLXL1za69AVxqhpPKh93bHWYpPs9+ugYYgi694VFAGfStah6S8rb
         8elNt0Jr5v3DBbDjQGOdqIbns6TJ5EW1Vk9eJ9y6FGD4COvo13JseNW5P7VHxLnjIeKo
         mwqQ==
X-Forwarded-Encrypted: i=1; AL+hErH67VniW5SIrEWB7vrN3qsJMrkaowGXxeVgJ/0GSBb3MXWZ0dSCeABB5CnOxdkT/+dXRwlA607riZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnk9LI9zpxiQctzqzqt1NbeHVrIPpSI9LpziEKSkajHZICwfbg
	etJkZa0OIX/uLXohoNuw1L+rtKuTwEc3i2fNCp4ynI2IMZiUMI4TUmvFHaXaj8Yg2W0T0Q2Lmxm
	FHXwvip9pkEJ6/QkzNxxFIP3rjZEmFqJ8rq8J8FpgCU9LgS1EMubFhya1twb9yzo=
X-Gm-Gg: AZFdTZeGZY7cPS2A7hDZwnJAxSDPCoSg4IV8vqezF27woArVxLOZJH7kYmuEPFJjvAu
	hNpJhTU/XZ9Q1U2wdhvxMA6F6ywrXWDvz2FTjG/WRohH2C9t0ZQtMkeTB49FEDzt7Wz6kG/SwjL
	DwBc7o6EMpk4euspD6jxgoM43R0agnV9Qiv1OI7gQtjv3ZpCL8R36v96x2ITUCXMbAeyK7FUCZd
	OK3PIXGm9yuN33Jq7qVLu6rcBMNGsF1d8CVZ9eD0DhCT0Fx++54yyTrN+pMECG63HT/lKOJNGHv
	kVXcjhF7c44SvaYgnS7scmgoJVmAY3or9fnzf/PiwSxi6jI4+NADNzMdZKdHu0NIpmRG9nVe+VG
	JZuzR27Z8NH5l/uua5e/EF/DwYx/9QC2L/4JNFCrmCgskLdGqJ2GwLIRwiHO/6esbCh1+XBtV/7
	mW293SEd7klaUaoOOiFQHL0v1nkcS8l/F3O51jSFEKCi5b2FERvns=
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr7460883a91.10.1798229267009;
        Fri, 25 Dec 2026 12:07:47 -0800 (PST)
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr7460866a91.10.1798229266549;
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
Received: from ?IPV6:2401:4900:88f6:17a8:9108:4bbd:966:445a? ([2401:4900:88f6:17a8:9108:4bbd:966:445a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm17206508a91.1.2026.12.25.12.07.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
Message-ID: <69ada3d3-ef3d-4633-a417-30bbd7314a73@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 01:37:38 +0530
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
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
 <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Content-Language: en-US
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA4MCBTYWx0ZWRfX3Iwx0Nm/E2cA
 V+qS2X/t80lIiE0YA0vNwn7tdjzjn7rNsR2vPV1gfchbuoggKeIVknPEk0z3CTOMY4sX0wX6ZI+
 4Sg+CalInACHZFM2o1FPve9jIneSmIM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA4MCBTYWx0ZWRfXyIcwcV8ffYH1
 kwPzTAf0sWcrZa9CC+hDSdLx1MZnFfMOzMxQ9YwadLUwmWtOFARFJQ1YX5ttpclYFA6Eha0l7Y7
 e8TkFCslnKnoPgFDKmUP+iwQNdaOOeErPQmyu7F2BhW3dhvakiqnl570ABTje9Lx635kieF8Npt
 TkckINCVRod4OfhvCn82ptkBX/TC2jqmeMNBnpaUNoi2n8j4mHEYjd8B+vTISGx6SymYOmZwhoj
 yFpuS4VRifRUPQVTz0X1BHx6XTj//oItWWBYh/bghVU6oBJTM7lQ2Anx1654ieekAe4O3ZGxtIU
 kTnCtyO/eo6sb+XlXO3+x1b89LHcHbzKOpn6ZTZ7XDwcu969i1DQPUAKarfYmUMg6708VH2z9oQ
 wY0W/C9MLz2zCjAFHai4s4GUyv3G9+a3F2QFsxQZOzck3j02DWweNARmxr306huYFVPvcs1qcJs
 wx4255N95u7/xoRA2Rw==
X-Proofpoint-GUID: irJ3IQmoV7Ogg694DUoddI3bIutxtYXV
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2ecd14 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=CuXeBNVtSJWaSE-dq1kA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: irJ3IQmoV7Ogg694DUoddI3bIutxtYXV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250080



On 12/11/2026 6:28 PM, Konrad Dybcio wrote:
> On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
>> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
>> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
>> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
>> the PWRSTS_RET_ON flag for USB GDSC's.
>>
>> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
>> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>> ---
> 
> Please fix this for all affected SoCs, perhaps at once
> 
> I believe this concerns the GDSCs that are in front of any
> autonomous-mode-capable QMP PHYs (which is not necessarily
> separate from the associated controller GDSC on all,
> particularly older platforms) - so perhaps MSM8994 and
> anything newer (or 20nm and lower), it seems
> 
> It also seems like the UFS PHY has a similar low-power mode
> ("hibernate", perhaps the same hibern8 that the UFS driver
> refers to?), although 14nm docs claim that anything that's
> not msm8996 should be able to retain state just fine as they
> hang off of MX..
> 
> I think the story rhymes for all PCIe PHYs that can do L1ss
> 
> I'm not sure about the tunneled ports and I think USB4 GDSCs
> aren't covered by this usecase


Thanks Konrad for your review.

I agree that we should cover the other affected SoCs as well. I will
evaluate the GDSCs requiring this support across other SoCs and address
them in a separate follow-up series once the current changes are merged.

Thanks,
Jagadeesh
